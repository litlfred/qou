"""q₀ anchor resolution and comparison helpers for witnesses.

Private: import these names from :mod:`qou_substrate.witness`, which
re-exports them. Split out of ``witness.py`` with no code change (#11252).
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path
from typing import Any, Mapping, Optional, Union
from ._witness_provenance import (
    _repo_root,
)
# ── q₀-anchor provenance ─────────────────────────────────────────
# The substrate modulus q₀ has two documented pins (AGENTS.md §"q₀ anchor
# convention"): the IDEAL / canonical 3-CAL value is MUON-anchored, the
# PHYSICAL-Observations value is PROTON-anchored, ~11.5 ppb apart. A witness
# value is meaningless without knowing WHICH anchor produced it — the recurring
# "flip-flop" bug (bean tnjb) is a consumer silently reading a muon value as
# proton (or vice-versa). Every witness therefore records `q0Anchor` + `q0Value`
# so the anchor is explicit and the value can never be misread. The anchor is
# resolved from the SAME source the runtime uses to pick q₀
# (`computations/q0_anchor_manifest.json` + the QOU_Q0_ANCHOR env override), so
# the stamped label always matches the value the producer actually computed.
#
# THE VOCABULARY (`q0Anchor`) has five values. The last two are not resolvable
# from the manifest and must be declared by the producer:
#
#   "muon"        ideal / canonical 3-CAL pin; carries the muon `q0Value`
#   "proton"      experimental / Physical-Observations pin (the standing
#                 default for new compute, owner directive 2026-08-07)
#   "ambiguous"   the compute DEPENDS on q₀ but the pin is undetermined —
#                 `gen_q0_anchor_manifest.py` assigns this when a witness
#                 carries BOTH signatures. A queue for a manual ruling.
#                 Carries NO bare `q0Value`, for the same reason `independent`
#                 and `comparison` do not: `q0Value` names the CANONICAL value
#                 of the anchor a payload was computed at, and an undetermined
#                 pin has no such value. Put the value actually used in the
#                 payload (`parameters.q0`) and name it in `q0AnchorReason`.
#                 This was true of every `ambiguous` witness in the corpus but
#                 stated only for the other two, and the omission is not free:
#                 a producer that emitted one turned the q0-value DRIFT ratchet
#                 red (`NEW stale … +0.0769 ppb`) — correctly, since a value
#                 matching no anchor is drift by definition.
#   "independent" the compute NEVER READS q₀. No `q0Value` exists, and one
#                 appearing alongside this label is a contradiction the audit
#                 reports as Q0_FLIP.
#   "comparison"  the compute reads MORE THAN ONE anchor DELIBERATELY — the
#                 comparison is the subject. Carries `q0Values`, a mapping
#                 {anchor: 50-digit value} with an entry per pin read, and NO
#                 bare `q0Value` (there is no single pin; one alongside this
#                 label is a Q0_FLIP, exactly as under `independent`).
#
# Why `comparison` is not one of the other four. A cross-anchor probe fits none
# of them: `muon`/`proton` each assert ONE pin; `independent` would be a FALSE
# claim of layer-freedom when the compute reads q₀ twice; and `ambiguous`, though
# descriptively true that both signatures are present, is defined above as "the
# pin is UNDETERMINED … a queue for a manual ruling" — a deliberate comparison is
# not undetermined, and filing it there mislabels it for whoever drains that
# queue. Before this value such probes had no honest option and landed in
# `Q0_ANCHOR_MISSING`, indistinguishable from producers that simply forgot
# (bean `qou-po7i`).
#
# This matters beyond bookkeeping. AGENTS.md §"q₀ anchor convention" makes
# mixing an ideal-layer input with an experimental-layer one inside a single
# quantity a DEFECT ("never straddle the two layers inside one quantity" — the
# μ₃ Fréchet probe, an 11.54 ppb error). `comparison` is what lets the audit
# separate that real defect from a probe whose whole point is telling the pins
# apart; without it both look the same and the defects hide in a bucket of ~1890.
#
# `comparison` is also the ONE label the audit can VERIFY rather than take on
# trust: `independent` asserts something about an import cone and can only be
# checked by re-deriving it, whereas `comparison` NAMES its pins, and each named
# pin either matches its canonical value or does not. So:
#
#   w.save({"q0Anchor": "comparison",
#           "q0Values": {"muon": q_muon_str, "proton": q_proton_str},
#           "q0AnchorReason": "measures the c_3 cross-anchor swing; both pins "
#                             "are read on purpose and each is reported under "
#                             "its own key"})
#
# `resolve_q0_anchor` never returns it, for the same reason it never returns
# `independent`: no manifest lookup can establish intent.
#
# `q0AnchorReason` (free text) states WHY, and belongs with every
# `independent` — and with `ambiguous`, where it names what is undetermined.
# The token alone is a weak record: a reader opening the witness sees
# `"independent"` and has no way to check it without re-deriving the import
# cone, which is the work the declaration was supposed to save them. Compare
# the `<!-- literal-source: … -->` convention on the same axis, where the
# marker is worth almost nothing and the sentence after the colon is the whole
# value. So:
#
#   w.save({"q0Anchor": "independent",
#           "q0AnchorReason": "Sabra shell-spacing ratio q = 1 + eps over "
#                             "EPS_SWEEP; no substrate value read"})
#
# is the shape to write, not the bare token. `Q0_INDEPENDENT_NO_REASON` in
# `q0_anchor_consistency_audit.py` counts the ones that omit it, so a thin
# declaration stays visible instead of reading as a complete one. Recorded as
# bean `qou-mw1p`, from design advice on PR #5124: a positive declaration has
# to survive the next reader, and `true` does not.
#
# `independent` is producer-declared only: `w.save({"q0Anchor": "independent"})`.
# It cannot be inferred, and the manifest generator must not try. Its scan sees
# this class already and drops it (`# neither: no q₀ field — omit`), because
# "the witness serializes no q₀" does not imply "the compute never used q₀" — a
# producer can use q₀ and simply not record it. Inferring independence there
# would mint false claims of layer-freedom at scale. An agent reads the import
# cone and asserts it; the audit then distinguishes a q₀-free producer from one
# that merely forgot, which before this value it could not (bean qou-rw91, and
# earlier qou-pin1 on the purely symbolic `chi-deuteron-h6`).

def q0_comparison(*, muon, proton, reason: str, dps: int = 52) -> dict:
    """Build the ``comparison`` q₀-anchor stamp for a cross-anchor producer.

    A producer that reads BOTH pins DELIBERATELY — where the comparison is the
    subject — declares it by passing this dict to ``save()``::

        wb.save(q0_comparison(
            muon=qm, proton=qp,
            reason="measures the c_3 cross-anchor swing; both pins are read on "
                   "purpose and each is reported under its own key"))

    Pass the values the producer ACTUALLY COMPUTED WITH, not the canonical
    constants. The audit re-checks each leg against its canonical pin, so
    stamping the constant would make the check a tautology; stamping the
    computed value makes it a real test — a producer that thinks it read the
    muon pin but read the proton one is then caught, which is the flip-flop bug
    happening inside a comparison.

    Deliberately emits NO bare ``q0Value``: there is no single pin, and one
    alongside this label is a ``Q0_FLIP``.

    See the vocabulary note at the top of this module for why this is a
    separate value from ``ambiguous`` and ``independent`` rather than a reuse
    of either (bean ``qou-po7i``).
    """
    if not str(reason or "").strip():
        raise ValueError(
            "q0_comparison requires a reason: the label states that two pins "
            "were read on purpose, and without saying what is being compared a "
            "reader cannot tell it from an accidental layer straddle (which "
            "AGENTS.md makes a defect)."
        )

    def _fmt(v) -> str:
        if isinstance(v, str):
            return v
        try:
            import mpmath as _mp
            return _mp.nstr(_mp.mpf(v), dps, strip_zeros=False)
        except Exception:  # noqa: BLE001
            return str(v)

    return {
        "q0Anchor": "comparison",
        "q0Values": {"muon": _fmt(muon), "proton": _fmt(proton)},
        "q0AnchorReason": reason,
    }


def apply_q0_comparison(payload: dict, *, muon, proton, reason: str,
                        dps: int = 52) -> dict:
    """Stamp ``payload`` as a cross-anchor ``comparison``, IN PLACE.

    Use this, not ``payload.update(q0_comparison(...))``, whenever the payload
    has already been through ``stamp_staleness_metadata`` — which is every
    producer that writes its own witness with ``json.dump`` rather than
    ``wb.save()``.

    WHY IT EXISTS. ``q0_comparison`` returns a dict and so can only ADD keys.
    ``stamp_staleness_metadata`` runs first and writes a bare ``q0Value``; the
    subsequent ``update()`` adds ``q0Values`` beside it and leaves the bare one
    behind. The result is a witness labelled ``comparison`` that also names one
    pin, which is exactly the ``Q0_FLIP`` the label exists to avoid — the
    producer looks migrated and the audit says otherwise.

    Measured 2026-09-04 (bean qou-9ugp): three witnesses reached this state in
    one commit, from a call site whose author had read the "Deliberately emits
    NO bare ``q0Value``" line above and taken it as a property of the payload
    rather than of the returned dict. The docstring was right and the call site
    was still wrong, so the fix belongs here rather than in the prose.

    Returns ``payload`` for chaining.
    """
    payload.pop("q0Value", None)
    payload.update(q0_comparison(muon=muon, proton=proton,
                                 reason=reason, dps=dps))
    return payload


_Q0_VALUE_CACHE: dict = {}


def _q0_value_for_anchor(anchor: str) -> Optional[str]:
    """The 50-digit q₀ string for a given anchor (cached). Both anchors are
    DERIVED: muon ← ``q_muon_at()``, proton ← the package constant. Neither is
    read back out of a witness — see the 2026-09-03 note at the end.

    REVERTED 2026-08-15, same day, after a red-team pass. I had changed the
    muon branch to DERIVE from ``q_muon_at()``. That was a regression, and the
    reasoning behind it was false. Both are recorded because the second error
    is subtle and someone will try the same fix again.

    **The change broke the field's purpose.** ``q0Value`` records the value the
    producer actually computed with. A muon-tagged producer computes with the
    witness string, so deriving the label made the stamp disagree with the
    compute — measured 1.1099785955573347 computed vs 1.1099785955541805
    stamped. Before the change they agreed. That is exactly the misread this
    field exists to prevent, introduced while claiming to prevent it.

    **The justification was also wrong.** I claimed re-running
    ``q_pinning_50_digit.py`` would flip every muon stamp to a PROTON value,
    since that script sets ``Q = q_at(mp.dps)``. It does not.
    ``q_pinning_50_digit`` is listed in ``computations/q0_anchor_manifest.json``
    under ``ideal_muon``, so ``q_parameter`` resolves the anchor from the argv
    stem and rebinds ``q_at`` to return the witness string. Verified under the
    producer's real argv: ``q_at(70)`` -> ``1.10997859555733471989…``. The
    producer is a FIXED POINT; re-running it changes nothing.

    **The real defect, which that story obscured, is CIRCULARITY.** The muon
    50-dps constant certifies itself — the producer reads, via ``q_at``, the
    witness it writes. It has never been derived from a closed form, which is
    exactly why ``q_muon_at()`` does not reproduce it. Breaking the loop means
    giving the muon anchor a real derivation and re-running its dependents; it
    must move the LABEL and the COMPUTED VALUE together, or it reintroduces the
    disagreement above.

    **That loop is now broken (owner ruling 2026-08-22, "A --> CODATA 2022").**
    ``q_parameter``'s ideal/muon branch derives ``q`` from ``q_muon_at()``
    instead of reading it back, so the witness records a value it did not
    choose and ``q_muon_at()`` reproduces it by construction. The paragraph
    below described the obstacle to doing that; all three of its claims are
    stale, and they are kept only so the shape of the obstacle is legible:

      - the ``startswith("1.109978595557")`` assert in
        ``computations/substrate/q_parameter.py`` is **removed**, not
        re-pointed — an import-time raise would deadlock regeneration, since
        the producer needs that module to run. The check it performed lives in
        ``tests/test_muon_anchor_codata_2022.py``, which additionally inverts
        the stored ``q`` back to ``m_mu/m_e`` and compares it against the
        ratio the witness itself declares — the self-consistency the loop
        defeated;
      - **"all 257 ``ideal_muon`` producers"** was never right: the manifest
        lists 45;
      - **``qou_mass`` is not published.** It 404s on PyPI, and its
        ``_internal/`` copy of that guard is GENERATED from ``computations/``
        by ``scripts/sync-qou-mass-vendor.py`` — never hand-edit it.

    The LABEL still moves with the value: ``_Q0_PREFIXES`` below carries the
    muon prefix, so it decides what gets stamped ``muon`` and must be updated
    in the same change as the anchor, exactly as this docstring warns.

    **DERIVED 2026-09-03 (bean qou-tekx, stage 3b). Do not re-revert.** The
    muon branch now derives from ``q_muon_at()``. The 2026-08-15 revert above
    was right *at the time* and its objection is now void: it said deriving
    made the STAMP disagree with the COMPUTE (1.1099785955573347 computed vs
    1.1099785955541805 stamped). Since ``fca08de7d2`` the compute DERIVES too —
    ``q_parameter``'s ideal branch takes ``q`` from the same ``q_muon_at()`` —
    so deriving here makes the two AGREE. The paragraph above already says the
    loop "is now broken"; it was broken on the compute side only, and this
    read was the half that survived.

    Why it was safe, all measured before the change:

    * ``q_muon_at(70)`` reproduces the committed ``derived_50_digit.q``
      **byte-identically**, all 70 digits — so no stamped value moves.
    * ``q0_anchor_consistency_audit.py`` returns **all 13 counters identical**
      to ``main`` (Q0_OK 1145, Q0_FLIP 1, …). A pure no-op on outcomes.
    * The read was a genuine self-certification loop: with the witness file
      absent this returned ``None``, so ``q_pinning_50_digit.py`` — which is
      what WRITES that witness — silently dropped its own ``q0Value``. It now
      round-trips from nothing.

    ``_Q0_PREFIXES`` needed no change: it already carried the CODATA-2022 muon
    prefix ``1.10997859564``.
    """
    if anchor in _Q0_VALUE_CACHE:
        return _Q0_VALUE_CACHE[anchor]
    val: Optional[str] = None
    try:
        if anchor == "muon":
            # DERIVED, not read back (bean qou-tekx stage 3b, 2026-09-03).
            # See the docstring: the REVERTED-2026-08-15 objection was that
            # deriving made the STAMP disagree with the COMPUTE. That objection
            # is void since fca08de7d2 — `q_parameter`'s ideal branch now
            # DERIVES the compute from the same `q_muon_at()`, so deriving here
            # makes the two agree rather than diverge. Verified byte-identical
            # to the value this used to read: q_muon_at(70) reproduces the
            # committed `derived_50_digit.q` exactly, all 70 digits.
            import mpmath as _mp  # noqa: PLC0415
            from qou_substrate.constants import q_muon_at  # noqa: PLC0415
            with _mp.workdps(90):
                val = _mp.nstr(q_muon_at(70), 70)
        elif anchor == "proton":
            from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: PLC0415
            val = str(Q_50_DIGIT_STR)
    except Exception:  # noqa: BLE001
        val = None
    _Q0_VALUE_CACHE[anchor] = val
    return val


_Q0_PREFIXES = (("proton", "1.10997858275"), ("muon", "1.10997859564"))
_Q0_FIELDS = ("q_0_50dps", "q0", "q_0", "q0_50dps")


def _q0_anchor_from_payload(payload: Mapping) -> Optional[str]:
    """The anchor a payload's own q₀ VALUES imply, or None if it records none.

    Evidence only — used to refuse carrying a stale `q0Anchor` across a
    re-anchoring, never to invent a pin. Returns None when the payload records
    no recognisable q₀, and also when it records BOTH pins: a payload that
    legitimately spans layers (a cross-anchor comparison) must not have either
    one asserted over it.
    """
    seen = set()

    def _as_text(v) -> Optional[str]:
        """The decimal text of a q₀ field, whatever type it still is.

        Matching only ``isinstance(v, str)`` misses the single commonest
        shape in this corpus. The prevailing producer idiom stamps BEFORE
        serialising::

            WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__)
            json.dump(witness, f, indent=2, default=str)

        so at stamp time ``parameters.q0`` is still an ``mpmath.mpf`` and only
        ``default=str`` turns it into the digits that land in the file. A
        str-only check therefore reads the evidence as absent on exactly the
        witnesses that carry it, and it fails SILENTLY -- the stamp falls back
        to the manifest and looks like an ordinary answer.

        Measured on `meson_mass_from_hecke`: its committed witness records
        `parameters.q0 = "1.10997859555418..."` (muon), the payload-first
        resolver reads that file as muon, and yet a live re-run still stamped
        `proton`, because at the moment of stamping that value was an `mpf`.

        Kept conservative: anything whose text does not start with one of the
        two 13-char 50-digit prefixes contributes no evidence, so a value
        rendered at low precision (`str(mpf)` at dps 15 gives `1.10998`)
        matches neither and falls through to the manifest rather than
        guessing.
        """
        if isinstance(v, str):
            return v
        if isinstance(v, bool) or v is None:
            return None
        if isinstance(v, (int, float)) or hasattr(v, "__float__"):
            try:
                return str(v)
            except Exception:  # noqa: BLE001
                return None
        return None

    def walk(node, depth=0):
        if depth > 4 or len(seen) > 1:
            return
        if isinstance(node, Mapping):
            for k, v in node.items():
                if k in _Q0_FIELDS:
                    text = _as_text(v)
                    if text is not None:
                        for name, pre in _Q0_PREFIXES:
                            if text.strip().startswith(pre):
                                seen.add(name)
                if isinstance(v, (dict, list)):
                    walk(v, depth + 1)
        elif isinstance(node, list):
            for v in node[:64]:
                walk(v, depth + 1)

    walk(payload)
    return seen.pop() if len(seen) == 1 else None


def resolve_q0_anchor(
    script_path: Union[str, Path], *, env: Optional[Mapping[str, str]] = None,
) -> tuple:
    """Return ``(anchor, q0_value)`` for the producer at ``script_path``.

    ``anchor`` ∈ {``"muon"``, ``"proton"``, ``"ambiguous"``}. Precedence mirrors
    ``q_parameter``: an explicit ``QOU_Q0_ANCHOR`` env var wins; otherwise the
    producer's file stem is looked up in ``q0_anchor_manifest.json``
    (``ideal_muon`` ⇒ muon, ``physical_proton`` ⇒ proton, ``ambiguous`` ⇒
    ambiguous, and — matching the runtime default — anything else ⇒ proton).
    ``q0_value`` is the matching 50-digit string, or ``None`` for ambiguous.

    Never returns ``"independent"`` or ``"comparison"``. Those two state
    something about the producer's INTENT — that q₀ is never read, or that two
    pins are read deliberately — which no manifest lookup can establish (see the
    vocabulary note at the top of this module). A producer declares them via
    ``save({"q0Anchor": "independent"})`` / ``save({"q0Anchor": "comparison",
    "q0Values": {...}})``.
    """
    environ = os.environ if env is None else env
    e = (environ.get("QOU_Q0_ANCHOR", "") or "").strip().lower()
    if e in ("ideal", "muon", "canonical"):
        anchor = "muon"
    elif e in ("physical", "proton", "experimental"):
        anchor = "proton"
    else:
        anchor = None
        try:
            man = json.loads(
                (_repo_root() / "computations" / "q0_anchor_manifest.json")
                .read_text(encoding="utf-8")
            )
            stem = Path(script_path).stem
            if stem in man.get("ideal_muon", []):
                anchor = "muon"
            elif stem in man.get("physical_proton", []):
                anchor = "proton"
            elif stem in man.get("ambiguous", []):
                anchor = "ambiguous"
        except Exception:  # noqa: BLE001
            anchor = None
        if anchor is None:
            anchor = "proton"  # runtime default: not-ideal_muon ⇒ proton
    return anchor, (_q0_value_for_anchor(anchor) if anchor in ("muon", "proton") else None)


def q0_anchor_is_declared(
    script_path: Union[str, Path], *, env: Optional[Mapping[str, str]] = None,
) -> bool:
    """Whether this producer's pin is POSITIVELY declared, vs merely defaulted.

    ``resolve_q0_anchor`` returns ``"proton"`` for any stem absent from
    ``q0_anchor_manifest.json`` — that is the runtime *default*, not evidence.
    The manifest lists ~309 of ~780 producers, so absence is the common case
    and says nothing about the real pin.

    Callers that want to *contradict* a recorded pin must gate on this: without
    a positive declaration there is no ground to overrule what a producer
    previously recorded, and doing so would strip legitimate ``muon`` labels
    from every unlisted producer.
    """
    environ = os.environ if env is None else env
    e = (environ.get("QOU_Q0_ANCHOR", "") or "").strip().lower()
    if e in ("ideal", "muon", "canonical", "physical", "proton", "experimental"):
        return True
    try:
        man = json.loads(
            (_repo_root() / "computations" / "q0_anchor_manifest.json")
            .read_text(encoding="utf-8")
        )
    except Exception:  # noqa: BLE001
        return False
    stem = Path(script_path).stem
    return any(stem in man.get(k, [])
               for k in ("ideal_muon", "physical_proton", "ambiguous"))


def resolve_q0_anchor_payload_first(
    payload: Mapping,
    script_path: Union[str, Path],
    *,
    require_declared: bool = False,
    env: Optional[Mapping[str, str]] = None,
) -> tuple:
    """``(anchor, q0_value)`` for a payload, **payload evidence first**.

    `q0Anchor`/`q0Value` answer one question: *at which pin was this payload
    computed?* Until 2026-08-24 both were answered by `resolve_q0_anchor`,
    which consults the manifest and the env var — a statement about what the
    producer was **configured** to do, not about what it **did**. Where the two
    disagree the witness asserts a layer its own numbers do not belong to,
    which is the straddle AGENTS.md §"q₀ anchor convention" forbids regardless
    of size, with a provenance field vouching for it.

    They disagree systematically. 85 producers resolve q₀ by reading
    ``computations/q-pinning-50-digit.witness.json`` -> ``derived_50_digit.q``
    directly. That string **is** the muon anchor's definition — it is what
    ``_q0_value_for_anchor("muon")`` returns — so those producers compute at
    muon whatever the manifest says, and ``QOU_Q0_ANCHOR`` cannot reach them at
    all. 67 of the 85 are absent from ``q0_anchor_manifest.json``, so
    ``resolve_q0_anchor`` hands them its runtime **default** of ``proton`` and
    the witness goes out declaring proton over a muon computation (bean
    ``qou-aj91``).

    So consult the payload first: ``_q0_anchor_from_payload`` matches the q₀ the
    producer actually recorded against the two 50-digit prefixes. This is the
    "test the ANSWER, not the source" move — a recorded value cannot be stale,
    mislabelled, defaulted, or inherited from a manifest entry nobody
    maintained, whereas every configuration-level signal can.

    **Why the obvious second signal is NOT used.** A producer reading the
    pinning witness records it via ``record_upstream``, so
    ``data.upstream_witness_hashes`` looks like a ready-made detector for the
    same 85. It is unsound, and measurably so: ``alpha_k_jones_markov_h12``
    still records that upstream — deliberately, "for provenance and because
    that witness remains the canonical 3-CAL (muon) pin document" — while
    computing from ``q_parameter.Q_50_DIGIT_STR``, i.e. proton. Inferring muon
    from the upstream record would have flipped a **correct** proton stamp to a
    false muon one. Recording an input is not computing from it.

    Precedence, highest first:

    1. A manifest ``ambiguous`` entry. That is a deliberate "do not assert a
       single pin" marker; payload evidence must not overrule it, since a
       cross-anchor producer can easily record one pin under a name
       ``_Q0_FIELDS`` knows and the other under one it does not.
    2. Payload evidence (``muon``/``proton``). Note ``_q0_anchor_from_payload``
       already returns ``None`` when the payload carries BOTH pins, so a
       comparison payload never reaches here with one asserted over it.
    3. ``resolve_q0_anchor`` — the manifest/env answer, unchanged, for the
       ~1600 payloads that record no readable q₀ at all.

    ``require_declared`` mirrors ``build()``'s existing rule: with no evidence
    and no positive declaration, return ``(None, None)`` so nothing is stamped.
    ``Q0_ANCHOR_MISSING`` is a tolerated, visible state; a defaulted pin is a
    silent claim.

    Callers that pass an explicit anchor still win over all of this — they are
    making the same declaration one call frame out.
    """
    resolved, resolved_value = resolve_q0_anchor(script_path, env=env)
    if resolved == "ambiguous":
        return resolved, resolved_value
    evidence = _q0_anchor_from_payload(payload)
    if evidence in ("muon", "proton"):
        return evidence, _q0_value_for_anchor(evidence)
    if require_declared and not q0_anchor_is_declared(script_path, env=env):
        return None, None
    return resolved, resolved_value


Q0_ANCHOR_VOCABULARY = ("muon", "proton", "ambiguous", "independent",
                        "comparison")
"""The five tokens `q0_anchor_consistency_audit.py` can map to a pin.

Anything else means the audit COULD NOT CHECK that witness — not that the
witness is wrong, which is the point: an unmappable label is unfalsifiable.
"""

Q0_MANIFEST_ANCHOR_ALIASES: dict[str, str] = {
    "ideal_muon": "muon",
    "physical_proton": "proton",
}
"""Manifest-vocabulary aliases accepted and normalised at the witness boundary
(bean `qou-9du2`).

`q0_anchor_manifest.json` partitions producers into ``"ideal_muon"`` and
``"physical_proton"``, whereas witness ``q0Anchor`` uses ``"muon"`` and
``"proton"`` (`Q0_ANCHOR_VOCABULARY`). A producer copying its own manifest
category into ``q0_anchor=`` / ``payload["q0Anchor"]`` / ``save(extra)`` is
speaking the manifest's vocabulary at the witness boundary; normalising those
two exact tokens to ``"muon"`` / ``"proton"`` (and populating ``q0Value`` when
absent) avoids emitting an unmappable ``Q0_ANCHOR_UNRECOGNISED`` witness while
still warning on arbitrary free-text strings.
"""


def _normalise_q0_anchor_token(anchor: Any) -> Any:
    """Normalise manifest-vocabulary tokens (`ideal_muon`, `physical_proton`)
    to their witness-vocabulary equivalents (`muon`, `proton`)."""
    if isinstance(anchor, str) and anchor in Q0_MANIFEST_ANCHOR_ALIASES:
        return Q0_MANIFEST_ANCHOR_ALIASES[anchor]
    return anchor


def _warn_unmappable_anchor(anchor: object, script_path: str) -> None:
    """Warn — never raise — when an anchor is outside the vocabulary.

    WARN, not raise, and the choice is not timidity. Stamping happens at the
    END of a producer, after the compute; several producers here run for tens
    of minutes and one runs past fifty. Raising would discard that entire run
    to correct a label, which is a worse trade than writing the witness and
    saying so loudly. The repo has decided this exact question once before in
    the other direction's favour: `scripts/precommit-precision-warn.sh` was
    offered as a blocking hook and the owner declined it, 2026-08-25.

    So this closes the ARRIVAL RATE the way that hook does — the author sees it
    in their own log, while the producer is fresh in mind — and leaves the
    backlog to `q0_anchor_consistency_audit.py`, which is already CI-failing on
    it and is the right place for a gate.

    Why it is needed at all: until 2026-09-03 there was no `q0_anchor_reason`
    slot, so producers wanting to say WHY wrote prose into the token —
    `'proton (experimental pin)'`, `'none (exact symbolic identities in q)'`.
    17 witnesses were fixed at the witness and 13 more arrived within four
    days from the SAME producers, because nothing upstream had changed and
    nothing said a word when they wrote it (bean qou-eggf). The slot now
    exists; this is what points at it.

    Silent on `None` and `False`: neither reaches here (both return earlier),
    and both are documented, correct calls.
    """
    if anchor in Q0_ANCHOR_VOCABULARY:
        return
    print(
        f"⚠ q0Anchor={anchor!r} is not one of {Q0_ANCHOR_VOCABULARY} — "
        f"q0_anchor_consistency_audit cannot map it to a pin, so this witness "
        f"will be reported Q0_ANCHOR_UNRECOGNISED and never checked. Pass the "
        f"bare token in q0_anchor and the prose in q0_anchor_reason. "
        f"[{script_path}]",
        file=sys.stderr,
    )

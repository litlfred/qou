"""JSON encoding, atomic writes, producer-takeover guard and the
witness staleness check.

Private: import these names from :mod:`qou_substrate.witness`, which
re-exports them. Split out of ``witness.py`` with no code change (#11252).
"""

from __future__ import annotations

import json
import os
import tempfile
from pathlib import Path, PurePath
from typing import Any, Optional, Union
from ._witness_provenance import (
    _git_head_sha,
    file_content_hash,
)
def _mpf_strict_json_default(obj: Any) -> str:
    """Strict default encoder for `atomic_write_json`: formats `mpmath.mpf` /
    `mpmath.mpc` at full `OUTPUT_DPS` via `qou_substrate.precision.fmt` and
    raises `TypeError` on any other non-JSON-native object.
    """
    try:
        import mpmath as _mp
    except ImportError:
        _mp = None
    if _mp is not None:
        if isinstance(obj, _mp.mpf):
            from .precision import fmt as _fmt
            return _fmt(obj)
        if isinstance(obj, _mp.mpc):
            from .precision import fmt as _fmt
            if obj.imag == 0:
                return _fmt(obj.real)
            return f"({_fmt(obj.real)} + {_fmt(obj.imag)}j)"
    raise TypeError(
        f"Object of type {type(obj).__name__} is not JSON serializable"
    )


def _witness_builder_json_default(obj: Any) -> str:
    """`WitnessBuilder.save()` default encoder: formats `mpf`/`mpc` at full
    `OUTPUT_DPS` via `fmt`, preserving the `json.dump(..., default=str)`
    contract for `Path` and other custom objects.
    """
    try:
        return _mpf_strict_json_default(obj)
    except TypeError:
        return str(obj)


def _setdefault_provenance(out: dict, caller_file: Optional[str]) -> None:
    """Fill the I14 provenance triple on a hand-rolled payload, never overwriting.

    The I14 audit (``computations/audits/witness_provenance_audit.py``) requires
    ``engine``, ``scriptFile`` and ``commitSha`` on every witness. A producer
    that builds its dict by hand and writes it with ``json.dump`` gets none of
    them, and ``q0_stamped`` is the one helper such producers already call at
    the write site (224 of them in ``computations/``), so it is where the gap
    closes for the whole class rather than producer by producer (bean
    ``qou-7aum``).

    ``computedAt`` is filled too. Every field is ``setdefault``: a value the producer set itself wins, so a
    specific ``engine`` such as ``"sympy 1.14.0"`` is never downgraded. Nothing
    numeric is touched. When the caller is not a file on disk (``<stdin>``,
    ``<string>``) only ``engine`` is filled, because there is no script to name.
    """
    out.setdefault("engine", "python")
    # computedAt as well: the accuracy scorecard
    # (`scripts/generate-accuracy-scorecard.py --check`) refuses a witness with
    # no usable computedAt, and hand-rolled producers never wrote one.
    from datetime import datetime, timezone
    out.setdefault("computedAt", datetime.now(timezone.utc).isoformat())
    if not caller_file or caller_file.startswith("<") or not os.path.isfile(caller_file):
        return
    out.setdefault("scriptFile", os.path.basename(caller_file))
    out.setdefault("scriptHash", file_content_hash(caller_file))
    sha = _git_head_sha()
    if sha and sha != "unknown":
        out.setdefault("commitSha", sha)


def _caller_under_computations(caller_file: Optional[str]) -> bool:
    """True when ``caller_file`` is a producer script under ``computations/``.

    ``atomic_write_json`` fills provenance only for such callers: a unit test,
    a tool, or this package's own ``WitnessBuilder.save`` (which stamps its own
    provenance) must not be named as a witness's producer.
    """
    if not caller_file or caller_file.startswith("<"):
        return False
    try:
        p = Path(caller_file).resolve()
        here = Path(__file__).resolve().parent
    except OSError:
        return False
    if here in p.parents:
        return False
    return "computations" in p.parts


def atomic_write_json(
    out_path: Union[str, Path],
    payload: Any,
    *,
    indent: int = 2,
    ensure_ascii: bool = False,
    default: Any = None,
) -> Path:
    """Atomically serialize `payload` to `out_path` without truncating on error.

    Fixes bean `qou-lz8f`: `with open(out_path, "w") as fp: json.dump(out, fp)`
    truncates `out_path` to 0 bytes BEFORE `json.dump` inspects `out`, so a
    mid-stream `TypeError` (e.g. an unwrapped `mpmath.mpf`) destroys the
    existing witness on disk.

    1. Serializes in memory first (`json.dumps`), using `_mpf_strict_json_default`
       (full `OUTPUT_DPS` via `precision.fmt`) when `default is None`. If
       serialization raises, disk is untouched.
    2. Writes the complete payload + trailing newline to a sibling temporary
       file in `out_path.parent`, `fsync`s it, and `os.replace`s `out_path`.
    """
    target = Path(out_path)
    # I14 provenance (bean qou-7aum): a producer that hand-rolls its witness
    # dict gets the provenance triple here, on a copy, with `setdefault` so
    # its own values win. Only for `*.witness.json` dicts written by a script
    # under computations/; caches, tests and WitnessBuilder.save are untouched.
    if isinstance(payload, dict) and target.name.endswith(".witness.json"):
        import sys as _sys
        _frame = _sys._getframe(1)
        _caller = _frame.f_code.co_filename
        # `__main__` only: a helper module calling on another script's behalf
        # must not be recorded as the producer.
        if _frame.f_globals.get("__name__") == "__main__" and _caller_under_computations(_caller):
            payload = dict(payload)
            _setdefault_provenance(payload, _caller)
    handler = _mpf_strict_json_default if default is None else default
    serialized = (
        json.dumps(
            payload,
            indent=indent,
            ensure_ascii=ensure_ascii,
            default=handler,
        )
        + "\n"
    )
    target.parent.mkdir(parents=True, exist_ok=True)
    tmp_path: Optional[Path] = None
    try:
        with tempfile.NamedTemporaryFile(
            mode="w",
            encoding="utf-8",
            dir=str(target.parent),
            prefix=f".{target.name}.",
            suffix=".tmp",
            delete=False,
        ) as tf:
            tmp_path = Path(tf.name)
            tf.write(serialized)
            tf.flush()
            os.fsync(tf.fileno())
        os.replace(tmp_path, target)
        tmp_path = None
    finally:
        if tmp_path is not None and tmp_path.exists():
            try:
                tmp_path.unlink()
            except OSError:
                pass
    return target


# Ephemeral meta fields that change on every validator run regardless of
# whether the substantive content drifted. Masked in the equality check
# so the on-disk witness is preserved when only these would change.
# Ephemeral meta fields — stripped before the "substantively equal"
# comparison in `_witnesses_substantively_equal`, so on-disk witnesses
# are PRESERVED when only these fields would change. Rationale:
#
#   - commitSha, scriptCommitSha — change on every commit; would
#     trigger CI drift loops if comparison were exact
#   - computedAt, durationMs — wall-clock metadata; not numeric content
#   - durationSeconds, duration_sec — the seconds-valued spellings of
#     durationMs. `durationMs` (integer ms) is the WitnessBuilder
#     convention and is overwhelmingly the majority (2423 witness JSONs
#     vs 3 + 2 for these two), but the seconds spellings exist and
#     carry identical wall-clock semantics, so they are masked too
#     rather than left to be compared as substantive content.
#
#     Spelling note — there is NO `durationSec` in this corpus. That
#     name appears only in prose (a producer comment, and bean
#     qou-pg2r, which took the shorthand from it); as a JSON key it
#     occurs zero times. Masking the string "durationSec" would be a
#     silent no-op. The real keys are the two above; measure with
#     `grep -rl '"<key>"' --include=*.json .` before adding another.
#   - environment — Python + numeric-library versions; tracked for
#     attribution (see `capture_environment` docstring above) but a
#     runtime swap alone (e.g. 3.11.15 ↔ 3.12.3) shouldn't trigger
#     rewrites of otherwise-identical witnesses
#   - elapsed_seconds, elapsed_sec — per-item timing metrics buried
#     in `data` payloads; same rationale as durationMs
#
# The fields are RECURSIVELY stripped — `elapsed_seconds` nested
# inside `data.computations[...].elapsed_seconds` is caught too.
#
# Collision-risk note: the recursive mask strips ANY dict key with
# these names regardless of where it appears in the witness JSON. If
# a producer ever emits a substantive payload field named
# `elapsed_seconds` or `elapsed_sec` whose value carries numeric
# content (not timing metadata), it will be incidentally masked and
# could cause false substantive-equality matches. Mitigation:
# producers should prefix non-timing fields with a domain qualifier
# (e.g. `decay_seconds`, `physical_elapsed_s`) rather than reusing
# `elapsed_seconds`. The masked names are reserved for runtime-
# metadata semantics across the witness corpus.
#
# Sync note: mirrored in `qou-mass/src/qou_mass/_internal/witness_base.py`
# (PyPI bundle copy). The cross-package sync is asserted by the
# `test_ephemeral_mask_sync` test in `tools/qou-substrate/tests/`.
#: Set to a non-empty value to allow a producer takeover that would otherwise
#: be refused. This is the deliberate-ownership-transfer escape hatch — use it
#: when a witness is genuinely moving to a new producer AND the field loss is
#: intended, and say so in the commit.
_TAKEOVER_OVERRIDE_ENV = "QOU_WITNESS_ALLOW_PRODUCER_TAKEOVER"


def _top_level_data_keys(w: object) -> set:
    """Top-level keys plus `data.*` keys — the shape a consumer reads.

    Nested payload keys are deliberately NOT walked: per-partition tables and
    result lists legitimately change shape run to run, and comparing them would
    make the guard fire on ordinary recomputation.
    """
    if not isinstance(w, dict):
        return set()
    keys = {k for k in w if k not in _EPHEMERAL_META_FIELDS}
    data = w.get("data")
    if isinstance(data, dict):
        keys |= {f"data.{k}" for k in data}
    return keys


def _check_producer_takeover(existing: object, witness: dict,
                             out_path: "Path") -> None:
    """Refuse to let a DIFFERENT producer silently overwrite a poorer witness.

    The failure this exists for (bean `qou-okl8`): two producers emitted the
    same witness name with different schemas —
    `per_irrep_pole_atom.py` writes `f"per-irrep-pole-{atom}-h{n}"`, which for
    the deuteron is exactly the literal `per_irrep_pole_deuteron_h6.py` writes.
    Whichever ran last won. Running the atom-specific one over the committed
    atom-produced witness deleted `cemetery_class_signed_power_projection`,
    `net_signed_power`, `is_pure_power_in_cemetery` and the per-`gen_idx`
    breakdown — 230 deletions against 39 insertions — with no warning of any
    kind. It was caught by eye in a diff; nothing in the pipeline objected.

    **Why this keys on OWNERSHIP CHANGE and not on field loss.** The obvious
    guard is "refuse to shrink a witness", and it is the wrong one: ordinary
    schema evolution drops fields all the time, so a shrink-guard would fire
    constantly on legitimate work and be silenced. Ownership change is the
    actual signal — `scriptFile` is already recorded on every witness, so the
    comparison is free and near-zero-false-positive. Both conditions must hold:

      * a *different* `scriptFile` is writing this name, AND
      * the incoming payload *lacks* keys the on-disk one has.

    A different producer writing an equal-or-richer witness is a legitimate
    consolidation and passes with a note. The same producer dropping a field is
    schema evolution and is not this function's business.

    Scope, measured rather than assumed: a scan of every `WitnessBuilder(...)`
    name in `computations/` found **zero** literal-vs-literal collisions and
    exactly **two** template-vs-literal ones, both this same
    generalised-supersedes-specific shape (`per-irrep-pole-deuteron-h6` and
    `per-irrep-pole-proton-h3`). So this guard is a backstop for a small,
    bounded family — not a widespread class — and it is written to stay quiet.

    Raises RuntimeError unless `QOU_WITNESS_ALLOW_PRODUCER_TAKEOVER` is set.
    """
    if not isinstance(existing, dict):
        return
    old_script = existing.get("scriptFile")
    new_script = witness.get("scriptFile")
    if not isinstance(old_script, str) or not isinstance(new_script, str):
        return

    # Compare BASENAMES. `save()` writes `self._script_path.name`, but 32
    # committed witnesses carry a path-qualified `scriptFile`
    # (`computations/foo.py`, `markov/bar.py`) from older producers — and 29 of
    # those resolve to a file that still exists. Comparing the raw strings
    # would read every one of them as a producer change on its next run, which
    # is how a guard like this earns a reputation for crying wolf and gets
    # switched off. Measured before the first commit, not after a bug report.
    if PurePath(old_script).name == PurePath(new_script).name:
        return

    lost = sorted(_top_level_data_keys(existing) - _top_level_data_keys(witness))
    if not lost:
        print(f"  note: {out_path.name} changed producer "
              f"{old_script} -> {new_script}; no fields lost.")
        return

    if os.environ.get(_TAKEOVER_OVERRIDE_ENV):
        print(f"  ⚠ {out_path.name}: producer takeover "
              f"{old_script} -> {new_script} DROPS {len(lost)} field(s): "
              f"{', '.join(lost)} — allowed by "
              f"{_TAKEOVER_OVERRIDE_ENV}.")
        return

    raise RuntimeError(
        f"REFUSING to overwrite {out_path.name}: it was written by "
        f"{old_script!r}, this run is {new_script!r}, and the new payload "
        f"drops {len(lost)} field(s) the committed one carries: "
        f"{', '.join(lost)}.\n"
        f"Two producers are writing the same witness name with different "
        f"schemas (bean qou-okl8). Either run the owning producer "
        f"({old_script}), or give this one a distinct witness name. If this "
        f"IS a deliberate ownership transfer and the field loss is intended, "
        f"re-run with {_TAKEOVER_OVERRIDE_ENV}=1 and say so in the commit."
    )


_EPHEMERAL_META_FIELDS = frozenset({
    "commitSha", "scriptCommitSha", "computedAt", "durationMs",
    "durationSeconds", "duration_sec",
    # `elapsed_s` declared 2026-09-05 (owner ruling, bean `qou-m549`). It is
    # the same quantity as `elapsed_sec` under a shorter spelling — every live
    # site is a wall-clock duration, seven of them written as
    # `round(time.monotonic() - t0, 3)` in a `provenance` block — and its
    # absence here made the raw-float64 ratchet read each one as a payload
    # float. Seven such reds surfaced in two days (two within ten hours)
    # before it was declared.
    #
    # This is the ONE-HALF case the comment in
    # `computations/witness_raw_float64_audit.py::_ephemeral_timing_fields`
    # warns about, in its easy direction: that carve-out is a SUBSTRING TEST
    # over this set (`"dur" in n or "elapsed" in n`), so `elapsed_s` becomes
    # visible to the ratchet the moment it is named here, with no second edit.
    # `wall_sec` — also in the corpus, also a duration — would need BOTH
    # halves and is deliberately NOT added blind; see `qou-ywee`.
    "environment", "elapsed_seconds", "elapsed_sec", "elapsed_s",
})


def _strip_ephemeral_fields(d: object) -> object:
    """Recursively strip the ephemeral-meta fields from a witness dict.
    Returns a new structure suitable for substantive-equality comparison."""
    if isinstance(d, dict):
        return {k: _strip_ephemeral_fields(v) for k, v in d.items()
                if k not in _EPHEMERAL_META_FIELDS}
    if isinstance(d, list):
        return [_strip_ephemeral_fields(item) for item in d]
    return d


def _witnesses_substantively_equal(a: dict, b: dict) -> bool:
    """True iff `a` and `b` are equal after masking ephemeral meta fields.

    Substantive content includes: assertions, allPassed, computation,
    description, data payload (minus per-item timing), parameters,
    scriptFile, scriptHash, engineVersion. Ephemeral (masked):
    commitSha, scriptCommitSha, computedAt, durationMs, durationSeconds,
    duration_sec, environment, elapsed_seconds, elapsed_sec.

    Python-version swaps + per-item timing differences alone don't
    trigger witness rewrites of otherwise-identical numeric content.
    The fields stay IN the saved witness (for attribution / staleness
    audit trails) but are stripped BEFORE the substantive-equality
    comparison.

    See the `_EPHEMERAL_META_FIELDS` definition above for the
    per-field rationale and the recursive-mask collision-risk note.
    """
    return _strip_ephemeral_fields(a) == _strip_ephemeral_fields(b)


# ── Staleness checker ────────────────────────────────────────────

def check_witness_staleness(witness_path: str) -> dict:
    """
    Check if a witness JSON is stale relative to its script.

    Returns dict with:
      stale: bool
      reason: str (if stale)
      scriptHash: current vs recorded
      commitSha: current vs recorded
    """
    with open(witness_path, "r") as f:
        witness = json.load(f)

    result: dict[str, Any] = {
        "witnessFile": os.path.basename(witness_path),
        "stale": False,
    }

    # Check script hash
    script_file = witness.get("scriptFile")
    if script_file:
        script_path = os.path.join(os.path.dirname(witness_path), script_file)
        if os.path.exists(script_path):
            current_hash = file_content_hash(script_path)
            recorded_hash = witness.get("scriptHash")
            result["currentScriptHash"] = current_hash
            result["recordedScriptHash"] = recorded_hash
            if recorded_hash and current_hash != recorded_hash:
                result["stale"] = True
                result["reason"] = "script content changed since witness"
                return result

    # Check commit SHA (informational, not staleness)
    #
    # The commit SHA records WHEN the witness was generated, but doesn't
    # determine staleness. A new commit that doesn't touch the script
    # doesn't invalidate the witness. The scriptHash check above is the
    # authoritative staleness signal — if the script content is unchanged,
    # the witness is still valid regardless of intervening commits.
    commit_sha = witness.get("commitSha")
    if commit_sha and commit_sha != "unknown":
        current_head = _git_head_sha()
        result["currentCommitSha"] = current_head
        result["recordedCommitSha"] = commit_sha

    return result

# polynomial_q_not_applicable: library / no own witness output; sympy used internally by callers.
"""
Unified witness infrastructure for QOU computation scripts.

Every Python computation that produces a witness statement should use
this module to ensure consistent structure, commit SHA tracking, and
content-block integration.

Usage:
    from qou_substrate.witness import WitnessBuilder
    # equivalently: from qou_substrate import WitnessBuilder

    w = WitnessBuilder("my-computation", engine="sympy")
    w.set_description("Computes foo from bar")
    w.add_assertion("Vol(4_1)", computed=2.0298, expected=2.0298, tolerance=1e-10, source="SnapPy")
    w.add_parameter("q", q0)
    w.add_data("extra_result", {"key": "value"})
    w.set_content_block("prop:my-proposition")
    w.save()  # writes my-computation.witness.json

The output conforms to the ComputationWitness interface in
folio-assistant/cat-harness/schemas/types.ts.

@module qou_substrate.witness
"""

import json
import os
import re as _re
import warnings as _warnings
import sys
import time
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Mapping, Optional, Union

# ── Helpers split into private sibling modules (#11252 PR 4b). ──
from ._witness_provenance import (  # re-exported, incl. private names that callers read
    CVXPY_ABSENT as CVXPY_ABSENT,
    _PYHECKE_NATIVE_BUILD_HASH as _PYHECKE_NATIVE_BUILD_HASH,
    _git_file_sha as _git_file_sha,
    _git_head_sha as _git_head_sha,
    _pyhecke_native_build_hash as _pyhecke_native_build_hash,
    _repo_root as _repo_root,
    capture_environment as capture_environment,
    file_content_hash as file_content_hash,
    load_and_hash_upstream as load_and_hash_upstream,
    record_upstream as record_upstream,
)
from ._witness_q0 import (  # re-exported, incl. private names that callers read
    Q0_ANCHOR_VOCABULARY as Q0_ANCHOR_VOCABULARY,
    Q0_MANIFEST_ANCHOR_ALIASES as Q0_MANIFEST_ANCHOR_ALIASES,
    _Q0_FIELDS as _Q0_FIELDS,
    _Q0_PREFIXES as _Q0_PREFIXES,
    _Q0_VALUE_CACHE as _Q0_VALUE_CACHE,
    _normalise_q0_anchor_token as _normalise_q0_anchor_token,
    _q0_anchor_from_payload as _q0_anchor_from_payload,
    _q0_value_for_anchor as _q0_value_for_anchor,
    _warn_unmappable_anchor as _warn_unmappable_anchor,
    apply_q0_comparison as apply_q0_comparison,
    q0_anchor_is_declared as q0_anchor_is_declared,
    q0_comparison as q0_comparison,
    resolve_q0_anchor as resolve_q0_anchor,
    resolve_q0_anchor_payload_first as resolve_q0_anchor_payload_first,
)
from ._witness_io import (  # re-exported, incl. private names that callers read
    _EPHEMERAL_META_FIELDS as _EPHEMERAL_META_FIELDS,
    _TAKEOVER_OVERRIDE_ENV as _TAKEOVER_OVERRIDE_ENV,
    _check_producer_takeover as _check_producer_takeover,
    _mpf_strict_json_default as _mpf_strict_json_default,
    _setdefault_provenance as _setdefault_provenance,
    _strip_ephemeral_fields as _strip_ephemeral_fields,
    _top_level_data_keys as _top_level_data_keys,
    _witness_builder_json_default as _witness_builder_json_default,
    _witnesses_substantively_equal as _witnesses_substantively_equal,
    atomic_write_json as atomic_write_json,
    check_witness_staleness as check_witness_staleness,
)
from ._witness_checks import (  # re-exported, incl. private names that callers read
    Assertion as Assertion,
    F64_DEPRECATED_TIER as F64_DEPRECATED_TIER,
    F64_INTEGRATOR_TIER as F64_INTEGRATOR_TIER,
    LP_DUAL_F64_FIELDS as LP_DUAL_F64_FIELDS,
    _F64_SIG_DIGITS as _F64_SIG_DIGITS,
    _NON_ORDINAL_ENV_KEYS as _NON_ORDINAL_ENV_KEYS,
    _TOLERANCE_LITERAL_MAX_SIG as _TOLERANCE_LITERAL_MAX_SIG,
    _assertion_from_mapping as _assertion_from_mapping,
    _check_environment_regression as _check_environment_regression,
    _check_nonfinite as _check_nonfinite,
    _check_raw_float64 as _check_raw_float64,
    _declares_deprecated_f64 as _declares_deprecated_f64,
    _declares_f64_integrator as _declares_f64_integrator,
    _environment_delta as _environment_delta,
    _environment_is_repair as _environment_is_repair,
    _is_full_precision_shadow as _is_full_precision_shadow,
    _nonfinite_paths as _nonfinite_paths,
    _raw_float_paths as _raw_float_paths,
    _sig_digits as _sig_digits,
    _tolerance_literal as _tolerance_literal,
    _version_tuple as _version_tuple,
    declared_tolerance as declared_tolerance,
)



class WitnessBuilder:
    """
    Build a structured witness JSON conforming to ComputationWitness.

    Automatically captures:
      - Git commit SHA (HEAD and script file)
      - Script content hash (for staleness detection)
      - Timestamp
      - Engine and version
      - Execution duration

    Parameters
    ----------
    name : str
        Computation name (becomes the filename: `<name>.witness.json`).
    engine : str
        One of: "sympy", "mpmath", "snappea", "sage", "numpy", "python".
    engine_version : str, optional
        Explicit version string. Auto-detected if omitted.
    output_dir : str or Path, optional
        Directory for the witness file. Defaults to the directory of
        the calling script.
    """

    def __init__(
        self,
        name: str,
        engine: str = "python",
        engine_version: Optional[str] = None,
        output_dir: Optional[Union[str, Path]] = None,
        start_time: Optional[float] = None,
        _script_path: Optional[Union[str, Path]] = None,
    ):
        self.name = name
        self.engine = engine
        # Declared serialisation precision (``set_output_dps``); None means
        # the package OUTPUT_DPS. Bean qou-8zve.
        self._output_dps: Optional[int] = None
        self.engine_version = engine_version or self._detect_version(engine)
        # `start_time` lets callers pre-stamp the duration baseline at
        # the *start* of an expensive computation, then construct the
        # builder later (e.g. via `wrap_legacy`) without losing the
        # measurement. Falls back to "now" for builders constructed
        # before the work begins (the original pattern).
        self._start_time = (
            start_time if start_time is not None else time.monotonic()
        )
        # Which clock `_start_time` is on. `build()` differences against
        # `time.monotonic()`, whose zero is arbitrary (typically boot), while
        # 14 producers pass a `time.time()` baseline — epoch seconds, ~1.79e9.
        # Differencing those two clocks yielded `durationMs ≈ -1.79e12` in 12
        # committed witnesses (found by Copilot review on PR #4928).
        #
        # Fixed here rather than in the 14 callers: the parameter is documented
        # only as "the duration baseline", names no clock, and both clocks are
        # plain floats — so nothing distinguishes a right call from a wrong one
        # at the call site. Fourteen identical mistakes against 215 correct ones
        # is a footgun, not fourteen slips.
        #
        # The discriminator is safe by a wide margin: `time.monotonic()` counts
        # from an arbitrary but *recent* zero (uptime — 1e8 s is over 3 years of
        # continuous uptime), while `time.time()` has been above 1e9 since 2001.
        self._start_is_epoch = (
            start_time is not None and start_time > 1e8
        )

        # Resolve caller frame ONLY when script path not explicitly
        # provided (factory classmethods like ``wrap_legacy`` pass it
        # in directly so they don't capture witness_base.py itself).
        if _script_path is not None:
            caller_file = Path(_script_path).resolve()
        else:
            import inspect
            caller_frame = inspect.stack()[1]
            caller_file = Path(caller_frame.filename).resolve()
        self._script_path = caller_file

        # Determine output directory
        if output_dir:
            self._output_dir = Path(output_dir)
        else:
            self._output_dir = caller_file.parent

        self.description: Optional[str] = None
        self.content_block: Optional[str] = None
        self.audit_only: Optional[str] = None
        self.fit_target: Optional[str] = None
        self.assertions: list[Assertion] = []
        self.parameters: dict[str, Any] = {}
        self.data: dict[str, Any] = {}
        self.caveats: list[str] = []
        # Anti-staleness hashes for every upstream witness this
        # builder's caller has consumed.  Populated via
        # ``add_upstream(path)``; emitted by ``build()`` under
        # ``data.upstream_witness_hashes`` for the drift validator
        # (``witness_dependency_drift.py``) to walk.
        self._upstream_hashes: list[dict] = []
        # Extra top-level keys (used by wrap_legacy to preserve the
        # original flat layout of hand-written witnesses during P30
        # migration). Merged in by ``build()`` after the structured
        # fields, so structured values win on key collision.
        self._extra_top_level: dict[str, Any] = {}

    @staticmethod
    def _detect_version(engine: str) -> str:
        """Auto-detect engine version."""
        try:
            if engine == "sympy":
                import sympy
                return f"sympy {sympy.__version__}"
            elif engine == "mpmath":
                import mpmath
                return f"mpmath {mpmath.__version__}"
            elif engine in ("snappea", "snappy"):
                import snappy
                return f"snappy {snappy.version()}"
            elif engine == "sage":
                return "sage (version not detected)"
            elif engine == "numpy":
                import numpy
                return f"numpy {numpy.__version__}"
            else:
                return f"python {sys.version.split()[0]}"
        except ImportError:
            return f"{engine} (not installed)"

    def set_description(self, desc: str) -> "WitnessBuilder":
        """Set the human-readable description."""
        self.description = desc
        return self

    def set_content_block(self, label: str) -> "WitnessBuilder":
        """Link this witness to a content block label (e.g. 'prop:foo')."""
        self.content_block = label
        return self

    def set_audit_only(self, report_path: str) -> "WitnessBuilder":
        """Mark this witness as audit-only — produced by an audit/probe whose
        report lives in ``docs/audits/*.md`` and which is **not expected** to
        wire to a content block via ``computation.witness``.

        Setting this field excludes the witness from the orphan tally
        computed by ``scripts/audit-wiring.ts``.

        Parameters
        ----------
        report_path : str
            Path to the audit report (typically
            ``docs/audits/YYYY-MM-DD-<slug>.md``), relative to repo root.

        Examples
        --------
        ::

            w = WitnessBuilder("path-b-evacuation", engine="numpy")
            w.set_audit_only("docs/audits/2026-05-06-path-b-evacuation.md")
            ... # compute
            w.save()
        """
        self.audit_only = report_path
        return self

    def set_fit_target(self, inverted: str) -> "WitnessBuilder":
        """Mark this witness as built from a FITTED target: its values were
        obtained by inverting a measured value (e.g. solving for a coefficient
        from CODATA masses), so they are targets, not predictions.

        Distinct from :meth:`set_audit_only`, which only removes the witness
        from the wiring orphan tally. ``scripts/check-fit-target-consumers.py``
        refuses any production script that reads a ``fitTarget`` witness, or a
        witness whose producer reads one (bean qou-cuur item c).

        Parameters
        ----------
        inverted : str
            What was inverted, in a sentence, e.g.
            ``"Delta_lambda solved from CODATA nucleus masses"``.
        """
        self.fit_target = inverted
        return self

    def add_assertion(
        self,
        name: str,
        computed: Union[float, str],
        expected: Union[float, str],
        tolerance: Union[float, str, None] = None,
        unit: Optional[str] = None,
        source: Optional[str] = None,
    ) -> "WitnessBuilder":
        """Add a named assertion. Pass `computed`/`expected`/`tolerance` as
        STRINGS to keep a value out of float64 — that is the drained convention
        (qou-t0rf); `passed` coerces with `float()` either way."""
        self.assertions.append(
            Assertion(name, computed, expected, tolerance, unit, source)
        )
        return self

    def add_parameter(self, key: str, value: Any) -> "WitnessBuilder":
        """Record an input parameter."""
        self.parameters[key] = value
        return self

    def add_data(self, key: str, value: Any) -> "WitnessBuilder":
        """Attach arbitrary computation data."""
        self.data[key] = value
        return self

    def set_output_dps(self, dps: int) -> "WitnessBuilder":
        """Declare the digits values are serialised at, when not ``OUTPUT_DPS``.

        ``precisionMetadata.output_dps`` records this; ``compute_dps`` is read
        from the live ``mp.mp.dps`` at build time. Bean qou-8zve: the block
        used to copy the package defaults (70/60) even when a producer ran
        ``set_compute_dps(95)`` and serialised at 85.
        """
        self._output_dps = int(dps)
        return self

    def add_caveat(self, text: str) -> "WitnessBuilder":
        """Add a caveat or limitation note."""
        self.caveats.append(text)
        return self

    def add_upstream(self, path: Union[str, Path]) -> dict:
        """Load an upstream witness file, record its hash, return body.

        Replaces ``json.loads(path.read_text())`` at the call site
        while accumulating the sha256 + commit-SHA + computedAt of
        every upstream consumed.  The accumulated list is emitted by
        ``build()`` under ``data.upstream_witness_hashes`` for the
        drift validator ``witness_dependency_drift.py`` to walk.

        See ``docs/audits/2026-05-16-stale-witness-infra-gap.md`` for
        the rationale.
        """
        body, hash_record = load_and_hash_upstream(path)
        self._upstream_hashes.append(hash_record)
        return body

    def add_upstream_records(self, records: list) -> "WitnessBuilder":
        """Attach upstream hash records captured before this builder existed.

        The companion to the module-level ``record_upstream`` below. See its
        docstring for why the pair exists.

        Idempotent by ``(path, sha256)``: re-attaching the same list, or a list
        that overlaps with upstreams already declared through ``add_upstream``,
        cannot duplicate an edge. Producers that both record early and declare
        late therefore stay correct.
        """
        seen = {(r.get("path"), r.get("sha256")) for r in self._upstream_hashes}
        for r in records or []:
            key = (r.get("path"), r.get("sha256"))
            if key not in seen:
                seen.add(key)
                self._upstream_hashes.append(r)
        return self

    # ── Reserved structured keys used by ``wrap_legacy`` ─────────
    # Keys that are routed to dedicated WitnessBuilder slots rather
    # than being preserved as raw top-level fields. Anything else in
    # the legacy payload is kept verbatim under ``_extra_top_level``.
    _RESERVED_LEGACY_KEYS = frozenset({
        "computation",
        "description",
        "contentBlock",
        "auditOnly",
        "fitTarget",
        "engine",
        "engineVersion",
        "computedAt",
        "commitSha",
        "scriptFile",
        "scriptHash",
        "scriptCommitSha",
        "durationMs",
        "allPassed",
        "assertions",
    })

    @classmethod
    def wrap_legacy(
        cls,
        name: str,
        payload: Mapping[str, Any],
        *,
        script_path: Union[str, Path],
        engine: str = "python",
        engine_version: Optional[str] = None,
        output_dir: Optional[Union[str, Path]] = None,
        start_time: Optional[float] = None,
    ) -> "WitnessBuilder":
        """Wrap a legacy hand-written witness payload.

        Migrates a pre-existing ``json.dump(out_dict, f)`` writer to
        the ``WitnessBuilder`` API **without** changing the on-disk
        layout: every original top-level key is preserved verbatim,
        and the structured fields ``scriptHash``, ``scriptCommitSha``,
        ``engine``, ``engineVersion``, ``computedAt``, and
        ``durationMs`` are added so that ``run_pipeline.py`` can
        detect staleness (P30 in the compute-audit catalogue).

        Reserved keys (``description``, ``auditOnly``, etc.) are
        routed to their structured slots; everything else is held in
        ``_extra_top_level`` and emitted verbatim by ``build()``.

        Parameters
        ----------
        name : str
            Witness filename stem (becomes ``<name>.witness.json``).
        payload : Mapping[str, Any]
            The dict the legacy script was dumping with ``json.dump``.
        script_path : str or Path
            Absolute path to the calling script. Required because
            ``wrap_legacy`` is a classmethod and cannot reliably
            inspect the caller frame.
        engine, engine_version, output_dir
            Same as the constructor.

        Returns
        -------
        WitnessBuilder
            A builder whose ``save()`` will produce a witness JSON
            that contains every original key plus the staleness
            metadata. Bit-equivalence on the original keys is
            preserved.

        Example
        -------
        ::

            out = {"computation": "my-thing", "description": "...", ...}
            (WitnessBuilder.wrap_legacy(
                "my-thing", out, script_path=__file__,
                engine="mpmath",
            )
                .set_audit_only("docs/audits/2026-05-08-compute-audit-workplan.md")
                .save())
        """
        # Use the explicit script_path; engine_version is auto-detected
        # if not supplied. `start_time` lets the caller pre-stamp the
        # duration baseline (taken at the start of the heavy compute,
        # before `wrap_legacy` is invoked) so `durationMs` reflects
        # real runtime rather than just the save step.
        builder = cls(
            name=name,
            engine=engine,
            engine_version=engine_version,
            output_dir=output_dir,
            start_time=start_time,
            _script_path=script_path,
        )
        # The THIRD write path. `q0Anchor` arriving inside `payload` reaches the
        # witness through `_extra_top_level` and `build()`, touching neither
        # `stamp_staleness_metadata` (where `_warn_unmappable_anchor` was
        # installed) nor `save(extra)` (guarded above). Measured on main at
        # 6a9c2c44fb9: 152 producers call `wrap_legacy` and 22 of them set
        # `q0Anchor` in the payload -- among them the one live off-vocabulary
        # producer, `codata_corpus_literal_scan.py`, whose `'not-applicable'`
        # no existing guard could see. Bean qou-3ral.
        #
        # Warn, never raise, for the reason `_warn_unmappable_anchor` documents.
        # A producer that also passes `q0Anchor` to `save(extra)` would warn
        # twice; that is two declarations of the same field and worth saying
        # twice.
        if "q0Anchor" in payload:
            payload = dict(payload)
            payload["q0Anchor"] = _normalise_q0_anchor_token(payload["q0Anchor"])
            if payload["q0Anchor"] in ("muon", "proton") and "q0Value" not in payload:
                _qv = _q0_value_for_anchor(payload["q0Anchor"])
                if _qv is not None:
                    payload["q0Value"] = _qv
            _warn_unmappable_anchor(payload["q0Anchor"], str(script_path))
        for key, value in payload.items():
            if key == "description" and isinstance(value, str):
                builder.set_description(value)
            elif key == "contentBlock" and isinstance(value, str):
                builder.set_content_block(value)
            elif key == "auditOnly" and isinstance(value, str):
                builder.set_audit_only(value)
            elif key == "fitTarget" and isinstance(value, str):
                builder.set_fit_target(value)
            elif key == "computation":
                # ADOPT a value that is not simply the name; skip only the
                # redundant case.
                #
                # `build()` sets `computation = self.name`, so a payload
                # `computation` key does not survive: the key remains and its
                # VALUE is replaced. A key-set diff therefore shows NO loss,
                # which is what made this invisible.
                #
                # The old rationale — "filename already encodes this" — holds
                # when the value IS the name, and measured on main that is the
                # overwhelming case: of 188 payload `computation` keys, 146 are
                # the witness name and 32 the script stem or path, all of which
                # the clobber reproduces or normalises. Skipping those is right
                # and is preserved below.
                #
                # It does NOT hold when the producer put something else there.
                # Seven producers pass a structured dict — `engine`, `dps`,
                # `script`, `reads`, and in one case `C_n_eps`, a computed
                # constant. Checking the committed witnesses, `dps` and
                # `script` survive under other fields, but `C_n_eps`
                # (dilog-archimedean-limit-partA) and `reads`
                # (lever1-binding-core-characterization,
                # lever1-binding-core-root-distribution) appear NOWHERE in the
                # emitted witness. `reads` is upstream-dependency provenance,
                # so its loss is load-bearing for staleness tracking.
                #
                # Adopting rather than raising mirrors the `assertions` fix
                # directly above (bean qou-l5zi) and breaks no producer: every
                # name-valued case still takes the `continue`.
                _norm = lambda t: _re.sub(r"[^a-z0-9]", "", str(t).lower())
                if isinstance(value, str) and (
                        _norm(value) == _norm(name)
                        or _norm(value) == _norm(Path(str(script_path)).stem)
                        or value.endswith(".py")):
                    continue
                # Anything else carries content the name cannot. Preserve it
                # under a key `build()` does not overwrite, and say so, so a
                # producer writing a fresh payload learns at once rather than
                # discovering it in a diff.
                builder._extra_top_level.setdefault("computationDetail", value)
                _warnings.warn(
                    f"wrap_legacy({name!r}): the payload's `computation` value "
                    "is not the witness name, and `build()` overwrites that "
                    "field with the name. It has been preserved as "
                    "`computationDetail`. Write it under your own key to "
                    "silence this.",
                    UserWarning, stacklevel=3,
                )
                continue
            elif key == "assertions" and isinstance(value, list):
                # ADOPT, do not skip. `assertions` and `allPassed` are in
                # `_RESERVED_LEGACY_KEYS`, so both used to fall through to the
                # `continue` below on the reasoning that `build()` recomputes
                # them from `add_assertion`. For a producer that writes its
                # checks as a payload literal — the prevailing legacy shape —
                # that silently DISCARDED them, and `build()` then emitted
                #
                #     "assertions": [], "allPassed": true
                #
                # with `allPassed` true *vacuously*, because nothing was
                # registered. No warning, no exception: a probe whose headline
                # check FAILED reported success.
                #
                # Measured before the fix: 29 producers passed `assertions` in a
                # wrap_legacy payload, 28 of them without also calling
                # `add_assertion`; 389 of 2083 witnesses carrying an `allPassed`
                # field (19 %) had it true with zero assertions.
                #
                # Adopting rather than raising is deliberate. The producer's
                # verdict was never wrong — it was discarded — so converting it
                # is a faithful reading of what the caller asked for, and it
                # repairs all 28 without a flag day. An explicit `passed` in the
                # payload always wins over a derived comparison, so adoption
                # cannot re-decide a result.
                for _rec in value:
                    if isinstance(_rec, Mapping):
                        builder.assertions.append(_assertion_from_mapping(_rec))
                continue
            elif key in cls._RESERVED_LEGACY_KEYS:
                # Skip auto-generated metadata; build() will recompute
                continue
            else:
                builder._extra_top_level[key] = value
        return builder

    @staticmethod
    def stamp_staleness_metadata(
        payload: dict,
        *,
        script_path: Union[str, Path],
        engine: Optional[str] = "python",
        engine_version: Optional[str] = None,
        q0_anchor: Union[str, bool, None] = None,
        q0_anchor_reason: Optional[str] = None,
        q0_value: Optional[str] = None,
    ) -> dict:
        """Public helper: stamp the WitnessBuilder staleness fields onto
        an existing dict in place (used when the legacy filename is
        non-standard and ``wrap_legacy().save()`` cannot be applied
        without breaking consumers).

        Mutates and returns ``payload`` with ``scriptFile`` (``setdefault``,
        so a caller's own value wins), ``scriptHash``, ``scriptCommitSha``,
        ``commitSha``, ``engine``, ``engineVersion``, ``computedAt``, and
        ``durationMs`` set. Avoids the need to
        import the underscore-prefixed ``_git_head_sha`` /
        ``_git_file_sha`` helpers from outside this module.

        ``q0_anchor`` takes three kinds of value:

        * ``None`` (default) — resolve the anchor and stamp it.
        * a ``str`` — stamp that anchor, caller's declaration wins.
        * ``False`` — **this witness does not depend on q₀; stamp
          ``q0Anchor: "independent"`` with a reason.** Note this DECLARES the
          independence rather than omitting the field: an absent field cannot
          be told apart from an unmigrated producer, and the q0Anchor ratchet
          counts it as missing. It asserts no pin, so it is not an inert
          anchor.

        The ``False`` case exists because the resolver ALWAYS produces an
        anchor, so a producer that never touches q₀ still got one — and an
        inert stamp is byte-identical to a load-bearing one, so nothing
        downstream can tell them apart. Reported from a habiro probe doing
        exact integer arithmetic in ``ℤ[ζ_{2p}]`` that came back stamped
        ``q0Anchor: "proton"`` (PR #5884, bean ``qou-iph3``).

        It matters at scale rather than one file at a time: of the 287
        provenance-less producers bean ``qou-4un2`` is migrating, **196 do not
        reach q₀ even one import hop out**, so stamping unconditionally would
        have added ~196 inert anchors — roughly doubling the class the report
        was about, in the very pass meant to improve provenance.

        Pass ``False`` only when the witness genuinely carries no q₀-dependent
        field. When in doubt leave it ``None``: a resolved anchor that turns
        out to be inert is a labelling problem, while a MISSING anchor on a
        witness that does depend on q₀ is the ambiguity the field exists to
        prevent.

        ``q0_anchor_reason`` is the free text that goes with the anchor, and it
        exists because its absence was being routed into ``q0_anchor``. Until
        2026-09-03 this helper had no reason slot for a *string* anchor — only
        the ``False`` branch wrote ``q0AnchorReason`` — so a producer wanting
        to say *why* had one field to say it in, and **17 of them wrote prose
        into the token**: ``"proton (experimental pin)"``,
        ``"muon (convention-free geometric pin) @ CODATA 2022"``. The anchor
        audit then could not map the label to a pin, so it never checked those
        witnesses at all and reported each as a flip. The producers were not
        being careless; the API left them nowhere else to put it.

        Pass the bare token in ``q0_anchor`` and the prose here.

        ``engine`` accepts ``None`` meaning **keep whatever the payload already
        declares**, falling back to ``"python"`` when it declares nothing. The
        default stays the literal ``"python"``, so all 959 existing call sites
        behave byte-identically; only a caller that opts in gets preservation.

        It exists because the unconditional ``payload["engine"] = engine`` below
        silently DOWNGRADES a producer's own, more specific value. Measured
        while migrating bean ``qou-4un2``: stamping
        ``qbeta-5two-leading-odd-datum`` rewrote ``engine`` from
        ``"sympy+mpmath"`` to ``"python"`` while leaving ``engineVersion``
        reading ``"sympy 1.14.0, mpmath 1.4.1"`` — an internally contradictory
        witness, produced by a pass whose entire purpose was better provenance.
        ``kappa-provenance`` lost ``"python-stdlib"`` the same way.
        """
        spath = str(script_path)
        if engine is None:
            engine = payload.get("engine") or "python"
        # `scriptFile` is `setdefault`, not assignment: a caller that already
        # named its producer keeps that name (a wrapper stamping on behalf of
        # the real script must be able to say so). Everything else here is
        # unconditional because it is derived from `script_path` itself.
        #
        # It was MISSING entirely until 2026-09-07 (bean qou-4383). The
        # docstring above promises scriptHash / scriptCommitSha / commitSha /
        # engine / engineVersion / computedAt / durationMs and delivers them —
        # but a witness stamped through this helper still came out with no
        # `scriptFile`, so nothing recorded WHICH script produced it. The
        # hash identifies the content of a file you must already know the name
        # of; it cannot tell you the name.
        #
        # Measured: `qbeta-habiro-pochhammer-convention.witness.json` calls
        # this helper correctly and is still unattributable, and the fingerprint
        # sweep could not re-run it for exactly that reason. A sibling hit the
        # same gap in `qbeta_delta_vs_deltaTbeta_settled_probe.py` and worked
        # around it with a local `w.setdefault("scriptFile", ...)` rather than
        # fixing it here — which is the signal that it belongs here.
        payload.setdefault("scriptFile", os.path.basename(spath))
        payload["scriptHash"] = file_content_hash(spath)
        payload["scriptCommitSha"] = _git_file_sha(spath)
        payload["commitSha"] = _git_head_sha()
        payload["engine"] = engine
        payload["computedAt"] = datetime.now(timezone.utc).isoformat()
        payload["durationMs"] = 0
        if engine_version is None:
            # Mirror the auto-detection logic in __init__
            try:
                if engine == "mpmath":
                    import mpmath
                    engine_version = f"mpmath {mpmath.__version__}"
                elif engine == "sympy":
                    import sympy
                    engine_version = f"sympy {sympy.__version__}"
                elif engine == "python+mpmath":
                    import mpmath
                    engine_version = (
                        f"python {sys.version_info.major}."
                        f"{sys.version_info.minor} + "
                        f"mpmath {mpmath.__version__}"
                    )
            except Exception:
                pass
        if engine_version is not None:
            payload["engineVersion"] = engine_version
        # q₀-anchor provenance: make the muon/proton pin explicit so the value
        # can never be silently misread (bean tnjb flip-flop). Auto-resolved from
        # the manifest + env unless the caller passes an explicit anchor/value.
        # `False` means the caller has declared this witness q₀-independent.
        # Return BEFORE resolving: the resolver has no failure mode that
        # produces "no anchor", so asking it and then discarding the answer
        # would still leave the door open for a later edit to stamp it.
        # Checked with `is False`, not truthiness, so the ONLY value that
        # suppresses the field is the one that means it. An empty string is
        # not caught here and is not resolved either — it reaches the explicit
        # branch below and is stamped verbatim, which is this function's
        # pre-existing behaviour for any non-None argument and is left alone.
        # (I first wrote that `""` "falls through to resolution"; the test
        # below disagreed, and the test was right.)
        if q0_anchor is False:
            # DECLARE the independence; do not merely omit the field.
            #
            # Omitting is byte-identical to never having asked, so a downstream
            # reader cannot tell a producer that ANSWERED "I do not use q0" from
            # one that was never migrated. Measured: `q0_anchor_ratchet.py`
            # (bean qou-y98b) counts an absent field as Q0_ANCHOR_MISSING and
            # fails --strict on it, so a correctly-migrated q0-independent
            # producer was tripping the gate that exists to catch UNmigrated
            # ones -- and re-running such a producer converted a stamped
            # witness into an unstamped one, which reads as a regression.
            #
            # "independent" is not an inert anchor and does not reintroduce the
            # problem this branch was added for (bean qou-iph3, ~196 of 287
            # producers that never reach q0): it asserts no pin, so nothing can
            # misread a proton/muon value off it. It is an established verdict
            # in q0_anchor_consistency_audit.py (Q0_INDEPENDENT), which is why
            # this needs no new vocabulary -- and that audit reports
            # Q0_INDEPENDENT_NO_REASON separately, so the reason is required
            # rather than decorative.
            #
            # setdefault, not assignment: a producer's own explicit declaration
            # wins, the same precedence this function applies to q0Anchor below.
            payload.setdefault("q0Anchor", "independent")
            payload.setdefault(
                "q0AnchorReason",
                "producer declared q0-independent at the stamp site "
                "(q0_anchor=False): no q0-dependent field in this witness",
            )
            return payload
        if q0_anchor is True:
            # `False` MEANS something here — "this witness carries no
            # q0-dependent field, stamp `independent`" — and that makes `True`
            # look like its complement. It is not: there is no anchor called
            # True, so it fell through to the string path and stamped the
            # boolean, after which `q0_anchor_consistency_audit` could not map
            # it to a pin and could not check that witness at all.
            #
            # Found in `markov_bond_rule_forces_pairwise_probe`, whose comment
            # one line above the call says exactly what was meant — "the bond
            # factors ARE evaluated at the proton pin" — so the author knew the
            # anchor and the API offered a spelling that silently discarded it.
            # Refusing beats stamping something unusable.
            raise ValueError(
                "q0_anchor=True has no meaning. Pass the anchor itself "
                "('muon' / 'proton' / 'ambiguous' / 'independent' / "
                "'comparison'), or None to resolve it, or False to declare "
                "this witness q0-independent."
            )
        if q0_anchor is None:
            # PAYLOAD FIRST (bean qou-aj91): the pin the payload's own q₀ shows
            # it was computed at beats the one the manifest/env would have
            # configured. See `resolve_q0_anchor_payload_first`.
            q0_anchor, _rv = resolve_q0_anchor_payload_first(payload, spath)
            if q0_value is None:
                q0_value = _rv
        else:
            q0_anchor = _normalise_q0_anchor_token(q0_anchor)
            if q0_value is None and q0_anchor in ("muon", "proton"):
                q0_value = _q0_value_for_anchor(q0_anchor)
        # A q0Anchor the producer already wrote into the payload WINS over the
        # one resolved from the manifest/env. `build()` has always had this
        # guard (`if "q0Anchor" not in witness`); this path did not, so the two
        # writers of one field disagreed, and this one silently relabelled an
        # explicit declaration. A producer that spans both layers on purpose --
        # e.g. `markov/peel_anchor_identification_probe.py`, whose whole subject
        # is telling the pins apart -- declares `q0Anchor: "ambiguous"`, a
        # category the anchor audit has precisely for this, and got "proton"
        # stamped over it from the running script's manifest entry. That is the
        # exact failure mode the field exists to prevent: a witness asserting a
        # pin its contents do not carry.
        #
        # An explicit `q0_anchor=` argument still wins over both, since a caller
        # passing it is making the same declaration one call frame out.
        if "q0Anchor" in payload:
            payload["q0Anchor"] = _normalise_q0_anchor_token(payload["q0Anchor"])
            if payload["q0Anchor"] in ("muon", "proton") and "q0Value" not in payload:
                _qv = q0_value or _q0_value_for_anchor(payload["q0Anchor"])
                if _qv is not None:
                    payload["q0Value"] = _qv
        else:
            _warn_unmappable_anchor(q0_anchor, spath)
            payload["q0Anchor"] = q0_anchor
            if q0_value is not None:
                payload["q0Value"] = q0_value
        # setdefault for the same reason the anchor itself is guarded: a reason
        # the producer already wrote into the payload is its own declaration
        # and wins over the one passed a call frame out.
        if q0_anchor_reason is not None:
            payload.setdefault("q0AnchorReason", q0_anchor_reason)
        return payload

    def is_fresh(self) -> bool:
        """Return True if an existing witness JSON on disk records the
        same script content hash as the current source.

        Use this to short-circuit expensive recomputations::

            w = WitnessBuilder("my-computation", engine="sympy")
            if w.is_fresh():
                print(f"✓ {w.name}.witness.json fresh; skipping")
                return
            ... # expensive compute
            w.add_assertion(...)
            w.save()

        Returns False if the witness file does not exist, is malformed,
        or records a different `scriptHash`.
        """
        out_path = self._output_dir / f"{self.name}.witness.json"
        if not out_path.is_file():
            return False
        try:
            with out_path.open("r", encoding="utf-8") as f:
                existing = json.load(f)
        except (json.JSONDecodeError, OSError):
            return False
        current_hash = file_content_hash(str(self._script_path))
        return existing.get("scriptHash") == current_hash

    def _capture_invocation(self) -> dict:
        """Record how this producer was invoked, per `qou-nok3`.

        Returns ``{"argv": [...], "reproduce": "..."}``. ``argv[0]`` is
        rewritten to the script's repo-relative path; the remaining entries
        are verbatim, so a flag the builder knows nothing about is still
        recorded.

        An empty argument list is recorded as such — that is informative,
        not absent. It distinguishes "run with no flags" from "written
        before this field existed", which is what absence means.
        """
        argv = list(sys.argv)
        try:
            rel = self._script_path.resolve().relative_to(_repo_root())
            head = str(rel)
        except Exception:
            head = self._script_path.name
        argv = [head] + argv[1:]
        return {
            "argv": argv,
            "reproduce": "python3 -u " + " ".join(argv),
        }

    def build(self) -> dict:
        """Build the witness dictionary (without writing to disk)."""
        # Difference against the clock the baseline was actually taken on.
        _now = time.time() if self._start_is_epoch else time.monotonic()
        duration_ms = int((_now - self._start_time) * 1000)
        # Backstop: a duration is never negative. If a future caller finds a
        # third way to mismatch the clocks, this records an unknown duration as
        # 0 rather than committing a negative epoch-like number that reads as
        # data to every consumer.
        duration_ms = max(duration_ms, 0)
        head_sha = _git_head_sha()
        script_sha = _git_file_sha(str(self._script_path))
        script_hash = file_content_hash(str(self._script_path))

        all_passed = all(a.passed for a in self.assertions)

        witness: dict[str, Any] = {
            # ── Structured fields (ComputationWitness interface) ──
            "engine": self.engine,
            "engineVersion": self.engine_version,
            "computedAt": datetime.now(timezone.utc).isoformat(),
            "commitSha": head_sha,
            "assertions": [a.to_dict() for a in self.assertions],
            "allPassed": all_passed,
            "durationMs": duration_ms,
            # ── Extended fields for staleness tracking ──
            "computation": self.name,
            "scriptFile": self._script_path.name,
            "scriptHash": script_hash,
            "scriptCommitSha": script_sha,
        }

        # ── Precision metadata (from qou_substrate.precision) ──────
        # Records the compute library's error floor so downstream
        # consumers know the truncation bound of every serialized value.
        try:
            from qou_substrate.precision import OUTPUT_DPS
            import mpmath as _mpm
            # The live working precision, not the package default: a producer
            # that ran set_compute_dps(95) computed at 95 (bean qou-8zve).
            _compute = int(_mpm.mp.dps)
            _declared = self._output_dps if self._output_dps is not None else OUTPUT_DPS
            # No serialised digit is better than the working precision: a
            # producer that never raised mp.dps (15) or set it below the
            # output precision cannot vouch for 60 digits. Cap the bound and
            # keep the declared value beside it, so the gap is visible
            # instead of a negative guard (bean qou-8zve follow-up).
            _output = min(_declared, _compute)
            pm = {
                "compute_dps": _compute,
                "output_dps": _output,
                "guard_digits": _compute - _output,
                "truncation_bound": f"1e-{_output}",
            }
            if _output < _declared:
                pm["output_dps_declared"] = _declared
                pm["output_capped_by_compute"] = True
            witness["precisionMetadata"] = pm
        except ImportError:
            pass

        # ── Environment / software versions ────────────────────────
        # Interpreter + numeric-library versions, so version-driven drift
        # (e.g. mpmath/sympy shifting q₀ at ~1e-8) is attributable.
        witness["environment"] = capture_environment()

        # ── Invocation ─────────────────────────────────────────────
        # WHAT this fixes: a producer can gate real compute on sys.argv,
        # and nothing in its witness said so. Measured case —
        # `whitehead_c0_mpmath.py` puts its N=12 data point behind
        # `"--n12" in sys.argv`; the committed witness CONTAINS N=12, so it
        # was made with the flag, and a plain re-run silently drops the
        # point and moves the headline `factor` 1.9678 -> 1.8973 (3.6 %).
        # The diff reads as ordinary drift. Scanned: 4 producers confirmed
        # to gate payload on an unrecorded flag (bean qou-nok3).
        #
        # This mirrors `Generation` in `tools/hecke-engine/src/provenance.rs`,
        # which already does it for the Rust binaries. Its design note argues
        # for RAW ARGV over modelled per-flag fields, because modelling needs
        # updating whenever a binary gains an option and silently drops
        # anything not yet modelled — which is the failure being fixed. The
        # same reasoning applies here, so this stores argv, not parsed flags.
        #
        # `argv[0]` is normalised to a repo-relative path so the record does
        # not depend on where the script was invoked from; without that, the
        # field would differ between machines for the same run and every
        # comparison would be noise.
        #
        # NOT ephemeral, deliberately: the point is that a re-run with
        # different flags shows up as a difference rather than hiding.
        witness["invocation"] = self._capture_invocation()

        if self.description:
            witness["description"] = self.description
        if self.content_block:
            witness["contentBlock"] = self.content_block
        if self.audit_only:
            witness["auditOnly"] = self.audit_only
        if self.fit_target:
            witness["fitTarget"] = self.fit_target
        if self.parameters:
            witness["parameters"] = self.parameters
        # Surface accumulated upstream hashes in ``data`` so the drift
        # validator (witness_dependency_drift.py) can find them.  Done
        # before the ``self.data`` check so a builder that tracked
        # only upstreams (no other data) still emits the field.
        if self._upstream_hashes:
            self.data.setdefault(
                "upstream_witness_hashes", self._upstream_hashes
            )
        if self.data:
            witness["data"] = self.data
        if self.caveats:
            witness["caveats"] = self.caveats

        # Append legacy top-level keys captured by ``wrap_legacy``
        # WITHOUT overwriting structured fields above. This preserves
        # the original layout of hand-written witnesses during P30
        # migration so downstream readers that key on top-level paths
        # do not break.
        for k, v in self._extra_top_level.items():
            if k not in witness:
                witness[k] = v

        # Stamp the q₀ pin when it is POSITIVELY declared for this producer
        # (env var or an explicit `q0_anchor_manifest.json` entry). Without
        # this, `q0Anchor` is only written by producers that remember to call
        # `stamp_staleness_metadata` — 184 of ~780 — so the manifest carried no
        # weight at write time and stale pins survived on preserve-forward.
        # Undeclared producers are still left unstamped: Q0_ANCHOR_MISSING is a
        # tolerated state, and defaulting one in would assert a pin nobody
        # established.
        if "q0Anchor" not in witness:
            try:
                # PAYLOAD FIRST (bean qou-aj91). `require_declared=True` keeps
                # the rule below for the no-evidence case; payload evidence
                # outranks it, because a recorded q₀ IS a positive declaration
                # — a stronger one than a manifest entry, since the producer
                # made it by computing rather than by being listed.
                _a, _v = resolve_q0_anchor_payload_first(
                    witness, self._script_path, require_declared=True,
                )
                if _a in ("muon", "proton"):
                    witness["q0Anchor"] = _a
                    if _v is not None:
                        witness["q0Value"] = _v
            except Exception:  # noqa: BLE001
                pass

        return witness

    def save(self, extra: Optional[dict] = None) -> Path:
        """Build and write the witness JSON file. Returns the path.

        **Content-diff-aware:** if the on-disk witness already exists and
        differs from the new one ONLY in ephemeral meta fields (commitSha,
        scriptCommitSha, computedAt, durationMs), the on-disk file is
        PRESERVED unchanged. This breaks the CI drift loop (each commit
        embeds a fresh commitSha, but CI's strict-diff check would always
        fail) while keeping commitSha as a staleness audit-trail: it
        records the LAST commit that substantively changed the witness
        content, not the most recent commit that ran the validator.
        """
        witness = self.build()
        if extra:
            # The SECOND write path, and the one the vocabulary guard could not
            # see. `_warn_unmappable_anchor` was installed on
            # `stamp_staleness_metadata` (bean qou-eggf); this route bypasses
            # that function entirely -- `save(extra)` merges `extra` into an
            # already-built witness -- so a prose token arriving here was never
            # warned about. It is not a back door either: the module header
            # DOCUMENTS `save({"q0Anchor": "comparison", ...})` and
            # `save({"q0Anchor": "independent", ...})` as the intended route for
            # the two tokens the manifest cannot resolve, and those two are the
            # fastest-growing in the corpus (bean qou-3ral: +540 % and +51 %
            # against proton's +16 % over one day).
            #
            # Warn, never raise -- the same call `_warn_unmappable_anchor`
            # already documents, for the same reason: stamping happens after the
            # compute, and discarding a fifty-minute run to correct a label is
            # the worse trade. This does not re-open that decision; it applies it
            # to the route it was not applied to.
            #
            # `stamp_staleness_metadata` warns only when `"q0Anchor" not in
            # payload`, so a producer that stamps AND passes `extra` warns
            # exactly once here rather than twice.
            if "q0Anchor" in extra:
                extra = dict(extra)
                extra["q0Anchor"] = _normalise_q0_anchor_token(extra["q0Anchor"])
                if (extra["q0Anchor"] in ("muon", "proton")
                        and "q0Value" not in extra
                        and "q0Value" not in witness):
                    _qv = _q0_value_for_anchor(extra["q0Anchor"])
                    if _qv is not None:
                        extra["q0Value"] = _qv
                _warn_unmappable_anchor(extra["q0Anchor"], str(self._script_path))
            witness.update(extra)

        out_path = self._output_dir / f"{self.name}.witness.json"

        existing = None
        if out_path.exists():
            try:
                with open(out_path, "r", encoding="utf-8") as f:
                    existing = json.load(f)
            except (json.JSONDecodeError, OSError):
                # On-disk file unreadable: fall through and overwrite.
                existing = None

        # ── FROZEN WITNESSES: a docstring is not a mechanism (bean qou-tean) ──
        #
        # `h4-form-AB-cross-anchor-stability.witness.json` carried, in a header
        # comment, the sentence "This probe is preserved as-is by design." That
        # was its ONLY protection, and any agent running the producer — a sweep,
        # an audit, a --candidates pass — silently overwrote it, with `git add
        # -A` committing the result. Measured what a run destroys:
        # Form_A_ppb_proton 4753.80 -> 207.11, and both q anchors with it.
        #
        # So the freeze is enforced HERE, at the one place every producer's
        # output passes through, rather than per-producer. A witness carrying
        # top-level `"preserved": true` is not overwritten; the run raises
        # instead of silently succeeding, because a producer that thinks it
        # wrote and did not is the same class of lie in the other direction.
        #
        # Escape hatch is deliberate and loud: QOU_ALLOW_OVERWRITE_PRESERVED=1.
        # An agent has to mean it, and the variable name says what it does.
        if isinstance(existing, dict) and existing.get("preserved") is True:
            if os.environ.get("QOU_ALLOW_OVERWRITE_PRESERVED", "").strip() not in ("1", "true", "yes"):
                raise RuntimeError(
                    f"{out_path.name} is marked \"preserved\": true and will not be "
                    f"overwritten. Its committed values are a deliberately frozen "
                    f"record; re-running this producer destroys them. If you "
                    f"genuinely intend to replace the frozen record, set "
                    f"QOU_ALLOW_OVERWRITE_PRESERVED=1 and say so in the commit. "
                    f"Bean qou-tean."
                )
            # Overwriting deliberately: the new file must re-declare the freeze,
            # or the next run silently loses the protection.
            witness.setdefault("preserved", True)

        # Carry a recorded q₀ pin forward.
        #
        # `q0Anchor`/`q0Value` are written by `stamp_staleness_metadata`, which
        # a producer has to call explicitly — 184 do, while 596 witnesses carry
        # the pin, most of it backfilled. So rebuilding a witness whose
        # producer does not stamp DROPS the pin, and 557 of those 596 are in
        # exactly that position: a value-preserving re-run that silently
        # removes the guard against reading a muon value as a proton one
        # (bean tnjb), which `audits/q0_anchor_consistency_audit.py` exists to
        # enforce.
        #
        # Preserve only. A witness with no recorded pin still gets none —
        # inventing one would assert a pin the producer never established, and
        # Q0_ANCHOR_MISSING is a tolerated state.
        # ...but NEVER across an actual re-anchoring. Carrying a stale pin is
        # strictly worse than dropping one: a dropped pin reads as
        # Q0_ANCHOR_MISSING, a tolerated state the audit reports, whereas a
        # carried one ASSERTS a layer the numbers no longer belong to — the
        # muon-value-read-as-proton confusion of bean tnjb, with a provenance
        # field vouching for it.
        #
        # TWO independent ways a carried pin can be FALSE. We drop on EITHER,
        # because neither subsumes the other (merge of two fixes that landed
        # concurrently, 2026-08-09):
        #
        #  (1) PAYLOAD EVIDENCE — the freshly computed q₀ in the payload
        #      disagrees with the recorded label. Measured:
        #      `markov_peel_atomic_witness` re-anchored to proton (its stem is
        #      NOT in `q0_anchor_manifest.json`) and the rebuilt witness still
        #      carried `q0Anchor: muon` with the muon `q0Value`, next to a
        #      proton `parameters.q0`. Being undeclared, (2) misses it.
        #  (2) DECLARED RE-ANCHORING — an env var or an explicit manifest entry
        #      contradicts the recorded label. Measured: `qbeta_ck_cache`
        #      computed at the proton pin while its witness read
        #      `q0Anchor: "muon"`; the Q_β prediction had moved 30.4 ppb under
        #      a label saying it had not. Where the payload carries no readable
        #      q₀, (1) misses it.
        #
        # (1) is payload EVIDENCE, not the resolver default, so it does NOT
        # have the failure mode that rules out gating on `resolve_q0_anchor`
        # alone: that defaults to "proton" for the ~470 producers absent from
        # the manifest, and gating on it would strip legitimate `muon` labels
        # wholesale. Reading the actual computed value does not.
        #
        # On either contradiction DROP rather than correct: writing the
        # resolved pin here would assert a stamp the producer never
        # established — the very thing the "preserve only" rule above exists to
        # prevent — and Q0_ANCHOR_MISSING is explicitly tolerated. A producer
        # that wants a positive label calls `stamp_staleness_metadata`.
        #
        # A carried-forward `independent` can go false the same way, so it gets
        # the mirror of check (1): the label says the compute never reads q₀,
        # and the payload now carries a recognisable q₀. Only payload evidence
        # applies here — (2) cannot, since `resolve_q0_anchor` never yields
        # `independent` and would "contradict" every such witness with its
        # proton default.
        if isinstance(existing, dict):
            _recorded = existing.get("q0Anchor")
            _stale = False
            if _recorded == "independent":
                _stale = _q0_anchor_from_payload(witness) is not None
            if _recorded in ("muon", "proton"):
                _actual = _q0_anchor_from_payload(witness)
                if _actual is not None and _actual != _recorded:
                    _stale = True                      # (1) payload evidence
                if not _stale:                         # (2) declared re-anchor
                    try:
                        if q0_anchor_is_declared(self._script_path):
                            _resolved, _ = resolve_q0_anchor(self._script_path)
                            _stale = (_resolved in ("muon", "proton")
                                      and _resolved != _recorded)
                    except Exception:  # noqa: BLE001
                        _stale = False
            if not _stale:
                # `q0AnchorReason` rides with the anchor it explains, and is
                # dropped with it: a reason carried past a dropped anchor would
                # explain a label that is no longer there, which is worse than
                # no reason at all.
                # `independent` and `comparison` FORBID a bare `q0Value`
                # (see the vocabulary note at the top of this module): one
                # alongside either label is a contradiction the anchor audit
                # reports as Q0_FLIP. So when the NEW witness declares one of
                # them, the old `q0Value` must not ride along -- carrying it
                # forward would manufacture exactly the contradiction the
                # declaration exists to avoid.
                #
                # Measured: declaring `q0Anchor: independent` on two producers
                # that provably do not read q0 (fitted_labelled_canonical_audit,
                # compute_audit_scan -- byte-identical output under
                # QOU_Q0_ANCHOR=muon vs =proton, differing only in the
                # q0Anchor/q0Value pair itself) still emitted the inherited
                # 50-digit MUON value next to `independent`. It went unreported
                # only because both filenames end in a suffix the anchor audit
                # exempts, so the flip check never ran on them.
                # GENERALISED 2026-08-24: `independent`/`comparison` were only
                # the visible half. A `q0Value` must not ride forward whenever
                # the NEW witness declares an anchor of ITS OWN -- muon and
                # proton included -- because the stamping block above writes
                # `q0Value` only inside `if "q0Anchor" not in payload`. A
                # producer that states its own anchor therefore arrives here
                # with no value, and this loop supplied the PREVIOUS run's.
                # When the anchor changed between runs that pairs a fresh,
                # correct label with the old label's number: a Q0_FLIP
                # manufactured by the block that exists to prevent one.
                #
                # Measured on `confinement_b3_enumeration_recheck_probe`, whose
                # committed witness came from a `QOU_Q0_ANCHOR=ideal` run: it
                # went out `q0Anchor: proton` carrying the MUON 50-dps value,
                # and `q0_anchor_consistency_audit` scored it Q0_FLIP. Neither
                # half could be caught on its own -- the producer's label was a
                # literal, so it could not disagree with itself.
                #
                # Leaving the field absent is the right failure: the anchor
                # audit's Q0_ANCHOR_MISSING is tolerated and VISIBLE, whereas
                # an inherited value is silently wrong. A producer that wants
                # both states both (see `q0_stamp.pin_value_for_anchor`).
                _forbids_value = witness.get("q0Anchor") in ("independent", "comparison")
                _declares_anchor = "q0Anchor" in witness
                for _k in ("q0Anchor", "q0Value", "q0AnchorReason"):
                    if _k == "q0Value" and _declares_anchor:
                        continue
                    if _k not in witness and _k in existing:
                        witness[_k] = existing[_k]

        # The `independent`/`comparison` ban on a bare `q0Value` is an
        # INVARIANT OF THE EMITTED WITNESS, not a property of the carry-forward
        # -- so it is enforced here, outside every branch above.
        #
        # It used to live inside `if not _stale:`, which meant it applied only
        # on the path that carries a pin forward. A witness whose own `build()`
        # already put a `q0Value` in, and whose `extra` then declared
        # `independent`, never reached the pop at all -- and neither did one
        # whose carried pin was judged stale, since that skips the block
        # wholesale. Measured on `lambda_scale_substrate_probe`, whose
        # `independent` label is proved (bean qou-o922: byte-identical output
        # under QOU_Q0_ANCHOR=muon vs =proton): the emitted witness carried
        # `q0Anchor: "independent"` beside the 50-digit MUON `q0Value`, which
        # `audits/q0_anchor_consistency_audit.py` reports as Q0_FLIP -- the
        # exact contradiction the declaration exists to avoid.
        if witness.get("q0Anchor") in ("independent", "comparison"):
            witness.pop("q0Value", None)

        # If an existing witness is substantively identical (ignoring
        # ephemeral meta fields), preserve it — avoids CI drift loops
        # when only commitSha/computedAt/durationMs would change.
        #
        # `environment` is one of those masked fields, which used to make
        # this branch swallow provenance in BOTH directions (bean qou-dc0n):
        #
        #   * a degraded block already on disk could not be REPAIRED. Once
        #     written, re-running with the missing libraries installed took
        #     this branch (the payload matches), so the fresh, complete block
        #     was discarded and the weak one kept. Only deleting the witness
        #     and re-running restored it.
        #   * and the guard below never ran, because this returns above it.
        #     So the degraded record went SILENT at exactly the moment it was
        #     wrong — while `_check_environment_regression` was telling the
        #     agent to "install it and re-run", which did nothing.
        #
        # So ask the environment question here too. Only a strictly STRONGER
        # block writes; a weaker one still preserves (never degrade a file we
        # were not otherwise rewriting) but now says so.
        if isinstance(existing, dict) and _witnesses_substantively_equal(
                existing, witness):
            _env_repair = _environment_is_repair(
                existing.get("environment"), witness.get("environment"))
            if not _env_repair:
                # Weaker or lateral. Keep the file; warn only if weaker.
                _check_environment_regression(
                    witness, existing, out_path.name, preserved=True)
                # Re-print the assertion summary for the validator runner
                # without re-writing the file.
                print(f"✓ Witness: {out_path.name}  "
                      f"({len(self.assertions)} assertions, "
                      f"{'all passed' if witness['allPassed'] else 'FAILURES'}) "
                      f"[unchanged — kept on-disk commitSha for staleness]")
                return out_path
            # Strictly stronger: fall through and write, so the recovered
            # provenance lands. The numbers are unchanged by construction —
            # this branch is only reachable when the payload already matched.
            print(f"↑ environment: {out_path.name}: recording a STRONGER "
                  f"environment block than the copy on disk; rewriting "
                  f"provenance only (payload unchanged).", file=sys.stderr)

        _check_producer_takeover(existing, witness, out_path)

        _check_raw_float64(witness, out_path.name)
        _check_nonfinite(witness, out_path.name)
        _check_environment_regression(witness, existing, out_path.name)

        atomic_write_json(
            out_path,
            witness,
            indent=2,
            ensure_ascii=False,
            default=_witness_builder_json_default,
        )

        print(f"✓ Witness: {out_path.name}  "
              f"({len(self.assertions)} assertions, "
              f"{'all passed' if witness['allPassed'] else 'FAILURES'})")

        return out_path


# ── CLI ──────────────────────────────────────────────────────────

def q0_stamped(payload, anchor="proton", reason=None):
    """Return a copy of a hand-rolled witness payload with the top-level q0 stamp.

    ``anchor="proton"`` records the standing default pin (``q0Anchor`` plus
    ``q0Value``). ``anchor="independent"`` records that the producer never
    reads q0 and requires ``reason``; it carries no ``q0Value``. The stamp is
    top-level on purpose: readers look at ``body["q0Anchor"]``.
    """
    if not isinstance(payload, dict):
        raise TypeError("q0_stamped needs a dict payload")
    out = dict(payload)
    if anchor == "proton":
        from qou_substrate.constants import Q_50_DIGIT_STR
        out["q0Anchor"] = "proton"
        out["q0Value"] = Q_50_DIGIT_STR
    elif anchor == "independent":
        if not reason:
            raise ValueError("an independent q0 stamp needs a reason")
        out["q0Anchor"] = "independent"
        out["q0AnchorReason"] = reason
    else:
        raise ValueError(f"unsupported anchor {anchor!r}")
    _setdefault_provenance(out, sys._getframe(1).f_code.co_filename)
    return out


# The public API of this module: what `from qou_substrate.witness import *`
# exports and what the API pages document. Names that start with an
# underscore are private. tests/test_public_api.py checks this list.
__all__ = [
    "q0_stamped",
    "q0_comparison",
    "apply_q0_comparison",
    "resolve_q0_anchor",
    "q0_anchor_is_declared",
    "resolve_q0_anchor_payload_first",
    "file_content_hash",
    "CVXPY_ABSENT",
    "capture_environment",
    "load_and_hash_upstream",
    "record_upstream",
    "declared_tolerance",
    "Assertion",
    "LP_DUAL_F64_FIELDS",
    "F64_INTEGRATOR_TIER",
    "F64_DEPRECATED_TIER",
    "Q0_ANCHOR_VOCABULARY",
    "Q0_MANIFEST_ANCHOR_ALIASES",
    "WitnessBuilder",
    "atomic_write_json",
    "check_witness_staleness",
]


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Witness infrastructure utilities")
    sub = parser.add_subparsers(dest="command")

    # check-stale
    cs = sub.add_parser("check-stale", help="Check if a witness is stale")
    cs.add_argument("witness_file", help="Path to .witness.json")

    # check-all
    ca = sub.add_parser("check-all", help="Check all witnesses for staleness")

    args = parser.parse_args()

    if args.command == "check-stale":
        result = check_witness_staleness(args.witness_file)
        print(json.dumps(result, indent=2))
        sys.exit(1 if result["stale"] else 0)

    elif args.command == "check-all":
        comp_dir = Path(__file__).resolve().parent
        witnesses = sorted(comp_dir.glob("*.witness.json"))
        stale_count = 0
        for wf in witnesses:
            result = check_witness_staleness(str(wf))
            icon = "🔄" if result["stale"] else "✓"
            reason = f" — {result['reason']}" if result.get("reason") else ""
            print(f"  {icon} {wf.name}{reason}")
            if result["stale"]:
                stale_count += 1
        print(f"\n{len(witnesses) - stale_count} current, {stale_count} stale — {len(witnesses)} total")

    else:
        parser.print_help()

"""Assertion records, declared tolerances and the raw-float64, non-finite
and environment-regression checks run by ``WitnessBuilder.save()``.

Private: import these names from :mod:`qou_substrate.witness`, which
re-exports them. Split out of ``witness.py`` with no code change (#11252).
"""

from __future__ import annotations

import os
import sys
from typing import Any, Mapping, Optional, Union
from ._witness_io import (
    _EPHEMERAL_META_FIELDS,
)
# ── Assertion type ───────────────────────────────────────────────

#: Most significant decimal digits a tolerance may carry and still be read as
#: a DECLARED CONSTANT rather than a computed quantity. See
#: `_tolerance_literal` for why 5, and for why the number is not a knob.
_TOLERANCE_LITERAL_MAX_SIG = 5


def _tolerance_literal(t: Any) -> "Optional[str]":
    """The literal an author typed, or None if this tolerance is COMPUTED.

    A tolerance is not a measurement. `1e-9` is a threshold the author chose;
    nothing was measured to that precision and nothing about the physics is
    recorded in its binary expansion. Writing it as the string `"1e-9"` is
    therefore not the laundering the raw-float64 guard warns about — that
    warning is against dressing a LOSSY f64 as preserved precision, and a
    one-significant-digit literal claims exactly one significant digit.

    It is also what the corpus already does. Measured on `main` 2026-08-28:
    **693 committed assertions across 136 witnesses already carry a string
    tolerance**, emitted by producers that drained their own float64 by hand
    (bean qou-t0rf). This centralises that, rather than inventing a convention.

    WHY THIS REFUSES THE COMPUTED ONES, which is the whole discrimination.
    Some tolerances are derived — an error budget scaled off the expected
    value, say — and arrive as things like `1025.6028557082007`. Those really
    did lose precision against whatever `mpf` produced them, they are genuine
    findings, and stringifying one would hide a defect behind a convention. So
    they are left as floats and stay counted by
    `computations/witness_raw_float64_audit.py`.

    WHY 5, AND WHY IT IS NOT TUNED. Measured over all 1296 raw-float64
    `.assertions[].tolerance` fields in the corpus, significant digits are
    sharply bimodal with an EMPTY BIN at 6:

        1 sig  1198      7 sig     5
        2 sig    24      8 sig    14
        3 sig     2      9 sig     6
        4 sig     7     16 sig    20
        5 sig     1     17 sig    19
        6 sig     0   <- the gap

    The cut sits in a bin with no members, so it is the boundary of a real
    cluster rather than a threshold chosen to hit a target. 1232 of 1296
    fields (95.1 %) are declared literals; the other 64 are computed and are
    deliberately left alone.

    INTEGRAL-VALUED tolerances (`0.0`, `1.0`, `2.0`) return None and stay
    floats. They are exact in binary64, the ratchet already excuses them, and
    converting them would churn ~200 committed values for no gate benefit.
    """
    if not isinstance(t, float) or isinstance(t, bool):
        return None
    if t != t or t in (float("inf"), float("-inf")):
        return None
    if t.is_integer():
        return None
    s = repr(t)
    mantissa = s.lstrip("+-").split("e")[0].split("E")[0]
    if len(mantissa.replace(".", "").strip("0")) > _TOLERANCE_LITERAL_MAX_SIG:
        return None
    # `repr` is the shortest string that round-trips, so this cannot fail --
    # asserted anyway, because a serialization repair that is not
    # value-preserving is the one thing this must never be.
    if float(s) != t:
        return None
    return s


def declared_tolerance(t: Any) -> Any:
    """`t` as `Assertion.to_dict` would serialize it — for HAND-BUILT payloads.

    `_tolerance_literal` runs inside `Assertion.to_dict`, so it is reached only
    by a producer that constructs an `Assertion`. A producer that hand-builds
    its assertion dicts and `json.dump`s them (many do — they import
    `WitnessBuilder` only for the provenance stamp) never reaches the guard, so
    PR #5910's drain of 1232 declared tolerances to strings is undone for that
    file on its next re-run, one file at a time and invisibly.

    Call this at such a site instead of typing the literal:

        "tolerance": declared_tolerance(1e-9),   # -> "1e-09"
        "tolerance": declared_tolerance(0.0),    # -> 0.0, unchanged by design

    Two properties are the point. It returns the value UNCHANGED when the guard
    declines — an integral tolerance, or a computed one carrying more than
    `_TOLERANCE_LITERAL_MAX_SIG` significant digits — so a call site never has
    to know which case it is in, and a genuinely computed tolerance stays a
    float and stays counted by the raw-float64 ratchet. And it IMPORTS the rule
    rather than restating it: the alternative in the corpus is to hand-copy the
    guard's output string into the source, which is correct today and drifts
    silently the moment the rule changes.

    Audit: `computations/audits/tolerance_guard_bypass_audit.py`. Bean qou-9tqx.
    """
    literal = _tolerance_literal(t)
    return t if literal is None else literal


class Assertion:
    """A single named claim with computed vs expected values."""

    def __init__(
        self,
        name: str,
        computed: Union[float, str],
        expected: Union[float, str],
        tolerance: Union[float, str, None] = None,
        unit: Optional[str] = None,
        source: Optional[str] = None,
        passed_override: Optional[bool] = None,
        extra: Optional[dict] = None,
    ):
        self.name = name
        self.computed = computed
        self.expected = expected
        self.tolerance = tolerance
        self.unit = unit
        self.source = source
        # A verdict the producer computed itself, rather than one derived from
        # computed/expected/tolerance. Legacy payload assertions are frequently
        # of the form {"name": …, "passed": bool(some_predicate)} with no
        # numeric pair to compare — the predicate IS the check. Honoured
        # verbatim so adoption cannot change a producer's stated result.
        self.passed_override = passed_override
        # Keys the corpus attaches beyond the schema (`detail`, `manifold`,
        # `particle`, …). Preserved so adoption is lossless.
        self.extra = dict(extra) if extra else {}

    @property
    def passed(self) -> bool:
        if self.passed_override is not None:
            return self.passed_override
        if self.tolerance is None:
            return self.computed == self.expected
        try:
            # `float()` on the tolerance too: producers draining raw float64
            # (qou-t0rf) pass computed/expected/tolerance as precision-preserving
            # STRINGS, and a str tolerance would otherwise make `<=` raise and
            # silently fall through to string equality — a wrong verdict, not an
            # error. Coercing here keeps the numeric check numeric.
            return abs(float(self.computed) - float(self.expected)) <= float(self.tolerance)
        except (ValueError, TypeError):
            return str(self.computed) == str(self.expected)

    def to_dict(self) -> dict:
        d: dict[str, Any] = {
            "name": self.name,
            "computed": self.computed,
            "expected": self.expected,
            "passed": self.passed,
        }
        if self.tolerance is not None:
            # A DECLARED tolerance is serialized as the literal its author
            # typed, so a threshold never enters the corpus as raw float64.
            # A COMPUTED one is left alone and stays a finding — see
            # `_tolerance_literal`.
            literal = _tolerance_literal(self.tolerance)
            d["tolerance"] = self.tolerance if literal is None else literal
        if self.unit:
            d["unit"] = self.unit
        if self.source:
            d["source"] = self.source
        # Adopted extras last, and they may not shadow a schema key.
        for k, v in self.extra.items():
            if k not in d:
                d[k] = v
        return d


def _assertion_from_mapping(rec: Mapping[str, Any]) -> "Assertion":
    """Build an `Assertion` from a legacy payload assertion dict.

    `wrap_legacy` used to DROP these (see its docstring), so this is the
    conversion that makes them count. Handles the shapes the corpus actually
    uses, surveyed across the 28 affected producers:

    * ``{"name", "passed"}`` — 11 sites. No numeric pair; the producer's own
      predicate is the verdict, so it becomes `passed_override`.
    * ``{"name", "computed", "expected", "passed", …}`` — 5 sites. Both are
      present; the explicit `passed` still wins, because it is what the
      producer asserted and adoption must not silently re-decide a verdict.
    * ``{"name", "expected", "tolerance", "unit", "source", …}`` — 10 sites,
      no `passed`; derived the normal way from computed/expected/tolerance.

    Anything else on the dict (``detail``, ``manifold``, ``particle``) is
    carried through in `extra` rather than discarded.
    """
    known = {"name", "computed", "expected", "passed", "tolerance",
             "unit", "source"}
    passed = rec.get("passed")
    return Assertion(
        name=str(rec.get("name", "")),
        # A missing computed/expected pair is rendered against the verdict so
        # the emitted assertion is still readable, rather than carrying `None`.
        computed=rec.get("computed",
                         ("1" if passed else "0") if passed is not None else ""),
        expected=rec.get("expected", "1" if passed is not None else ""),
        tolerance=rec.get("tolerance"),
        unit=rec.get("unit"),
        source=rec.get("source"),
        passed_override=bool(passed) if passed is not None else None,
        extra={k: v for k, v in rec.items() if k not in known},
    )


# ── WitnessBuilder ───────────────────────────────────────────────

# ── Raw-float64 guard (qou-t0rf) ──────────────────────────────────
#
# Every witness in this corpus is written through `WitnessBuilder.save`,
# which makes it the one place a raw Python float can be stopped before
# it reaches JSON. `computations/witness_raw_float64_audit.py` catches
# these after the fact and has been red on `main` with a backlog fed by
# several independent sessions; a check here is what prevents NEW ones.
#
# Deliberately OFF by default so this is not a breaking change while the
# backlog is drained. Flip it on in CI (and eventually by default) once
# the audit is green:
#
#     QOU_WITNESS_STRICT_FLOAT64=warn     report offending paths to stderr
#     QOU_WITNESS_STRICT_FLOAT64=1        raise ValueError
#
# The fix a producer should make is never to stringify the float — that
# is laundering, and `witness_float64_padding_audit.py` catches it. Carry
# `mpmath.mpf` from the source and serialize with `_precision.fmt`.

_F64_SIG_DIGITS = 17

LP_DUAL_F64_FIELDS = frozenset({
    "x_star", "y_star", "y0_star", "u_lambda_star",
    "primal_obj", "dual_obj", "duality_gap",
})

F64_INTEGRATOR_TIER = "float64-integrator"
F64_DEPRECATED_TIER = "float64"


def _sig_digits(s: str) -> int:
    """Significant decimal digits in a numeric string ('1.20e-3' -> 3)."""
    mantissa = s.strip().lstrip("+-").split("e")[0].split("E")[0]
    return len(mantissa.replace(".", "").lstrip("0"))


def _is_full_precision_shadow(value, companion) -> bool:
    """Is ``companion`` a ``*_str`` carrying MORE precision than ``value``,
    AND agreeing with the float it shadows (bean ``qou-ftuv``, ``qou-7q56``)?"""
    _AGREE_REL_TOL = 1e-9

    def _agrees(v: float, c: str) -> bool:
        try:
            cv = float(c)  # float64-ok: compare companion at f64 width
        except ValueError:
            return False
        if cv == v:
            return True
        scale = max(abs(v), abs(cv))
        return scale > 0 and abs(cv - v) <= _AGREE_REL_TOL * scale

    if isinstance(value, float) and isinstance(companion, str):
        return _sig_digits(companion) > _F64_SIG_DIGITS and _agrees(value, companion)
    if isinstance(value, (list, tuple)) and isinstance(companion, (list, tuple)):
        if not value or len(value) != len(companion):
            return False
        pairs = list(zip(value, companion))
        if not all(isinstance(v, float) and isinstance(c, str) for v, c in pairs):
            return False
        return all(
            _sig_digits(c) > _F64_SIG_DIGITS and _agrees(v, c) for v, c in pairs
        )
    return False


def _declares_f64_integrator(doc) -> bool:
    """Has this witness explicitly claimed the float64-integrator tier?"""
    if not isinstance(doc, dict):
        return False
    for holder in (doc, doc.get("data"), doc.get("result")):
        if isinstance(holder, dict) and \
                holder.get("precision_tier") == F64_INTEGRATOR_TIER:
            return True
    return False


def _declares_deprecated_f64(doc) -> bool:
    """Has this witness declared BOTH the float64 tier and its deprecation?"""
    if not isinstance(doc, dict):
        return False
    for holder in (doc, doc.get("data"), doc.get("result")):
        if not isinstance(holder, dict):
            continue
        if holder.get("precision_tier") == F64_DEPRECATED_TIER \
                and holder.get("deprecated"):
            return True
    return False


def _raw_float_paths(obj, path="", integral_is_exact: bool = True):
    """Yield JSON paths of every raw (non-integer-valued, unshadowed,
    non-carved-out) float in ``obj`` (bean ``qou-7q56``).

    Applies the same exemptions as ``witness_raw_float64_audit.count_raw_floats``
    so the producer-side locator and the audit gate agree on every witness:
      * ``*_str`` full-precision shadow rule (``_is_full_precision_shadow``);
      * ``LP_DUAL_F64_FIELDS`` solver-output carve-out;
      * runtime-duration metadata fields in ``_EPHEMERAL_META_FIELDS``;
      * witness-level ``float64-integrator`` and deprecated ``float64`` tiers;
      * integral-valued floats (``0.0``, ``1.0``) when ``integral_is_exact``
        holds (not contradicted by a disagreeing ``*_str`` companion).
    """
    if path == "" and isinstance(obj, dict):
        if _declares_f64_integrator(obj) or _declares_deprecated_f64(obj):
            return
    if isinstance(obj, dict):
        ephemeral_timing = frozenset(
            n for n in _EPHEMERAL_META_FIELDS
            if "dur" in n.lower() or "elapsed" in n.lower()
        )
        for k, v in obj.items():
            # A producer may hand in int (or other non-str) keys; JSON
            # serialisation turns them into strings, so scan by that name.
            k = str(k)
            if k.endswith("_str"):
                yield from _raw_float_paths(v, f"{path}.{k}", integral_is_exact)
                continue
            companion = obj.get(f"{k}_str")
            if companion is not None and _is_full_precision_shadow(v, companion):
                continue
            if k in ephemeral_timing:
                continue
            if k in LP_DUAL_F64_FIELDS:
                continue
            yield from _raw_float_paths(
                v, f"{path}.{k}", integral_is_exact and companion is None
            )
    elif isinstance(obj, (list, tuple)):
        for i, v in enumerate(obj):
            yield from _raw_float_paths(v, f"{path}[{i}]", integral_is_exact)
    elif isinstance(obj, float) and not isinstance(obj, bool):
        if obj.is_integer() and integral_is_exact:
            return
        yield path


def _check_raw_float64(witness: dict, name: str) -> None:
    """Guard the single point where a witness is written.

    DEFAULT IS NOW `warn`, not off. The ratchet backlog it was staged behind
    has cleared — `witness_raw_float64_audit.py --strict` reports 0 NEW and 0
    REGRESSED and exits 0 — so a producer that starts emitting raw float64
    should say so at the moment it does it, not a CI run later.

    `warn` and not `raise`, deliberately: ~1580 baseline witnesses still carry
    float64 from before the ratchet, and defaulting to `raise` would break
    every one of their producers on re-run for a debt they are not adding to.
    The audit gate is what ENFORCES (it fails CI on any new or regressed file);
    this is what LOCATES, printing the exact JSON paths at the producer.

      QOU_WITNESS_STRICT_FLOAT64=1     raise — use in CI and when draining
      QOU_WITNESS_STRICT_FLOAT64=warn  print to stderr (the default)
      QOU_WITNESS_STRICT_FLOAT64=0     silence entirely
    """
    mode = os.environ.get("QOU_WITNESS_STRICT_FLOAT64", "warn").strip().lower()
    if mode in ("0", "off", "false"):
        return
    if mode == "":
        mode = "warn"
    paths = list(_raw_float_paths(witness))
    if not paths:
        return
    head = ", ".join(paths[:8]) + (" …" if len(paths) > 8 else "")
    msg = (f"{name}: {len(paths)} raw float64 field(s) would enter the "
           f"witness — {head}. Carry mpmath.mpf from the source and "
           f"serialize with _precision.fmt; do NOT stringify the float.")
    if mode in ("warn", "warning"):
        print(f"⚠ raw-float64: {msg}", file=sys.stderr)
    else:
        raise ValueError(f"raw-float64 guard: {msg}")


# ── Non-finite guard (NaN / Infinity) ───────────────────────────────
#
# `json.dump` emits bare `NaN`, `Infinity` and `-Infinity` by default. **JSON
# has no such tokens** (RFC 8259 numbers are finite decimals), so a witness
# containing one is not valid JSON and a strict parser rejects the whole file.
# Python's own loader accepts them, which is why this goes unnoticed: the
# producer round-trips its own output happily and only a non-Python consumer
# discovers the file is unreadable.
#
# Found by the 2026-08-09 sweep: 25 witnesses under `computations/` fail
# `json.load(..., parse_constant=raise)` — 20 live and 5 deprecated.
#
# Same shape as the raw-float64 guard above, deliberately: `warn` by default
# so this is not a breaking change while the existing ones are re-run, `=1` to
# raise in CI and when fixing a producer.
#
#     QOU_WITNESS_STRICT_NONFINITE=warn   report offending paths (default)
#     QOU_WITNESS_STRICT_NONFINITE=1      raise ValueError
#     QOU_WITNESS_STRICT_NONFINITE=0      silence entirely
#
# The fix is NOT to stringify the NaN and move on. A NaN in a witness is
# normally a 0/0 or an empty reduction that the producer did not notice; decide
# what the value should be, or record it as null with a caveat saying why.

def _nonfinite_paths(obj, path=""):
    """Yield JSON paths of every NaN / +-Infinity float in `obj`."""
    if isinstance(obj, dict):
        for k, v in obj.items():
            yield from _nonfinite_paths(v, f"{path}.{k}")
    elif isinstance(obj, (list, tuple)):
        for i, v in enumerate(obj):
            yield from _nonfinite_paths(v, f"{path}[{i}]")
    elif isinstance(obj, float) and not isinstance(obj, bool):
        if obj != obj or obj in (float("inf"), float("-inf")):
            yield path


def _version_tuple(v: str) -> tuple:
    """Leading dotted-numeric prefix of a version string, for ordering.

    `"1.4.1" -> (1, 4, 1)`; `"0.11.1" -> (0, 11, 1)`. Stops at the first
    non-numeric component, so `"1.3.0rc2"` compares as `(1, 3)` — deliberately
    coarse. This decides only whether to PRINT a warning, so a tie on a
    pre-release suffix costs nothing, whereas guessing at PEP 440 ordering
    here would add a dependency and a new way to be wrong.
    """
    out: list[int] = []
    for part in str(v).split("."):
        digits = ""
        for ch in part:
            if not ch.isdigit():
                break
            digits += ch
        if not digits:
            break
        out.append(int(digits))
        if digits != part:
            break
    return tuple(out)


# Environment keys that are NOT versions and must never be ORDERED.
#
# `pyhecke_native_build` is `sha256(<compiled .so>)[:16]` — a content hash of
# the binary, not a version. Ordering it with `_version_tuple` is meaningless
# and the result depends on whether the hash happens to start with a digit:
#
#     _version_tuple("30fd920c241a54fa") == (30,)    # leading "30" parsed
#     _version_tuple("b843d058d29dcec6") == ()       # starts with a letter
#     () < (30,)  ->  reported as a DOWNGRADE
#
# Measured on real corpus pairs, the verdict is a coin flip:
#     b9cd89fd -> 0aaae203   "upgraded"
#     0aaae203 -> e114ae83   "downgraded"
#     fe19077e -> 30fd920c   "upgraded"
#
# And the committed corpus already carries FIVE distinct values across 811
# witnesses, all within 2026-08-22..24 — a Rust release build is not
# byte-reproducible across containers (embedded paths, link order), so this
# value legitimately changes on every rebuild. It is not a corpus constant.
#
# The consequence was not cosmetic. A false "downgraded" makes `save()` take
# the preserve path and KEEP THE OLD environment block, so a freshly computed
# witness silently carries the PREVIOUS container's build hash — roughly half
# the time, decided by a leading hex digit.
#
# A *changed* content hash is neither an upgrade nor a downgrade. A *missing*
# one is still provenance loss and is still caught, by `stripped` below.
# `platform` / `stdlib_only` / `note` are free text and get the same treatment.
_NON_ORDINAL_ENV_KEYS = frozenset({
    "pyhecke_native_build", "platform", "stdlib_only", "note",
})


def _environment_delta(old, new) -> dict:
    """Compare two `environment` blocks. Returns the four-way delta.

    Split out of `_check_environment_regression` so `save()` can ask the
    same question on the *preserve* path, where no write happens and the
    guard therefore never used to run at all.

    `weaker` is deliberately dominant: a block that both drops one library
    and adds another is treated as a regression, not a repair. Losing a
    recorded library is provenance damage whatever else came with it.
    """
    if not isinstance(old, dict) or not isinstance(new, dict):
        return {"stripped": [], "downgraded": [], "added": [], "upgraded": []}
    stripped = [k for k in old if k not in new]
    downgraded = [
        f"{k} {old[k]} -> {new[k]}"
        for k in old
        if k in new and old[k] != new[k]
        and k not in _NON_ORDINAL_ENV_KEYS
        and _version_tuple(new[k]) < _version_tuple(old[k])
    ]
    added = [k for k in new if k not in old]
    upgraded = [
        f"{k} {old[k]} -> {new[k]}"
        for k in old
        if k in new and old[k] != new[k]
        and k not in _NON_ORDINAL_ENV_KEYS
        and _version_tuple(new[k]) > _version_tuple(old[k])
    ]
    return {"stripped": stripped, "downgraded": downgraded,
            "added": added, "upgraded": upgraded}


def _environment_is_repair(old, new) -> bool:
    """True iff `new` is strictly STRONGER provenance than `old`.

    Strictly stronger = nothing dropped, nothing downgraded, and at least
    one library added or upgraded. That monotonicity is what makes it safe
    to write on the otherwise-preserve path: only upward moves write, so
    two containers alternating cannot ping-pong the file (the weaker one
    never writes), and a repair write is idempotent once applied.
    """
    d = _environment_delta(old, new)
    if d["stripped"] or d["downgraded"]:
        return False
    return bool(d["added"] or d["upgraded"])


def _check_environment_regression(witness: dict, existing, name: str,
                                  preserved: bool = False) -> None:
    """Warn when a re-run RECORDS LESS than the witness already on disk.

    The `environment` block is provenance: it says which libraries produced
    the numbers. Re-running a producer in a container that is missing one of
    them, or carrying an older version, silently rewrites that record — the
    numbers may be untouched while the file now claims they came from a
    weaker environment than they did.

    History (bean `qou-y0xk`). `rho-k-co-casimir-extended` was regenerated on
    convention D in a container lacking `scipy` and `clarabel` and carrying
    `mpmath 1.3.0` against the recorded `1.4.1`, and the stripped block was
    merged. The re-run with the environment restored changed **zero** physics
    fields — so the loss was pure provenance damage, which is exactly the kind
    that survives review: nothing looks wrong in the numbers. The same class
    was caught the same day on `derivation-chain-audit`, where an agent
    correctly declined to commit.

    WARN-ONLY, and deliberately so. A dropped library is sometimes legitimate
    (a producer stops using it) and only the agent can tell which case this
    is. What the check removes is the *silence*: the regression is now stated
    at write time rather than discovered in a diff, or not at all. Set
    `QOU_WITNESS_STRICT_ENV=error` to escalate, `off` to silence.
    """
    mode = os.environ.get("QOU_WITNESS_STRICT_ENV", "warn").strip().lower()
    if mode in ("0", "off", "false"):
        return
    if not isinstance(existing, dict):
        return
    old = existing.get("environment")
    new = witness.get("environment")
    if not isinstance(old, dict) or not isinstance(new, dict):
        return

    delta = _environment_delta(old, new)
    stripped, downgraded = delta["stripped"], delta["downgraded"]
    if not stripped and not downgraded:
        return

    bits = []
    if stripped:
        bits.append(f"dropped {', '.join(sorted(stripped))}")
    if downgraded:
        bits.append(f"downgraded {'; '.join(sorted(downgraded))}")

    if preserved:
        # Nothing was written: the payload matched, so the STRONGER on-disk
        # block was kept. Saying "rather than committing the weaker record"
        # here would describe a write that did not happen.
        msg = (f"{name}: this container would record LESS than the witness on "
               f"disk — {'; '.join(bits)}. The file was NOT modified and its "
               f"stronger environment block was kept. Nothing to commit; but "
               f"any OTHER witness you regenerate here will carry the weaker "
               f"record, so install the missing libraries before a batch run.")
    else:
        msg = (f"{name}: the environment block records LESS than the witness on "
               f"disk — {'; '.join(bits)}. If this container is simply missing a "
               f"library, install it and re-run rather than committing the "
               f"weaker record; the numbers can be identical while the provenance "
               f"silently degrades. If the producer genuinely stopped using it, "
               f"say so in the commit.")
    if mode in ("warn", "warning", ""):
        print(f"⚠ environment: {msg}", file=sys.stderr)
    else:
        raise ValueError(f"environment guard: {msg}")


def _check_nonfinite(witness: dict, name: str) -> None:
    """Guard the single point where a witness is written. See the note above."""
    mode = os.environ.get("QOU_WITNESS_STRICT_NONFINITE", "warn").strip().lower()
    if mode in ("0", "off", "false"):
        return
    if mode == "":
        mode = "warn"
    paths = list(_nonfinite_paths(witness))
    if not paths:
        return
    head = ", ".join(paths[:8]) + (" \u2026" if len(paths) > 8 else "")
    msg = (f"{name}: {len(paths)} non-finite value(s) (NaN/Infinity) would "
           f"enter the witness — {head}. JSON has no such token, so the file "
           f"will not parse under a strict loader. Decide the value or record "
           f"null with a caveat; do not stringify it and move on.")
    if mode in ("warn", "warning"):
        print(f"\u26a0 non-finite: {msg}", file=sys.stderr)
    else:
        raise ValueError(f"non-finite guard: {msg}")

#!/usr/bin/env python3
"""Measured-literal audit: value- and data-flow-based (companion to F22-F30).

`scripts/external-formula-ratchet.py` matches variable *names*, so renaming
`Q_alpha_AME_MeV` to `Q_alpha_exp_MeV` drains a hit while the AME2020 value
still feeds the half-life prediction. This ratchet follows the *value*.

What counts as a finding (class A, "measured input inside a prediction")
-----------------------------------------------------------------------
A SOURCE is a measured number:
  * a numeric literal (float or digit string inside arb("...")/mpf("...")) whose
    significant digits match a committed registry, each read where it lives:
    the non-exact rows of the NIST CODATA 2022 table (through the
    `qou_substrate.codata` reader), the PDG 2024 Listings export
    (library/pdg-2024/values.json), Planck 2018 (computations/data/planck2018.json),
    AME2020 values with >= 8 significant digits (computations/data/ame2020.json),
    and computations/data/measured-literal-supplement.json for PDG review values,
    superseded PDG 2022 values and IAU/IERS constants that no registry holds;
  * a subscript or .get() of a comparison-boundary dict (COMPARISON_BOUNDARY,
    EXP_BOUNDARY, EXPERIMENTAL*, PDG*, CODATA*, ame_by_za, ...) unless the key
    names a QOU value (qou_*, *_pred, *_derived, ...);
  * `codata("<quantity>")` / `value_str(...)` for a non-exact quantity;
  * a name imported from a measured-constants module, or with a measured
    suffix/prefix (`*_exp`, `*_pdg`, `*_codata`, `*_ame`, `*_obs`, ...);
  * a string literal naming an AME/NUBASE/CODATA/PDG data file.
Taint follows assignments, tuple unpacking, for-loops and comprehensions.

A taint stops at a COMPARISON: `a - b` or `a / b` where one side is measured and
the other is a non-constant model value, any `<`/`==`/... comparison, and any call
to a reporting/comparison helper (fmt, rel_pct, pull, sigma, add_assertion, ...).
A comparison result is "comparison-only" (class B) and never a finding by itself.

A SINK (finding) is one of
  FLOW    a measured value is an argument of a model function: a function of this
          file or of an imported project module whose body mixes that parameter
          with model quantities or passes it to another model function;
  MIX     a measured value is multiplied/added/raised together with a
          non-constant model quantity (or passed with one into a pure helper)
          and the result is not consumed by a comparison in the same statement;
  SELECT  a measured value, or a comparison against one, decides which arm is
          kept: a min/max/sorted key, an assignment to a select/best/lock/
          eliminate/survivor-named target, an `if` whose branch assigns a model
          value or `continue`/`break`s, or a conditional expression choosing
          between two model values.

Not findings: exact SI constants (c, h, e, k_B, N_A and every NIST "(exact)" row),
IAU nominal constants, mathematical constants, literals with too few digits,
values used only in comparisons, prints, tables or pass/fail checks.

The baseline `docs/audits/measured-literal-baseline.json` stores per-file counts of
FLOW/MIX/SELECT and a sha256 of RULES + registry inputs. It only drains:
`--check` fails on a new file, a grown count or a changed fingerprint;
`--write` refuses growth or a fingerprint change without `--admit "<reason>"`,
which is appended to `docs/audits/measured-literal-admissions.jsonl`.

Usage
  python3 scripts/measured-literal-audit.py              # WARN-ONLY (exit 0)
  python3 scripts/measured-literal-audit.py --list       # every finding, with line
  python3 scripts/measured-literal-audit.py --check      # strict, drain-only
  python3 scripts/measured-literal-audit.py --write [--admit "<reason>"]
  python3 scripts/measured-literal-audit.py --selftest
"""
from __future__ import annotations

import argparse
import ast
import contextlib
import hashlib
import io
import json
import re
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCAN_DIRS = ("computations/standard_model", "computations/nuclear")
BASELINE_REL = "docs/audits/measured-literal-baseline.json"
ADMIT_LEDGER_REL = "docs/audits/measured-literal-admissions.jsonl"
# Registries the literal matcher reads. None is copied: each is read where it is committed.
CODATA_TABLE_REL = "tools/qou-substrate/python/qou_substrate/data/allascii.txt"  # via qou_substrate.codata
CODATA_READER_DIR_REL = "tools/qou-substrate/python"
AME_REL = "computations/data/ame2020.json"
PDG_REL = "library/pdg-2024/values.json"
PLANCK_REL = "computations/data/planck2018.json"
SUPPLEMENT_REL = "computations/data/measured-literal-supplement.json"
IAU_REFERENCE_REL = "folio/references/iau2024.json"  # citation record only; values are in SUPPLEMENT_REL
# Where imported project modules are looked up (by dotted path, then by stem).
MODULE_DIRS = ("computations", "tools/qou-substrate/python")
KINDS = ("FLOW", "MIX", "SELECT", "EVADE")

# ─────────────────────────────── RULES ────────────────────────────────────
# Everything below is hashed into the baseline fingerprint: edit => --admit.
RULES: dict = {
    "min_sig_digits": 6,
    # A literal with at most this many significant digits (and not measured) is a plain
    # number (2, 0.5, 1e-3, 1000); a longer one is a QOU value and counts as model.
    "trivial_literal_max_digits": 4,
    "ame_min_sig_digits": 8,
    # Registry readers (load_registry). A value read from a registry needs a literal of at least
    # `registry_min_sig_digits` digits to match (or all of its digits when it has fewer). A value
    # with fewer than `registry_min_value_digits` digits is too short to tell apart from a plain
    # number and is skipped, unless its "<source>:<key>" is listed in `short_value_keys`.
    "registry_min_sig_digits": 6,
    "registry_min_value_digits": 5,
    "short_value_keys": [
        "PDG2024:n-mean-life", "Planck2018:H0", "Planck2018:omega_b_h2", "Planck2018:n_s",
        "PDG2024-review:f_K_pm_MeV",
    ],
    # PDG Listings rows of these kinds hold no central value (limits, ranges).
    "pdg_value_kinds": ["measured"],
    # AME2020 values shorter than ame_min_sig_digits that probes type anyway: key -> min digits.
    "ame_short_keys": {"H2.binding_energy_total_keV": 6},
    # Sections of the supplement data file: section -> (label prefix, "measured" | "nominal").
    "supplement_sections": {
        "pdg2024_reviews": ["PDG2024-review", "measured"],
        "pdg2022_superseded": ["PDG2022", "measured"],
        "iau_measured": ["IAU", "measured"],
        "iau_nominal": ["IAU-nominal", "nominal"],
    },
    # Defined values with no registry row: never a measured source.
    "nominal_exact": {
        "SI:hbar": "1.054571817e-34", "SI:hbar_c_MeV_fm": "197.3269804",
        "AME:u_C12": "12.000000",
    },
    "math_constants": {
        "pi": "3.14159265358979323846", "e": "2.71828182845904523536",
        "sqrt2": "1.41421356237309504880", "sqrt3": "1.73205080756887729353",
        "ln2": "0.69314718055994530942", "ln10": "2.30258509299404568402",
        "zeta3": "1.20205690315959428540", "euler_gamma": "0.57721566490153286061",
        "phi": "1.61803398874989484820", "catalan": "0.91596559417721901505",
        "pi2_6": "1.64493406684822643647", "2pi": "6.28318530717958647693",
        "1_pi": "0.31830988618379067154", "sqrt_pi": "1.77245385090551602730",
    },
    "measured_name_re": (
        r"(?:^|_)(exp|expt|exptl|experiment(?:al)?|meas|measured|obs|observed|empirical|"
        r"codata\d*|pdg\d*|ame\d*|nubase\d*|planck\d*|iers|nist)(?:_|$|\d)"
    ),
    # `exp_term`, `exp_arg` ... are exponentials, not experiments.
    "not_measured_name_re": (
        r"(?:^|_)exp_(term|arg|factor|series|neg|pos|kernel|decay|weight|part|sum|fn|func|"
        r"map|minus|plus|half|i|ix|it|x|y|z|q|theta|phi|sub|n)(?:_|$|\d)|exponent|expand|expans|explic|"
        r"^exp$|^_?[a-zA-Z]{1,2}_exp(?:_|$)|^exp\d|(?:^|_)(min|max|worst|best|largest|smallest)_obs|"
        r"(?:^|_)h(bar)?_planck|planck_(h|hbar|const\w*|length|mass|time|units?|scale)(?:_|$)"
    ),
    "boundary_dict_re": (
        r"(comparison_boundary|exp_boundary|^experimental|_experimental$|^exp_?(data|values|targets|"
        r"benchmarks|refs?)$|^ame_by_|^ame(2020)?_?(by|table|entries|data)|^codata(_table|_values)?$|"
        r"^pdg(_table|_values|\d+)?$|^nubase|^measured|^observ|^empirical)"
    ),
    # Boundary keys naming an SI-exact (2019) constant or conversion factor.
    "exact_key_re": (
        r"(hbar|h_bar|hbarc|planck_constant|speed_of_light|c_light|c_m_s|boltzmann|(^|_)k_?b(_|$)|avogadro|"
        r"elementary_charge|(^|_)e_charge|(^|_)exact(_|$)|gev2_?(pb|mb|fm2)|ev_per_j|j_per_ev|mev_per_amu_exact)"
    ),
    # Boundary keys naming the experiment's own set-up (baseline, beam energy, cuts):
    # conditions of the prediction, not constants of nature.
    "setup_key_re": (
        r"(baseline|(^|_)L_(m|km)$|sqrt_?s|(^|_)beam|(^|_)E\d*_(GeV|MeV)$|lumin|exposure|detector|kinematic|"
        r"(^|_)cut(_|$)|density_g_cm3|target_mass|run_time)"
    ),
    # Keys of a measured row that are identifiers or uncertainties, not measured values.
    "identifier_key_re": (
        r"^(z|n|a|element|el|symbol|name|label|nuclide|isotope|origin|unit|units|source|ref|reference|"
        r"citation|doi|note|comment|spin|parity|j|jp|jpi|ell|decay_mode|mode|beta_decay_type|key|id)$|"
        r"_estimated$|(^|_)(unc|uncert|uncertainty|err|error|sigma|sig|tol)(_|$)"
    ),
    # A key of ANY loaded table/witness that names a measured value (it crosses witnesses:
    # `w_qcd[...]["M_Z_anchor_GeV_85dps"]` is PDG M_Z exported by another probe).
    "measured_key_re": (
        r"(M_Z_anchor|(^|_)T0?_CMB(_|$)|(^|_)(exp|obs|measured|pdg\d*|codata\d*|ame\d*|nubase\d*|"
        r"planck\d*)(_|$))"
    ),
    "qou_key_re": r"(^qou_|_qou$|_qou_|_pred|predicted|derived|_model|_theory|_th$)",
    "data_file_re": r"(ame20\d\d|nubase|allascii|codata|pdg20\d\d|planck20\d\d)",
    "measured_module_re": (
        r"(^|\.)(codata\w*|experimental_constants|_constants_masses|nubase\w*|ame20\w*|pdg\w*|"
        r"planck\w*|iau\w*)$"
    ),
    # Names that are measured whatever module they come from (scipy.constants.G, ...).
    "measured_scipy_names": ["G", "gravitational_constant", "physical_constants", "value", "m_e", "m_p", "m_n",
                             "m_u", "electron_mass", "proton_mass", "neutron_mass", "alpha", "fine_structure",
                             "Rydberg", "mu_0", "epsilon_0", "u", "atomic_mass", "Avogadro_mass"],
    "measured_import_name_re": (
        r"^(M_(E|P|N|MU|TAU|PI\w*|K\w*|D|T|DEUTERON\w*|ALPHA|HE\w*)_MEV\w*|\w*_VALIDATION\w*|"
        r"Q_NEUTRON_MEV\w*|LAMBDA_BAR_PI_FM|U_MEV\w*|AME_\w+|ame_\w+|codata|value_str)$"
    ),
    # Targets that hold a comparison/uncertainty/status, never a model input.
    "comparison_name_re": (
        r"(?:^|_)(rel|dev|devs|deviation|err|errs|error|errors|diff|delta_rel|resid|residual|pull|pulls|"
        r"sigma|sig|nsigma|unc|uncert|uncertainty|tol|tolerance|pct|percent|ppm|ppb|chi|chi2|tension|"
        r"ratio_to|to_exp|vs_exp|over_exp|agree|agreement|ok|pass|passed|fail|failed|within|status|verdict|flag|match|"
        r"res|rad|chk|check|gap|distance|miss|score|report|row|rows|table|summary|msg|line|note|label|cell|witness|"
        r"payload|out|output|results?|record|checks?)(?:_|$|\d)"
    ),
    "status_name_re": (
        r"(?:^|_)(ok|pass|passed|fail|failed|status|verdict|flag|result|results|msg|message|label|"
        r"note|mark|tag|color|n|count|num|tally|agree|within|consistent|tension|good|bad|warn|"
        r"level|grade|reason|comment|text|line|row|rows|cell|checks?|best_rel|best_err|worst)(?:_|$|\d)"
    ),
    "select_name_re": (
        r"(select|eliminat|lock|chosen|choice|best|winner|surviv|kept|keep|viable|admissible|"
        r"accepted|rejected|preferred|picked)"
    ),
    "report_fn_re": (
        r"(fmt|format|print|report|emit|record|log|witness|assert|check|verify|compar|table|"
        r"summar|dump|write|repr|show|display|render|pull|pct|percent|"
        r"rel_?(dev|err|diff|error)|sigma|resid|tension|chi2|agree|deviation|ppm|ppb|score|"
        r"status|verdict|flag|nstr|to_str|tostr|_str$|^str$|latex|markdown|md_|_md$|row|cell)"
        r"|(?:^|_)(add|append|extend|insert|update|set|setdefault|put|register|ok|err)(?:_|$)"
    ),
    # Calls whose result is a comparison against their (measured) argument.
    "comparator_fn_re": (
        r"(pull|pct|percent|rel_?(dev|err|diff|error)|sigma|resid|tension|chi2|agree|deviation|ppm|ppb|"
        r"compar|score|close|isclose|within|contains|overlaps|ok$|^ok_|check|verify)"
    ),
    # Pure numeric wrappers/library calls: taint passes straight through.
    "library_modules": [
        "math", "cmath", "mpmath", "mp", "flint", "sympy", "sp", "numpy", "np", "fractions",
        "decimal", "statistics", "itertools", "functools", "operator", "builtins", "json", "re",
        "pathlib", "os", "sys", "time", "typing", "collections", "dataclasses", "argparse",
        "hashlib", "copy", "random", "scipy", "qou_substrate.precision", "_precision",
        "witness_base", "qou_substrate.witness", "_path_bridge",
    ],
    "transparent_fns": [
        "arb", "acb", "mpf", "mpc", "Decimal", "Fraction", "float", "int", "complex", "abs",
        "sqrt", "cbrt", "exp", "log", "log10", "ln", "sin", "cos", "tan", "atan", "atan2", "asin",
        "acos", "sinh", "cosh", "tanh", "asinh", "acosh", "atanh", "power", "pow", "fabs", "mid",
        "rad", "sum", "fsum", "fsum", "prod", "list", "tuple", "sorted", "reversed", "dict", "zip",
        "enumerate", "map", "filter", "next", "iter", "S", "Rational", "nsimplify", "N", "evalf",
        "mpmathify", "convert", "floor", "ceil", "round", "nint", "frac", "sign", "re", "im",
        "conj", "real", "imag", "hypot", "deepcopy", "copy", "range", "max", "min", "all", "any",
        "str", "repr", "format",
    ],
    "report_builtins": ["print", "len", "isinstance", "type", "id", "hash",
                        "bool", "open", "set", "frozenset", "vars", "getattr", "hasattr"],
    # Nuclide labels (Z, N, A of parent/daughter/...): integers that index a table row.
    "identifier_name_re": (
        r"(z|n|a|zz|nn|aa)(i|j|k|a|d|p|c|e|v|m|r|s|0|1|2)?(_lo|_hi|_par|_dau|_parent|_daughter|_core|_c|_d|_p|_v|_s|_i)?_?|"
        r"(Z|N|A)(_(par|dau|parent|daughter|core|lo|hi|i|d|p))?|mass_number|charge_number|neutron_number|proton_number|ell|spin|parity|nuc|nuclide"
    ),
    # Names that always hold a small exact number in these probes (one = mpf(1), ...).
    "const_names_re": (
        r"(zero|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|sixteen|hundred|thousand|"
        r"million|billion|half|third|quarter|sixth|ln2|ln10|pi|two_pi|four_pi|sqrt2|sqrt3)(_(m|a|mp|arb|q|f|r))?|"
        r"(MeV|GeV|keV|eV|TeV|fm|m|cm|km|s|ns|kg|g|J|K|pb|nb|mb|amu|u)_(to|per|in)_(MeV|GeV|keV|eV|TeV|fm|m|cm|km|s|ns|kg|g|J|K|pb|nb|mb|amu|u)"
    ),
}
# ──────────────────────────────────────────────────────────────────────────

_RX = {k: re.compile(v, re.I) for k, v in RULES.items() if k.endswith("_re")}
_NUM_STR_RE = re.compile(r"^\s*[-+]?(\d+\.\d*|\d*\.\d+|\d+)([eE][-+]?\d+)?\s*$")
_CONST_NAME_RE = re.compile(RULES["const_names_re"])
_IDENT_NAME_RE = re.compile(RULES["identifier_name_re"])
LIB_MODULES = set(RULES["library_modules"])
TRANSPARENT = set(RULES["transparent_fns"])
REPORT_BUILTINS = set(RULES["report_builtins"])


def sig_digits(lit: str) -> str:
    s = lit.strip().lstrip("+-").replace("_", "").replace(" ", "")
    mant = re.split(r"[eE]", s)[0].replace(".", "").lstrip("0")
    return mant.rstrip("0") or "0"


def _round_digits(d: str, n: int) -> str:
    if len(d) <= n:
        return d
    head = int(d[:n]) + (1 if int(d[n]) >= 5 else 0)
    return str(head).rstrip("0") or "0"


# ─────────────────────────── registry ─────────────────────────────────────
@dataclass
class Registry:
    measured: dict[str, tuple[str, int]] = field(default_factory=dict)  # digits -> (label, min)
    by_prefix: dict[str, list[tuple[str, str, int]]] = field(default_factory=dict)
    excluded: list[tuple[str, str]] = field(default_factory=list)  # (digits, label)
    exact_quantities: set[str] = field(default_factory=set)
    inputs_sha: str = ""

    def add(self, label: str, value: str, min_n: int) -> None:
        d = sig_digits(value)
        if len(d) < min(min_n, len(d)) or len(d) < 4:
            return
        self.measured.setdefault(d, (label, min_n))
        self.by_prefix.setdefault(d[:4], []).append((d, label, min_n))

    def lookup(self, lit: str) -> tuple[str, str] | None:
        """('A'|'C', label) for a literal that matches; None otherwise."""
        d = sig_digits(lit)
        if len(d) < 4:
            return None
        for ed, lab in self.excluded:
            n = len(d)
            if n >= 4 and (ed[:n] == d or _round_digits(ed, n) == d) and n >= min(len(ed), 5):
                return ("C", lab)
        for rd, lab, min_n in self.by_prefix.get(d[:4], []):
            n = len(d)
            if n < min(min_n, len(rd)):
                continue
            if n >= len(rd):
                if d == rd:
                    return ("A", lab)
            elif rd[:n] == d or _round_digits(rd, n) == d:
                return ("A", lab)
        return None


def _codata_reader():
    """The repo's NIST table reader, `qou_substrate.codata` (re-exported by computations/codata_table.py)."""
    d = str(ROOT / CODATA_READER_DIR_REL)
    if d not in sys.path:
        sys.path.insert(0, d)
    from qou_substrate import codata as reader  # noqa: E402
    return reader


def _add_registry_value(reg: Registry, label: str, value: str) -> None:
    d = sig_digits(value)
    if label in RULES["short_value_keys"]:
        reg.add(label, value, len(d))
    elif len(d) >= RULES["registry_min_value_digits"]:
        reg.add(label, value, RULES["registry_min_sig_digits"])


def _read_json(path: Path, h) -> dict | None:
    if not path.is_file():
        return None
    raw = path.read_bytes()
    h.update(path.name.encode() + b"\0" + raw)
    return json.loads(raw)


def load_registry(root: Path) -> Registry:
    reg = Registry()
    h = hashlib.sha256()
    tab = root / CODATA_TABLE_REL
    if tab.is_file():
        h.update(tab.read_bytes())
        # `table()` reads the committed file; `_parse_table(path)` lets the self-test pass its own.
        for e in _codata_reader()._parse_table(tab).values():
            if not e.has_uncertainty:
                reg.exact_quantities.add(e.quantity.lower())
                if len(sig_digits(e.value_str)) >= 4:
                    reg.excluded.append((sig_digits(e.value_str), f"CODATA-exact:{e.quantity}"))
            elif _NUM_STR_RE.match(e.value_str):
                reg.add(f"CODATA2022:{e.quantity}", e.value_str, RULES["min_sig_digits"])
    pdg = _read_json(root / PDG_REL, h) or {}
    for key, row in pdg.items():
        if isinstance(row, dict) and row.get("kind") in RULES["pdg_value_kinds"] \
                and _NUM_STR_RE.match(str(row.get("value") or "")):
            _add_registry_value(reg, f"PDG2024:{key}", str(row["value"]))
    planck = _read_json(root / PLANCK_REL, h) or {}
    for key, row in (planck.get("values") or {}).items():
        if row.get("kind", "measured") == "measured":
            _add_registry_value(reg, f"Planck2018:{key}", str(row["value"]))
    sup = _read_json(root / SUPPLEMENT_REL, h) or {}
    for section, (prefix, kind) in RULES["supplement_sections"].items():
        for key, row in ((sup.get(section) or {}).get("values") or {}).items():
            if kind == "nominal":
                reg.excluded.append((sig_digits(str(row["value"])), f"{prefix}:{key}"))
            else:
                _add_registry_value(reg, f"{prefix}:{key}", str(row["value"]))
    for lab, val in RULES["nominal_exact"].items():
        reg.excluded.append((sig_digits(val), lab))
    for lab, val in RULES["math_constants"].items():
        reg.excluded.append((sig_digits(val), f"math:{lab}"))
    ame = _read_json(root / AME_REL, h) or {}
    for e in ame.get("entries", []):
        for k in ("mass_excess_keV", "binding_energy_total_keV", "atomic_mass_micro_u",
                  "binding_energy_per_A_keV"):
            v = e.get(k)
            if isinstance(v, (int, float)) and not e.get(k.replace("_keV", "").replace("_micro_u", "") + "_estimated"):
                tag = f"{e.get('element')}{e.get('A')}.{k}"
                reg.add(f"AME2020:{tag}", repr(v), RULES["ame_short_keys"].get(tag, RULES["ame_min_sig_digits"]))
    reg.inputs_sha = h.hexdigest()
    return reg


def rules_fingerprint(reg: Registry) -> str:
    """sha256 of RULES, the registry inputs and this script's own analysis code: editing any
    of them is a rule change and needs `--write --admit`."""
    h = hashlib.sha256()
    h.update(json.dumps(RULES, sort_keys=True).encode())
    h.update(reg.inputs_sha.encode())
    src = Path(__file__).read_text(encoding="utf-8")
    marker = "# " + "\u2500" * 29 + " self-test"  # built, so the marker occurs once in the source
    h.update(src.split(marker)[0].encode())  # the self-test section may change freely
    return h.hexdigest()


# ──────────────────────────── analysis ────────────────────────────────────
@dataclass(frozen=True)
class Val:
    labels: frozenset = frozenset()  # provenance of measured inputs carried
    cmp: frozenset = frozenset()     # labels of measured values this is a comparison against
    const: bool = False              # built only from literals / exact constants
    mixes: tuple = ()                # pending MIX events (line, detail)
    contam: bool = False             # labels survive only as contamination of a model value
    bare: bool = False               # a direct reference to a source (name, subscript, arb(x))

    @property
    def tainted(self) -> bool:
        return bool(self.labels)

    @property
    def pure(self) -> bool:
        """Carries a measured value that has not yet entered model arithmetic."""
        return bool(self.labels) and not self.contam


VS = "~vs-model"  # marker in Val.cmp: the comparison is model-vs-measurement
CLEAN = Val()
CONST = Val(const=True)


def _union(vals: list[Val]) -> Val:
    labels = frozenset().union(*[v.labels for v in vals]) if vals else frozenset()
    tainted = [v for v in vals if v.tainted]
    return Val(labels, frozenset().union(*[v.cmp for v in vals]) if vals else frozenset(),
               all(v.const for v in vals) if vals else True,
               tuple(m for v in vals for m in v.mixes), bool(tainted) and all(v.contam for v in tainted))


_FOLD_WRAPPERS = {"arb", "mpf", "Decimal", "Fraction", "int", "float", "mpmathify", "Rational", "S", "Integer"}


def _fold(e: ast.AST, depth: int = 0):
    """Exact value of a literal-only numeric expression, else None."""
    from fractions import Fraction
    if depth > 12:
        return None
    if isinstance(e, ast.Constant) and not isinstance(e.value, bool):
        if isinstance(e.value, int):
            return Fraction(e.value)
        if isinstance(e.value, (float, str)) and _NUM_STR_RE.match(str(e.value)):
            try:
                return Fraction(str(e.value).strip())
            except (ValueError, ZeroDivisionError):
                return None
        return None
    if isinstance(e, ast.UnaryOp) and isinstance(e.op, (ast.USub, ast.UAdd)):
        v = _fold(e.operand, depth + 1)
        return None if v is None else (-v if isinstance(e.op, ast.USub) else v)
    if isinstance(e, ast.Call) and _simple_name(e.func) in _FOLD_WRAPPERS and not e.keywords:
        vals = [_fold(a, depth + 1) for a in e.args]
        if len(vals) == 1 and vals[0] is not None:
            return vals[0]
        if len(vals) == 2 and None not in vals and vals[1] != 0:
            return vals[0] / vals[1]
        return None
    if isinstance(e, ast.BinOp):
        a, b = _fold(e.left, depth + 1), _fold(e.right, depth + 1)
        if a is None or b is None:
            return None
        try:
            if isinstance(e.op, ast.Add):
                return a + b
            if isinstance(e.op, ast.Sub):
                return a - b
            if isinstance(e.op, ast.Mult):
                return a * b
            if isinstance(e.op, ast.Div):
                return a / b if b != 0 else None
            if isinstance(e.op, ast.Pow) and b.denominator == 1 and abs(b.numerator) <= 40:
                return a ** int(b.numerator)
        except (OverflowError, ZeroDivisionError):
            return None
    return None


_CONVERTER_RE = re.compile(r"^_?(arb|acb|mpf|mpc|mpmathify|decimal|Decimal|fraction|Fraction|float|int|str|"
                           r"\w*_from_\w+|to_\w+|\w*mpf\w*|\w*arb\w*|_?val|parse\w*|load\w*|get)$")


def _is_data_expr(e: ast.AST | None, depth: int = 0) -> bool:
    """A literal, a lookup, or a type conversion of one: data, not a computation."""
    if e is None or depth > 6:
        return False
    if isinstance(e, (ast.Constant, ast.Name, ast.Attribute, ast.Subscript)):
        return True
    if isinstance(e, ast.UnaryOp) and isinstance(e.op, (ast.USub, ast.UAdd)):
        return _is_data_expr(e.operand, depth + 1)
    if isinstance(e, ast.Call) and _CONVERTER_RE.match(_simple_name(e.func)):
        return all(_is_data_expr(a, depth + 1) for a in e.args) or not e.args
    return False


def _terminating_decimal(v) -> str | None:
    if v is None or v == 0:
        return None
    d = v.denominator
    for p in (2, 5):
        while d % p == 0:
            d //= p
    if d != 1:
        return None
    from decimal import Decimal, getcontext
    getcontext().prec = 40
    s = format(Decimal(v.numerator) / Decimal(v.denominator), "f")
    return s if len(sig_digits(s)) <= 20 else None


def _simple_name(fn: ast.AST) -> str:
    if isinstance(fn, ast.Name):
        return fn.id
    if isinstance(fn, ast.Attribute):
        return fn.attr
    return ""


def _target_names(t: ast.AST) -> list[str]:
    return [n.id for n in ast.walk(t) if isinstance(n, ast.Name)]


def _is_measured_name(name: str) -> bool:
    return bool(_RX["measured_name_re"].search(name)) and not _RX["not_measured_name_re"].search(name) \
        and not _RX["comparison_name_re"].search(name)


class ModuleIndex:
    """Resolve imported project modules to source files and classify their functions."""

    def __init__(self, root: Path, reg: Registry):
        self.root, self.reg = root, reg
        self._by_stem: dict[str, Path] | None = None
        self._trees: dict[Path, ast.Module | None] = {}
        self._cls: dict[tuple, str] = {}
        self.meta: dict[int, tuple] = {}  # id(tree) -> (funcs, imports, module aliases, tree)
        self._inprogress: set[tuple] = set()

    def _stem_index(self) -> dict[str, Path]:
        if self._by_stem is None:
            self._by_stem = {}
            for d in MODULE_DIRS:
                base = self.root / d
                if base.is_dir():
                    for p in sorted(base.rglob("*.py")):
                        if "_deprecated" in p.parts or "node_modules" in p.parts:
                            continue
                        self._by_stem.setdefault(p.stem, p)
            for d in SCAN_DIRS:  # scan dirs win on a stem clash
                for p in sorted((self.root / d).glob("*.py")):
                    self._by_stem[p.stem] = p
        return self._by_stem

    def resolve(self, module: str) -> Path | None:
        for d in MODULE_DIRS:
            p = self.root / d / (module.replace(".", "/") + ".py")
            if p.is_file():
                return p
        return self._stem_index().get(module.split(".")[-1])

    def tree(self, p: Path) -> ast.Module | None:
        if p not in self._trees:
            try:
                self._trees[p] = ast.parse(p.read_text(encoding="utf-8", errors="ignore"))
            except (SyntaxError, ValueError):
                self._trees[p] = None
        return self._trees[p]

    def classify(self, p: Path, fname: str, argpos: int | None, kw: str | None) -> str:
        """'model' | 'transparent' | 'report' for a measured value passed at that slot."""
        key = (p, fname, argpos, kw)
        if key in self._cls:
            return self._cls[key]
        if key in self._inprogress:
            return "transparent"
        tree = self.tree(p)
        if tree is None:
            return "transparent"
        fn = next((n for n in tree.body if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef)) and n.name == fname), None)
        if fn is None:
            return "transparent"
        self._inprogress.add(key)
        try:
            res = FileAnalyzer(tree, self.reg, self, p, quiet=True).classify_function(fn, argpos, kw)
        finally:
            self._inprogress.discard(key)
        self._cls[key] = res
        return res


@dataclass
class Finding:
    kind: str
    line: int
    detail: str
    sources: tuple


class FileAnalyzer:
    def __init__(self, tree: ast.Module, reg: Registry, index: ModuleIndex, path: Path, quiet: bool = False):
        self.tree, self.reg, self.index, self.path, self.quiet = tree, reg, index, path, quiet
        self.findings: dict[tuple[str, int], Finding] = {}
        self.ratio_ctx: set[int] = set()
        meta = index.meta.get(id(tree))
        if meta is None:
            funcs: dict[str, ast.AST] = {}
            imports: dict[str, tuple[str, str]] = {}  # local name -> (module, name)
            aliases: dict[str, str] = {}              # local name -> module
            for n in ast.walk(tree):
                if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef)):
                    funcs.setdefault(n.name, n)
                elif isinstance(n, ast.ImportFrom) and n.module:
                    for a in n.names:
                        imports[a.asname or a.name] = (n.module, a.name)
                elif isinstance(n, ast.Import):
                    for a in n.names:
                        aliases[a.asname or a.name.split(".")[0]] = a.name
            meta = index.meta[id(tree)] = (funcs, imports, aliases, tree)
        self.funcs, self.imports, self.module_aliases = meta[0], meta[1], meta[2]
        # sink state for classify_function
        self._probe_label: str | None = None
        self._probe_hit = False
        self._returns: list[Val] = []

    # ── findings ──
    def add(self, kind: str, node: ast.AST, detail: str, v: Val) -> None:
        if self._probe_label is not None:
            if self._probe_label in v.labels or (self._probe_label in v.cmp and (kind != "SELECT" or VS in v.cmp)):
                self._probe_hit = True
            return
        if self.quiet:
            return
        key = (kind, getattr(node, "lineno", 0))
        if key not in self.findings:
            self.findings[key] = Finding(kind, key[1], detail, tuple(sorted((v.labels | v.cmp) - {VS}))[:4])

    # ── sources ──
    def literal_source(self, s: str, node: ast.AST) -> Val:
        if not _NUM_STR_RE.match(s):
            return CONST
        m = self.reg.lookup(s)
        if m and m[0] == "A":
            return Val(frozenset({f"LIT:{m[1]}"}), bare=True)
        if m or len(sig_digits(s)) <= RULES["trivial_literal_max_digits"]:
            return CONST
        return CLEAN  # a many-digit number that is not measured: a QOU value (q0, a closed form, ...)

    def is_boundary_name(self, name: str) -> bool:
        return bool(_RX["boundary_dict_re"].search(name))

    def boundary_key_val(self, base: str, key: ast.AST | None) -> Val:
        if isinstance(key, ast.Constant) and isinstance(key.value, str):
            if _RX["qou_key_re"].search(key.value):
                return CLEAN
            if _RX["exact_key_re"].search(key.value) or _RX["setup_key_re"].search(key.value):
                return CONST
            if _RX["identifier_key_re"].search(key.value):
                return CLEAN
            return Val(frozenset({f"BOUNDARY:{base}[{key.value}]"}), bare=True)
        return Val(frozenset({f"BOUNDARY:{base}[*]"}), bare=True)

    # ── expressions ──
    def ev(self, e: ast.AST | None, env: dict[str, Val]) -> Val:
        if e is None:
            return CONST
        m = getattr(self, "ev_" + type(e).__name__, None)
        if m is not None:
            return m(e, env)
        return _union([self.ev(c, env) for c in ast.iter_child_nodes(e) if isinstance(c, ast.expr)])

    def ev_Constant(self, e: ast.Constant, env) -> Val:
        if isinstance(e.value, bool) or e.value is None:
            return CONST
        if isinstance(e.value, float):
            return self.literal_source(repr(e.value), e)
        if isinstance(e.value, int):
            return self.literal_source(str(e.value), e) if abs(e.value) >= 100000 else CONST
        if isinstance(e.value, str):
            if _RX["data_file_re"].search(e.value) and " " not in e.value and len(e.value) < 200 \
                    and e.value.endswith((".json", ".txt", ".csv", ".dat", ".mas20", ".tsv")):
                return Val(frozenset({f"FILE:{e.value[-60:]}"}))
            return self.literal_source(e.value, e)
        return CONST

    def ev_JoinedStr(self, e, env) -> Val:
        for v in e.values:
            if isinstance(v, ast.FormattedValue):
                self.ev(v.value, env)  # still visit calls inside
        return CLEAN

    def ev_Name(self, e: ast.Name, env) -> Val:
        if _CONST_NAME_RE.fullmatch(e.id) or _IDENT_NAME_RE.fullmatch(e.id):
            return CONST
        if e.id in env:
            v = env[e.id]
            return Val(v.labels, v.cmp, v.const, (), v.contam, v.pure)
        if e.id in self.imports:
            mod, orig = self.imports[e.id]
            if _RX["measured_module_re"].search(mod) or _RX["measured_import_name_re"].search(orig) or \
                    (mod == "scipy.constants" and orig in RULES["measured_scipy_names"]):
                return Val(frozenset({f"IMPORT:{mod}.{orig}"}), bare=True)
        if self.is_boundary_name(e.id):
            return Val(frozenset({f"BOUNDARY:{e.id}"}), bare=True)
        if _is_measured_name(e.id) and e.id not in self.funcs:
            return Val(frozenset({f"NAME:{e.id}"}), bare=True)
        if e.id in self.funcs or e.id in REPORT_BUILTINS or e.id in TRANSPARENT or e.id in self.module_aliases:
            return CONST  # a function / module / type reference, not a number
        if e.id in self.imports and self.imports[e.id][0].split(".")[0] in LIB_MODULES:
            return CONST
        if re.fullmatch(r"(HBAR\w*|C_LIGHT\w*|PI|TAU|TWO_PI|E_CHARGE\w*|K_B\w*|N_A\w*|C_M_S|C_FM_S|hbar\w*|c_fm_s|c_m_s)", e.id):
            return CONST
        return CLEAN

    def ev_Attribute(self, e: ast.Attribute, env) -> Val:
        base = self.ev(e.value, env)
        if base.tainted or base.cmp:
            return base
        if isinstance(e.value, ast.Name) and e.value.id in self.module_aliases:
            mod = self.module_aliases[e.value.id]
            if _RX["measured_module_re"].search(mod) or _RX["measured_import_name_re"].search(e.attr) or \
                    (mod == "scipy.constants" and e.attr in RULES["measured_scipy_names"]):
                return Val(frozenset({f"IMPORT:{mod}.{e.attr}"}), bare=True)
            return CONST if e.attr in ("pi", "e", "euler", "inf", "nan") else CLEAN
        if isinstance(e.value, ast.Name) and self.imports.get(e.value.id) == ("scipy", "constants") \
                and e.attr in RULES["measured_scipy_names"]:
            return Val(frozenset({f"IMPORT:scipy.constants.{e.attr}"}), bare=True)
        if _is_measured_name(e.attr):
            return Val(frozenset({f"ATTR:{e.attr}"}), bare=True)
        return Val(const=base.const) if base.const else CLEAN

    def ev_Subscript(self, e: ast.Subscript, env) -> Val:
        if isinstance(e.value, ast.Name) and self.is_boundary_name(e.value.id):
            return self.boundary_key_val(e.value.id, e.slice)
        # Nested reads such as BOUNDARY["datasets"]["codata"]["planck_mass_GeV"]: walk
        # down to the root name and judge the read by its leaf key, so that a measured
        # value cannot hide behind a generic first key ("datasets").
        chain, root = [e.slice], e.value
        while isinstance(root, ast.Subscript):
            chain.append(root.slice)
            root = root.value
        if isinstance(root, ast.Name) and self.is_boundary_name(root.id):
            path = "".join(f"[{k.value}]" for k in reversed(chain[1:])
                           if isinstance(k, ast.Constant) and isinstance(k.value, str))
            return self.boundary_key_val(root.id + path, e.slice)
        base = self.ev(e.value, env)
        idx = self.ev(e.slice, env)
        if isinstance(e.slice, ast.Constant) and isinstance(e.slice.value, str):
            k = e.slice.value
            if base.tainted and (_RX["qou_key_re"].search(k) or _RX["identifier_key_re"].search(k)):
                return CLEAN
            if not base.tainted and _RX["measured_key_re"].search(k) and not _RX["qou_key_re"].search(k) \
                    and not _RX["identifier_key_re"].search(k) and not _RX["exact_key_re"].search(k):
                return Val(frozenset({f"KEY:{k}"}), bare=True)
        return Val(base.labels, base.cmp, base.const and idx.const, base.mixes, base.contam, base.bare)

    def ev_BinOp(self, e: ast.BinOp, env) -> Val:
        L, R = self.ev(e.left, env), self.ev(e.right, env)
        if L.const and R.const and isinstance(e.op, (ast.Div, ast.Mult)):
            # `mp.mpf(6736) / mp.mpf(100)` is Planck H0 = 67.36 written as a rational.
            dec = _terminating_decimal(_fold(e))
            if dec is not None:
                v = self.literal_source(dec, e)
                if v.tainted:
                    return v
        if L.cmp or R.cmp:
            return Val(frozenset(), L.cmp | R.cmp | L.labels | R.labels, False, L.mixes + R.mixes)
        lp, rp = L.pure, R.pure
        if isinstance(e.op, ast.Div) and any(x.startswith("FILE:") for x in (L.labels | R.labels)):
            return _union([L, R])  # pathlib join
        if lp != rp:
            t, o = (L, R) if lp else (R, L)
            model_other = not o.const and not o.cmp
            if isinstance(e.op, ast.Div) and model_other and t.bare and id(e) in self.ratio_ctx:
                return Val(frozenset(), t.labels | o.cmp | {VS}, False, o.mixes)  # ratio pred/exp or exp/pred
            if isinstance(e.op, ast.Sub) and model_other and not t.mixes and t.bare:
                return Val(frozenset(), t.labels | o.cmp | {VS}, False, o.mixes)  # residual pred - exp
            if model_other and isinstance(e.op, (ast.Add, ast.Sub, ast.Mult, ast.Pow, ast.Div, ast.FloorDiv, ast.MatMult)):
                mix = ((e.lineno, f"{type(e.op).__name__} with model value"),)
                return Val(L.labels | R.labels, frozenset(), False, L.mixes + R.mixes + mix, True)
        return _union([L, R])

    def ev_UnaryOp(self, e, env) -> Val:
        return self.ev(e.operand, env)

    def ev_BoolOp(self, e, env) -> Val:
        return _union([self.ev(v, env) for v in e.values])

    def ev_Compare(self, e: ast.Compare, env) -> Val:
        vs = [self.ev(e.left, env)] + [self.ev(c, env) for c in e.comparators]
        if all(isinstance(op, (ast.Is, ast.IsNot, ast.In, ast.NotIn)) for op in e.ops):
            return CLEAN  # presence / membership test, not a value comparison
        if any(v.pure or v.cmp for v in vs):
            c = frozenset().union(*[v.labels | v.cmp for v in vs])
            if any(v.pure for v in vs) and any(not v.pure and not v.const and not v.cmp for v in vs) \
                    and not all(isinstance(op, (ast.Eq, ast.NotEq)) for op in e.ops):
                c |= {VS}  # an ordering/tolerance test of a model value against a measurement
            return Val(frozenset(), c, False, ())
        return Val(const=all(v.const for v in vs))

    def ev_IfExp(self, e: ast.IfExp, env) -> Val:
        t = self.ev(e.test, env)
        a, b = self.ev(e.body, env), self.ev(e.orelse, env)
        if VS in t.cmp and not (a.const and b.const) and not self._is_status_value(e.body) \
                and not self._is_status_value(e.orelse):
            self.add("SELECT", e, "conditional expression picks a value by a measured comparison", t)
        return _union([a, b])

    def _bind_comprehension(self, gens, env) -> dict[str, Val]:
        env = dict(env)
        for g in gens:
            it = self.ev(g.iter, env)
            v = Val(it.labels, frozenset(), it.const or self._is_range(g.iter), (), it.contam)
            for nm in _target_names(g.target):
                env[nm] = v
            for nm in self._item_key_names(g.iter, g.target):
                env[nm] = CLEAN
            for cond in g.ifs:
                c = self.ev(cond, env)
                if VS in c.cmp:
                    self.add("SELECT", cond, "comprehension filters arms by a measured comparison", c)
        return env

    def ev_ListComp(self, e, env) -> Val:
        return self.ev(e.elt, self._bind_comprehension(e.generators, env))

    ev_SetComp = ev_ListComp
    ev_GeneratorExp = ev_ListComp

    def ev_DictComp(self, e, env) -> Val:
        env2 = self._bind_comprehension(e.generators, env)
        return _union([self.ev(e.key, env2), self.ev(e.value, env2)])

    def ev_Lambda(self, e: ast.Lambda, env) -> Val:
        env2 = dict(env)
        for a in e.args.args:
            env2[a.arg] = CLEAN
        return self.ev(e.body, env2)

    def ev_List(self, e, env) -> Val:
        return _union([self.ev(x, env) for x in e.elts]) if e.elts else CLEAN

    ev_Set = ev_List

    def ev_Dict(self, e: ast.Dict, env) -> Val:
        vals = []
        for k, v in zip(e.keys, e.values):
            if isinstance(k, ast.Constant) and isinstance(k.value, str) and _RX["qou_key_re"].search(k.value):
                self.ev(v, env)
                continue
            vals.append(self.ev(v, env))
        return _union(vals) if vals else CLEAN  # an empty dict is filled later

    @staticmethod
    def _is_decision(node: ast.AST) -> bool:
        """The assigned value is a verdict or a pick (bool test, all/any, min/max, ternary), not a residual."""
        v = getattr(node, "value", None)
        if isinstance(v, (ast.Compare, ast.BoolOp, ast.IfExp)) or (isinstance(v, ast.UnaryOp) and isinstance(v.op, ast.Not)):
            return True
        return isinstance(v, ast.Call) and _simple_name(v.func) in ("all", "any", "bool", "min", "max", "sorted", "next")

    @staticmethod
    def _item_key_names(it: ast.AST, target: ast.AST) -> list[str]:
        """`for k, v in d.items()` / `sorted(d.items())` / `enumerate(x)`: k is an identifier."""
        while isinstance(it, ast.Call) and _simple_name(it.func) in ("sorted", "list", "reversed") and it.args:
            it = it.args[0]
        if isinstance(it, ast.Call) and _simple_name(it.func) in ("items", "enumerate") and \
                isinstance(target, ast.Tuple) and len(target.elts) == 2:
            return _target_names(target.elts[0])
        return []

    def _is_range(self, it: ast.AST) -> bool:
        return isinstance(it, ast.Call) and _simple_name(it.func) in ("range", "enumerate") and \
            isinstance(it.func, ast.Name) and _simple_name(it.func) == "range"

    @staticmethod
    def _is_status_value(e: ast.AST | None) -> bool:
        return e is None or (isinstance(e, ast.Constant) and not isinstance(e.value, (int, float))) or \
            isinstance(e, ast.JoinedStr) or (isinstance(e, ast.Constant) and isinstance(e.value, bool))

    # ── calls ──
    def call_kind(self, e: ast.Call) -> tuple[str, tuple | None]:
        """('source'|'report'|'transparent'|'local'|'imported'|'method', info)."""
        f = e.func
        name = _simple_name(f)
        if isinstance(f, ast.Name):
            if name in self.imports:
                mod, orig = self.imports[name]
                if _RX["measured_module_re"].search(mod) or _RX["measured_import_name_re"].search(orig):
                    return ("source", (f"IMPORT:{mod}.{orig}",))
                if name in TRANSPARENT and mod.split(".")[0] in LIB_MODULES | {"mpmath", "flint"}:
                    return ("transparent", None)
                if _RX["report_fn_re"].search(orig):
                    return ("report", None)
                if mod.split(".")[0] in LIB_MODULES or mod in LIB_MODULES:
                    return ("transparent", None)
                p = self.index.resolve(mod)
                return ("imported", (p, orig)) if p else ("transparent", None)
            if name in REPORT_BUILTINS:
                return ("report", None)
            if name in self.funcs:
                if _RX["report_fn_re"].search(name):
                    return ("report", None)
                return ("local", (name,))
            if name in TRANSPARENT:
                return ("transparent", None)
            if _RX["report_fn_re"].search(name):
                return ("report", None)
            return ("transparent", None)
        if isinstance(f, ast.Attribute):
            if isinstance(f.value, ast.Name) and f.value.id in self.module_aliases and \
                    self.module_aliases[f.value.id] == "scipy.constants" and name in RULES["measured_scipy_names"]:
                return ("source", (f"IMPORT:scipy.constants.{name}",))
            if isinstance(f.value, ast.Name) and f.value.id not in self.module_aliases and f.value.id in self.imports \
                    and self.imports[f.value.id][0].split(".")[0] in LIB_MODULES:
                return ("report" if _RX["report_fn_re"].search(name) and name not in TRANSPARENT else "transparent", None)
            if isinstance(f.value, ast.Name) and f.value.id in self.module_aliases:
                mod = self.module_aliases[f.value.id]
                if _RX["measured_module_re"].search(mod):
                    return ("source", (f"IMPORT:{mod}.{name}",))
                if mod.split(".")[0] in LIB_MODULES or mod in LIB_MODULES:
                    return ("report" if _RX["report_fn_re"].search(name) and name not in TRANSPARENT else "transparent", None)
                p = self.index.resolve(mod)
                if p and not _RX["report_fn_re"].search(name):
                    return ("imported", (p, name))
            if _RX["report_fn_re"].search(name) or name in ("get", "items", "keys", "values", "pop", "copy", "index",
                                                             "count", "join", "split", "strip", "startswith", "endswith",
                                                             "encode", "decode", "lower", "upper", "replace"):
                return ("report" if name not in ("get", "items", "values", "pop", "copy") else "method", None)
            return ("method", None)
        return ("transparent", None)

    def ev_Call(self, e: ast.Call, env) -> Val:
        name = _simple_name(e.func)
        # codata("quantity") / value_str("quantity")
        if name in ("codata", "value_str", "_codata") and e.args and isinstance(e.args[0], ast.Constant) \
                and isinstance(e.args[0].value, str):
            q = e.args[0].value.lower()
            return CONST if q in self.reg.exact_quantities else Val(frozenset({f"CODATA:{e.args[0].value}"}), bare=True)
        args = list(e.args) + [k.value for k in e.keywords]
        avals = [self.ev(a, env) for a in args]
        if name in ("min", "max", "sorted") and isinstance(e.func, ast.Name):
            for k in e.keywords:
                if k.arg == "key":
                    kv = self.ev(k.value, env)
                    if VS in kv.cmp or kv.pure:
                        self.add("SELECT", e, f"{name}() key ranks arms by a measured value", kv)
        if name == "abs" and len(e.args) == 1 and isinstance(e.args[0], ast.BinOp) and isinstance(e.args[0].op, ast.Sub) \
                and (avals[0].tainted or avals[0].cmp):
            return Val(frozenset(), avals[0].labels | avals[0].cmp | {VS})  # |a - b| is a residual
        kind, info = self.call_kind(e)
        if kind == "source":
            return Val(frozenset(info), bare=True)
        if kind == "report":
            if _RX["comparator_fn_re"].search(name) and any(v.pure or v.cmp for v in avals):
                c = frozenset().union(*[v.labels | v.cmp for v in avals])
                if any(v.pure for v in avals) and any(not v.pure and not v.const for v in avals):
                    c |= {VS}
                return Val(frozenset(), c, False, ())
            passed = frozenset().union(*[v.cmp for v in avals]) if avals else frozenset()
            if passed:
                return Val(frozenset(), passed)
            return CONST if name in REPORT_BUILTINS else CLEAN  # len()/print() vs a helper's return value
        recv = self.ev(e.func.value, env) if isinstance(e.func, ast.Attribute) else CONST
        if kind == "method":
            if name in ("get", "pop") and isinstance(e.func, ast.Attribute) and isinstance(e.func.value, ast.Name) \
                    and self.is_boundary_name(e.func.value.id):
                return self.boundary_key_val(e.func.value.id, e.args[0] if e.args else None)
            if name in ("get", "pop", "items", "values", "copy") and recv.tainted and e.args and \
                    isinstance(e.args[0], ast.Constant) and isinstance(e.args[0].value, str) and \
                    _RX["qou_key_re"].search(e.args[0].value):
                return CLEAN
            return self._transparent(e, [recv] + avals, args=[getattr(e.func, "value", None)] + args)
        if kind in ("local", "imported"):
            hits = []
            for i, (a, v) in enumerate(zip(args, avals)):
                if not v.pure or v.cmp:
                    continue
                pos = i if i < len(e.args) else None
                kw = None if pos is not None else e.keywords[i - len(e.args)].arg
                if isinstance(args[i], ast.Starred):
                    pos = None
                if kind == "local":
                    cls = self._classify_local(info[0], pos, kw)
                else:
                    cls = self.index.classify(info[0], info[1], pos, kw)
                if cls == "model":
                    hits.append(v)
                elif cls == "report":
                    avals[i] = Val(frozenset(), v.labels)
            if hits:
                v = _union(hits)
                self.add("FLOW", e, f"measured value passed to model function {name}()", v)
                return Val(_union(avals).labels, contam=True)  # the prediction is now contaminated
            r = self._transparent(e, avals, args=args)
            return r if r.tainted or r.cmp else CLEAN  # a project function returns a model value
        return self._transparent(e, avals, args=args)

    def _transparent(self, e: ast.Call, avals: list[Val], args) -> Val:
        if any(v.cmp for v in avals):
            return Val(frozenset(), frozenset().union(*[v.labels | v.cmp for v in avals]))
        if any(v.pure for v in avals) and any(not v.pure and not v.const for v in avals):
            mix = ((e.lineno, f"{_simple_name(e.func)}() combines measured and model values"),)
            u = _union(avals)
            return Val(u.labels, frozenset(), False, u.mixes + mix, True)
        if len(avals) == 1 or (avals and sum(1 for v in avals if not v.const) == 1):
            nz = [v for v in avals if not v.const] or avals
            r = nz[0] if not any(v.mixes for v in avals) else _union(avals)
        else:
            r = _union(avals) if avals else CLEAN
        if r.const and _simple_name(e.func) not in TRANSPARENT:
            # json.loads(path.read_text()), evaluator(...): data or model output, not a plain number
            return Val(r.labels, r.cmp, False, r.mixes, r.contam, r.bare)
        return r

    # ── local function classification ──
    def _classify_local(self, fname: str, pos: int | None, kw: str | None) -> str:
        if self.quiet and self._probe_label is not None:
            pass
        return self.index._cls.get((self.path, fname, pos, kw)) or self._classify_local_compute(fname, pos, kw)

    def _classify_local_compute(self, fname, pos, kw) -> str:
        key = (self.path, fname, pos, kw)
        if key in self.index._inprogress:
            return "transparent"
        fn = self.funcs[fname]
        self.index._inprogress.add(key)
        try:
            sub = FileAnalyzer(self.tree, self.reg, self.index, self.path, quiet=True)
            res = sub.classify_function(fn, pos, kw)
        finally:
            self.index._inprogress.discard(key)
        self.index._cls[key] = res
        return res

    def classify_function(self, fn, pos: int | None, kw: str | None) -> str:
        if _RX["report_fn_re"].search(fn.name):
            return "report"
        params = [a.arg for a in fn.args.posonlyargs + fn.args.args]
        if params and params[0] in ("self", "cls"):
            params = params[1:]
        target = None
        if pos is not None and pos < len(params):
            target = params[pos]
        elif kw is not None:
            target = kw
        elif pos is not None and fn.args.vararg is not None:
            target = fn.args.vararg.arg
        if target is None:
            return "transparent"
        env = {p: CLEAN for p in params + [a.arg for a in fn.args.kwonlyargs]}
        env[target] = Val(frozenset({"__PARAM__"}))
        self._probe_label = "__PARAM__"
        self._probe_hit = False
        self._returns = []
        self.visit_body(fn.body, env, in_function=True)
        if self._probe_hit:
            return "model"
        if any("__PARAM__" in r.labels for r in self._returns):
            return "transparent"
        return "report"

    # ── statements ──
    def _finalize(self, v: Val, node: ast.AST, target_names: list[str]) -> None:
        if v.cmp or not v.mixes:
            return
        if any(_RX["comparison_name_re"].search(n) or _is_measured_name(n) for n in target_names):
            return  # building a comparison, or an experimental target (`cde_exp = ame_a - ame_b + corr`)
        line, detail = v.mixes[-1]
        if self._probe_label is not None:
            if self._probe_label in v.labels:
                self._probe_hit = True
            return
        if not self.quiet:
            self.add("MIX", node, detail, v)

    def assign(self, targets: list[ast.AST], v: Val, env: dict[str, Val], node: ast.AST) -> None:
        names = [n for t in targets for n in _target_names(t)]
        self._finalize(v, node, names)
        for t in targets:
            if isinstance(t, ast.Subscript) or isinstance(t, ast.Attribute):
                base = t.value
                while isinstance(base, (ast.Subscript, ast.Attribute)):
                    base = base.value
                if isinstance(base, ast.Name) and v.tainted and not _RX["comparison_name_re"].search(base.id) \
                        and not _RX["status_name_re"].search(base.id):
                    old = env.get(base.id, CLEAN)
                    env[base.id] = Val(old.labels | v.labels, contam=v.contam and (old.contam or not old.labels))
                continue
            for nm in _target_names(t):
                if _RX["select_name_re"].search(nm) and VS in v.cmp and not v.const \
                        and not _RX["comparison_name_re"].search(nm) and self._is_decision(node):
                    self.add("SELECT", node, f"'{nm}' is chosen by a measured value", v)
                rhs = getattr(node, "value", None)
                if _is_measured_name(nm) and not isinstance(t, ast.Starred) and not self._is_status_value(rhs) \
                        and (v.tainted or v.cmp or _is_data_expr(rhs)):
                    # the author declares it experimental: `q_exp = ...`, `gamma_vlbi_obs = mpf("0.99992")`
                    env[nm] = Val((v.labels | v.cmp - {VS}) or frozenset({f"NAME:{nm}"}), bare=True)
                elif _RX["comparison_name_re"].search(nm):
                    env[nm] = CLEAN
                elif v.cmp:
                    env[nm] = CLEAN
                else:
                    env[nm] = Val(v.labels, frozenset(), v.const, (), v.contam)

    def _branch_decides(self, body: list[ast.stmt], env) -> bool:
        for st in body:
            for n in ast.walk(st):
                if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef, ast.Lambda)):
                    break
                if isinstance(n, (ast.Continue, ast.Break)):
                    return True
                if isinstance(n, ast.Return) and n.value is not None and not self._is_status_value(n.value) \
                        and not (isinstance(n.value, ast.Constant)):
                    return True
                if isinstance(n, (ast.Assign, ast.AnnAssign)) and n.value is not None:
                    tg = n.targets if isinstance(n, ast.Assign) else [n.target]
                    names = [x for t in tg for x in _target_names(t)]
                    if not names or any(isinstance(t, (ast.Subscript, ast.Attribute)) for t in tg):
                        continue
                    if all(_RX["status_name_re"].search(x) or _RX["comparison_name_re"].search(x) for x in names):
                        continue
                    if self._is_status_value(n.value) or isinstance(n.value, ast.Constant):
                        continue
                    return True
                if isinstance(n, ast.Call) and _simple_name(n.func) in ("append", "add", "extend") and \
                        isinstance(n.func, ast.Attribute):
                    base = n.func.value
                    if isinstance(base, ast.Name) and _RX["select_name_re"].search(base.id):
                        return True
        return False

    def visit_body(self, body: list[ast.stmt], env: dict[str, Val], in_function: bool = False) -> None:
        for st in body:
            self.visit_stmt(st, env, in_function)

    def _mark_ratio(self, n: ast.AST | None) -> None:
        """Divisions that are the whole value of a statement (possibly under log/abs/a
        transparent call, `- 1`, a dict or a tuple) read as `pred / exp` ratios."""
        if n is None:
            return
        if isinstance(n, ast.BinOp):
            if isinstance(n.op, ast.Div):
                self.ratio_ctx.add(id(n))
            elif isinstance(n.right, ast.Constant):
                self._mark_ratio(n.left)
            elif isinstance(n.left, ast.Constant):
                self._mark_ratio(n.right)
        elif isinstance(n, ast.Call) and len(n.args) == 1:
            self._mark_ratio(n.args[0])
        elif isinstance(n, ast.Dict):
            for v in n.values:
                self._mark_ratio(v)
        elif isinstance(n, (ast.Tuple, ast.List)):
            for v in n.elts:
                self._mark_ratio(v)
        elif isinstance(n, ast.UnaryOp):
            self._mark_ratio(n.operand)

    def visit_stmt(self, st: ast.stmt, env: dict[str, Val], in_function: bool) -> None:
        if isinstance(st, (ast.Assign, ast.AnnAssign, ast.Return, ast.Expr)):
            self._mark_ratio(st.value)
        if isinstance(st, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            return
        if isinstance(st, ast.Assign):
            self.assign(st.targets, self.ev(st.value, env), env, st)
        elif isinstance(st, ast.AnnAssign):
            if st.value is not None:
                self.assign([st.target], self.ev(st.value, env), env, st)
        elif isinstance(st, ast.AugAssign):
            v = _union([self.ev(st.value, env), self.ev(st.target, env)])
            if isinstance(st.op, ast.Add) and isinstance(st.value, ast.Constant):
                return  # counter
            self.assign([st.target], v, env, st)
        elif isinstance(st, (ast.For, ast.AsyncFor)):
            it = self.ev(st.iter, env)
            for nm in _target_names(st.target):
                env[nm] = Val(it.labels, frozenset(), it.const or self._is_range(st.iter), (), it.contam)
            for nm in self._item_key_names(st.iter, st.target):
                env[nm] = CLEAN
            for _ in range(2):
                self.visit_body(st.body, env, in_function)
            self.visit_body(st.orelse, env, in_function)
        elif isinstance(st, (ast.If, ast.While)):
            t = self.ev(st.test, env)
            if VS in t.cmp and (self._branch_decides(st.body, env) or self._branch_decides(st.orelse, env)):
                self.add("SELECT", st, "branch on a measured comparison picks a model value/arm", t)
            self.visit_body(st.body, env, in_function)
            self.visit_body(st.orelse, env, in_function)
        elif isinstance(st, (ast.With, ast.AsyncWith)):
            for it in st.items:
                v = self.ev(it.context_expr, env)
                if it.optional_vars is not None:
                    self.assign([it.optional_vars], v, env, st)
            self.visit_body(st.body, env, in_function)
        elif isinstance(st, ast.Try) or type(st).__name__ == "TryStar":
            self.visit_body(st.body, env, in_function)
            for h in st.handlers:
                self.visit_body(h.body, env, in_function)
            self.visit_body(st.orelse, env, in_function)
            self.visit_body(st.finalbody, env, in_function)
        elif isinstance(st, ast.Return):
            v = self.ev(st.value, env)
            self._finalize(v, st, [])
            self._returns.append(v)
        elif isinstance(st, ast.Expr):
            v = self.ev(st.value, env)
            c = st.value
            if isinstance(c, ast.Call) and isinstance(c.func, ast.Attribute) and isinstance(c.func.value, ast.Name) \
                    and c.func.attr in ("append", "extend", "insert", "add", "update", "appendleft"):
                nm = c.func.value.id
                if not _RX["comparison_name_re"].search(nm) and not _RX["status_name_re"].search(nm):
                    old = env.get(nm, CLEAN)
                    new = _union([self.ev(a, env) for a in c.args] + [Val(old.labels, frozenset(), False, (), old.contam)])
                    env[nm] = Val(new.labels, frozenset(), False, (), new.contam)
            if not isinstance(st.value, ast.Call) or self.call_kind(st.value)[0] != "report":
                self._finalize(v, st, [])
        elif isinstance(st, ast.Assert):
            self.ev(st.test, env)
        elif isinstance(st, ast.Match):
            self.ev(st.subject, env)
            for c in st.cases:
                self.visit_body(c.body, env, in_function)

    def run(self) -> list[Finding]:
        env: dict[str, Val] = {}
        for _ in range(2):  # module level: two passes reach a fixed point for forward refs
            self.visit_body(self.tree.body, env)
        for fn in [n for n in ast.walk(self.tree) if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef))]:
            fenv = dict(env)
            for a in fn.args.posonlyargs + fn.args.args + fn.args.kwonlyargs:
                fenv[a.arg] = CLEAN
            for _ in range(2):
                self.visit_body(fn.body, fenv, in_function=True)
        return sorted(self.findings.values(), key=lambda f: (f.line, f.kind))


# ───────────────────────────── driver ─────────────────────────────────────
def scan_file(p: Path, reg: Registry, index: ModuleIndex) -> list[Finding] | None:
    tree = index.tree(p)
    if tree is None:
        return None
    found = FileAnalyzer(tree, reg, index, p).run()
    return found + evasion_findings(p, found)


# A comment that says a read was routed to dodge a ratchet tag ("zero F26 tags!",
# "avoids the F30 hit") next to a comparison-boundary read that feeds the model.
_EVADE_RE = re.compile(
    r"#.*\b(zero|no|without|avoid\w*|dodg\w*|hid\w*|evad\w*|bypass\w*|escap\w*)\b[^#\n]{0,40}"
    r"\b(F2\d|F3\d|external[- ]formula|ratchet|strangler)\b[^#\n]{0,30}\b(tags?|hits?|ratchet|baseline)\b",
    re.IGNORECASE)


def evasion_findings(p: Path, found: list) -> list:
    try:
        lines = p.read_text(encoding="utf-8").splitlines()
    except (OSError, UnicodeDecodeError):
        return []
    near = [f.line for f in found if any(str(s).startswith("BOUNDARY:") for s in f.sources)]
    out = []
    for i, ln in enumerate(lines, 1):
        if _EVADE_RE.search(ln) and any(abs(i - j) <= 12 for j in near):
            out.append(Finding("EVADE", i, "comment says a comparison-boundary read dodges a ratchet tag", ()))
    return out


def scan_tree(root: Path, reg: Registry | None = None) -> dict[str, list[Finding]]:
    reg = reg or load_registry(root)
    index = ModuleIndex(root, reg)
    out: dict[str, list[Finding]] = {}
    for rel in SCAN_DIRS:
        d = root / rel
        if not d.is_dir():
            continue
        for p in sorted(d.glob("*.py")):
            fs = scan_file(p, reg, index)
            if fs is None:
                out[p.relative_to(root).as_posix()] = [Finding("UNPARSEABLE", 0, "syntax error", ())]
            elif fs:
                out[p.relative_to(root).as_posix()] = fs
    return out


def counts(findings: dict[str, list[Finding]]) -> dict[str, dict[str, int]]:
    res: dict[str, dict[str, int]] = {}
    for rel, fs in findings.items():
        c: dict[str, int] = {}
        for f in fs:
            c[f.kind] = c.get(f.kind, 0) + 1
        res[rel] = dict(sorted(c.items()))
    return res


def load_baseline(root: Path) -> dict:
    bp = root / BASELINE_REL
    if not bp.is_file():
        return {"files": {}, "rules_sha256": None}
    return json.loads(bp.read_text(encoding="utf-8"))


def growth(base: dict[str, dict[str, int]], cur: dict[str, dict[str, int]]) -> list[str]:
    out = []
    for rel, c in sorted(cur.items()):
        if rel not in base:
            out.append(f"NEW {rel} {json.dumps(c)}")
            continue
        for k, n in c.items():
            if n > base[rel].get(k, 0):
                out.append(f"GREW {rel} {k} {base[rel].get(k, 0)} -> {n}")
    return out


def write_baseline(root: Path, cur: dict[str, dict[str, int]], fp: str) -> None:
    tot: dict[str, int] = {}
    for c in cur.values():
        for k, n in c.items():
            tot[k] = tot.get(k, 0) + n
    obj = {
        "schema": "qou-measured-literal-audit/v1",
        "policy": ("Class-A measured inputs (FLOW/MIX/SELECT) per file. Drain-only: a new file, a grown "
                   "count or a rules/registry change needs --write --admit \"<reason>\"."),
        "rules_sha256": fp,
        "total_files": len(cur),
        "totals": dict(sorted(tot.items())),
        "files": dict(sorted(cur.items())),
    }
    (root / BASELINE_REL).parent.mkdir(parents=True, exist_ok=True)
    (root / BASELINE_REL).write_text(json.dumps(obj, indent=2, sort_keys=False) + "\n", encoding="utf-8")


def check(root: Path, findings: dict[str, list[Finding]] | None = None) -> tuple[list[str], list[str]]:
    """(violations, drained) against the baseline."""
    reg = load_registry(root)
    findings = scan_tree(root, reg) if findings is None else findings
    cur = counts(findings)
    base = load_baseline(root)
    bad: list[str] = []
    fp = rules_fingerprint(reg)
    if base.get("rules_sha256") not in (None, fp):
        bad.append(f"RULES-CHANGED rules/registry sha {str(base['rules_sha256'])[:12]} -> {fp[:12]}; "
                   "re-baseline with --write --admit \"<reason>\"")
    bad += growth(base.get("files", {}), cur)
    drained = [f"DRAINED {rel}" for rel in sorted(base.get("files", {})) if rel not in cur]
    for rel, c in cur.items():
        b = base.get("files", {}).get(rel, {})
        for k, n in b.items():
            if c.get(k, 0) < n:
                drained.append(f"SHRANK {rel} {k} {n} -> {c.get(k, 0)}")
    return bad, drained


def print_findings(findings: dict[str, list[Finding]], stream=sys.stdout) -> None:
    for rel, fs in sorted(findings.items()):
        for f in fs:
            src = ",".join(f.sources)
            print(f"{rel}:{f.line}: {f.kind}: {f.detail} [{src}]", file=stream)


# ───────────────────────────── self-test ──────────────────────────────────
SELFTEST_CASES: list[tuple[str, str, set[str]]] = [
    # (name, source, expected kinds)  -- empty set = must NOT be flagged
    ("ame_flow", (
        "def wkb(q, z, r0):\n    return z * q / r0 + r0 ** 2\n"
        "ame_by_za = {}\nq_x = ame_by_za[(84, 210)]['mass_excess_keV']\nt = wkb(q_x, 82, 1.2)\n"), {"FLOW"}),
    ("renamed_ame_flow", (
        "def wkb(q, z, r0):\n    return z * q / r0 + r0 ** 2\n"
        "ame_by_za = {}\nq_alpha = ame_by_za[(84, 210)]\nt = wkb(q_alpha, 82, 1.2)\n"), {"FLOW"}),
    ("comparison_only", (
        "def model(z):\n    return z * 2.5\nq_exp = COMPARISON_BOUNDARY['ame_q']\npred = model(82)\n"
        "rel = (pred - q_exp) / q_exp\nok = abs(rel) < 0.01\nprint(f'{rel}')\nif abs(pred - q_exp) < 0.1:\n"
        "    status = 'PASS'\n"), set()),
    ("boundary_into_model", (
        "def gqw_sin2(A_val, t_val):\n    return t_val / (A_val * t_val + 3)\n"
        "A_pdg = arb(COMPARISON_BOUNDARY['pdg2024_alpha_em_inv_MZ'])\ns2 = gqw_sin2(A_pdg, t_31)\n"), {"FLOW"}),
    ("nested_boundary_leaf_key", (
        "def gqw_sin2(A_val, t_val):\n    return t_val / (A_val * t_val + 3)\n"
        "A_pdg = arb(COMPARISON_BOUNDARY['datasets']['pdg']['pdg2024_alpha_em_inv_MZ'])\n"
        "s2 = gqw_sin2(A_pdg, t_31)\n"), {"FLOW"}),
    ("nested_boundary_qou_leaf_is_clean", (
        "def gqw_sin2(A_val, t_val):\n    return t_val / (A_val * t_val + 3)\n"
        "A_mes = arb(COMPARISON_BOUNDARY['datasets']['qou']['qou_mesonic_alpha_em_inv_MZ_ref'])\n"
        "s2 = gqw_sin2(A_mes, t_31)\n"), set()),
    ("evasion_comment", (
        "def gqw_sin2(A_val, t_val):\n    return t_val / (A_val * t_val + 3)\n"
        "# alpha strictly from COMPARISON_BOUNDARY (zero F22 tags!)\n"
        "A_pdg = arb(COMPARISON_BOUNDARY['datasets']['pdg']['pdg2024_alpha_em_inv_MZ'])\n"
        "s2 = gqw_sin2(A_pdg, t_31)\n"), {"FLOW", "EVADE"}),
    ("evasion_comment_without_read_is_quiet", (
        "# this probe has zero F26 tags\nx = 1\n"), set()),
    ("qou_key_in_boundary_is_clean", (
        "def g(A_val, t):\n    return t / (A_val * t + 3)\n"
        "A_mes = arb(COMPARISON_BOUNDARY['qou_mesonic_alpha_em_inv_MZ_ref'])\ns2 = g(A_mes, t_31)\n"), set()),
    ("select_by_measurement", (
        "exp_dg = COMPARISON_BOUNDARY['codata_dg']\nr4 = compute_r4_arms(q0)\n"
        "r4_eliminated = all(v < exp_dg * 0.92 for v in r4)\n"), {"SELECT"}),
    ("min_key_select", (
        "m_exp = COMPARISON_BOUNDARY['pdg_m']\narms = compute_arms(q)\n"
        "best = min(arms, key=lambda a: abs(a - m_exp))\n"), {"SELECT"}),
    ("pass_fail_if_is_not_select", (
        "m_exp = COMPARISON_BOUNDARY['pdg_m']\npred = compute(q)\nn_pass = 0\n"
        "if abs(pred - m_exp) / m_exp < 1e-3:\n    n_pass += 1\n    verdict = 'ok'\n"), set()),
    ("renamed_literal_into_model", (
        "def model(scale, x):\n    return scale * x ** 2 + x\nmu = arb('2.79284734463')\ny = model(mu, q0)\n"), {"FLOW"}),
    ("literal_comparison_only", (
        "mu_ref = arb('2.79284734463')\npred = compute(q0)\nrel_dev = (pred - mu_ref) / mu_ref\n"), set()),
    ("measured_scale_mix", (
        "m_e = arb('0.51099895069')\nratio = compute_ratio(q0)\npred_m_mu = ratio * m_e\n"), {"MIX"}),
    ("rational_planck_literal", (
        "from mpmath import mp\nH_0_Planck = mp.mpf(6736) / mp.mpf(100)\nh_hub = compute_h(q0)\nrho = H_0_Planck * h_hub\n"), {"MIX"}),
    ("witness_key_and_scipy", (
        "import scipy.constants as sc\nM_Z = arb(w_qcd['thr']['M_Z_anchor_GeV_85dps'])\n"
        "pref = G_F_qou * M_Z ** 3\nr_s = 2 * sc.G * m_star_qou\n"), {"MIX"}),
    ("exact_si_not_measured", (
        "c = 299792458.0\nhbar = 1.054571817e-34\nx = compute(q0)\ny = x * c / hbar\nz = x * 3.14159265358979\n"), set()),
    ("codata_reader", (
        "from qou_substrate.codata import codata\nainv = codata('inverse fine-structure constant').value\n"
        "c = codata('speed of light in vacuum').value\nd = c * q0\ne = ainv * q0\n"), {"MIX"}),
    ("imported_measured_constant", (
        "from codata_constants import M_PI_PM_MEV_VALIDATION\ndef radius(m, k):\n    return k / m + k\n"
        "r = radius(M_PI_PM_MEV_VALIDATION, q0)\n"), {"FLOW"}),
    ("select_continue", (
        "m_exp = COMPARISON_BOUNDARY['pdg_m']\nfor arm in arms:\n    v = model_arm(arm)\n"
        "    if abs(v - m_exp) > 0.1:\n        continue\n    keep_list.append(arm)\n"), {"SELECT"}),
]


def write_selftest_table(root: Path) -> Path:
    """A seven-row NIST-format CODATA table (three measured rows, four exact) for tests."""
    tab = root / CODATA_TABLE_REL
    tab.parent.mkdir(parents=True, exist_ok=True)
    tab.write_text(
        "header\n" + "-" * 60 + "\n"
        + f"{'electron mass energy equivalent in MeV':<60}{'0.510 998 950 69':<25}{'0.000 000 000 16':<25}MeV\n"
        + f"{'proton mag. mom. to nuclear magneton ratio':<60}{'2.792 847 344 63':<25}{'0.000 000 000 82':<25}\n"
        + f"{'inverse fine-structure constant':<60}{'137.035 999 177':<25}{'0.000 000 021':<25}\n"
        + f"{'speed of light in vacuum':<60}{'299 792 458':<25}{'(exact)':<25}m s^-1\n"
        + f"{'Planck constant':<60}{'6.626 070 15 e-34':<25}{'(exact)':<25}J Hz^-1\n"
        + f"{'elementary charge':<60}{'1.602 176 634 e-19':<25}{'(exact)':<25}C\n"
        + f"{'reduced Planck constant':<60}{'1.054 571 817... e-34':<25}{'(exact)':<25}J s\n",
        encoding="utf-8")
    # Miniature registries in the committed formats, so the self-test needs no repo data.
    for rel, obj in (
        (PDG_REL, {"pi-pm-mass": {"quantity": "pi+- MASS", "kind": "measured", "value": "139.57039", "unit": "MeV"},
                   "z-mass": {"quantity": "Z MASS", "kind": "measured", "value": "91.1880", "unit": "GeV"},
                   "x-width": {"quantity": "X WIDTH", "kind": "measured", "value": "1234", "unit": "MeV"},
                   "x-limit": {"quantity": "X MASS", "kind": "lower-limit", "value": "4567.89", "unit": "GeV"}}),
        (PLANCK_REL, {"values": {"H0": {"value": "67.36", "kind": "measured"},
                                 "T_CMB": {"value": "2.72548", "kind": "measured"}}}),
        (SUPPLEMENT_REL, {"iau_nominal": {"values": {"au_m": {"value": "149597870700"}}},
                          "pdg2024_reviews": {"values": {"V_ud": {"value": "0.97367"}}}}),
    ):
        (root / rel).parent.mkdir(parents=True, exist_ok=True)
        (root / rel).write_text(json.dumps(obj), encoding="utf-8")
    return tab


def run_selftest() -> int:
    fails = 0
    with tempfile.TemporaryDirectory() as tdn:
        td = Path(tdn)
        sm = td / SCAN_DIRS[0]
        sm.mkdir(parents=True)
        (td / "computations" / "data").mkdir(parents=True, exist_ok=True)
        tab = write_selftest_table(td)
        reg = load_registry(td)
        index = ModuleIndex(td, reg)
        for name, src, want in SELFTEST_CASES:
            p = sm / f"{name}_probe.py"
            p.write_text(src, encoding="utf-8")
            got = {f.kind for f in (scan_file(p, reg, index) or [])}
            index._trees.pop(p, None)
            if got != want:
                print(f"SELFTEST FAIL {name}: want {sorted(want)} got {sorted(got)}", file=sys.stderr)
                fails += 1
            p.unlink()
        # ratchet mechanics
        p = sm / "a_probe.py"
        p.write_text(SELFTEST_CASES[0][1], encoding="utf-8")
        index._trees.clear()
        write_baseline(td, counts(scan_tree(td)), rules_fingerprint(load_registry(td)))
        bad, _ = check(td)
        if bad:
            print(f"SELFTEST FAIL baseline not clean: {bad}", file=sys.stderr)
            fails += 1
        p.write_text(SELFTEST_CASES[0][1] + "t2 = wkb(q_x, 80, 1.3)\n", encoding="utf-8")
        bad, _ = check(td)
        if not any(b.startswith("GREW") for b in bad):
            print(f"SELFTEST FAIL growth not caught: {bad}", file=sys.stderr)
            fails += 1
        (sm / "b_probe.py").write_text(SELFTEST_CASES[3][1], encoding="utf-8")
        bad, _ = check(td)
        if not any(b.startswith("NEW") for b in bad):
            print(f"SELFTEST FAIL new file not caught: {bad}", file=sys.stderr)
            fails += 1
        (sm / "b_probe.py").unlink()
        p.write_text("x = 1\n", encoding="utf-8")
        bad, drained = check(td)
        if bad or not drained:
            print(f"SELFTEST FAIL drain: bad={bad} drained={drained}", file=sys.stderr)
            fails += 1
        tab.write_text(tab.read_text() + f"{'muon mass energy equivalent in MeV':<60}{'105.658 3755':<25}{'0.000 0023':<25}MeV\n")
        bad, _ = check(td)
        if not any(b.startswith("RULES-CHANGED") for b in bad):
            print(f"SELFTEST FAIL registry edit not caught: {bad}", file=sys.stderr)
            fails += 1
        sink = io.StringIO()
        with contextlib.redirect_stdout(sink), contextlib.redirect_stderr(sink):
            refused = main_write(td, admit=None) != 0
            admitted = main_write(td, admit="selftest") == 0
        if not refused:
            print("SELFTEST FAIL --write accepted a fingerprint change without --admit", file=sys.stderr)
            fails += 1
        if not admitted or check(td)[0] or not (td / ADMIT_LEDGER_REL).is_file():
            print("SELFTEST FAIL --write --admit did not re-baseline", file=sys.stderr)
            fails += 1
    if fails:
        return 1
    print(f"measured-literal-audit self-test: OK ({len(SELFTEST_CASES)} detector cases + 6 ratchet cases)")
    return 0


def main_write(root: Path, admit: str | None) -> int:
    reg = load_registry(root)
    cur = counts(scan_tree(root, reg))
    base = load_baseline(root)
    fp = rules_fingerprint(reg)
    grew = growth(base.get("files", {}), cur) if base.get("rules_sha256") is not None else []
    fp_changed = base.get("rules_sha256") not in (None, fp)
    if (grew or fp_changed) and not admit:
        print("REFUSED: --write would grow the baseline or change the rules fingerprint:", file=sys.stderr)
        for g in grew:
            print(f"  {g}", file=sys.stderr)
        if fp_changed:
            print("  RULES-CHANGED", file=sys.stderr)
        print('  re-run with --admit "<reason>"', file=sys.stderr)
        return 1
    if admit:
        led = root / ADMIT_LEDGER_REL
        led.parent.mkdir(parents=True, exist_ok=True)
        with led.open("a", encoding="utf-8") as fh:
            fh.write(json.dumps({"reason": admit, "grew": grew, "rules_sha256": fp}) + "\n")
    write_baseline(root, cur, fp)
    print(f"wrote {BASELINE_REL} ({len(cur)} files, {sum(sum(c.values()) for c in cur.values())} findings)")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true", help="strict: exit 1 on NEW/GREW/RULES-CHANGED")
    ap.add_argument("--list", action="store_true", help="print every finding (warn-only)")
    ap.add_argument("--json", action="store_true", help="print findings as JSON (warn-only)")
    ap.add_argument("--write", action="store_true", help="write/shrink the baseline")
    ap.add_argument("--admit", metavar="REASON", help="required with --write to grow or change rules")
    ap.add_argument("--selftest", "--self-test", dest="self_test", action="store_true")
    args = ap.parse_args()
    if args.self_test:
        return run_selftest()
    if args.write:
        return main_write(ROOT, args.admit)
    reg = load_registry(ROOT)
    findings = scan_tree(ROOT, reg)
    if args.json:
        print(json.dumps({rel: [f.__dict__ for f in fs] for rel, fs in findings.items()}, indent=1, default=list))
        return 0
    if args.list:
        print_findings(findings)
    bad, drained = check(ROOT, findings)
    for d in drained:
        print(d)
    for b in bad:
        print(("FAIL " if args.check else "WARN ") + b, file=sys.stderr if args.check else sys.stdout)
    n = sum(len(v) for v in findings.values())
    print(f"measured-literal-audit: {len(findings)} files, {n} class-A findings; "
          f"{len(bad)} violation(s) vs baseline ({'strict' if args.check else 'warn-only'})")
    return 1 if (args.check and bad) else 0


if __name__ == "__main__":
    sys.exit(main())

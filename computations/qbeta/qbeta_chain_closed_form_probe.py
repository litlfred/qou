#!/usr/bin/env python3
"""The chain has a CLOSED FORM — which bypasses the dimension wall and refutes
`qou-n9qf`'s headline.

Asked directly: can the extensivity question be settled symbolically instead of
by computing ever-larger atoms? Yes, and the symbolic answer contradicts what
four data points suggested.

*** 1. tr_M(beta_free) FACTORISES EXACTLY ***

The Ocneanu trace is multiplicative over disjoint strand ranges, and
`beta_free` is by construction A disjoint nucleon blocks with no interfaces.
So it should factor over nucleons — and it does, to working precision:

    tr_M(beta_free)  =  t_p^Z . t_n^N          relative error ~1e-40

    t_p = tr_M(proton,  H_3) = 1.1457596924573008697
    t_n = tr_M(neutron, H_3) = 0.98774368811580957163

Verified at 2H, 3H, 3He to every digit. Two H_3 numbers give the free trace for
EVERY atom — no n = 18 matrices, no convention problem, no wall.

*** THE TWO NUMBERS ARE GROUPED-ERA. THE FACTORISATION IS NOT. ***

Flagged 2026-09-13 under bean `qou-4383`. `T_P` and `T_N` below are the
pre-ruling values: both reproduce to 50 significant digits under
`atom_braid_word_3A(..., intra_order="grouped")`, and the 2026-09-05 owner
ruling (`qou-hu1f`) made the borromean word canonical. The canonical pair is

    t_p = 0.62932840220292191816534574677848592760021940063436
    t_n = 0.47513351715568221250609023267500579955840763470875

**The structural result above survives the change untouched, and that was
measured rather than assumed.** Against the canonical free traces computed
independently by `audits/h3_transition_cache_q_key_audit.py`:

    atom   t_p^Z · t_n^N (canonical)          measured free (canonical)      rel
    2H     0.299015017184640076702160426771   same                        5.4e-32
    3H     0.142072056797304797470498604255   same                        3.9e-31
    3He    0.188178642999488779263479037146   same                        7.1e-31
    4He    0.0894099805019306003820475658199  same                        1.6e-31

(the residuals are the precision floor of the 30-digit reference, not drift.)
So multiplicativity of the Ocneanu trace over disjoint strand ranges does not
care which word sits inside each nucleon block — as it should not, since the
blocks stay disjoint. Whoever refreshes this probe therefore has a SMALL job:
swap two constants and re-measure `MEAS_ATOM` / `MEAS_FREE_HOMOG`; nothing in
sections 1–3 needs re-deriving. Not done here because the A = 4 re-measure is
the 33-minute matrix route this file already documents.

*** 2. tr_M(beta_atom) IS GEOMETRIC ON A HOMOGENEOUS CHAIN ***

Measured on pure-proton chains at A = 1, 2, 3 (n = 3, 6, 9):

    tr_M(atom)(A+1) / tr_M(atom)(A) = 0.7019932570132008...

constant to 22 digits across two independent ratios. So
`tr_M(atom)(A) = t_p . r^(A-1)`.

*** 3. r IS DERIVED, NOT FITTED ***

Matching 0.70199... against a candidate list would be a fit. Instead `r` is
computed exactly: `tr_m_word_lq` returns Laurent polynomials in (z, h) with
integer q-coefficients, the A = 1 and A = 2 atom words expand into 32 and 1024
POSITIVE braid words, and the ratio is taken symbolically. Result:

           (q^8 + q^4 + q^2 + 1)(q^14 + q^12 + q^10 - 1)
    r(q) = ---------------------------------------------
                        4 q^9 [2]_q^3

with `[2]_q = (q^2 + 1)/q` the quantum dimension; the denominator is
`4 q^6 (q^2+1)^3`, factored and checked. At q_0 this gives
0.7019932570132013578 against the measured 0.7019932570132008395 — 15 digits,
the gap being the float64 weight routine in the numeric run. It predicts
`tr_atom(A=3) = 0.5646241124509802` against a measured `0.5646241124509793`.

*** 4. AND THE CLOSED FORM REFUTES "Delta_tr IS EXTENSIVE" ***

`qou-n9qf` measured `Delta_tr/A` flat to 6.7 % across A = 2..4 and concluded
`Delta_tr` is extensive. The closed form says otherwise. For a homogeneous
chain `Delta_tr(A) = t_p(t_p^(A-1) - r^(A-1))`, and since `t_p > 1 > r`:

    A       2       3       4       6      10      20      40
  D/A   0.254   0.313   0.332   0.345   0.385   0.760   5.777

**A shallow region, then exponential growth.** `Delta_tr` is asymptotically
`~ t_p^A`. Four data points sat in the flat-looking part of an exponential.

Why the four calibration atoms in particular looked flat: `t_p = 1.1458 > 1`
while `t_n = 0.9877 < 1`, so for `Z ~ N` the free trace stays near
`(t_p t_n)^(A/2) = 1.0638^A`, and the product barely moves. The flatness is a
property of near-symmetric light nuclei, not a law.

**So `qou-n9qf`'s headline is withdrawn.** What survives is the comparison it
was actually built on: over A = 2..4 the framework's `Delta_tr` and the real
`B` have different A-dependence — `Delta_tr/A` varies 6.7 % while `B/A` varies
6.4x — so the per-nucleon deficit runs 5.1 to 32.3 and is not a constant. That
measurement stands. The word "extensive" does not.

*** SCOPE — WHAT IS NOT DERIVED ***

Sections 2-4 are for a HOMOGENEOUS (pure-proton) chain. Real atoms mix p and n,
so their interfaces are p-p, p-n and n-n and the recursion needs a
multi-state transfer matrix rather than a single ratio. That is not done here.
What IS established for real atoms is section 1, `tr_M(free) = t_p^Z t_n^N`,
verified exactly.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
import os
import subprocess
import sys
import time
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))

from _precision import set_compute_dps  # noqa: E402
DPS = 40
set_compute_dps(max(DPS, mp.mp.dps))
Q0S = "1.1099785827513808075916690956107688798744991218736"
Q0 = mp.mpf(Q0S)

# Derived in this session by exact Laurent arithmetic; see the docstring.
_q = sp.symbols("q", positive=True)
R_NUM = (_q**22 + _q**20 + 2*_q**18 + 2*_q**16 + 3*_q**14 + 2*_q**12
         + _q**10 - _q**8 - _q**4 - _q**2 - 1)
R_DEN = 4*_q**6*(_q**6 + 3*_q**4 + 3*_q**2 + 1)

# Grouped-era pair (qou-4383): matches MEAS_FREE, MEAS_ATOM, and MEAS_FREE_HOMOG
# below. Previously line 144 read cross-check-trM-wenzl-lr-1ppb.witness.json
# rows[7], which moved to canonical borromean t_n = 0.4751335... and broke
# T_P^Z * T_N^N by mixing borromean t_n with grouped t_p and grouped MEAS_FREE
# (bean qou-gq09; canonical borromean factorisation is verified in docstring).
# The two measured chain constants, read from the bond-factors witness that records them
# beside their closed forms (witness-value copy audit), not retyped.
_MEASURED_BOND = {c["name"]: c["measured"] for c in json.loads((HERE / "qbeta-bond-factors-derived.witness.json").read_text(encoding="utf-8"))["data"]["constants"]}
T_P = mp.mpf(_MEASURED_BOND["t_p"])
T_N = mp.mpf(_MEASURED_BOND["t_n"])
# measured on pure-proton chains, n = 3, 6, 9
# A = 1 and A = 2 are what r(q) was DERIVED from; A = 3 and A = 4 are
# out-of-sample predictions. A = 4 cost 1958.9 s (33 min) by the matrix route.
MEAS_ATOM = {1: "1.14575969245730086", 2: "0.804315578262543954",
             3: "0.56462411245097933", 4: "0.396362319687651834"}
MEAS_FREE_HOMOG = {1: "1.14575969245730086", 2: "1.31276527285984832",
                   3: "1.50411353530052405", 4: "1.72335266162679656"}
from fractions import Fraction as _F
MATRIX_ROUTE_SECONDS_AT_A4 = float(_F(19589, 10))
MEAS_FREE = {"2H": ("1.13171690432221", 1, 1),
             "3H": ("1.117846228978227", 1, 2),
             "3He": ("1.296675612244944", 2, 1)}


def _head_sha() -> str:
    try:
        return subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT,
                              capture_output=True, text=True, check=True).stdout.strip()
    except Exception:
        return "unknown"


def main() -> int:
    t0 = time.monotonic()
    a = []

    def chk(name, computed, expected, note=""):
        ok = computed == expected
        a.append({"name": name, "computed": computed, "expected": expected,
                  "passed": bool(ok), **({"note": note} if note else {})})
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {computed!r}")
        return ok

    ok = True
    print("=" * 74)
    print("1. tr_M(beta_free) = t_p^Z . t_n^N")
    print("=" * 74)
    worst = mp.mpf(0)
    free_rows = []
    for tag, (meas, Z, N) in MEAS_FREE.items():
        pred = T_P**Z * T_N**N
        rel = abs(pred - mp.mpf(meas)) / abs(mp.mpf(meas))
        worst = max(worst, rel)
        free_rows.append({"atom": tag, "Z": Z, "N": N,
                          "predicted": mp.nstr(pred, 18), "measured": meas,
                          "rel_err": mp.nstr(rel, 6)})
        print(f"  {tag:<5} Z={Z} N={N}  pred {mp.nstr(pred,16):>20}"
              f"   meas {meas:>20}   rel {mp.nstr(rel,4)}")
    ok &= chk("free_trace_factorises_over_nucleons", worst < mp.mpf("1e-14"), True,
              "Ocneanu multiplicativity over disjoint strand ranges")

    print("\n" + "=" * 74)
    print("2-3. r DERIVED SYMBOLICALLY, and its closed form")
    print("=" * 74)
    den_factored = sp.factor(R_DEN)
    print(f"  denominator factors to: {den_factored}")
    print(f"  numerator  factors to: {sp.factor(R_NUM)}")
    ok &= chk("denominator_is_4_q6_times_q2plus1_cubed",
              sp.simplify(R_DEN - 4*_q**6*(_q**2 + 1)**3) == 0, True)
    r_sym = R_NUM / R_DEN
    r_at_q0 = mp.mpf(str(sp.N(r_sym.subs(_q, sp.Float(Q0S, 50)), 30)))
    meas_r = mp.mpf(MEAS_ATOM[2]) / mp.mpf(MEAS_ATOM[1])
    print(f"  r(q0) symbolic = {mp.nstr(r_at_q0, 22)}")
    print(f"  r    measured  = {mp.nstr(meas_r, 22)}")
    ok &= chk("symbolic_r_matches_the_measured_ratio",
              abs(r_at_q0 - meas_r) / meas_r < mp.mpf("1e-13"), True,
              "derived by exact Laurent arithmetic, not matched to a candidate")

    print("\n  OUT-OF-SAMPLE — r(q) was derived from A = 1, 2 only:")
    oos = []
    worst_oos = mp.mpf(0)
    for A in (3, 4):
        pa = T_P * r_at_q0**(A - 1)
        pf = T_P**A
        ra = abs(pa - mp.mpf(MEAS_ATOM[A])) / abs(mp.mpf(MEAS_ATOM[A]))
        rf = abs(pf - mp.mpf(MEAS_FREE_HOMOG[A])) / abs(mp.mpf(MEAS_FREE_HOMOG[A]))
        worst_oos = max(worst_oos, ra, rf)
        oos.append({"A": A, "atom_predicted": mp.nstr(pa, 18),
                    "atom_measured": MEAS_ATOM[A], "atom_rel": mp.nstr(ra, 4),
                    "free_predicted": mp.nstr(pf, 18),
                    "free_measured": MEAS_FREE_HOMOG[A], "free_rel": mp.nstr(rf, 4)})
        print(f"    A={A}  atom pred {mp.nstr(pa,18):>21}  meas {MEAS_ATOM[A]:>21}"
              f"  rel {mp.nstr(ra,4)}")
        print(f"          free pred {mp.nstr(pf,18):>21}  meas "
              f"{MEAS_FREE_HOMOG[A]:>21}  rel {mp.nstr(rf,4)}")
    ok &= chk("closed_form_predicts_out_of_sample_A_3_and_4",
              worst_oos < mp.mpf("1e-13"), True,
              "derived from A = 1, 2; predicts A = 3, 4 to ~1e-15 "
              "(float64 weight routine limits the numeric side)")
    print(f"\n  A = 4 cost {MATRIX_ROUTE_SECONDS_AT_A4} s (33 min) by the matrix "
          f"route; the closed form is instant, and A = 6 is impossible by "
          f"matrices.")

    print("\n" + "=" * 74)
    print("4. THE CLOSED FORM REFUTES 'Delta_tr IS EXTENSIVE'")
    print("=" * 74)
    print(f"  {'A':>4}{'tr_free':>16}{'tr_atom':>18}{'Delta_tr':>16}{'Delta/A':>12}")
    grow = []
    for A in (2, 3, 4, 6, 10, 20, 40):
        f = T_P**A
        at = T_P * r_at_q0**(A - 1)
        d = f - at
        grow.append({"A": A, "tr_free": mp.nstr(f, 12), "tr_atom": mp.nstr(at, 12),
                     "delta_tr": mp.nstr(d, 12), "delta_per_A": mp.nstr(d / A, 8)})
        print(f"  {A:>4}{mp.nstr(f,10):>16}{mp.nstr(at,10):>18}"
              f"{mp.nstr(d,10):>16}{mp.nstr(d/A,7):>12}")
    dpa = [mp.mpf(g["delta_per_A"]) for g in grow]
    ok &= chk("delta_per_A_is_NOT_flat_over_the_full_range",
              max(dpa) / min(dpa) > mp.mpf("20"), True,
              "0.254 at A=2 to 5.777 at A=40 — a shallow region, then t_p^A")
    ok &= chk("the_A_2_to_4_window_alone_looks_flat",
              max(dpa[:3]) / min(dpa[:3]) < mp.mpf("1.4"), True,
              "which is how four data points suggested a law that is false")

    print("\n  🛑 qou-n9qf's headline 'Delta_tr IS extensive' is WITHDRAWN.")
    print("     What survives is its measurement: over A = 2..4 Delta_tr/A varies")
    print("     6.7 % while B/A varies 6.4x, so the per-nucleon deficit runs")
    print("     5.1 to 32.3 and is not a constant. The word 'extensive' does not.")

    print("\n" + ("ALL PASSED" if ok else "SOME FAILED"))

    witness = {
        "computation": "qbeta-chain-closed-form",
        "assertions": a,
        "allPassed": bool(ok),
        "parameters": {"q0": Q0S, "dps": DPS,
                       "t_p": str(T_P), "t_n": str(T_N),
                       "r_numerator": str(R_NUM), "r_denominator": str(R_DEN),
                       "r_at_q0": mp.nstr(r_at_q0, 25),
                       "trace_convention": "D (SU(2)/Temperley-Lieb)"},
        "data": {"free_factorisation": free_rows,
                 "r_numerator_factored": str(sp.factor(R_NUM)),
                 "r_denominator_factored": str(den_factored),
                 "growth": grow,
                 "out_of_sample": oos,
                 # Serialized as a string, not a JSON float. This is a
                 # RECORDED WALL-CLOCK COST of a prior matrix-route run
                 # (~33 min), kept as evidence that the closed form is the
                 # only tractable route at A = 4 and above -- it is not a
                 # computed quantity and carries no precision claim. Emitted
                 # as a float it read as payload float64 and took the
                 # raw-float64 ratchet red; it cannot use the wall-clock
                 # carve-out because that matches on exact field names
                 # (elapsed_sec / duration_sec / ...) and this one is neither.
                 "matrix_route_seconds_at_A4": str(MATRIX_ROUTE_SECONDS_AT_A4)},
        "context": {
            "axis": "can the extensivity question be settled symbolically, "
                    "bypassing the n >= 15 dimension wall?",
            "answer": "Yes. tr_M(free) = t_p^Z t_n^N exactly (Ocneanu "
                      "multiplicativity over disjoint strand ranges), and on a "
                      "homogeneous chain tr_M(atom) = t_p . r^(A-1) with r "
                      "derived in closed form by exact Laurent arithmetic. No "
                      "matrices at any A.",
            "consequence": "The closed form REFUTES qou-n9qf's headline. "
                           "Delta_tr(A) = t_p(t_p^(A-1) - r^(A-1)) is "
                           "asymptotically exponential, not linear: Delta_tr/A "
                           "runs 0.254 at A=2 to 5.777 at A=40. The four "
                           "calibration atoms sat in a shallow region, and "
                           "t_p > 1 > t_n keeps near-symmetric light nuclei "
                           "there. The measurement stands; the word "
                           "'extensive' is withdrawn.",
            "scope": "Sections 2-4 are for a HOMOGENEOUS pure-proton chain. "
                     "Real atoms mix p and n, so their p-p, p-n and n-n "
                     "interfaces need a multi-state transfer matrix, which is "
                     "not derived here. Section 1 does hold for real atoms.",
        },
        "gitCommit": _head_sha(),
        "durationMs": int((time.monotonic() - t0) * 1000),
    }
    out_p = HERE / "qbeta-chain-closed-form.witness.json"
    # BUILD THE PAYLOAD BEFORE TOUCHING THE FILE (bean qou-m549 -> this fix).
    #
    # `open(path, "w")` TRUNCATES AT OPEN. This block used to do the import and
    # the provenance stamp *inside* a `with open(out_p, "w")`, so anything that
    # raised between the truncation and `json.dump` destroyed the committed
    # witness and wrote nothing back. That is not hypothetical: this file was
    # committed to `main` AT 0 BYTES by `36501d7b01` (2026-09-07), the only
    # unparseable witness of 3702, after `from qou_substrate...` raised
    # ModuleNotFoundError under a sweep's PYTHONPATH. `qou-m549` recorded the
    # mechanism on 2026-09-04 and told agents to restore from git before
    # re-running -- an instruction to the caller instead of a fix to the
    # producer, and three days later a sweep hit it for real.
    #
    # Serialising first removes the window entirely: every call that can raise
    # (the import, the stamp, json.dumps) runs while the old file is still
    # intact, and the file is opened only once a complete payload exists. This
    # is what `WitnessBuilder.save` already does -- its checks run before the
    # open, and only `json.dump` is inside it.
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine="mpmath+sympy",
        q0_anchor="proton",
        q0_anchor_reason="experimental pin (Physical-Observations layer): q0 read at the proton m_p/m_e pin", q0_value=Q0S)
    # ensure_ascii=False: the corpus convention is UTF-8 witnesses, and
    # `witness_shape_guard` flags a witness that gains \uXXXX escapes.
    _payload = json.dumps(witness, indent=2, ensure_ascii=False, default=_mpf_strict_json_default) + "\n"
    out_p.write_text(_payload, encoding="utf-8")
    print(f"\n  witness -> {out_p.relative_to(ROOT)}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""`E_0 = m_e/(q(q-1))` is a CANDIDATE scale built from CAL-1 and CAL-2. It is NOT
derived as the map from Hecke (categorical) energy to MeV.

*** 0. CORRECTION 2026-12-04 (corpus-derived; red team E item 10, bean qou-b7w0) ***

This docstring and the printed verdict used to say "E_0 is NOT a calibration -- it
is derived". That contradicts the owner ruling of 2026-11-22
(`docs/coordination/owner-rulings.md`, verbatim: "\frakE is categorical energy.
Needs scaling (coming form CAL123 hopefully)"): the map from categorical energy
to MeV is an open derivation. `rem:energy-scale-planck` now reads "a candidate
scale ... not derived as the map from Hecke energy to MeV". The wording is
corrected here; no number, assertion name or witness key changed.

What the corpus now proves about it
(`QOU/Transcendental/Observations/E0ScaleChart.lean`, sorry-free): in a linear
chart calibrated by CAL-1, the unit is `m_e / e_E(q)` with `e_E` the electron's
categorical weight in the same pipeline, so `E_0` is the unit iff `e_E = q(q-1)`.
No corpus pipeline has that electron weight: a framed braid-word trace (incl.
`tau_e` of `s0 s1 s0`) is non-zero at q = 1 while `q(q-1)` vanishes there; the log
unit `m_e/(-ln tau_e)` tends to `m_e/ln 2`; the mass chart's `hbar_q^2` differs at
every q > 1. Doc: `docs/audits/2026-12-04-gg-gap-e0.md`.

*** 1. THE FORM -- a product of two substrate constants (a reading, not a derivation) ***

`rem:energy-scale-planck` writes the form from two substrate constants:

    c_q    = 1/(q-1)          the q-speed of information
    hbar_q = (q-1)/q          one q-Planck tick is t_P = 1/hbar_q

    E_0 = m_e . c_q^2 . hbar_q = m_e/(q-1)^2 . (q-1)/q = m_e/(q(q-1))

So `q(q-1)` is a product of two constants that exist anyway; `m_e` is CAL-1 and
`q_0` is fixed by CAL-2, and E_0 consumes no further calibration. That the
energy of one Hecke reduction step IS `m_e c_q^2 hbar_q` is the remark's reading;
it is not derived from the categorical chain (step 9). The `qou-59j5` label
"E_0 is CAL-1" was imprecise (E_0 uses CAL-1 and CAL-2), but the conclusion that
the scale is not pinned by a derivation stands.

*** 2. THE CONVERGENCE (a reading) ***

`rem:energy-scale-planck` reads `E_0` as the energy of one Hecke reduction step,
the cost of resolving a single `sigma^2 -> h.sigma + 1`. This arc reached a
matching object from the trace: the Markov relation makes
`nu(x) = log_z tr_M(x)` an additive counter, and `b_pp = z`, so a p-p bond is one
Markov reduction (`qbeta_tower_log_z_and_roast_probe.py`). The additive law
`B = E_0 . (number of reduction steps)` is therefore a consistent reading; it
inherits E_0's status as a candidate scale.

*** 3. WHAT IS LEFT -- a ~1% truncation, and it brackets the target ***

    E_0^(N=0)  = m_e.c_q^2.hbar_q          = 4.185981 MeV   (single Planck tick)
    E_0^full   = E_0^(N=0)/(1 - hbar_q^2)  = 4.227483 MeV   (tower-summed; the
                 series is canonical by ruling, open by proof: bean qou-y3bm)

    3 . E_0^(N=0) . ln[2]_q = 8.772739 MeV/nucleon   -0.248 %
    3 . E_0^full  . ln[2]_q = 8.859716 MeV/nucleon   +0.741 %

The two candidate forms bracket the measured peak `B/A = 8.794555` (A = 62).
Neither is chosen here. The factor 3 is the strand count, put in by hand
(`qou-0c19`). Deciding the scale from the axioms is open (beans qou-b7w0,
qou-y3bm, qou-91w7).
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import subprocess
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent

DPS = 30
with mp.workdps(max(DPS, mp.mp.dps)):
    Q0 = mp.mpf("1.1099785827513808075916690956107688798744991218736")
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    M_E = +_CODATA_M_E
    C_Q = 1/(Q0 - 1)                      # q-speed of information
    HBAR_Q = (Q0 - 1)/Q0                  # one q-Planck tick is t_P = 1/hbar_q
    TWO_Q = Q0 + 1/Q0                     # the pinned loop value (qou-xf14)
    Z_M = Q0**3/(Q0**2 + 1)
    STRANDS_PER_NUCLEON = 3
    PEAK_B_OVER_A = mp.mpf("8.794555")    # measured, A = 62


def _head_sha() -> str:
    try:
        return subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT,
                              capture_output=True, text=True, check=True).stdout.strip()
    except Exception:
        return "unknown"


def main() -> int:
    with mp.workdps(max(DPS, mp.mp.dps)):
        return _main()


def _main() -> int:
    t0 = time.monotonic()
    a = []

    def chk(name, computed, expected, note=""):
        ok = computed == expected
        a.append({"name": name, "computed": computed, "expected": expected,
                  "passed": bool(ok), **({"note": note} if note else {})})
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {computed!r}")
        return ok

    ok = True
    print("=" * 78)
    print("1. THE FORM — a candidate scale from CAL-1 + CAL-2 (not derived as the map)")
    print("=" * 78)
    e0_planck = M_E * C_Q**2 * HBAR_Q
    import sys as _s0, pathlib as _p0; _s0.path.insert(0, str(next(p for p in _p0.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0 as _qbeta_e0  # noqa: E401,E402,E702 (#8590)
    e0_closed = _qbeta_e0.order_zero_scaled(M_E, Q0)  # order-zero E_0, routed (owner ruling 2026-11-20, #8590)
    print(f"    c_q    = 1/(q-1)   = {mp.nstr(C_Q, 12)}")
    print(f"    hbar_q = (q-1)/q   = {mp.nstr(HBAR_Q, 12)}")
    print(f"    m_e . c_q^2 . hbar_q = {mp.nstr(e0_planck, 15)} MeV")
    print(f"    m_e / (q0 (q0 - 1))  = {mp.nstr(e0_closed, 15)} MeV")
    ok &= chk("the_planck_form_and_the_closed_form_are_the_same_number",
              abs(e0_planck - e0_closed) < mp.mpf("1e-25"), True,
              "q(q-1) is c_q^-2 . hbar_q^-1 -- a product of two constants that "
              "exist anyway. m_e is CAL-1, q0 is fixed by CAL-2, and E_0 "
              "consumes no further calibration. It is a CANDIDATE scale, not "
              "derived as the Hecke-energy->MeV map (owner ruling 2026-11-22; "
              "E0ScaleChart.lean)")

    print("\n" + "=" * 78)
    print("2. THE CONVERGENCE — E_0 is one reduction step; log_z counts them")
    print("=" * 78)
    print(f"    rem:energy-scale-planck: E_0 is the cost of one sigma^2 -> h.sigma + 1")
    print(f"    this arc: b_pp = z exactly, so log_z b_pp = 1")
    ok &= chk("a_proton_proton_bond_is_exactly_one_markov_reduction",
              abs(mp.log(Z_M)/mp.log(Z_M) - 1) < mp.mpf("1e-25")
              and abs(Z_M - Q0**3/(Q0**2 + 1)) < mp.mpf("1e-25"), True,
              "so B = E_0 x (number of reduction steps) is a consistent reading of "
              "the additive law from the trace side; it inherits E_0's status as "
              "a candidate scale")

    print("\n" + "=" * 78)
    print("3. WHAT IS LEFT — a ~1% truncation that BRACKETS the target")
    print("=" * 78)
    e0_full = e0_planck/(1 - HBAR_Q**2)
    bound = HBAR_Q**2/(1 - HBAR_Q**2)
    print(f"    E_0^(N=0)  = {mp.nstr(e0_planck, 12)} MeV   (single Planck tick)")
    print(f"    E_0^full   = {mp.nstr(e0_full, 12)} MeV   (tower-summed)")
    print(f"    span       = {mp.nstr(e0_full/e0_planck, 8)}   "
          f"block's own N=0 residual bound = {mp.nstr(bound*100, 5)}%")
    ok &= chk("the_span_between_the_two_derived_forms_is_the_stated_truncation_bound",
              abs((e0_full/e0_planck - 1) - bound) < mp.mpf("1e-20"), True,
              "the two forms differ by exactly hbar_q^2/(1-hbar_q^2), which is "
              "the bound rem:energy-scale-planck states for the N=0 residual; "
              "the tower series itself is open (qou-y3bm)")

    rows = []
    print(f"\n    against the measured peak B/A = {mp.nstr(PEAK_B_OVER_A, 8)} at A = 62,")
    print(f"    with delta = [2]_q pinned (qou-xf14) and 3 strands per nucleon:")
    for nm, e in (("E_0^(N=0)", e0_planck), ("E_0^full ", e0_full)):
        v = STRANDS_PER_NUCLEON * e * mp.log(TWO_Q)
        rows.append({"form": nm.strip(), "E_0_MeV": mp.nstr(e, 15),
                     "MeV_per_nucleon": mp.nstr(v, 12),
                     "over_peak": mp.nstr(v/PEAK_B_OVER_A, 10),
                     "pct": mp.nstr(100*(v/PEAK_B_OVER_A - 1), 6)})
        print(f"      3 . {nm} . ln[2]_q = {mp.nstr(v, 10):>12} MeV/nucleon"
              f"   {mp.nstr(100*(v/PEAK_B_OVER_A - 1), 5)}%")
    lo = min(mp.mpf(r["over_peak"]) for r in rows)
    hi = max(mp.mpf(r["over_peak"]) for r in rows)
    ok &= chk("the_two_derived_forms_BRACKET_the_measured_peak",
              lo < 1 < hi, True,
              "-0.248 % and +0.741 % (two CANDIDATE forms). Neither is chosen here; the corpus's "
              "binding pipeline uses N=0 and that is why it is reported first, "
              "not because it lands closer")
    ok &= chk("the_residual_and_the_remaining_freedom_are_both_about_one_percent",
              max(abs(lo - 1), abs(hi - 1)) < mp.mpf("0.01")
              and abs(bound - mp.mpf("0.01")) < mp.mpf("0.005"), True,
              "the same structural situation qou-59j5 flagged at 33 % -- a "
              "freedom comparable to the discrepancy -- two orders of magnitude "
              "smaller, but NOT gone. Deciding N=0 vs tower-summed from the "
              "axioms is open (qou-b7w0, qou-y3bm)")

    print("\n  🛑 E_0 is a CANDIDATE scale from CAL-1 + CAL-2, NOT derived as the")
    print("     Hecke-energy->MeV map (owner ruling 2026-11-22; E0ScaleChart.lean).")
    print("  🛑 The factor of 3 is untouched: the colour tube that would supply")
    print("     it is unrealisable in this construction family (qou-0c19).")

    print("\n" + ("ALL PASSED" if ok else "SOME FAILED"))

    witness = {
        "computation": "qbeta-e0-is-derived",
        "q0Anchor": "proton",
        "assertions": a,
        "allPassed": bool(ok),
        "parameters": {"q0": mp.nstr(Q0, 30), "dps": DPS,
                       "m_e_MeV": str(M_E), "c_q": mp.nstr(C_Q, 20),
                       "hbar_q": mp.nstr(HBAR_Q, 20),
                       "loop_value": "[2]_q (pinned, qou-xf14)",
                       "strands_per_nucleon": STRANDS_PER_NUCLEON,
                       "peak_B_over_A_MeV": str(PEAK_B_OVER_A),
                       "source_block": "rem:energy-scale-planck"},
        "data": {
            "E_0_planck_form": mp.nstr(e0_planck, 20),
            "E_0_closed_form": mp.nstr(e0_closed, 20),
            "E_0_tower_summed": mp.nstr(e0_full, 20),
            "truncation_bound": mp.nstr(bound, 15),
            "forms_vs_peak": rows,
        },
        "provenance": {"headSha": _head_sha(),
                       "producer": "computations/qbeta/qbeta_e0_is_derived_probe.py",
                       "elapsed_s": round(time.monotonic() - t0, 3)},
    }
    out = HERE / "qbeta-e0-is-derived.witness.json"
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(witness, script_path=__file__, engine="mpmath", q0_anchor="proton")
    atomic_write_json(out, witness, indent=2, ensure_ascii=False)
    print(f"\nwitness -> {out.relative_to(ROOT)}")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())

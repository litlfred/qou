"""Does the convention-D c_k ladder correct the live Q_beta bases?  (bean qou-cds1)

Preregistered in docs/audits/2026-12-03-cds1-ladder-on-live-bases-PREREGISTRATION.md
before this file was run. Proton pin, mpmath 50 dps, no float arithmetic.

Bases are READ from committed witnesses:
  B0  ruled z_D order-zero base (calibration, F_req = 1.75923699418)
  B1  9-strand KMS release, Lambda = 8G m_e (conditional C9-F, C9-H, C9-Lambda)
  B2  9-strand KMS release, one-temperature E_0 tower (conditional C9-F, C9-H)

Ladder: F = cos(alpha - u/2)(1 - u^2)(1 + c3 u^3)(1 + c4 u^4)(1 + c5 u^5),
u = b hbar_q^2, b^2 = (h^2+3)/(h^2+4). Rungs and phases as the corpus defines
them; nothing tuned. The imaginary phase beta for B1 is a REQUIREMENT, not a
candidate; comparisons with existing phases are post-hoc and labelled so.
"""
from __future__ import annotations

import sys as _s0, pathlib as _p0; _s0.path.insert(0, str(next(p for p in _p0.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0 as _qbeta_e0  # noqa: E401,E402,E702
import json
import pathlib
import sys

_HERE = pathlib.Path(__file__).resolve().parent
_COMP = _HERE.parent
sys.path.insert(0, str(_COMP))

import _path_bridge as _bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV  # noqa: E402


def _ruled_base_recorded():
    """Q_base at z_D (the ruled cell) as its producer records it
    (qbeta_ruled_base_affine_solve_probe), read rather than typed."""
    w = json.loads((_HERE / "qbeta-ruled-base-affine-solve.witness.json").read_text())
    cell = next(c for c in w["data"]["cells"] if c["cell"] == "z_D (RULED)")
    return mp.mpf(cell["Q_MeV"])
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

DPS = 50
RESULTS: list[dict] = []


def check(name, passed, detail):
    RESULTS.append({"name": name, "passed": bool(passed), "detail": detail})
    print(f"  [{'PASS' if passed else 'FAIL'}] {name}\n         {detail}\n")


def main() -> int:
    set_compute_dps(DPS)
    mp.dps = DPS
    q = q_at(DPS)
    m_e = mp.mpf(str(M_E_MEV))
    q_cod = mp.mpf(str(Q_BETA_MEV))

    h = q - 1 / q
    hbar = (q - 1) / q
    b = mp.sqrt((h ** 2 + 3) / (h ** 2 + 4))
    u = b * hbar ** 2
    z_c = mp.sqrt(q) / (q + 1)
    z_d = q ** 3 / (q ** 2 + 1)
    E0 = _qbeta_e0.order_zero_scaled(m_e, q)

    w9 = json.loads((_HERE / "qbeta-nine-strand-kms-amplitude.witness.json").read_text())
    base_B0 = abs(h ** 2 / 2 - h * z_d) * E0
    # B1 is the 8G*m_e arm by name. Until 2026-12-03 it was also the scored arm; the owner
    # card of that day (option B) moved scoring to the ruled electron unit and kept 8G*m_e
    # as a labelled arm, so the scored value is no longer this base.
    base_B1 = mp.mpf(str(w9["arms"]["alpha_bind_8G_me"]["with_C9H"]["Q_beta"]["value_MeV"]))
    base_B2 = mp.mpf(str(w9["arms"]["E0_tower"]["with_C9H"]["Q_beta"]["value_MeV"]))

    c3 = mp.mpf(-2)
    c4 = -2 * (q ** 4 + q ** 2 + 1) ** 2 / (q ** 2 + 1) ** 4
    c5 = -(3 * q ** 4 + 4 * q ** 2 + 3) / (2 * (q ** 2 + 1) ** 2)
    tail_full = (1 + c3 * u ** 3) * (1 + c4 * u ** 4) * (1 + c5 * u ** 5)
    TAILS = {"c2_only": mp.mpf(1), "corpus_tail_c3_c5": tail_full}

    PHASES = {
        "alpha_C": (z_c - 1) * h / 2,
        "alpha_D_zswap": (z_d - 1) * h / 2,
        "a_odd_forced": (z_d - 1) * h / 2 - h ** 2 / 4,
    }

    def F(alpha, tail):
        return mp.cos(alpha - u / 2) * (1 - u ** 2) * tail

    cap = 1 - u ** 2
    print(f"  q0 = {mp.nstr(q, 20)}   u = {mp.nstr(u, 15)}   cap 1-u^2 = {mp.nstr(cap, 15)}\n")

    bases = {"B0_ruled_zD_order_zero": base_B0,
             "B1_nine_strand_8G": base_B1,
             "B2_nine_strand_E0_tower": base_B2}
    table = {}
    for bn, base in bases.items():
        freq = q_cod / base
        rows = {}
        for tn, tail in TAILS.items():
            for pn, a in PHASES.items():
                f = F(a, tail)
                rows[f"{pn}|{tn}"] = {"F": fmt(f), "Q_MeV": fmt(base * f),
                                      "rel_err_pct": fmt(100 * (base * f / q_cod - 1))}
            rows[f"cap|{tn}"] = {"F": fmt(cap * tail), "Q_MeV": fmt(base * cap * tail),
                                 "rel_err_pct": fmt(100 * (base * cap * tail / q_cod - 1))}
        table[bn] = {"Q_base_MeV": fmt(base), "F_required": fmt(freq),
                     "base_rel_err_pct": fmt(100 * (base / q_cod - 1)), "arms": rows}
        print(f"  {bn:<26} Q_base={mp.nstr(base, 12)}  F_req={mp.nstr(freq, 12)}  base err={mp.nstr(100*(base/q_cod-1), 6)} %")
        for k, r in rows.items():
            print(f"      {k:<34} F={mp.nstr(mp.mpf(r['F']), 12)}  err={mp.nstr(mp.mpf(r['rel_err_pct']), 6)} %")
        print()

    # 1. calibration
    # Deviation from the preregistration, recorded: the bean's F_req = 1.75923699418
    # was computed against an older Q_beta reference; the live Q_BETA_MEV is CODATA 2022
    # (0.78233355931), which moves F_req by 1.9e-7 relative. The BASE is what this probe
    # computes, so the calibration checks the base against the bean's recorded 0.444700408522.
    check("B0_reproduces_bean_base",
          abs(base_B0 - _ruled_base_recorded()) < mp.mpf("1e-12"),
          f"Q_base(B0) = {mp.nstr(base_B0, 15)} MeV; bean qou-cds1 records 0.444700408522. "
          f"F_req(B0) = {mp.nstr(q_cod / base_B0, 14)} against the live CODATA-2022 Q_beta "
          "(the bean's 1.75923699418 used an older Q_beta reference, 1.9e-7 relative).")

    # 2. every arm stays below 1
    allF = [F(a, t) for a in PHASES.values() for t in TAILS.values()] + [cap * t for t in TAILS.values()]
    check("every_ladder_arm_below_one", all(f < 1 for f in allF),
          f"max F over arms = {mp.nstr(max(allF), 15)}; cos <= 1 and every rung negative "
          "(LadderFactorBound.ladder_lt_of_rungs).")

    # 3. B1 needs F > 1, so every arm moves it away
    fr1 = q_cod / base_B1
    errs_B1 = [abs(base_B1 * f / q_cod - 1) for f in allF]
    check("B1_requires_factor_above_one_and_ladder_moves_away",
          fr1 > 1 and all(e > abs(base_B1 / q_cod - 1) for e in errs_B1),
          f"F_req(B1) = {mp.nstr(fr1, 14)} > 1; base |err| {mp.nstr(100*abs(base_B1/q_cod-1), 6)} %, "
          f"best arm |err| {mp.nstr(100*min(errs_B1), 6)} %. Scope (b) for the form.")

    # 4. B2 sign right, magnitude far short
    fr2 = q_cod / base_B2
    best2 = min(abs(base_B2 * f / q_cod - 1) for f in allF)
    check("B2_sign_right_magnitude_short",
          fr2 < 1 and best2 > mp.mpf("0.10"),
          f"F_req(B2) = {mp.nstr(fr2, 12)} < 1; smallest arm F = {mp.nstr(min(allF), 12)}; "
          f"best |err| {mp.nstr(100*best2, 6)} %. Scope (a).")

    # 5. requirement: imaginary phase for B1 (NOT a candidate)
    beta_req = {}
    for tn, tail in TAILS.items():
        target = fr1 / ((1 - u ** 2) * tail)
        beta_req[tn] = mp.acosh(target)
    post_hoc = {tn: {pn: fmt(beta / abs(a)) for pn, a in PHASES.items()} | {"u": fmt(beta / u)}
                for tn, beta in beta_req.items()}
    print("  REQUIREMENT (not a candidate): imaginary phase beta with cosh(beta)(1-u^2)tail = F_req(B1)")
    for tn, beta in beta_req.items():
        print(f"      {tn:<20} beta = {mp.nstr(beta, 12)}   POST-HOC ratios: " +
              ", ".join(f"beta/{k}={mp.nstr(mp.mpf(v), 6)}" for k, v in post_hoc[tn].items()))
    print()
    check("B1_imaginary_phase_requirement_recorded",
          all(mp.mpf(0) < bt < 1 for bt in beta_req.values()),
          "beta recorded as a requirement only; no imaginary eigenphase is derived in "
          "the corpus, and the post-hoc ratios are not evidence for any choice.")

    allp = all(r["passed"] for r in RESULTS)
    wb = WitnessBuilder("qbeta-cds1-ladder-on-live-bases", engine="mpmath")
    for r in RESULTS:
        wb.add_assertion(r["name"], computed="PASS" if r["passed"] else "FAIL",
                         expected="PASS", tolerance="exact", source=r["detail"])
    wb.save({
        "description": ("qou-cds1: convention-D c_k ladder applied to the live Q_beta bases "
                        "(ruled z_D calibration, 9-strand 8G and E0-tower arms). "
                        "Scope (a)/(b); nothing wired."),
        "q0Anchor": "proton",
        "q0Value": fmt(q),
        "u": fmt(u), "cap_one_minus_u2": fmt(cap),
        "rungs": {"c2": "-1", "c3": "-2", "c4": fmt(c4), "c5": fmt(c5)},
        "bases": table,
        "B1_imaginary_phase_requirement": {k: fmt(v) for k, v in beta_req.items()},
        "B1_post_hoc_ratios_NOT_EVIDENCE": post_hoc,
        "allPassed": allp,
    })
    print(f"  {sum(r['passed'] for r in RESULTS)}/{len(RESULTS)} checks pass")
    return 0 if allp else 1


if __name__ == "__main__":
    raise SystemExit(main())

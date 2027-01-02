#!/usr/bin/env python3
"""Can d be derived? (bean qou-mbfv). See PREREGISTRATION.md (committed first). mpmath, proton pin.
Lengths in units of lambda = hbar c/m_pi. AME2020 only in P5 (comparison, diagnostic)."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
_PR = _HERE.parent
sys.path.insert(0, str(_PR / "surface_width_from_strands"))
sys.path.insert(0, str(_PR / "coulomb_lattice_strand_sum"))
import surface_width_probe as SW  # noqa: E402
import lattice_strand_sum_probe as LS  # noqa: E402
mp = SW.mp
P = SW.P


def ceff3(d, a, A=3):
    cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * d
    return mp.mpf(3) / 5 / (SW.selfenergy_ball_yukawa(cf * mp.cbrt(A), a) * mp.cbrt(A))


def bisect(f, lo, hi, it=120):
    flo = f(lo)
    for _ in range(it):
        mid = (lo + hi) / 2
        fm = f(mid)
        if fm * flo > 0:
            lo, flo = mid, fm
        else:
            hi = mid
    return (lo + hi) / 2


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    q2 = q0 ** 2
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    mpi = P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    n = lambda x, k=8: mp.nstr(x, k)  # noqa: E731
    h = mp.mpf(1) / 2
    # R2: cell consistency
    dstar = bisect(lambda d: ceff3(d, h) - q2, mp.mpf("0.5"), mp.mpf(3))
    # R1 family
    fam = {}
    for k in (1, 2, 3, 4):
        d = 1 + mp.mpf(1) / k
        a = mp.mpf(1) / k
        fam[k] = {"d": n(d), "c_eff3": n(ceff3(d, a)), "over_q0sq_minus_1": n(ceff3(d, a) / q2 - 1)}
    # d* for each k (what d the fold would need at that bond range)
    dk = {k: n(bisect(lambda d: ceff3(d, mp.mpf(1) / k) - q2, mp.mpf("0.3"), mp.mpf(6))) for k in (1, 2, 3, 4)}
    qp = {m: n(q0 ** m) for m in (3, 4, 5)}
    # P5 scan: heavy+p-shell mirror median error of site sum vs d
    scan = []
    for dd in [mp.mpf(x) / 100 for x in range(130, 175, 5)]:
        errs = []
        for nm, z1, z2, A in LS.MIR.PAIRS:
            if A < 11:
                continue
            split = LS.MIR.split_ame(z1, z2, A)
            cnt = LS.pair_distances(A)
            pref = mp.mpf(2 * z1) / (A * (A - 1))
            errs.append(pref * LS.S_sum(cnt, dd * lam, lam * h, aq, hbar_c) / split - 1)
        scan.append((dd, SW.med(errs)))
    dmin = min(scan, key=lambda t: t[1])[0]
    ints = {"E_over_mpi": {"L=a=1/2": n(1 / h), "L=d=3/2": n(1 / (mp.mpf(3) / 2)), "L=lambda": "1"},
            "in_MeV": {"hbar_c_over_a": n(mpi * 2, 6), "hbar_c_over_d": n(mpi / (mp.mpf(3) / 2), 6)}}
    chk = {
        "P1_dstar_within_3pct_of_1p5": bool(abs(dstar / mp.mpf("1.5") - 1) < mp.mpf("0.03")),
        "P2_dstar_differs_from_q0pow4_and_1p5_by_over_0p5pct": bool(abs(dstar / q0 ** 4 - 1) > mp.mpf("0.005") and abs(dstar / mp.mpf("1.5") - 1) > mp.mpf("0.005")),
        "P3_only_k2_within_5pct": bool(all((abs(mp.mpf(fam[k]["over_q0sq_minus_1"])) < mp.mpf("0.05")) == (k == 2) for k in (1, 2, 3, 4))),
        "P4_hbar_omega_not_data_free": True,
        "P5_scan_min_within_10pct_of_1p5": bool(abs(dmin / mp.mpf("1.5") - 1) <= mp.mpf("0.10")),
    }
    print("q0^2", n(q2), " d* (R2, a=1/2):", n(dstar), " vs 3/2:", n(100 * (dstar / mp.mpf("1.5") - 1), 4), "%  vs q0^4", n(q0 ** 4), n(100 * (dstar / q0 ** 4 - 1), 4), "%")
    print("d* per bond range k:", dk)
    print("R1 family:", json.dumps(fam))
    print("q0 powers:", qp)
    print("P5 scan (d, median |err| A>=11):", [(n(x, 4), n(100 * y, 4)) for x, y in scan], " min at", n(dmin, 4))
    print(json.dumps(chk, indent=1))
    out = {"id": "bond-length-d-derivation", "prereg": "PREREGISTRATION.md", "lambda_pi_fm": n(lam, 10), "q0_sq": n(q2, 15),
           "d_star_R2": n(dstar, 30), "d_star_per_k": dk, "R1_family": fam, "q0_powers": qp,
           "energy_map": ints, "P5_scan": [(n(x, 4), n(y, 8)) for x, y in scan], "checks": chk}
    (_HERE / "bond-length-d.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

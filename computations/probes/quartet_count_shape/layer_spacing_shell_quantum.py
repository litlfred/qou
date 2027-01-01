"""Row S of PREREGISTRATION-layer-spacing-shell-quantum.md: the Fermi-spacing ladder row with eps_F replaced by
eps_S(A) = (L(A) + 2) hbar_omega(A) / 4 (layer spacing = the shell term's oscillator quantum). Arb balls throughout."""
import json, sys
from fractions import Fraction
from pathlib import Path
from statistics import mean
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
import pauli_ladder_conditional as plc  # noqa: E402
from flint import arb  # noqa: E402
cc = plc.cc


def L_of(A):
    """Real root of 3A = 2L(L+1)(L+2) by bisection on Arb midpoints (60 steps)."""
    lo, hi = arb(0), arb(A)
    for _ in range(200):
        mid = (lo + hi) / 2
        if (2 * mid * (mid + 1) * (mid + 2)).mid() < (3 * arb(A)).mid():
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def main():
    mt = json.loads(plc.MASS_TABLE.read_text())["data"]
    summ = mt["summary"]
    m = (cc.fr(summ["m_p_pred_MeV"]) + cc.fr(summ["m_n_pred_MeV"])) / 2
    pi, sqrt2 = arb.pi(), arb(2).sqrt()
    hb2m = cc.ball(cc.fr(plc.HBAR_C_MEV_FM) ** 2) / cc.ball(m)
    lam = cc.ball(cc.fr(plc.R0_FM))
    r0 = (3 / (4 * pi * sqrt2)).root(3) * cc.ball(Fraction(3, 2)) * lam
    eps_f = (9 * pi / 8).root(3) ** 2 * hb2m / (2 * r0 ** 2)
    hw = lambda A: cc.ball(Fraction(5, 4)) * cc.ball(Fraction(3, 2)).root(3) * hb2m / lam ** 2 / arb(A).root(3)
    eps_s = lambda A: (L_of(A) + 2) * hw(A) / 4
    lim = cc.ball(Fraction(45, 32)) / (2 * pi ** 4).root(3)
    ratios = {A: eps_s(A) / eps_f for A in range(16, 301)}
    up = lim * cc.ball(Fraction(9, 2)).root(3)
    pred1 = all(cc.positive(r - lim) and cc.positive(up - r) for r in ratios.values())
    b_pred = {(int(r["A"]), int(r["Z"])): cc.fr(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
    ame = json.loads(plc.AME.read_text(), parse_float=str)["entries"]
    b_ame = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        if (a, z) in b_pred:
            b_ame[(a, z)] = cc.fr(str(e["binding_energy_total_keV"])) / 1000
    rp, rf, rs = [], [], []
    sg = {b[0]: [] for b in plc.BANDS}
    for a, z in sorted(b_ame):
        bp, be = b_pred[(a, z)], b_ame[(a, z)]
        bf = cc.ball(bp) - plc.ladder_shift(a - z, z, eps_f)
        bs = cc.ball(bp) - plc.ladder_shift(a - z, z, eps_s(a))
        rp.append(abs(cc.ball(bp) - cc.ball(be)) / cc.ball(be))
        rf.append(abs(bf - cc.ball(be)) / cc.ball(be))
        rs.append(abs(bs - cc.ball(be)) / cc.ball(be))
        for name, lo, hi in plc.BANDS:
            if lo <= a <= hi:
                sg[name].append((bs - cc.ball(be)) / cc.ball(be))
    avg = lambda v: sum(v, arb(0)) / len(v)
    mp_, mf, ms = avg(rp) * 100, avg(rf) * 100, avg(rs) * 100
    pred2 = (cc.positive(ms - mp_) and cc.positive(mf - ms)) or (cc.positive(ms - mf) and cc.positive(mp_ - ms))
    out = {"count": len(rp), "eps_F_MeV": plc.s(eps_f, 12), "limit_ratio": plc.s(lim, 12),
           "ratio_A16": plc.s(ratios[16], 8), "ratio_A208": plc.s(ratios[208], 8), "ratio_A300": plc.s(ratios[300], 8),
           "production_mean_abs_pct": plc.s(mp_, 8), "fermi_ladder_mean_abs_pct": plc.s(mf, 8),
           "row_S_mean_abs_pct": plc.s(ms, 8),
           "row_S_signed_mean_pct_by_band": {k: plc.s(avg(v) * 100, 6) for k, v in sg.items() if v},
           "pred1": pred1, "pred2": pred2}
    (HERE / "layer-spacing-shell-quantum.witness.json").write_text(json.dumps(out, indent=1))
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()

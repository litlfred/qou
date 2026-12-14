#!/usr/bin/env python3
"""q0 tower pin probe (PREREGISTRATION.md, T1/T2): tower binding rows and n-p difference as functions of q.

Same engine, slot f, colour weights and R^_k as computations/mtower_colour_fidelity.py (centre chart,
common-strand bond reference, vacuum form S). Words: the witness's fixed presentations, letters c s_g + d
with d in {0, -h, -h/2} rescaled to h(q).

    python3 computations/probes/q0_tower_pin/tower_pin.py validate      # K = 20 at q0 vs witness
    python3 computations/probes/q0_tower_pin/tower_pin.py scan [K]      # T1/T2 scan, default K = 12
"""
import json
import multiprocessing as mpr
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP))
ARGV, sys.argv = sys.argv[1:], sys.argv[:1]   # the imported probe chain reads sys.argv at import
import mtower_colour_fidelity as T  # noqa: E402
import mpmath as mp  # noqa: E402
from flint import arb  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from qou_substrate.codata import value_str as _codata_value  # noqa: E402  (CODATA 2022 table)

E = T.E
WIT = json.loads((COMP / "mtower-colour-fidelity.witness.json").read_text())["data"]
FP = WIT["fixed_presentations"]
Q0 = T.load_q_50dps()[0]
H0 = Q0 - 1 / Q0
ME = mp.mpf(str(T.CODATA.M_E_MEV))
VOL = 2 * mp.clsin(2, mp.pi / 3)


def ratio(d):
    r = mp.mpf(d) / -H0
    for v in (0, 1, mp.mpf(1) / 2):
        if abs(r - v) < mp.mpf(10) ** -20:
            return v
    raise ValueError(d)


SHAPES = {}
for nm in ("p", "n", "bond.p", "bond.n"):
    SHAPES[nm] = ([(ratio(d), int(g)) for c, d, g in FP[nm]["letters"]], int(FP[nm]["strands"]))
for Y in ("p", "n"):
    SHAPES["spect." + Y] = ([(r, g + 1) for r, g in SHAPES[Y][0]], 4)


def tower(qs: str, K: int):
    """M_K (vacuum S) of every piece at q (decimal string)."""
    q = mp.mpf(qs)
    h = q - 1 / q
    E.set_q(mp.nstr(q, T.WORK_DPS))
    H = E.Q() - 1 / E.Q()
    qinv = 1 / q
    qis = T.qi_ladder_mpf(q + qinv, K + 2)
    f = lambda x: T.slot_f_commring_mpf(x, q, qinv, eps=mp.mpf(10) ** -(T.WORK_DPS + 5))
    tau = T.colour_weight_ladder_mpf(q, K)
    f1 = f(mp.mpf(1))
    hs = arb(mp.nstr(h, T.WORK_DPS))
    out = {}
    for nm, (shape, n) in SHAPES.items():
        w = [(1, -hs * float(r) if r else arb(0), g) for r, g in shape]
        tot = mp.mpf(0)
        for k in range(1, K + 1):
            a, b = E.centre_fidelity(w, k, n, H)
            rr = qis[k + 1] ** n * T.to_mp(b) / T.to_mp(a) ** 2
            tot += tau[k] * (f(1 / rr) - f1)
        out[nm] = tot
    rho = q ** 2 / (q ** 2 + 1)
    out["tail"] = f1 * (q ** 2 + 1) / (q ** 2 - 1) * q ** 2 * rho ** (K + 1)
    return out


def rows(qs, K):
    q = mp.mpf(qs)
    M = tower(qs, K)
    bn = M["spect.n"] - M["bond.n"]
    bp = M["spect.p"] - M["bond.p"]
    hb = 1 - 1 / q
    u = (q ** 4 + 1) / (q ** 2 * (q ** 2 - 1)) / (1 - hb ** 2)   # U / m_e
    B = {"2H": bn, "3H": 2 * bn, "3He": bp + bn, "4He": bp + 2 * bn}
    return {"q": q, "g": {A: b * u for A, b in B.items()}, "delta_np": M["n"] - M["p"], "M": M, "u": u}


def _row(args):
    qs, K = args
    r = rows(qs, K)
    return qs, {"g": {k: mp.nstr(v, 30) for k, v in r["g"].items()}, "delta_np": mp.nstr(r["delta_np"], 30),
                "tail": mp.nstr(r["M"]["tail"], 6), "u": mp.nstr(r["u"], 20)}


def fbor(q):
    """F_Bor as in probes/proton_identity_vs_ruled_tower/probe.py."""
    h = q - 1 / q
    tr = (4 + h ** 2 - 3 * h ** 4 - h ** 6) / (h ** 2 + 4)
    br = lambda n: (q ** n - q ** -n) / h
    return abs(tr) * br(3) * br(2) / q ** 3


def identity(q):
    return 2 * VOL / (1 - 1 / q) ** 2 * fbor(q) - 12


def ame(Z, A):
    return T.ame_binding_mev(Z, A) / ME


def main():
    mode = ARGV[0] if ARGV else "scan"
    if mode == "validate":
        K = 20
        M = tower(mp.nstr(Q0, 60), K)
        ref = dict(WIT["pieces"])
        ref.update(WIT["pieces_common_strand_reference"])
        worst = mp.mpf(0)
        for nm in SHAPES:
            dv = abs(M[nm] - mp.mpf(ref[nm]["M_K"]))
            worst = max(worst, dv)
            print(f"{nm:8s} M_20 = {mp.nstr(M[nm], 25)}  witness {ref[nm]['M_K'][:27]}  |diff| {mp.nstr(dv, 3)}")
        print("VALIDATION", "PASS" if worst < mp.mpf(10) ** -20 else "FAIL", mp.nstr(worst, 3))
        return
    K = int(ARGV[1]) if len(ARGV) > 1 else 12
    grid = [mp.nstr(mp.mpf("1.02") + mp.mpf("0.02") * i, 10) for i in range(20)] + [mp.nstr(Q0, 60)]
    with mpr.get_context("fork").Pool(4) as pool:
        res = dict(pool.map(_row, [(g, K) for g in grid]))
    target = {"2H": ame(1, 2), "3H": ame(1, 3), "3He": ame(2, 3), "4He": ame(2, 4)}
    print(f"K = {K}; targets (m_e units):", {k: mp.nstr(v, 10) for k, v in target.items()})
    print(f"{'q':>12s} " + " ".join(f"{a:>12s}" for a in target) + f" {'dM(n-p)':>12s} {'tail':>9s}")
    for g in grid:
        r = res[g]
        print(f"{g[:12]:>12s} " + " ".join(f"{r['g'][a][:12]:>12s}" for a in target)
              + f" {r['delta_np'][:12]:>12s} {r['tail']:>9s}")
    json.dump({"K": K, "rows": res}, open(HERE / f"scan_K{K}.json", "w"), indent=1, default=_mpf_strict_json_default)
    # roots by sign change + bisection
    pins = {}
    for A, t in target.items():
        vals = [mp.mpf(res[g]["g"][A]) - t for g in grid[:-1]]
        mono = all(mp.mpf(res[grid[i]]["g"][A]) > mp.mpf(res[grid[i + 1]]["g"][A]) for i in range(len(grid) - 2))
        roots = []
        for i in range(len(vals) - 1):
            if vals[i] * vals[i + 1] < 0:
                # secant (Illinois) from the bracketing grid points; stops at |dq| < 1e-9
                lo, hi = mp.mpf(grid[i]), mp.mpf(grid[i + 1])
                flo, fhi = vals[i], vals[i + 1]
                side = 0
                for _ in range(12):
                    mid = (lo * fhi - hi * flo) / (fhi - flo)
                    fm = rows(mp.nstr(mid, 30), K)["g"][A] - t
                    if fm * flo > 0:
                        lo, flo = mid, fm
                        if side == -1:
                            fhi /= 2
                        side = -1
                    else:
                        hi, fhi = mid, fm
                        if side == 1:
                            flo /= 2
                        side = 1
                    if abs(fm) < mp.mpf(10) ** -12:
                        break
                lo = hi = mid
                roots.append((lo + hi) / 2)
        pins[A] = roots
        print(f"\n{A}: strictly decreasing on scan: {mono}; roots: {[mp.nstr(x, 10) for x in roots]}")
        for x in roots:
            hb = 1 - 1 / x
            print(f"   q_A = {mp.nstr(x, 10)}: (q_A - 1)/(q0 - 1) = {mp.nstr((x - 1) / (Q0 - 1), 8)};"
                  f" muon relation Vol/hbar^2 = {mp.nstr(VOL / hb ** 2, 8)} (CODATA {_codata_value('muon-electron mass ratio')});"
                  f" proton identity = {mp.nstr(identity(x), 8)} (CODATA {_codata_value('proton-electron mass ratio')})")
    print("\nT2 sign of M(n) - M(p) on scan:", sorted({mp.sign(mp.mpf(res[g]['delta_np'])) for g in grid}))
    return pins


if __name__ == "__main__":
    main()

"""F10j(c) whole-nucleus test at colour K >> 1 via block-factorised traces (bean qou-5a9z).

Register: briefs/f10j_c_block_register.md (committed before this file). Engine: f10j_c_block_engine.py.
Validation (run by this file at k = 1, and recorded in the .out): R^_1 of the whole words 3H, 3He, 4He (T1, T2) vs the
TL route of f10j_unframed_rerun_probe; k = 2, 3 for 2H and pp vs F7's dense engine were checked separately
(f10j_c_block_validate.py).

M(W) = Sum_k w_k g(f(1/R^_k)), w_k = [k+1]/[2]^k. Forms: F (g = f), D (g = f(1) - f; owner 2026-12-01), S = -D.
B_F,K = Sum_(k<=K) w_k (Sum_i f(x_ik) - f(x_bk)); since 0 <= f(x) <= f(1) for x = 1/R^ in (0, 1], the k-th bracket lies in
[-f(1), A f(1)], so B_F in [B_F,K - f(1) t_K, B_F,K + A f(1) t_K], t_K = [2]^2 - Sum_(k<=K) w_k. B_D = (A-1)[2]^2 f(1) - B_F
exactly, B_S = -B_D (same ratios as D).

Run from the repository root (needs F7's engine, computations/mtower_fusion_engine.py, PR #10545):
    python3 computations/probes/mtower/f10j_c_block_probe.py            # KMAX_T1 = 30, KMAX_T2 = 12
    QOU_KMAX_T1=.. QOU_KMAX_T2=.. python3 ...
"""
import os
import sys
import time
from pathlib import Path

ARGV = sys.argv[1:]
sys.argv = sys.argv[:1]          # the imported probe chain parses sys.argv
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10j_c_probe as P  # noqa: E402
import f10j_unframed_rerun_probe as U  # noqa: E402
import f10j_c_block_engine as BE  # noqa: E402
from flint import arb, ctx  # noqa: E402

E, mp, F2C = BE.E, P.mp, P.F2C
q, h, qi, f, w, AME = P.q, P.h, P.qi, P.f, P.w, P.AME
KT = {"T1": int(os.environ.get("QOU_KMAX_T1", 30)), "T2": int(os.environ.get("QOU_KMAX_T2", 12))}
ctx.prec = 900
E.set_q(mp.nstr(q, 250))
H = E.Q() - 1 / E.Q()
NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}


def e(v, d=10):
    return mp.nstr(v, d)


def conv(word):
    return [(1, arb(mp.nstr(d, 120)), g) for c, d, g in word]


def to_mp(a):
    assert a.rad() < arb(10) ** -40, a
    return mp.mpf(a.mid().str(60, radius=False))


def main():
    W3 = {"p": F2C.WP, "n": F2C.WN}
    W = {Y: conv(W3[Y]) for Y in W3}
    f1 = f(mp.mpf(1))
    S2 = qi(2) ** 2
    print(f"q0 = {e(q, 25)}  f(1) = {e(f1, 15)}  [2]^2 = {e(S2, 15)}  "
          f"Sum_(k<=400) w_k - [2]^2 = {e(mp.fsum(w(k) for k in range(401)) - S2, 3)}")
    # ---- V1: k = 1 whole words vs the TL route
    print("\n== V1: k = 1 whole words, block engine vs TL route (f10j_unframed_rerun_probe) ==")
    worst = mp.mpf(0)
    for nm, s in NUC.items():
        for T in ("T1", "T2"):
            base, coup, n = U.coupled(list(s), T, W3)
            tl = U.rhatU(base + coup, n)
            be = to_mp(BE.rhat_nucleus([W[y] for y in s], T, 1, H))
            rel = abs(be / tl - 1)
            worst = max(worst, rel)
            print(f"  {nm} {T}: TL {e(tl, 25)}  block {e(be, 25)}  rel diff {e(rel, 3)}")
    print(f"  worst relative difference {e(worst, 3)} (TL route runs at mp.dps = {mp.mp.dps})")

    # ---- R^_k tables
    KM = max(KT.values())
    R = {Y: [] for Y in W}
    for k in range(1, KM + 1):
        for Y in W:
            R[Y].append(to_mp(BE.rhat_single(W[Y], k, H)))
    Rb = {}
    for T in ("T1", "T2"):
        for nm, s in NUC.items():
            Rb[(nm, T)] = []
            for k in range(1, KT[T] + 1):
                t0 = time.time()
                r = BE.rhat_nucleus([W[y] for y in s], T, k, H)
                Rb[(nm, T)].append(to_mp(r))
                assert Rb[(nm, T)][-1] >= 1
                print(f"  R^_{k}({nm}, {T}) = {e(Rb[(nm, T)][-1], 20)}  (arb rad {r.rad().str(2)}, {time.time() - t0:.1f}s)",
                      flush=True)
    print(f"  q-6j orthogonality: max |U U^T - 1| = {BE.ORTHO_ERR[0].str(3)}")
    print("  nucleons: " + "; ".join(f"R^_{k}(p) = {e(R['p'][k - 1], 12)}, R^_{k}(n) = {e(R['n'][k - 1], 12)}"
                                     for k in (1, 2, 3, KM)))

    # ---- binding and ratios
    print("\n== B and ratios vs 2H; rigorous truncation intervals (AME 3H/2H 3.8128, 3He/2H 3.4695, 4He/2H 12.720) ==")
    tg = {nm: AME[nm] / AME["2H"] for nm in ("3H", "3He", "4He")}
    for T in ("T1", "T2"):
        for K in sorted(set([1, 2, 3, 4, 5, 6, 8, 10, 12, 16, 20, 25, 30]) & set(range(1, KT[T] + 1))):
            tK = S2 - mp.fsum(w(k) for k in range(K + 1))
            BI = {}
            for nm, s in NUC.items():
                A = len(s)
                BF = mp.fsum(w(k) * (mp.fsum(f(1 / R[Y][k - 1]) for Y in s) - f(1 / Rb[(nm, T)][k - 1]))
                             for k in range(1, K + 1)) + (A - 1) * f1      # k = 0 bracket (A - 1) f(1)
                lo, hi = BF - f1 * tK, BF + A * f1 * tK
                vac = (A - 1) * S2 * f1
                BI[nm] = {"F": (BF, lo, hi), "D": (vac - BF, vac - hi, vac - lo)}
            line = f"  {T} K = {K:2d} (t_K = {e(tK, 3)}):"
            for form in ("D", "F"):
                b2 = BI["2H"][form]
                parts = [f"B_{form}(2H) = {e(b2[0], 7)} [{e(b2[1], 5)}, {e(b2[2], 5)}]"]
                for nm in tg:
                    bx = BI[nm][form]
                    r = bx[0] / b2[0]
                    if b2[1] > 0:
                        rlo, rhi = bx[1] / b2[2], bx[2] / b2[1]
                        parts.append(f"{nm}/2H {e(r, 6)} [{e(rlo, 4)}, {e(rhi, 4)}]")
                    else:
                        parts.append(f"{nm}/2H {e(r, 6)} [2H interval reaches 0]")
                line += "\n     " + form + ": " + "  ".join(parts)
            print(line, flush=True)
    print("\n  verdict rule (register): 4He/2H passes iff in [6.36, 25.44]; decided only if the whole interval is on one side.")

    # ---- Amendment 1: cluster decomposition (kappa_k, B_cd) and the stretch chart f(R^)
    print("\n== Amendment 1: kappa_k = prod R^_k(pieces)/R^_k(W)  (colour k binds iff kappa_k < 1) ==")
    for T in ("T1", "T2"):
        for nm, s in NUC.items():
            ks = [mp.fprod(R[Y][k - 1] for Y in s) / Rb[(nm, T)][k - 1] for k in range(1, KT[T] + 1)]
            print(f"  {T} {nm:>3}: " + " ".join(f"{e(x, 5)}" for x in ks), flush=True)
    print("\n== B_cd = Sum_(k>=1) w_k [f(prod x) - f(x_W)] (rigorous remainder +- f(1) t_K) and "
          "B_str = Sum_(k>=1) w_k [f(R^_W) - f(prod R^)] (no a-priori tail bound) ==")
    for T in ("T1", "T2"):
        for K in sorted(set([1, 2, 3, 4, 6, 8, 10, 12, 16, 20, 25, 30]) & set(range(1, KT[T] + 1))):
            tK = S2 - mp.fsum(w(k) for k in range(K + 1))
            Bcd, Bst, last = {}, {}, {}
            for nm, s in NUC.items():
                terms_cd = [w(k) * (f(1 / mp.fprod(R[Y][k - 1] for Y in s)) - f(1 / Rb[(nm, T)][k - 1])) for k in range(1, K + 1)]
                terms_st = [w(k) * (f(Rb[(nm, T)][k - 1]) - f(mp.fprod(R[Y][k - 1] for Y in s))) for k in range(1, K + 1)]
                Bcd[nm], Bst[nm], last[nm] = mp.fsum(terms_cd), mp.fsum(terms_st), terms_st[-1]
            print(f"  {T} K = {K:2d}: B_cd " + "  ".join(f"{nm} {e(Bcd[nm], 6)}" for nm in NUC)
                  + f"  (+- {e(f1 * tK, 3)});  B_cd ratios " + " ".join(f"{nm}/2H {e(Bcd[nm] / Bcd['2H'], 5)}" for nm in tg))
            print(f"           B_str " + "  ".join(f"{nm} {e(Bst[nm], 7)} (last {e(last[nm], 2)})" for nm in NUC)
                  + ";  ratios " + " ".join(f"{nm}/2H {e(Bst[nm] / Bst['2H'], 5)}" for nm in tg)
                  + f";  MeV (Q_beta) " + " ".join(f"{nm} {e(Bst[nm] * P.QB, 5)}" for nm in NUC)
                  + f" [E0: " + " ".join(f"{e(Bst[nm] * P.E0, 4)}" for nm in NUC) + "]", flush=True)
    print("  AME MeV: " + " ".join(f"{nm} {e(AME[nm], 6)}" for nm in NUC))
    for T in ("T1", "T2"):
        print(f"  final K({T}) = {KT[T]}")


if __name__ == "__main__":
    main()

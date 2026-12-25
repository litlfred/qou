"""Front F3d: a coupler-independent upper bound on the cluster-decomposition binding B_cd (all colours).

Under cluster decomposition (owner, 2026-12-01), B_cd(W) = Sum_{k>=1} w_k [f(Prod_Y x_k(Y)) - f(x_k(W))]. Since
x_k(W) > 0 and f(0) = 0 with f increasing, f(x_k(W)) >= 0, so for EVERY whole word W (any coupler):

    B_cd(W) <= U(nucleus) := Sum_{k=1..K_N} w_k f(Prod_Y x_k(Y)) + f(1) T(K_N),   T(K) = Sum_{k>K} w_k,

using 0 <= f(Prod x) <= f(1) on the tail. Only the 3-strand nucleon values x_k(p), x_k(n) enter (F7's fusion engine,
PR #10545, arb balls). Lean: WholeWordRatioBound.whole_le_free, tail_le.

Run from the repository root, with F7's engine in F7_DIR:
    python3 computations/probes/mtower/f3d_cluster_upper_probe.py F7_DIR K_N
"""
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
F7_DIR = sys.argv[1]
K_N = int(sys.argv[2]) if len(sys.argv) > 2 else 30
sys.argv = sys.argv[:1] + [F7_DIR]
import f3d_ratio_bound_probe as RB  # noqa: E402

mp, F2C = RB.mp, RB.F2C
from qou_substrate.constants import Q_NEUTRON_MEV_STR as _Q_N_STR  # noqa: E402  Q_beta(n) = m_n - m_p - m_e, one source (bean qou-q5pf)
QB = mp.mpf(_Q_N_STR)          # Q_beta(n), scored (CAL-2)
E0 = mp.mpf("4.2275")                 # posited E_0, alternative
AME = RB.AME


def main():
    t0 = time.time()
    RB.E.set_q(mp.nstr(RB.q, 90))
    w = lambda k: RB.br(k + 1) / RB.br(2) ** k
    T = RB.br(2) ** 2 - mp.fsum(w(k) for k in range(K_N + 1))
    f1 = RB.f(mp.mpf(1))
    R = {Y: RB.rhats(W, K_N, Y, t0)[0] for Y, W in (("p", F2C.WP), ("n", F2C.WN))}
    print(f"q0 = {mp.nstr(RB.q, 25)}  K_N = {K_N}  T(K_N) = {mp.nstr(T, 6)}  f(1) T(K_N) = {mp.nstr(f1 * T, 6)}")
    print("  x_k(p): " + ", ".join(mp.nstr(1 / r, 5) for r in R["p"][:8]) + " ...  x_K(p) = " + mp.nstr(1 / R["p"][-1], 5))
    print("  x_k(n): " + ", ".join(mp.nstr(1 / r, 5) for r in R["n"][:8]) + " ...  x_K(n) = " + mp.nstr(1 / R["n"][-1], 5))
    print("\n| nucleus | U = upper bound on B_cd (any coupler) | of which tail | U x Q_beta (MeV) | U x E_0 (MeV) | AME (MeV) | AME / (U Q_beta) |")
    print("|---|---|---|---|---|---|---|")
    U = {}
    for nm, s in (("2H", "pn"), ("3H", "pnn"), ("3He", "ppn"), ("4He", "pnpn")):
        head = mp.fsum(w(k + 1) * RB.f(1 / mp.fprod(R[Y][k] for Y in s)) for k in range(K_N))
        U[nm] = head + f1 * T
        print(f"| {nm} | {mp.nstr(U[nm], 10)} | {mp.nstr(f1 * T, 4)} | {mp.nstr(QB * U[nm], 6)} | {mp.nstr(E0 * U[nm], 6)} | "
              f"{AME[nm]} | {mp.nstr(AME[nm] / (QB * U[nm]), 5)} |")
    # D form (the scored tower sign): M_D = Sum_k w_k (f(1) - f(x_k)), so B_D = Sum_{k>=1} w_k [f(x_k(W)) - f(Prod x_k)]
    # binds iff kappa_k > 1. Since x_k(W) <= 1 (Cauchy-Schwarz), f(x_k(W)) <= f(1), and for EVERY whole word:
    #   B_D <= U_D := Sum_{k=1..K_N} w_k [f(1) - f(Prod_Y x_k(Y))] + f(1) T(K_N)   (tail: f(1) - f >= 0, <= f(1)).
    S1 = RB.br(2) ** 2 - 1
    print(f"\n  D form (scored sign; binds iff kappa > 1): B_D <= U_D for ANY coupler.  f(1) Sum_(k>=1) w_k = {mp.nstr(f1 * S1, 10)}")
    print("| nucleus | U_D (tower units) | U_D x Q_beta (MeV) | U_D x E_0 (MeV) | AME (MeV) | AME / (U_D Q_beta) | AME / (U_D E_0) |")
    print("|---|---|---|---|---|---|---|")
    UD = {}
    for nm, s in (("2H", "pn"), ("3H", "pnn"), ("3He", "ppn"), ("4He", "pnpn")):
        UD[nm] = mp.fsum(w(k + 1) * (f1 - RB.f(1 / mp.fprod(R[Y][k] for Y in s))) for k in range(K_N)) + f1 * T
        print(f"| {nm} | {mp.nstr(UD[nm], 10)} | {mp.nstr(QB * UD[nm], 6)} | {mp.nstr(E0 * UD[nm], 6)} | {AME[nm]} | "
              f"{mp.nstr(AME[nm] / (QB * UD[nm]), 5)} | {mp.nstr(AME[nm] / (E0 * UD[nm]), 5)} |")
    print("  -> 4He: both signs bounded below AME in Q_beta and in E_0." if QB * UD["4He"] < AME["4He"] and E0 * UD["4He"] < AME["4He"]
          else "  -> 4He: D-form bound does NOT exclude AME in one of the units.")
    print(f"\n  4He: B_cd(4He)/B_cd(2H) >= 12.72/2 = 6.36 would need B_cd(2H) <= U(4He)/6.36 = {mp.nstr(U['4He'] / 6.36, 6)}.")
    print(f"  [{time.time() - t0:.0f}s]")


if __name__ == "__main__":
    main()

"""Front F10k (epic qou-mfx2): the level combination and the vacuum form of the provisional M_tower.

Pre-registration: computations/probes/mtower/briefs/f10k_levels_vacuum_register.md (committed first).
Builds on F12c (#10539): P(N >= k) = tau(P_k) for N the initial symmetric run of the Markov-trace walk.

Run from the repository root:
    python3 computations/probes/mtower/f10k_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10j_rhat_probe as RH  # noqa: E402  (TL-module R^, words; f10j_cable_probe engine)

import sympy as sp  # noqa: E402

mp, C, F2C = RH.mp, RH.C, RH.F2C
q, h, qi, shifted = RH.q, RH.h, RH.qi, RH.shifted
f = F2C.M.tower_term_li2q
b = q ** -2


def e(v, d=12):
    return mp.nstr(v, d)


def unframe(word):
    out = []
    for c, d, g in word:
        beta = -d / h
        alpha = c - beta
        out.append((alpha * b + beta / b, -h * beta / b, g))
    return out


def rhat1(word, n):
    return RH.rhat(RH.blocks(unframe(word), n))


def main():
    print(f"q0 = {e(q, 25)}")

    print("\n== H2.1 tail-sum identity: Sum_k P(N>=k) g_k = E[Sum_(k<=N) g_k], exact (sympy, symbolic q, K = 6) ==")
    qs = sp.symbols("q", positive=True)
    Q = lambda k: (qs ** k - qs ** -k) / (qs - 1 / qs)
    tail = lambda k: Q(k + 1) / Q(2) ** k                              # tau(P_k) = P(N >= k)
    K = 6
    gs = sp.symbols(f"g0:{K + 1}")
    lhs = sum(tail(k) * gs[k] for k in range(K + 1))
    # P(N = m) = tail(m) - tail(m+1); truncate: N >= K lumped
    rhs = sum((tail(m) - tail(m + 1)) * sum(gs[k] for k in range(m + 1)) for m in range(K)) \
        + tail(K) * sum(gs[k] for k in range(K + 1))
    print(f"  lhs - rhs = {sp.simplify(lhs - rhs)}   (Lean tail_sum_finite)")
    print(f"  Sum_k tau(P_k) = E[N+1] = [2]^2 (F12c); vacuum M_F(1) = [2]^2 f(1) = {e(qi(2) ** 2 * f(mp.mpf(1)))}")

    print("\n== H2.2(i) per-level additivity A1 on a path of run length N: which readings add the slot costs? ==")
    print("  tail-sum: a path with run N contributes Sum_(k<=N) g_k (one term per level traversed): additive (A1).")
    print("  normalised w_k (T, F11c) reading E_T[g] = Sum_k P(N=k) g_k / ... : one term g_N per path: NOT additive.")
    print("  top block only (g_K at the top level): one term per path: NOT additive.")
    gtest = [sp.Integer(1)] * (K + 1)                                  # g_k = 1: additive reading counts levels
    print(f"  check with g_k = 1: tail-sum = {sp.simplify(sum(tail(k) for k in range(K + 1)))} "
          f"(-> E[N+1] = [2]^2 as K -> oo); normalised measure = 1 per path.")

    print("\n== H3.1 vacuum under piece-locality: M(A # U) = M(A) + M(U) and A # U = A force M(U) = 0 ==")
    f1 = f(mp.mpf(1))
    print(f"  M_F(U) = [2]^2 f(1) = {e(qi(2) ** 2 * f1)} != 0  -> F inconsistent with piece-locality (Lean vacuum_forced_zero)")
    print("  M_S(U) = Sum w_k (f(1) - f(1)) = 0;  M_D(U) = 0: both consistent.")

    print("\n== H3.2 sign: S = Sum w_k (f(x_k) - f(1)) <= 0 (x_k <= 1, f increasing); D = -S >= 0 ==")
    for x in (mp.mpf("0.1"), mp.mpf("0.5"), mp.mpf("0.99")):
        print(f"  x = {x}: f(x) - f(1) = {e(f(x) - f1, 8)}")

    print("\n== H3.3 stabilisation: R^_1(W) vs R^_1(W s_n^(+-1)) (TL route, def unframing) ==")
    W = {"p": (F2C.WP, 3), "n": (F2C.WN, 3),
         "pn.R33^2": (F2C.WP + shifted(F2C.WN, 3) + C.R33(0) + C.R33(0), 6)}
    for nm, (wd, n) in W.items():
        r0 = rhat1(wd, n)
        rp = rhat1(wd + [C.SIG(n - 1)], n + 1)
        rm = rhat1(wd + [C.SINV(n - 1)], n + 1)
        print(f"  {nm}: R^ = {e(r0)}   W s+ : {e(rp)}   W s- : {e(rm)}   ratios {e(rp / r0, 8)}, {e(rm / r0, 8)}")
    rU = rhat1([C.SIG(0)], 2)
    print(f"  unknot as closure of s on 2 strands: R^_1 = {e(rU)} (the 1-strand unknot has R^ = 1)")


if __name__ == "__main__":
    main()

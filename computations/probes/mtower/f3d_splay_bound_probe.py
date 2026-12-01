"""Front F3d (splay bound, owner "Anything salvage splay"): is B_whole <= B_piecelocal (hypothesis H)?

Pre-registered (to the lead, 2026-11-30 ~23:50Z) before this file was run. Objects are F10j(c)'s
(PR #10540 @ c63da54e5, f10j_unframed_rerun_probe.py), in the definition's unframing:

    M(w) = Sum_{k=0..K} w_k f(x_k(w)),  x_k = 1/R^_k in (0, 1],  x_0 = 1,  w_k = [k+1]/[2]^k,
    B_whole = Sum_Y M(Y) - M(W_T),   B_pl = Sum_{ij in P_T} b_ij,   b_ij = M(i) + M(j) - M(W_ij) (R33^2 pair word).

Exact decomposition  G := B_pl - B_whole = Sum_k w_k g_k  with
    g_0 = (|P_T| - (A - 1)) f(1)                       (T1: (A-1)(A-2)/2 f(1) >= 0; T2: 0),
    g_k = f(x_k(W_T)) + Sum_Y (deg_T(Y) - 1) f(x_k(Y)) - Sum_{ij in P_T} f(x_k(W_ij))   (k >= 1).

T-a  the x relation: kappa_k = x_k(W_T) Prod_Y x_k(Y)^(deg-1) / Prod_ij x_k(W_ij), and the 2H bond ratio.
T-b  the per-colour sign of g_1.
T-c  writhe: the exponent e = cr(C_T) - |P_T| cr(R33^2) of a universal per-crossing factor (the nucleon words
     cancel exactly from e because Sum_ij (cr(i) + cr(j)) = Sum_Y deg(Y) cr(Y)).

Run from the repository root, with F10's probes (branch claude/mtower-f10j-cable-2026-11-30) in F10_DIR:
    python3 computations/probes/mtower/f3d_splay_bound_probe.py F10_DIR
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(1, sys.argv[1] if len(sys.argv) > 1 else str(HERE))
sys.argv = sys.argv[:1] + ["1"]  # the F6b engine reads KMAX from argv[1]
import f10j_unframed_rerun_probe as U  # noqa: E402

mp, C, P, F2C = U.mp, U.C, U.P, U.F2C
f, w, h = U.f, U.w, U.h


def e(v, d=12):
    return mp.nstr(v, d)


def writhe(word):
    """Signed crossing count of a word of PURE letters: s = (1, 0, g) -> +1, s^-1 = (1, -h, g) -> -1."""
    out = 0
    for c, d, g in word:
        if d == 0:
            out += 1
        elif d == -h:
            out -= 1
        else:
            raise ValueError("mixed letter: no writhe")
    return out


def main():
    print(f"q0 = {e(U.q, 25)}  dps = {mp.mp.dps}  unframing b = q^-2;  K = 1 (exact TL modules)")
    W = {"p": F2C.WP, "n": F2C.WN}
    x = {Y: 1 / U.rhatU(W[Y], 3) for Y in W}
    print(f"  x_1(p) = {e(x['p'])}  x_1(n) = {e(x['n'])}   (F7 check: R^ = 4.03908097872, 5.44906329653)")
    xpair = {}
    for a, c in (("p", "n"), ("p", "p"), ("n", "n")):
        base, coup, n = U.coupled([a, c], "T2", W)
        xpair[(a, c)] = xpair[(c, a)] = 1 / U.rhatU(base + coup, n)
    for a, c in (("p", "n"), ("p", "p"), ("n", "n")):
        print(f"  pair {a}{c}: x_1 = {e(xpair[(a, c)])}   bond ratio x(ij)/(x(i)x(j)) = {e(xpair[(a, c)] / (x[a] * x[c]))}")
    r33 = writhe(C.R33(0) + C.R33(0))
    print(f"  writhe(R33^2) = {r33}")

    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    print("\n| nucleus | T | |P_T| | e (writhe exp.) | x_1(W_T) | kappa_1 | g_0/f(1) | g_1 | G (K=1) | B_pl - B_whole (F10) |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    M = lambda xs: w(0) * f(mp.mpf(1)) + mp.fsum(w(k) * f(v) for k, v in enumerate(xs, start=1))
    for nm, s in nuclei.items():
        A = len(s)
        for T in ("T1", "T2"):
            base, coup, n = U.coupled(list(s), T, W)
            xw = 1 / U.rhatU(base + coup, n)
            pairs = [(i, j) for i in range(A) for j in range(i + 1, A)] if T == "T1" else [(i, i + 1) for i in range(A - 1)]
            deg = [sum(1 for pr in pairs if i in pr) for i in range(A)]
            kappa = xw * mp.fprod(x[s[i]] ** (deg[i] - 1) for i in range(A)) / mp.fprod(xpair[(s[i], s[j])] for i, j in pairs)
            g0c = len(pairs) - (A - 1)
            g1 = f(xw) + mp.fsum((deg[i] - 1) * f(x[s[i]]) for i in range(A)) - mp.fsum(f(xpair[(s[i], s[j])]) for i, j in pairs)
            G = w(0) * g0c * f(mp.mpf(1)) + w(1) * g1
            Bw = mp.fsum(M([x[Y]]) for Y in s) - M([xw])
            Bp = mp.fsum(M([x[s[i]]]) + M([x[s[j]]]) - M([xpair[(s[i], s[j])]]) for i, j in pairs)
            ex = writhe(coup) - len(pairs) * r33
            print(f"| {nm} | {T} | {len(pairs)} | {ex} | {e(xw)} | {e(kappa)} | {g0c} | {e(g1)} | {e(G)} | {e(Bp - Bw)} |")
    print(f"\n  f(1) = {e(f(mp.mpf(1)))}  w_0 = {e(w(0))}  w_1 = {e(w(1))}")


if __name__ == "__main__":
    main()

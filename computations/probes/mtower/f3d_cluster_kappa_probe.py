"""Front F3d, re-aimed (owner adopted CLUSTER DECOMPOSITION, 2026-12-01: M(A u B) = M(A) + M(B)).

Binding is measured against the unlinked tensor-product baseline, x_k(A (x) B) = x_k(A) x_k(B):
    B_cd(W) = M(pieces tensored) - M(W) = Sum_{k>=1} w_k [ f(Prod_Y x_k(Y)) - f(x_k(W)) ]     (k = 0 cancels),
so, f being increasing, colour k BINDS iff  kappa_k := x_k(W) / Prod_Y x_k(Y) < 1  (kappa_k > 1 anti-binds).
The splay result (F3c, PR #10548; Lean SplayDefect.splay_defect) is the formal statement of the artifact this
baseline removes: f(x_A x_B) - f(x_A) - f(x_B) = h ln[E(x_A x_B)/(E(x_A)E(x_B))] < 0.

This file: pair words W_p/n (x) W_p/n with the cable coupler R33^2 (F10j(c)'s pair word) and the single exchange
R33, colours k = 1..K, from F7's fusion engine (PR #10545; arb balls, unframed, checked against F10 at k = 1).
The whole-nucleus words (3H, 3He, 4He) at high k are the qou-5a9z sibling's (block-tree factorisation); their
k = 1 values are in f3d_splay_bound_probe.out.txt (x_1(W_T)).

Run from the repository root, with F7's engine in F7_DIR:
    python3 computations/probes/mtower/f3d_cluster_kappa_probe.py F7_DIR K
"""
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
F7_DIR = sys.argv[1]
K = int(sys.argv[2]) if len(sys.argv) > 2 else 4
KW = int(sys.argv[3]) if len(sys.argv) > 3 else 1   # colours for the whole-nucleus words (n = 9, 12)
sys.argv = sys.argv[:1] + [F7_DIR]  # f3d_ratio_bound_probe reads F7_DIR from argv[1] (and resets argv for F6b)
import f3d_ratio_bound_probe as RB  # noqa: E402  (engine wrappers, f, R33, words; F7_DIR on sys.path)

mp, F2C = RB.mp, RB.F2C


def main():
    t0 = time.time()
    RB.E.set_q(mp.nstr(RB.q, 90))
    w = lambda k: RB.br(k + 1) / RB.br(2) ** k
    print(f"q0 = {mp.nstr(RB.q, 25)}  work dps 90  K = {K}   binding at colour k  <=>  kappa_k < 1")
    W = {"p": F2C.WP, "n": F2C.WN}
    R = {Y: RB.rhats(W[Y], K, Y, t0)[0] for Y in W}
    rows = {}
    for cpl, C in (("R33^2", RB.R33(0) + RB.R33(0)), ("R33", RB.R33(0))):
        for a, b in (("p", "n"), ("p", "p"), ("n", "n")):
            word = W[a] + F2C.shifted(W[b], 3) + C
            Rab, rad = RB.rhats(word, K, f"{a}{b}.{cpl}", t0)
            kap = [R[a][k] * R[b][k] / Rab[k] for k in range(K)]  # x_W / (x_a x_b) = R_a R_b / R_W
            Bcd = [w(k + 1) * (RB.f(1 / (R[a][k] * R[b][k])) - RB.f(1 / Rab[k])) for k in range(K)]
            rows[(a + b, cpl)] = (kap, Bcd, rad)
    print("\n| pair | coupler | " + " | ".join(f"kappa_{k}" for k in range(1, K + 1)) + " | B_cd partial (k<=K) | sign |")
    print("|---|---|" + "---|" * K + "---|---|")
    for (pr, cpl), (kap, Bcd, rad) in rows.items():
        tot = mp.fsum(Bcd)
        print(f"| {pr} | {cpl} | " + " | ".join(mp.nstr(v, 8) for v in kap) + f" | {mp.nstr(tot, 10)} | "
              + ("binds" if tot > 0 else "anti-binds") + " |")
    print(f"\n  per-colour B_cd terms w_k[f(x_a x_b) - f(x_ab)]:")
    for (pr, cpl), (kap, Bcd, rad) in rows.items():
        print(f"    {pr}.{cpl}: " + ", ".join(mp.nstr(v, 6) for v in Bcd))
    SIG, SINV = F2C.SIG, F2C.SINV

    def whole(order, T):
        A = len(order)
        n = 3 * A
        base = []
        for i, Y in enumerate(order):
            base += F2C.shifted(W[Y], 3 * i)
        if T == "T1":
            coup = [SIG(g) for _ in range(n) for g in range(n - 1)]
            for i in range(A):
                coup += [SINV(3 * i + 1), SINV(3 * i)] * 3
        elif T == "T2":
            coup = [l for i in range(A - 1) for l in RB.R33(3 * i) + RB.R33(3 * i)]
        else:  # "R33-chain": single exchange between neighbours
            coup = [l for i in range(A - 1) for l in RB.R33(3 * i)]
        return base + coup
    print(f"\n  whole-nucleus words, colours k <= {KW} (T1 = F10j(c) full twist, T2 = R33^2 chain, R33-chain):")
    print("| nucleus | coupler | " + " | ".join(f"kappa_{k}" for k in range(1, KW + 1)) + " | B_cd partial (k<=KW) |")
    print("|---|---|" + "---|" * KW + "---|")
    Bcd_whole = {}
    for nm, s in (("2H", "pn"), ("3H", "pnn"), ("3He", "ppn"), ("4He", "pnpn")):
        for T in ("T1", "T2", "R33-chain"):
            Rw = RB.rhats(whole(list(s), T), KW, f"{nm}.{T}", t0)[0]
            prodR = [mp.fprod(R[Y][k] for Y in s) for k in range(KW)]
            kap = [prodR[k] / Rw[k] for k in range(KW)]
            b = mp.fsum(w(k + 1) * (RB.f(1 / prodR[k]) - RB.f(1 / Rw[k])) for k in range(KW))
            Bcd_whole[(nm, T)] = b
            print(f"| {nm} | {T} | " + " | ".join(mp.nstr(v, 8) for v in kap) + f" | {mp.nstr(b, 10)} |", flush=True)
    print("\n  ratio test on B_cd (k <= KW; AME 4He/2H 12.72):")
    for T in ("T1", "T2", "R33-chain"):
        b2 = Bcd_whole[("2H", T)]
        print(f"    {T}: B_cd(2H) = {mp.nstr(b2, 8)}  " + "  ".join(
            f"{nm}/2H = {mp.nstr(Bcd_whole[(nm, T)] / b2, 6)}" for nm in ("3H", "3He", "4He"))
            + ("   (2H anti-bound: ratio test inapplicable)" if b2 <= 0 else ""))
    print(f"\n  check (k = 1): kappa_1(pn.R33^2) = {mp.nstr(rows[('pn', 'R33^2')][0][0], 12)} vs 1.34139211383 (TL, f3d_splay_bound_probe)")
    print(f"  [{time.time() - t0:.0f}s]")


if __name__ == "__main__":
    main()

"""Front F3c (epic qou-mtwr): role and sign of Sum_k f(R_k) in m(W); is the polylog a tower effect?

Pre-registered (posted to the owner before computing). Conventions as F3b: f = -Li_2^q(-.),
q = q0, convention D z = q^3/(q^2+1), dagger T_w -> T_{w^-1}, mpmath at COMPUTE_DPS.

ITEM S  The 2-strand slot: R(a + b sigma) = 1 + v (b/(a + b z))^2 with v = Var(sigma) =
        h z + 1 - z^2 = [3]/[2]^2 (sympy-exact at symbolic q), checked on the three bond values.
ITEM T2 Are the telescoping ratios geometric in the tower level, R_k = 1 + c q^{-(2k+1)}?
        (i)  q-symmetrizer P_n (the Hecke image of the Jones-Wenzl projector; tau(P_n) =
             [n+1]/[2]^n checked): predicted R_k = [2][k]/[k+1] = 1 + [k-1]/[k+1], k <= n.
        (ii) ordered slot product prod_j (1 + c sigma_j): R_k = 1 + v c^2/(1 + c z)^2, constant.
        For each: the best geometric c_k := (R_k - 1) q^{2k+1}; geometric iff c_k is constant.
ITEM L1 The f(1/R) chart on the low hadrons (diagnostic; B = E_0 (m_free - m_atom), only the
        single-slot term swapped, as in f3b_low_hadron_impact_probe).

Run from the repository root:
    python3 computations/probes/mtower/f3c_role_sign_probe.py
"""
import sys
from itertools import permutations
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import f3b_low_hadron_impact_probe as L  # noqa: E402
import sympy as sp  # noqa: E402

mp, X, M, F, f = G.mp, G.X, G.M, G.F, G.f
q, h, z = X.q, X.h, X.z


def qi(n):
    return (q ** n - q ** -n) / (q - 1 / q)


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def qsym(n):
    """P_n = Sum_w q^{l(w)} T_w / Sum_w q^{2 l(w)}: idempotent, sigma_i P = q P."""
    ws = list(permutations(range(n)))
    nrm = mp.fsum(q ** (2 * length(w)) for w in ws)
    return {w: q ** length(w) / nrm for w in ws}


def main():
    print(f"q = {mp.nstr(q, 25)}  dps = {mp.mp.dps}")

    # ------------------------------------------------------------ ITEM S
    print("\n== ITEM S: the 2-strand slot ==")
    Q = sp.symbols("q", positive=True)
    zs = Q ** 3 / (Q ** 2 + 1)
    v_sym = sp.factor(sp.simplify((Q - 1 / Q) * zs + 1 - zs ** 2))
    br3_over_br2sq = sp.factor(sp.simplify((Q ** 2 + 1 + Q ** -2) / (Q + 1 / Q) ** 2))
    print(f"  Var(sigma) = h z + 1 - z^2 = {v_sym}  ;  [3]/[2]^2 = {br3_over_br2sq}  "
          f"equal: {sp.simplify(v_sym - br3_over_br2sq) == 0}")
    v = h * z + 1 - z * z
    worst = mp.mpf(0)
    for (a, b) in [(1, 0.5), (0.3, -1.2), (2, 3)]:
        a, b = mp.mpf(a), mp.mpf(b)
        x = X.word_elem([(b, a, 0)], 2)
        R = G.R_direct(x, 2)[1]
        worst = max(worst, abs(R - (1 + v * (b / (a + b * z)) ** 2)))
    print(f"  R(a + b s) = 1 + v (b/(a+bz))^2 on 3 test slots: max dev {mp.nstr(worst, 3)}")
    # the bond pieces of the nuclei are 2-strand pieces: read off their effective t = b/(a+bz)
    for nm, Z, N in (("2H", 1, 1), ("4He", 2, 2)):
        w = M.atom_braid_word_3A(Z, N, q=q)
        for p in X.pieces(w):
            s, m = X.shift(p)
            if X.strands(s) == 2:
                R = G.R_direct(X.word_elem(s, 2), 2, s)[1]
                print(f"  {nm} bond piece at gen {m}: {len(s)} letters, R_b = {mp.nstr(R, 15)}, "
                      f"t^2 = (R_b - 1)/v = {mp.nstr((R - 1) / v, 15)}")

    # ------------------------------------------------------------ ITEM T2
    print("\n== ITEM T2: are the R_k geometric in the tower level? ==")
    print("  (i) q-symmetrizer P_n (Hecke image of the Jones-Wenzl projector)")
    for n in (2, 3, 4, 5):
        P = qsym(n)
        idem = F.diff(F.mul(P, P), P)
        tP = X.tau(P)
        R = G.R_direct(P, n)
        pred = [mp.mpf(1)] + [qi(2) * qi(k) / qi(k + 1) for k in range(2, n + 1)]
        dev = max(abs(a - b) for a, b in zip(R, pred))
        cg = [(r - 1) * q ** (2 * k + 1) for k, r in enumerate(R, start=1)][1:]
        print(f"   n={n}: |P^2-P| {mp.nstr(idem, 3)}  tau(P) - [n+1]/[2]^n = {mp.nstr(tP - qi(n + 1) / qi(2) ** n, 3)}"
              f"  R = {[mp.nstr(r, 10) for r in R]}  |R - [2][k]/[k+1]| = {mp.nstr(dev, 3)}"
              f"\n          c_k = (R_k-1) q^(2k+1), k>=2: {[mp.nstr(c, 8) for c in cg]}")
    print(f"   R_k -> 1 + q^-2 = {mp.nstr(1 + q ** -2, 12)} as k -> oo: NOT 1 + c q^-(2k+1) (that -> 1)")
    print("  (ii) ordered slot product prod_j (1 + c sigma_j), c = 1/2")
    c = mp.mpf("0.5")
    for n in (3, 4, 5):
        word = [(c, 1, j) for j in range(n - 1)]
        R = G.R_direct(X.word_elem(word, n), n, word)
        print(f"   n={n}: R = {[mp.nstr(r, 12) for r in R]}  predicted constant 1 + v c^2/(1+cz)^2 = "
              f"{mp.nstr(1 + v * c * c / (1 + c * z) ** 2, 12)}")
    print("  geometric R_k = 1 + c q^-(2k+1) requires level-dependent slot coefficients c_k with\n"
          "  v (c_k/(1 + c_k z))^2 = c q^-(2k+1): a construction (a choice of element), not an output of\n"
          "  the tower. None of the pre-registered tower elements produces it.")

    # ------------------------------------------------------------ ITEM L1
    print("\n== ITEM L1: the f(1/R) chart on the low hadrons (diagnostic only) ==")
    E0 = L.E0
    print("| nucleus | B_AME | B_code (S) | B with Sum f(R) | B with Sum f(1/R) | B_f(1/R)/B_AME |")
    print("|---|---|---|---|---|---|")
    for nm, Z, N in L.LOW[2:]:
        A_ = Z + N; n = 3 * A_
        out = {}
        for tag, inter in (("atom", True), ("free", False)):
            w = M.atom_braid_word_3A(Z, N, q=q, include_inter=inter)
            t = L.tower(w, n)
            Rr = G.R_factored(w, n)
            t["Ainv"] = mp.fsum(f(1 / r) for r in Rr)
            out[tag] = t
        a, fr = out["atom"], out["free"]
        base = lambda d: d["desc"] + d["cross"]
        Bc = E0 * ((base(fr) + fr["S"]) - (base(a) + a["S"]))
        Bs = E0 * ((base(fr) + fr["A"]) - (base(a) + a["A"]))
        Bi = E0 * ((base(fr) + fr["Ainv"]) - (base(a) + a["Ainv"]))
        BA = mp.mpf(X.BA_REF[nm]) * A_
        print(f"| {nm} | {mp.nstr(BA, 6)} | {mp.nstr(Bc, 8)} | {mp.nstr(Bs, 8)} | {mp.nstr(Bi, 8)} | {mp.nstr(Bi / BA, 5)} |")
    print("  per bond: f(1/R_b) - f(1) = [f(1) - f(R_b)] + (h/4 ln q) ln^2 R_b + O(8e-42) <= 0 (f increasing,"
          " 1/R_b <= 1): every bond binds in this chart, with no sign chosen by hand.")


if __name__ == "__main__":
    main()

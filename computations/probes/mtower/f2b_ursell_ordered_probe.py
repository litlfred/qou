"""Front F2b, part 2 (epic qou-mtwr): the ordered-word Ursell pair term.

Owner rulings 2026-11-30: "Combine (Recommended)" (connectedness/Ursell is the
principle; the connected moments come from the ORDERED word with a DERIVED
coefficient, not z^2), confirmed over "No pair term" on the conflict card.

Pre-registered (posted to the owner before computing; nothing tuned):
  g(x) = f(|x|) - f(1), f = -Li_2^q(-.) (as F1).  V_i = tau(W_i) (grouped slot,
  Markov: z a_i + b_i; = binding_3A_tower's jones_wenzl V-hat; empty slot V = 1).
  x_ij = ORDERED subword of the letters on generators i, j.
      U_ij = g(tau(x_ij)) - g(V_i) - g(V_j)
  Derived coefficient: Moebius inversion of G(S) = g(tau(x_S)) over slot subsets,
  truncated at pairs, gives coefficient 1 on Sum U_ij (prediction: z^2 is already
  inside tau(x_ij)).  Comparison column: F1 interim z^2 Sum_{i<j} u_ij,
  u_ij = g(V_i V_j) - g(V_i) - g(V_j).  Binding columns d(.)/A = (free - atom)/A
  (F1's sign).  Tests: identity slot (U = 0), w s_n^{+-1} (prediction: neither form
  invariant).

Run from the repository root:
    python3 computations/probes/mtower/f2b_ursell_ordered_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402  (sets COMPUTE_DPS)
import f3b_slot_sum_variants_probe as B  # noqa: E402
import f2b_word_order_probe as W  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
f = M.tower_term_li2q
F1 = f(mp.mpf(1))


def g(x):
    return f(abs(x)) - F1


def e(v, d=16):
    return mp.nstr(v, d)


def slots(wd, n):
    ab = W.slot_ab(wd)
    return [W.tau_lin(*ab[i]) if i in ab else mp.mpf(1) for i in range(n - 1)]


def tau_sub(wd, i, j):
    """tau of the ordered subword on generators i, j (shifted to H_{j-i+2})."""
    sub = [t for t in wd if t[2] in (i, j)]
    if not sub:
        return mp.mpf(1)
    s, _ = X.shift(sub)
    return X.trace_factored(s)[0]


def pair_sums(wd, n):
    V = slots(wd, n)
    gens = {t[2] for t in wd}
    pc = {}
    for p in X.pieces(wd):
        for t in p:
            pc[t[2]] = id(p)
    U_in = U_x = u = mp.mpf(0)
    maxdiff = mp.mpf(0)
    for i in range(n - 1):
        for j in range(i + 1, n - 1):
            uij = g(V[i] * V[j]) - g(V[i]) - g(V[j])
            u += uij
            if i in gens and j in gens:
                tij = tau_sub(wd, i, j)
            else:
                tij = V[i] * V[j]
            Uij = g(tij) - g(V[i]) - g(V[j])
            if i in gens and j in gens and pc[i] == pc[j]:
                U_in += Uij
            else:
                U_x += Uij
                maxdiff = max(maxdiff, abs(Uij - uij))
    rem = g(W.tau_word(wd)[0]) - mp.fsum(g(v) for v in V) - (U_in + U_x)
    return dict(V=V, U_in=U_in, U_x=U_x, U=U_in + U_x, u=u, rem=rem, maxdiff=maxdiff)


def main():
    print(f"q = {e(q, 25)}  z = {e(z, 25)}  z^2 = {e(z * z, 25)}  f(1) = {e(F1, 25)}")
    print("\n== 1. per nucleus: ordered-word U (coefficient 1) vs F1 interim z^2 Sum u ==")
    print("  nuc  | Sum U atom: intra     cross            | Sum U free | max|U-u| cross |"
          " dU/A            dU_intra/A  | F1 z^2 du/A      du/A (coef 1)")
    rows = {}
    for nm, Z, N in B.NUC:
        A = Z + N; n = 3 * A
        ra = pair_sums(W.word(Z, N, True), n)
        rf = pair_sums(W.word(Z, N, False), n)
        rows[nm] = (ra, rf, A)
        dU = (rf["U"] - ra["U"]) / A
        dUi = (rf["U_in"] - ra["U_in"]) / A
        du = (rf["u"] - ra["u"]) / A
        md = max(ra["maxdiff"], rf["maxdiff"])
        print(f"  {nm:>4} | {e(ra['U_in'], 12):>16} {e(ra['U_x'], 12):>16} | {e(rf['U'], 12):>14} |"
              f" {e(md, 3):>9} | {e(dU, 12):>16} {e(dUi, 3):>10} | {e(z * z * du, 12):>16} {e(du, 12):>16}")
    print("  check: F1 out column 'z^2 d sum u/A' (2H 0.008250286942, 12C -0.1784188384)")
    print("\n  Ursell remainder g(tau x) - Sum g(V_i) - Sum U_ij (higher clusters), atom:")
    for nm in ("p", "n", "2H", "4He", "12C"):
        ra, rf, A = rows[nm]
        print(f"    {nm:>4}: {e(ra['rem'], 16)}   free: {e(rf['rem'], 16)}")

    print("\n== 2. identity slot: x -> x (x) 1 (p in H_4) ==")
    wp = W.word(1, 0, True)
    r3, r4 = pair_sums(wp, 3), pair_sums(wp, 4)
    print(f"  Sum U: H_3 {e(r3['U'], 20)}  H_4 {e(r4['U'], 20)}  diff {e(r4['U'] - r3['U'], 3)}")
    print(f"  Sum u: H_3 {e(r3['u'], 20)}  H_4 {e(r4['u'], 20)}  diff {e(r4['u'] - r3['u'], 3)}")

    print("\n== 3. Markov moves w s_n^{+-1} (p: H_3 -> H_4) ==")
    for lab, let in (("x s_3", (1, 0, 2)), ("x s_3^-1", (1, -h, 2))):
        r = pair_sums(wp + [let], 4)
        Vn = r["V"][2]
        print(f"  {lab:<9}: V_new = {e(Vn, 12)}  g(V_new) = {e(g(Vn), 12)}"
              f"  dSum U = {e(r['U'] - r3['U'], 12)}  dSum u = {e(r['u'] - r3['u'], 12)}"
              f"  (z^2 du = {e(z * z * (r['u'] - r3['u']), 12)})")
    print("  conjugation by s_0^{+-1}, s_1^{+-1}:")
    sig, sinv = (lambda k: (1, 0, k)), (lambda k: (1, -h, k))
    for lab, y, yi in (("s0", sig(0), sinv(0)), ("s1", sig(1), sinv(1)),
                       ("s0^-1", sinv(0), sig(0)), ("s1^-1", sinv(1), sig(1))):
        r = pair_sums([y] + wp + [yi], 3)
        print(f"    {lab:<6}: dSum U = {e(r['U'] - r3['U'], 6)}   dSum u = {e(r['u'] - r3['u'], 6)}")
    a3, b3 = [sig(0), sig(1), sig(0)], [sig(1), sig(0), sig(1)]
    ra_, rb_ = pair_sums(a3 + wp, 3), pair_sums(b3 + wp, 3)
    print(f"  braid-relation rewrite s0s1s0 -> s1s0s1 in front: dSum U = {e(rb_['U'] - ra_['U'], 12)}"
          f"   dSum u = {e(rb_['u'] - ra_['u'], 12)}")

    print("\n== 4. The R chart: bonds are single-slot second-moment ratios; no cross pair ==")
    print("  Sum f(R_k) is piece-local (F3b ITEM 0; F1), so every cross-piece Ursell function of")
    print("  order >= 2 vanishes identically. Check: the bond piece's R = tau(l^2)/tau(l)^2 of the")
    print("  bond letter l = c s + d alone (= F6's universal R_{n+1}).")
    worst = mp.mpf(0)
    seen = {}
    for nm, Z, N in B.NUC[2:]:
        wd = W.word(Z, N, True)
        R = B.R_factored(wd, 3 * (Z + N))
        for p in X.pieces(wd):
            if len(p) == 1:
                c, d, gg = p[0]
                r = W.tau_sq(c, d) / W.tau_lin(c, d) ** 2
                worst = max(worst, abs(r - R[gg + 1]))
                seen.setdefault(e(d / h, 8), r)
    print(f"  all bonds, 11 nuclei: max|R_bond - tau(l^2)/tau(l)^2| = {e(worst, 3)}")
    for k, v in seen.items():
        print(f"    bond letter s + ({k}) h : R_bond = {e(v, 15)}")
    print("\n  Two charts, binding per nucleon (free - atom)/A:")
    print("  nuc  | V-hat chart: Sum U (coef 1)   F1 z^2 Sum u | R chart: Sum f(R_k)   -Sum_bonds g(R_b)/A")
    for nm, Z, N in B.NUC[2:]:
        A = Z + N; n = 3 * A
        ra, rf, _ = rows[nm]
        wa, wf = W.word(Z, N, True), W.word(Z, N, False)
        dR = (B.SA(B.R_factored(wf, n)) - B.SA(B.R_factored(wa, n))) / A
        bonds = mp.fsum(g(W.tau_sq(c, d) / W.tau_lin(c, d) ** 2)
                        for p in X.pieces(wa) if len(p) == 1 for c, d, _ in p)
        print(f"  {nm:>4} | {e((rf['U'] - ra['U']) / A, 12):>20} {e(z * z * (rf['u'] - ra['u']) / A, 12):>16} |"
              f" {e(dR, 12):>18} {e(-bonds / A, 12):>18}")
    print("  (the R-chart columns agree identically: its binding is a sum of single bond terms)")


if __name__ == "__main__":
    main()

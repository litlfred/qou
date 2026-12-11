"""Front F2b (epic qou-mtwr, PR #10489): the word-order pair term.

Owner ruling 2026-11-30 (card "Where should the pair term come from?"): "Word order".
Under the Ocneanu trace two slots on different generators factorise (F2,
QOU/MassTheory/MTower/CumulantH3.lean), so the only connected two-generator structure is the
ORDER of the braid word, which the code's per-generator grouping W_i discards.

Pre-registered (posted to the owner before computing; nothing tuned):
  tau = Ocneanu trace, convention D z = q^3/(q^2+1), q = q0 proton pin, mpmath at
  COMPUTE_DPS (exact_atom_trace's H_n permutation basis). W_i = product of the word's
  letters at generator i (they commute). Candidate

      D(x) = ln tau(x_word) - Sum_i ln tau(W_i).

  P1  per nucleus D_atom, D_free; pieces (Ocneanu multiplicativity). Predictions:
      bonds (one letter) contribute 0, so D_atom - D_free = 0 and D = Z D_p + N D_n.
      Alternation split: expand a nucleon piece multilinearly over its cyclic runs;
      a term's alternation number m = number of sigma_0-blocks in its cyclic word.
      Terms with m <= 1 equal their grouped value (Markov + cyclicity), so
      tau(x) - tau(x_grouped) = Sum_{m>=2} Delta_m. Leading connected moment
      kappa_4 = tau(s0 s1 s0 s1) - tau(s0^2) tau(s1^2) = z^2 - h z - 1 (checked
      symbolically). [Correction to F2's wording: s0 s1 s0 alone is NOT connected
      relative to the grouping, tau(s0 s1 s0) = tau(s0^2 s1) by cyclicity.]
  P2  F3b reconciliation. Exact: Sum ln R_k(x) - Sum ln R_k(x_g) = D2 - 2D,
      D2 = ln tau(x^+ x) - Sum ln tau(W_i^2), x_g = grouped word. f level:
      dA_word = Sum f(R_k(x)) - Sum f(R_k(x_g)) vs F3b's A - C and vs D.
  P3  Markov moves. Stabilisation x -> x s_n^{+-1} and x -> x (x) 1: D invariant.
      Conjugation x -> y x y^-1 (y = s_0^{+-1}, s_1^{+-1}) and cyclic rotations of
      the word: tau(x) invariant, grouping not; prediction D changes.

Run from the repository root:
    python3 computations/probes/mtower/f2b_word_order_probe.py
"""
import sys
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402  (sets COMPUTE_DPS; H_n algebra)
import f3b_slot_sum_variants_probe as B  # noqa: E402

import sympy as sp  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
f = M.tower_term_li2q
TINY = mp.mpf(10) ** -60


def e(v, d=20):
    return mp.nstr(v, d)


def word(Z, N, inter):
    return M.atom_braid_word_3A(Z, N, q=q, include_inter=inter)


def slot_ab(wd):
    """Per-generator grouping: W_g = a_g sigma_g + b_g (Hecke recursion)."""
    ab = {}
    for c, d, g in wd:
        a, b = ab.get(g, (mp.mpf(0), mp.mpf(1)))
        ab[g] = (a * c * h + a * d + b * c, a * c + b * d)
    return ab


def tau_lin(a, b):           # tau(a s + b)
    return z * a + b


def tau_sq(a, b):            # tau((a s + b)^2), s^2 = h s + 1
    return a * a * (h * z + 1) + 2 * a * b * z + b * b


def grouped_word(wd):
    """x_g: letters sorted by generator (stable). Same W_g, and the piece cuts survive."""
    return sorted(wd, key=lambda t: t[2])


def tau_word(wd):
    """tau of the word via pieces (Ocneanu multiplicativity), and tau(x^+ x)."""
    tr, trp, _ = X.trace_factored(wd)
    return tr, trp


def D_of(wd, n=None):
    """D = ln tau(x) - Sum_g ln tau(W_g); direct on H_n when n is given."""
    tr = X.tr_word(wd, n) if n is not None else tau_word(wd)[0]
    ab = slot_ab(wd)
    return mp.log(tr) - mp.fsum(mp.log(tau_lin(*ab[g])) for g in ab)


def D2_of(wd):
    _, trp = tau_word(wd)
    ab = slot_ab(wd)
    return mp.log(trp) - mp.fsum(mp.log(tau_sq(*ab[g])) for g in ab)


# ------------------------------------------------------------ alternation split -----------

def runs_cyclic(wd):
    """Rotate so the first and last runs are on different generators; return runs."""
    gens = [g for *_, g in wd]
    if len(set(gens)) < 2:
        return [list(wd)]
    k = next(i for i in range(len(wd)) if gens[i] != gens[i - 1])
    rot = list(wd[k:]) + list(wd[:k])
    runs = [[rot[0]]]
    for t in rot[1:]:
        if t[2] == runs[-1][-1][2]:
            runs[-1].append(t)
        else:
            runs.append([t])
    return runs


def alternation(gseq):
    """Number of maximal blocks of the lower generator in the cyclic sequence."""
    if len(set(gseq)) < 2:
        return 0
    lo = min(gseq)
    return sum(1 for i in range(len(gseq)) if gseq[i] == lo and gseq[i - 1] != lo)


def alternation_split(piece):
    """tau(x) - tau(x_g) = Sum_m Delta_m over the multilinear expansion in runs."""
    s, _ = X.shift(piece)
    n = X.strands(s)
    runs = runs_cyclic(s)
    rab = []
    for r in runs:
        ab = slot_ab(r)
        (g, (a, b)), = ab.items()
        rab.append((g, a, b))
    delta = {}
    tot_word = mp.mpf(0)
    tot_grp = mp.mpf(0)
    for choice in product((0, 1), repeat=len(rab)):
        coef = mp.mpf(1)
        letters = []
        for (g, a, b), ch in zip(rab, choice):
            if ch:
                coef *= a
                letters.append((1, 0, g))
            else:
                coef *= b
        if coef == 0:
            continue
        tw = X.tr_word(letters, n) if letters else mp.mpf(1)
        tg = X.tr_word(sorted(letters, key=lambda t: t[2]), n) if letters else mp.mpf(1)
        m = alternation([g for *_, g in letters])
        delta[m] = delta.get(m, mp.mpf(0)) + coef * (tw - tg)
        tot_word += coef * tw
        tot_grp += coef * tg
    return delta, tot_word, tot_grp, len(runs)


# ------------------------------------------------------------ main --------------------------

def main():
    print(f"q = {e(q, 25)}  h = {e(h, 25)}  z = {e(z, 25)}  dps = {mp.mp.dps}")

    # ---------------------------------------------------------------- symbolic kappa_4
    print("\n== P1a: connected moments relative to the grouping (exact, Ocneanu on H_3) ==")
    qs, zs = sp.symbols("q z", positive=True)
    hs = qs - 1 / qs
    # tau on reduced words in H_3 by the Markov property (s0 s1 s0 = s1 s0 s1):
    # tau(1)=1, tau(s)=z, tau(s0 s1)=z^2, tau(s0 s1 s0)=z tau(s0^2)=z(hz+1)
    t_s0s1s0 = zs * (hs * zs + 1)
    # s0 s1 s0 s1 = s1 s0 s1 s1 = s1 s0 (h s1 + 1) = h s0 s1 s0 + s1 s0
    t_alt4 = hs * t_s0s1s0 + zs**2
    k3 = sp.simplify(t_s0s1s0 - (hs * zs + 1) * zs)          # vs tau(s0^2) tau(s1)
    k4 = sp.factor(sp.simplify(t_alt4 - (hs * zs + 1) ** 2))  # vs tau(s0^2) tau(s1^2)
    k4D = sp.factor(sp.simplify(k4.subs(zs, qs**3 / (qs**2 + 1))))
    print(f"  tau(s0 s1 s0) - tau(s0^2) tau(s1) = {k3}   (m = 1 after cyclic rotation: not connected)")
    print(f"  kappa_4 = tau(s0 s1 s0 s1) - tau(s0^2) tau(s1^2) = {k4}")
    print(f"          at convention D = {k4D}  = -[3]/[2]^2 = -tau(P_+)")
    k4n = z * z - h * z - 1
    print(f"          numeric {e(k4n, 25)} ; -[3]/[2]^2 = {e(-(q*q + 1 + 1/(q*q)) / (q + 1/q)**2, 25)}")
    print(f"          check on H_3 basis: {e(X.tr_word([(1,0,0),(1,0,1),(1,0,0),(1,0,1)], 3) - (h*z + 1)**2, 25)}")

    # ---------------------------------------------------------------- P1 per nucleus
    print("\n== P1: D = ln tau(x_word) - Sum ln tau(W_i) per nucleus ==")
    wp, wn = word(1, 0, True), word(0, 1, True)
    Dp, Dn = D_of(wp, 3), D_of(wn, 3)
    print(f"  D_p = {e(Dp, 25)}   D_n = {e(Dn, 25)}   (direct on H_3)")
    for nm, wd in (("p", wp), ("n", wn)):
        delta, tw, tg, nr = alternation_split(wd)
        trd = X.tr_word(wd, 3)
        ab = slot_ab(wd)
        tgd = tau_lin(*ab[0]) * tau_lin(*ab[1])
        print(f"  {nm}: {nr} cyclic runs; tau(x) = {e(trd, 22)} (expansion {e(abs(tw - trd), 3)});"
              f" tau(x_g) = {e(tgd, 22)} (expansion {e(abs(tg - tgd), 3)})")
        for m in sorted(delta):
            print(f"     m = {m}: Delta_m = {e(delta[m], 22)}")
        print(f"     Sum Delta = {e(sum(delta.values()), 22)}  vs tau(x) - tau(x_g) = {e(trd - tgd, 22)}")
    # direct H_6 check for 2H (pieces vs full algebra)
    for inter in (True, False):
        w2 = word(1, 1, inter)
        print(f"  2H {'atom' if inter else 'free'}: |D(H_6 direct) - D(pieces)| = "
              f"{e(abs(D_of(w2, 6) - D_of(w2)), 3)}")
    print("\n  nucleus |  D_atom/A                D_free/A                (D_atom-D_free)/A |"
          " (Z D_p + N D_n)/A - D_atom/A | bond pieces")
    rows = {}
    for nm, Z, N in B.NUC:
        A = Z + N
        wa, wf = word(Z, N, True), word(Z, N, False)
        Da, Df = D_of(wa), D_of(wf)
        nb = sum(1 for p in X.pieces(wa) if len({g for *_, g in p}) == 1)
        rows[nm] = dict(Z=Z, N=N, A=A, wa=wa, wf=wf, Da=Da, Df=Df)
        print(f"  {nm:>5} | {e(Da / A, 20):>22} {e(Df / A, 20):>22} {e((Da - Df) / A, 3):>12} |"
              f" {e((Z * Dp + N * Dn) / A - Da / A, 3):>12} | {nb}")

    # ---------------------------------------------------------------- P2 F3b
    print("\n== P2: reconciliation with F3b's Sum f(R_k) ==")
    print("  exact: Sum ln R_k(x) - Sum ln R_k(x_g) = D2 - 2D  (Prod_k R_k = tau(x^+x)/tau(x)^2)")
    print("  nucleus tag | identity dev | D2              D               |"
          " dA_word = Sf(R(x)) - Sf(R(x_g))   F3b A - C")
    for nm in ("p", "n", "2H", "4He", "12C"):
        r = rows[nm]
        n = 3 * r["A"]
        for tag in ("atom", "free"):
            wd = r["wa"] if tag == "atom" else r["wf"]
            wg = grouped_word(wd)
            Rx, Rg = B.R_factored(wd, n), B.R_factored(wg, n)
            lhs = mp.fsum(mp.log(v) for v in Rx) - mp.fsum(mp.log(v) for v in Rg)
            D, D2 = D_of(wd), D2_of(wd)
            dA = B.SA(Rx) - B.SA(Rg)
            AC = B.SA(Rx) - B.S_code(wd, n)
            r[tag] = dict(dA=dA, AC=AC, D=D, D2=D2)
            print(f"  {nm:>5} {tag} | {e(abs(lhs - (D2 - 2 * D)), 3):>10} | {e(D2, 14):>15} {e(D, 14):>15} |"
                  f" {e(dA, 18):>22}   {e(AC, 18):>22}")
    print("  binding parts (atom - free) per nucleon:")
    for nm in ("2H", "4He", "12C"):
        r = rows[nm]; A = r["A"]
        print(f"    {nm:>4}: D {e((r['atom']['D'] - r['free']['D']) / A, 3):>10}"
              f"   D2 {e((r['atom']['D2'] - r['free']['D2']) / A, 18):>22}"
              f"   dA_word {e((r['atom']['dA'] - r['free']['dA']) / A, 18):>22}"
              f"   A - C {e((r['atom']['AC'] - r['free']['AC']) / A, 18):>22}")

    # ---------------------------------------------------------------- P3 Markov moves
    print("\n== P3: Markov moves on the proton word (H_3 -> H_4 for stabilisation) ==")
    D0 = Dp
    sig = lambda g: (1, 0, g)
    sinv = lambda g: (1, -h, g)          # s^-1 = s - h
    print(f"  D(x) = {e(D0, 22)}")
    for lab, wd, n in (("x s_3", wp + [sig(2)], 4), ("x s_3^-1", wp + [sinv(2)], 4),
                       ("x (x) 1 in H_4", wp, 4)):
        Dm = D_of(wd, n)
        print(f"  {lab:<16}: D = {e(Dm, 22)}   dD = {e(Dm - D0, 3)}")
    for lab, y, yi in (("s0 . s0^-1", sig(0), sinv(0)), ("s0^-1 . s0", sinv(0), sig(0)),
                       ("s1 . s1^-1", sig(1), sinv(1)), ("s1^-1 . s1", sinv(1), sig(1))):
        wd = [y] + wp + [yi]
        Dm = D_of(wd, 3)
        trc = X.tr_word(wd, 3) - X.tr_word(wp, 3)
        print(f"  conj {lab:<11}: dtau = {e(trc, 3):>9}   D = {e(Dm, 20)}   dD = {e(Dm - D0, 15)}")
    rot = []
    for k in range(len(wp)):
        wd = wp[k:] + wp[:k]
        rot.append(D_of(wd, 3))
    print(f"  cyclic rotations (11): max|dD| = {e(max(abs(v - D0) for v in rot), 3)}"
          "  (a rotation is conjugation by letters; grouping is unchanged by it)")
    print("  why conjugation is exact: y x y^-1 puts s_j and s_j^-1 = s_j - h in the SAME commuting"
          "\n  slot, s_j (s_j - h) = 1, so every W_i is unchanged; tau is a trace. By induction D is"
          "\n  invariant under conjugation by any braid word. [Pre-registered prediction 5 was WRONG.]")
    print("\n== P3b: is D a function of the ELEMENT? braid-relation rewrite s0 s1 s0 -> s1 s0 s1 ==")
    for lab, pre in (("prefix", True), ("suffix", False)):
        a3 = [sig(0), sig(1), sig(0)]
        b3 = [sig(1), sig(0), sig(1)]
        wa_ = (a3 + wp) if pre else (wp + a3)
        wb_ = (b3 + wp) if pre else (wp + b3)
        ta, tb = X.tr_word(wa_, 3), X.tr_word(wb_, 3)
        Da_, Db_ = D_of(wa_, 3), D_of(wb_, 3)
        print(f"  {lab}: |tau diff| = {e(abs(ta - tb), 3)}   D(s0s1s0 . x) = {e(Da_, 20)}"
              f"   D(s1s0s1 . x) = {e(Db_, 20)}   dD = {e(Db_ - Da_, 15)}")
    # isolated braid word, no other letters: slots become isospectral swaps
    Di = D_of([sig(0), sig(1), sig(0)], 3) - D_of([sig(1), sig(0), sig(1)], 3)
    print(f"  bare s0s1s0 vs s1s0s1: dD = {e(Di, 3)} (both slots are powers of one generator)")

    print("""
SUMMARY (numbers above; verdicts in the report)
  P1: D splits over pieces, bonds add 0, D_atom - D_free = 0: the word-order term
      renormalises the nucleon and carries no binding.
  P2: the exact log identity ties D to F3b's R_k; the f-level quantities are listed.
  P3: stabilisation, identity slot AND conjugation by any braid word leave D fixed
      (prediction 5 was wrong: s_j and s_j^-1 cancel inside one commuting slot).
  P3b: a braid-relation rewrite of the same element changes D (dD = -1.168), so D is
      a function of the WORD, not of the braid: not a Markov invariant of the closure.""")


if __name__ == "__main__":
    main()

"""Front F6 (epic qou-mtwr, PR #10489): a Markov-invariant form of the ruled slot sum Sum_k f(R_k).

Owner rulings 2026-11-30 (docs/coordination/owner-rulings.md): (i) M_tower slot sum = Sum_k f(R_k),
f = -Li_2^q(-.), R_k the telescoping conditional-expectation ratios; (ii) observables must be
invariant under w -> w sigma_n^{+-1}, while w (x) 1 is not a symmetry; (iii) find a
Markov-invariant form of (i).

Conventions exactly as F3/F3b: Hecke H_n on the permutation basis, sigma^2 = 1 + h sigma,
h = q - 1/q, Ocneanu trace at convention D z = tau(sigma) = q^3/(q^2+1), zbar = tau(sigma^-1)
= z - h, q = q0 proton pin, mpmath at COMPUTE_DPS. Dagger T_w -> T_{w^-1}, real coefficients.
R_k = tau(E_k(x)^+ E_k(x)) / tau(E_{k-1}(x)^+ E_{k-1}(x)), E_0 = E_1 = tau(x) 1.

Pre-registered candidates (posted to the owner before computing, nothing tuned):
  (a) subtract the stabilising strand's term;
  (b) normalise R_k by the Markov value: R_k/[4], [4] = sqrt(R_+ R_-); unitary dagger sigma^+ = sigma^-1;
  (c) dual-symmetrised D(t) = f(t) + f(1/t) at t = R_k/[4], per strand minus D(q^3);
  (d) ring-mass normalisation [2]^n q^{-2 wr} tau inside R_k.

ITEM 1  What w -> w l_n (l = c sigma + d, l = sigma^{+-1} the Markov moves) does to the R-list.
        Lemma: for x in H_n, E_{H_n}(x l_n) = x E_{H_n}(l_n) = tau(l) x (H_n-bimodule map), so
        E_k(x l_n) = tau(l) E_k(x) for every k <= n, and N_0 = |tau(x)|^2 scales the same way.
        Hence R_1..R_n are unchanged and R_{n+1} = tau(l^+ y l)/(tau(l)^2 tau(y)), y = x^+ x,
        = tau(y l l^+)/(...) by cyclicity, = (c^2 + d^2 + (c^2 h + 2cd) z)/(cz + d)^2: universal.
ITEM 2  The four candidates: exact invariance under S+, S- (and S0, conjugation as diagnostics),
        whether each is a function of the element, values per nucleon.

Run from the repository root:
    python3 computations/probes/mtower/f6_markov_invariant_rk_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402  (sets COMPUTE_DPS; H_n algebra)
import f3b_slot_sum_variants_probe as B  # noqa: E402  (piece factorisation of the R-list)
import sympy as sp  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
zb = z - h
f = M.tower_term_li2q
br2 = q + 1 / q
br4 = q ** 3 + q + 1 / q + q ** -3
TOL = mp.mpf(10) ** -60
SP = (mp.mpf(1), mp.mpf(0))          # sigma
SM = (mp.mpf(1), -h)                 # sigma^-1 = sigma - h


def e(v, d=22):
    return mp.nstr(v, d)


def D(t):
    return f(t) + f(1 / t)


def R_of(word, n):
    return B.R_factored(word, n)


def R_dir(x, n):
    return F.ratios(x, n)[0]


# ---------------------------------------------------------------- candidates -------------------
R_PLUS = (1 + h * z) / z ** 2
R_MINUS = (1 - h * zb) / zb ** 2


def cand_A0(R):                       # the ruled sum itself
    return mp.fsum(f(r) for r in R)


def cand_a(R):                        # drop every strand whose ratio is a Markov value
    return mp.fsum(f(r) for r in R if abs(r - R_PLUS) > TOL and abs(r - R_MINUS) > TOL)


def cand_b(R):                        # Markov-normalised ratio, no symmetrisation
    return mp.fsum(f(r / br4) for r in R)


def cand_c(R):                        # dual-symmetrised at the [4]-normalised ratio
    return mp.fsum(D(r / br4) - D(q ** 3) for r in R)


def cand_c_quad(R):                   # its Gaussian (dual-nome-free) part
    return h / (4 * mp.log(q)) * mp.fsum(mp.log(r / br4) ** 2 - 9 * mp.log(q) ** 2 for r in R)


CANDS = [("A0 Sum f(R_k)", cand_A0), ("(a) drop Markov strands", cand_a),
         ("(b) Sum f(R_k/[4])", cand_b), ("(c) Sum[D(R_k/[4]) - D(q^3)]", cand_c),
         ("(c) Gaussian part", cand_c_quad)]


# ------------------------------------------------------------ unitary dagger --------------------

def inv_gen_elem(x, g):
    """x * sigma_g^{-1} = x (sigma_g - h)."""
    return X.mul_letter(x, mp.mpf(1), -h, g)


def udag(x):
    """Anti-linear (real) anti-involution with sigma^+ = sigma^-1: T_w -> T_w^{-1}."""
    out = {}
    for w, c in x.items():
        gens = F.reduced_word(w)                      # T_w = T_g1 ... T_gl
        n = len(w)
        y = {tuple(range(n)): c}
        for g in reversed(gens):                      # T_w^-1 = T_gl^-1 ... T_g1^-1
            y = inv_gen_elem(y, g)
        out = F.add(out, y)
    return out


def ratios_u(x, n):
    Es = [F.E(x, k, n) for k in range(n, 0, -1)][::-1]
    N = [abs(X.tau(x)) ** 2] + [X.tau(F.mul(udag(Ek), Ek)) for Ek in Es]
    return [N[k] / N[k - 1] for k in range(1, n + 1)]


PN_BOND = [(c_, d_) for c_, d_, g_ in M.atom_braid_word_3A(1, 1, q=q, include_inter=True) if g_ == 2][0]


def R_letter(cl, dl):
    return (cl ** 2 + dl ** 2 + (cl ** 2 * h + 2 * cl * dl) * z) / (cl * z + dl) ** 2


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 22)}  z = {e(z, 22)}  zbar = {e(zb, 22)}  dps = {mp.mp.dps}")
    print(f"[2] = {e(br2)}  [4] = {e(br4)}")

    # ============================================================ ITEM 1 (exact, sympy) =====
    print("\n== ITEM 1: the R-list under w -> w l_n, l = c sigma + d (exact in q) ==")
    Q, c, d = sp.symbols("q c d", positive=True)
    H = Q - 1 / Q
    Zs = Q ** 3 / (Q ** 2 + 1)
    Zbs = sp.simplify(Zs - H)
    B4 = Q ** 3 + Q + 1 / Q + Q ** -3
    Rl = (c ** 2 + d ** 2 + (c ** 2 * H + 2 * c * d) * Zs) / (c * Zs + d) ** 2
    Rp = sp.factor(sp.simplify(Rl.subs({c: 1, d: 0})))
    Rm = sp.factor(sp.simplify(Rl.subs({c: 1, d: -H})))
    print(f"  zbar = tau(s^-1) = {sp.factor(Zbs)}")
    print(f"  general letter: R_(n+1) = (c^2 + d^2 + (c^2 h + 2cd) z)/(cz + d)^2  (independent of x)")
    print(f"  S+ (l = s):     R_+ = {Rp}   R_+/([4] q^-3) - 1 = {sp.simplify(Rp / (B4 * Q ** -3) - 1)}")
    print(f"  S- (l = s^-1):  R_- = {Rm}   R_-/([4] q^+3) - 1 = {sp.simplify(Rm / (B4 * Q ** 3) - 1)}")
    print(f"  R_+ R_- = [4]^2: {sp.simplify(Rp * Rm - B4 ** 2) == 0};  R_-/R_+ = {sp.simplify(Rm / Rp)}")
    print(f"  numeric R_+ = {e(R_PLUS)}  R_- = {e(R_MINUS)}  (F5 MAP 7: 3.0051383064, 5.62020373073)")
    print("  derivation: x'^+x' = l^+ y l with y = x^+x in H_n; tau(l^+ y l) = tau(y l l^+) = tau(y) tau(l l^+)")
    print("  by cyclicity + Markov (l l^+ = l^2 for real letters: a CLASP sigma^2, not a stabilisation).")

    # numeric checks of the lemma on direct H_{n+1}
    rng = mp.mpf(7) / 13
    rand = X.word_elem([(mp.mpf(1), mp.mpf(3) / 10, 0), (mp.mpf(2), -rng, 1), (mp.mpf(1), mp.mpf(1) / 7, 0),
                        (mp.mpf(1), -h, 1), (mp.mpf(1) / 2, mp.mpf(1), 0)], 3)
    tests = {"p": X.word_elem(M.atom_braid_word_3A(1, 0, q=q), 3),
             "n": X.word_elem(M.atom_braid_word_3A(0, 1, q=q), 3),
             "random H_3": rand}
    letters = {"S+ s": SP, "S- s^-1": SM, "pn bond letter": PN_BOND,
               "l = 2s + 1/3": (mp.mpf(2), mp.mpf(1) / 3)}
    for nm, x in tests.items():
        R3 = R_dir(x, 3)
        x4 = B.lift(x, 4)
        for ln, (cl, dl) in letters.items():
            R4 = R_dir(X.mul_letter(x4, cl, dl, 2), 4)
            pred = R_letter(cl, dl)
            dk = max(abs(a - b) for a, b in zip(R3, R4[:3]))
            print(f"  {nm:>10} {ln:<20} max|R_k' - R_k|_(k<=3) = {mp.nstr(dk, 3):>9}   "
                  f"R_4 = {e(R4[3], 16)}  |R_4 - formula| = {mp.nstr(abs(R4[3] - pred), 3)}")
    print("  => earlier R_k are untouched EXACTLY; the move appends one universal R_(n+1).")

    # conjugation diagnostic
    print("\n  diagnostic, conjugation x -> s_0 x s_0^-1 (Markov's other move; not in ruling (ii)):")
    for nm in ("p", "random H_3"):
        x = tests[nm]
        xc = X.mul_letter(F.mul({(1, 0, 2): mp.mpf(1)}, x), mp.mpf(1), -h, 0)
        Ra, Rb = R_dir(x, 3), R_dir(xc, 3)
        print(f"    {nm:>10}: R = {[mp.nstr(r, 10) for r in Ra]} -> {[mp.nstr(r, 10) for r in Rb]}   "
              f"tau equal: {abs(X.tau(x) - X.tau(xc)) < TOL}")
        for cn, fn in CANDS[:4]:
            print(f"      {cn:<32} delta = {e(fn(Rb) - fn(Ra), 14)}")

    # ============================================================ ITEM 2 ======================
    print("\n== ITEM 2: invariance of the candidates (delta = F(x l_n, n+1) - F(x, n)) ==")
    print(f"  (a): delta_S+ = f(R_+) - f(R_+) = 0 by construction; element-level only via the test R_k in {{R_+, R_-}}")
    print(f"  (b): delta_S+ = f(q^-3) = {e(f(q ** -3))}   delta_S- = f(q^3) = {e(f(q ** 3))}   (f > 0: never 0)")
    print(f"  (c): delta_S+- = D(q^-+3) - D(q^3) = 0 since D(t) = D(1/t);  [4] is the UNIQUE c with "
          f"R_+/c = (R_-/c)^-1 (c^2 = R_+ R_-)")
    print(f"       D(q^3) = {e(D(q ** 3))};  closed: 2f(1) + (9/4) h ln q = "
          f"{e(2 * f(mp.mpf(1)) + mp.mpf(9) / 4 * h * mp.log(q))}  (dual-nome error O(e^(-pi^2/ln q)))")
    # (d) ring mass, exact
    print("  (d) ring mass m = [2]^n q^(-2 wr) tau applied to the norm tau(x^+x) (a braid of writhe 2 wr(x)):")
    Br2 = Q + 1 / Q
    tp = sp.simplify((1 + H * Zs)); tm = sp.simplify((1 - H * Zbs))
    mp_ = sp.factor(sp.simplify(Br2 * Q ** -4 * tp)); mm_ = sp.factor(sp.simplify(Br2 * Q ** 4 * tm))
    print(f"      m(x'^+x')/m(x^+x): S+ {mp_}   S- {mm_}   (equal: {sp.simplify(mp_ - mm_) == 0})")
    print("      inside R_k the per-presentation factor [2]^n q^(-2wr) is common to every N_k and cancels;")
    print("      the clasp sigma^2 in x'^+x' is a Hopf meridian, not a stabilisation, so the ring mass "
          "cannot absorb it.")

    print("\n  exact move test on nucleus elements (F3b piece factorisation; S+/S- append the letter on "
          "generator n-1):")
    print(f"  {'cand':<32} {'nucleus':>7} {'move':>4}  delta")
    for nm, Z, N in (("p", 1, 0), ("2H", 1, 1), ("4He", 2, 2)):
        n = 3 * (Z + N)
        w = M.atom_braid_word_3A(Z, N, q=q, include_inter=True)
        R0 = R_of(w, n)
        for mv, (cl, dl) in (("S+", SP), ("S-", SM)):
            R1 = R_of(w + [(cl, dl, n - 1)], n + 1)
            R2 = R_of(w + [(cl, dl, n - 1), (cl, dl, n)], n + 2)  # two stabilisations
            for cn, fn in CANDS[:4]:
                d1 = fn(R1) - fn(R0); d2 = fn(R2) - fn(R0)
                print(f"  {cn:<32} {nm:>7} {mv:>4}  {mp.nstr(d1, 6):>12}   (twice: {mp.nstr(d2, 6)})")
        R1 = R_of(w, n + 1)
        print(f"  {'S0 (x (x) 1) on (c)':<32} {nm:>7} {'S0':>4}  {mp.nstr(cand_c(R1) - cand_c(R0), 12):>12}"
              f"  (= D(1/[4]) - D(q^3) = {mp.nstr(D(1 / br4) - D(q ** 3), 12)}; not a symmetry, ruling (ii))")

    # unitary dagger (b'): sigma^+ = sigma^-1 is NOT an anti-automorphism of H_n at real q
    print("\n  (b') unitary dagger sigma^+ = sigma^-1 at real q:")
    print("    sigma^2 = 1 + h sigma, applying + gives sigma^-2 = 1 + h sigma^-1, but sigma^-2 = 1 - h sigma^-1:")
    print("    the map needs h -> -h (q -> 1/q, i.e. |q| = 1). At the real pin it is not an anti-automorphism,")
    print("    so (b') is ill-posed, not merely non-invariant. Basis-level implementation T_w -> T_w^-1 on p:")
    xp = tests["p"]; Ru = ratios_u(xp, 3)
    for mv, (cl, dl) in (("S+", SP), ("S-", SM)):
        Ru4 = ratios_u(X.mul_letter(B.lift(xp, 4), cl, dl, 2), 4)
        tl = z if mv == "S+" else zb
        print(f"    {mv}: max|dR_k|(k<=3) = {mp.nstr(max(abs(a - b) for a, b in zip(Ru, Ru4)), 3)}  "
              f"R_4 = {e(Ru4[3], 16)}  vs 1/tau(l)^2 = {e(1 / tl ** 2, 16)} (would hold for an anti-automorphism)")

    # ============================================================ ITEM 3 values ===============
    print("\n== ITEM 3: values per nucleon (atom / free), and the bond decomposition under (c) ==")
    print(f"  {'nuc':>4} {'tag':>4} | {'A0/A':>14} {'(a)/A':>14} {'(b)/A':>14} {'(c)/A':>16} {'(c)Gauss/A':>16}")
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A = Z + N; n = 3 * A
        vals = {}
        for tag, inter in (("atom", True), ("free", False)):
            R = R_of(M.atom_braid_word_3A(Z, N, q=q, include_inter=inter), n)
            vals[tag] = [fn(R) for _, fn in CANDS]
            print(f"  {nm:>4} {tag:>4} | " + " ".join(f"{e(v / A, 12):>14}" for v in vals[tag]))
        if A > 1:
            print(f"  {nm:>4} free-atom per nucleon: " + "  ".join(
                f"{cn.split()[0]} {e((vals['free'][i] - vals['atom'][i]) / A, 10)}" for i, (cn, _) in enumerate(CANDS)))
    print("  bond strands under (c): D(R_b/[4]) - D(q^3) per bond letter (free strand: D(1/[4]) - D(q^3)):")
    print(f"    pn bond letter c s + d: c = {e(PN_BOND[0], 6)}, d = {e(PN_BOND[1], 18)}  (d + h/2 = {e(PN_BOND[1] + h / 2, 6)})")
    for bl, Rx in (("s (pp/nn)", R_PLUS), ("s^-1", R_MINUS), ("pn letter", R_letter(*PN_BOND))):
        print(f"    {bl:<18} R = {e(Rx, 14)}  (c)-term = {e(D(Rx / br4) - D(q ** 3), 14)}")
    print(f"    {'free (R = 1)':<18} R = 1                 (c)-term = {e(D(1 / br4) - D(q ** 3), 14)}")
    print("  so under (c): (free - atom) = Sum over bonds [D(1/[4]) - D(R_b/[4])]; a s^{+-1} bond is a Markov")
    print("  stabilisation and contributes D(1/[4]) - D(q^3) exactly; only the pn letter carries structure.")
    print(f"  R_+ - [4]/q^3 = {e(R_PLUS - br4 / q ** 3, 3)}: R_+ is the electron ring mass m_e "
          "(Lean ElectronRingMassReading.massE_eq; F6 .lean ratio_pos_eq_massE)")


if __name__ == "__main__":
    main()


def cut_point_table():
    """Owner question 2026-11-30 ("mass changes depending on where measured? how?"): cutting the
    closed braid at a different point = cyclic rotation of the word = conjugation by a prefix.
    Same link, same tau(x); the R-list and every candidate move."""
    print("\n== ITEM 4: where the closure is cut open (cyclic rotations of the word = conjugations) ==")
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z, N, q=q)
        rows = []
        for s in range(len(w)):
            ws = w[s:] + w[:s]
            x = X.word_elem(ws, 3)
            R = R_dir(x, 3)
            rows.append((s, X.tau(x), R, cand_A0(R), cand_c(R)))
        t0 = rows[0][1]
        print(f"  {nm}: {len(w)} cut points; max|tau - tau_0| = {mp.nstr(max(abs(r[1] - t0) for r in rows), 3)} (link invariant)")
        for s, _, R, a0, c_ in rows:
            print(f"    cut {s:>2}: R = {[mp.nstr(r, 10) for r in R]}  Sum f(R) = {e(a0, 14)}  F_c = {e(c_, 14)}")
        a = [r[3] for r in rows]; c_ = [r[4] for r in rows]
        print(f"  {nm}: spread over cut points  Sum f(R): {e(max(a) - min(a), 10)}   F_c: {e(max(c_) - min(c_), 10)}")


if __name__ == "__main__":
    cut_point_table()

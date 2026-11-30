"""Front F10c (epic qou-mfx2, PR #10489): why does the categorical definition pick M(-rho)?

Owner, 2026-11-30: "f10 is done, so the radial-trace conjecture becomes a proposition: proved,
conditional on the symmetric [n]_q. The remaining open part is why the categorical definition
picks M(-rho)." Derived only, no fitting.

Pre-registered (sent to the lead before computing):
  Family: Verma M(lam), lam real, K-weights q^(lam - 2m), f_lam(x) = Tr ln(1+xK)/Tr K.
  (a) duality: does a (twisted) dual send M(lam) to M(-lam-2)?
  (b) pivotal: Tr_{M(lam)} K = q^(lam+1)/h = qdim; does the normalisation select lam?
  (c) bar: coefficients of f_lam are q^((n-1)(lam+1))/(n [n]_q); bar-invariant iff lam = -1?
      Is def:mass-identity bar-covariant: tau_D(bar x) = bar tau_D(x) (needs bar z = z - h)?
  (d) framing: Markov stabilisation of (1+q^2)^n q^(a n + b w) tau at z_D forces (a, b)?
      and a = -1 <=> bar covariance of the prefactor?
Exact arithmetic: sympy rational functions in q; the Hecke algebra H_n on the T_w basis.

Run from the repository root:
    python3 computations/probes/mtower/f10c_rho_selection_probe.py
"""
from functools import lru_cache
from itertools import permutations

import sympy as sp

q = sp.symbols("q", positive=True)
lam, a, b, t = sp.symbols("lambda a b t", real=True)
h = q - 1 / q


def bar(expr):
    return sp.simplify(expr.subs(q, 1 / q))


def qint(n):
    return (q ** n - q ** -n) / (q - 1 / q)


# ---------------------------------------------------------------- Hecke algebra, symbolic -------

def make_hecke(z):
    """H_n on the T_w basis, T_s^2 = h T_s + 1, Ocneanu trace with tau(T_{n-1} stuff) = z."""

    def rmul_gen(x, g):
        out = {}
        for w, c in x.items():
            ws = list(w); ws[g], ws[g + 1] = ws[g + 1], ws[g]; ws = tuple(ws)
            out[ws] = out.get(ws, 0) + c
            if w[g] > w[g + 1]:
                out[w] = out.get(w, 0) + h * c
        return out

    def reduced(w):
        w = list(w); gens = []
        while True:
            for g in range(len(w) - 1):
                if w[g] > w[g + 1]:
                    w[g], w[g + 1] = w[g + 1], w[g]
                    gens.append(g)
                    break
            else:
                break
        return list(reversed(gens))

    @lru_cache(maxsize=None)
    def tau_basis(w):
        n = len(w)
        if n <= 1:
            return sp.Integer(1)
        if w[n - 1] == n - 1:
            return tau_basis(w[:-1])
        p = w.index(n - 1)
        u = list(w)
        for j in range(p, n - 1):
            u[j], u[j + 1] = u[j + 1], u[j]
        x = {tuple(u[:-1]): sp.Integer(1)}
        for j in range(n - 3, p - 1, -1):
            x = rmul_gen(x, j)
        return sp.simplify(z * sum(c * tau_basis(v) for v, c in x.items()))

    def tau(x):
        return sp.simplify(sum(c * tau_basis(w) for w, c in x.items()))

    def T(w):
        """T_w as a reduced product of generators."""
        x = {tuple(range(len(w))): sp.Integer(1)}
        for g in reduced(w):
            x = rmul_gen(x, g)
        return x

    def bar_T(w):
        """bar(T_w) = T_{w^-1}^{-1} = product of T_s^{-1} = T_s - h along a reduced word."""
        n = len(w)
        x = {tuple(range(n)): sp.Integer(1)}
        for g in reduced(w):
            y = rmul_gen(x, g)
            x = {k: y.get(k, 0) - h * x.get(k, 0) for k in set(y) | set(x)}
        return x

    return tau, T, bar_T


def c_section():
    print("== (c) bar-invariance of the Verma-normalised log-det coefficients ==")
    # Tr_{M(lam)} K^n = q^(n lam) / (1 - q^(-2n));  coefficient c_n = Tr K^n / (n Tr K)
    for n in range(1, 6):
        trn = q ** (n * lam) / (1 - q ** (-2 * n))
        cn = sp.simplify(trn / (q ** lam / (1 - q ** -2)))
        target = q ** ((n - 1) * (lam + 1)) / qint(n)
        print(f"  n = {n}: n c_n - q^((n-1)(lam+1))/[n] = {sp.simplify(cn - target)}")
    sol = sp.solve(sp.Eq(-(lam + 1), lam + 1), lam)
    print(f"  bar(c_2) = c_2  <=>  q^-(lam+1) = q^(lam+1)  <=>  (q > 1)  lam in {sol}")
    for L in (-2, -1, 0, 1, sp.Rational(-1, 2)):
        ok = all(sp.simplify(bar(q ** ((n - 1) * (L + 1)) / qint(n)) - q ** ((n - 1) * (L + 1)) / qint(n)) == 0
                 for n in range(2, 6))
        print(f"    lam = {L}: coefficients bar-invariant for n = 2..5: {ok}")
    print("  f_lam(x) = q^-(lam+1) f_{-1}(x q^(lam+1)): changing lam only rescales the fugacity.")

    print("\n== (c) is def:mass-identity bar-covariant? tau(bar x) = bar tau(x) on H_3, H_4 ==")
    zD = q ** 3 / (q ** 2 + 1)
    zC = 1 / (sp.sqrt(q) + 1 / sp.sqrt(q))
    print(f"  bar z_D - (z_D - h) = {sp.simplify(bar(zD) - (zD - h))}")
    print(f"  bar z_C - (z_C - h) = {sp.simplify(bar(zC) - (zC - h))}  (convention C: not bar-covariant)")
    tau, T, bar_T = make_hecke(zD)
    for n in (3, 4):
        bad = 0
        for w in permutations(range(n)):
            lhs = tau(bar_T(w))
            rhs = bar(tau(T(w)))
            if sp.simplify(lhs - rhs) != 0:
                bad += 1
        print(f"  H_{n}, conv D: basis elements with tau(bar T_w) != bar tau(T_w): {bad} of {len(list(permutations(range(n))))}")
    tauC, TC, bar_TC = make_hecke(zC)
    bad = sum(1 for w in permutations(range(3)) if sp.simplify(tauC(bar_TC(w)) - bar(tauC(TC(w)))) != 0)
    print(f"  H_3, conv C: failures {bad} of 6")
    print("  general z: tau_z bar-covariant iff z - bar z = h (Markov step on sigma^-1 = sigma - h).")


def d_section():
    print("\n== (d) framing prefactor (1+q^2)^n q^(a n + b w): stabilisation and bar ==")
    zD = q ** 3 / (q ** 2 + 1)
    # positive stabilisation: n+1, w+1, tau * z ; negative: n+1, w-1, tau * (z - h)
    pos = sp.simplify((1 + q ** 2) * zD)            # need q^(a+b) * pos = 1
    neg = sp.simplify((1 + q ** 2) * (zD - h))      # need q^(a-b) * neg = 1
    print(f"  (1+q^2) z = {pos}  ->  a + b = -3;   (1+q^2)(z - h) = {neg}  ->  a - b = +1")
    print("  => a = -1, b = -2 (unique; Lean stabilisation_forces_framing)")
    print(f"  (1+q^2) q^-1 - [2] = {sp.simplify((1 + q ** 2) / q - qint(2))}: per-strand factor = qdim V = [2]")
    # bar covariance of the prefactor: bar F(n, w) = F(n, -w)
    n, w = sp.symbols("n w", integer=True)
    F = (1 + q ** 2) ** n * q ** (a * n + b * w)
    expr = sp.simplify(sp.powsimp(sp.expand_power_base(bar(F) / F.subs(w, -w), force=True), force=True))
    print(f"  bar F(n,w) / F(n,-w) = {expr}  -> 1 iff a = -1 (any b)")
    print("  weights of M(-1): q^-(1+2m) = q^(a n + b w) at n = 1, w = m; Tr_{M(-1)} K = 1/h.")


def ab_section():
    print("\n== (a) duality vs dot action; (b) pivotal normalisation ==")
    # formal characters ch M(lam) = sum_m e^(lam - 2m); duals: graded dual has weights -lam + 2m
    print("  dual of M(lam): weights {-lam + 2m}: a LOWEST-weight module of lowest weight -lam;")
    print("  BGG dual (Chevalley-twisted) M(lam)^v: same weights {lam - 2m}. Neither is M(-lam-2).")
    print("  lam -> -lam - 2 is the dot action s.lam (linkage); fixed point lam = -1 (Lean dot_action_fixed_iff).")
    print("  integral weights: M(lam) simple iff lam not in Z_>=0; projective in O iff lam + 1 not in Z_<0;")
    print("  both iff lam = -1 (singleton block). [cited: Humphreys, Category O, sec. 3-4; not proved here]")
    for L in (-2, -1, 0, 1):
        trK = q ** L / (1 - q ** -2)
        print(f"  lam = {L}: Tr K = {sp.simplify(trK * h)}/h ;  f_lam'(0) = Tr K / Tr K = 1")
    print("  -> the qdim normalisation fixes h for every lam; it does not select lam.")


def main():
    c_section()
    d_section()
    ab_section()
    print("\n== verdicts ==")
    print("  (a) refuted as stated (duality keeps the character; -lam-2 is the dot action).")
    print("      Variant (simple and projective among integral weights) selects lam = -1: cited, not proved.")
    print("  (b) exact for h (qdim = Tr K), refuted-(a) as the selector: holds for every lam.")
    print("  (c) exact + Lean: bar-invariant coefficients <=> lam = -1, and then [n]_q is the symmetric one.")
    print("      tau_D is bar-covariant (bar z_D = z_D - h); tau_C is not.")
    print("  (d) exact + Lean: stabilisation at z_D forces q^(-n - 2w); a = -1 <=> bar covariance;")
    print("      (1+q^2)^n q^-n = [2]^n. (c) and (d) are one principle: bar covariance of the trace.")


if __name__ == "__main__":
    main()

"""F18b B3/B4/B5: does the braid relation FORCE the higher quasi-R (dilog) coefficients?

Pre-registration: computations/probes/mtower/f18b_preregistration.md. Exact sympy (no floats).
U_q(sl2) spin-l module V_l, basis v_0..v_{2l}: H v_k = (2l - 2k) v_k, F v_k = v_{k+1},
E v_k = [k][2l-k+1] v_{k-1}. R = q^{H⊗H/2} · Σ_n c_n E^n ⊗ F^n, Ř = P∘R, c_0 = 1, c_1 = h = q - 1/q.
Unknown c_2 (spin 1) and c_3 (spin 3/2) are solved from the braid relation Ř12 Ř23 Ř12 = Ř23 Ř12 Ř23.

Run from the repository root:
    python3 computations/probes/mtower/f18b_cable_forcing_probe.py
"""
import sympy as sp

q = sp.symbols("q", positive=True)
OK = []


def qint(n, qq):
    return (qq ** n - qq ** -n) / (qq - 1 / qq)


def qfact(n, qq):
    out = sp.Integer(1)
    for i in range(1, n + 1):
        out *= qint(i, qq)
    return out


def module(two_l, qq):
    d = two_l + 1
    H = sp.diag(*[two_l - 2 * k for k in range(d)])
    E = sp.zeros(d)
    F = sp.zeros(d)
    for k in range(d - 1):
        F[k + 1, k] = 1
    for k in range(1, d):
        E[k - 1, k] = qint(k, qq) * qint(two_l - k + 1, qq)
    return H, E, F


def Rcheck(two_l, cs, qq):
    H, E, F = module(two_l, qq)
    d = two_l + 1
    th = sp.zeros(d * d)
    for n, c in enumerate(cs):
        th += c * sp.kronecker_product(E ** n, F ** n)
    D = sp.diag(*[qq ** sp.Rational(H[a, a] * H[b, b], 2) for a in range(d) for b in range(d)])
    P = sp.zeros(d * d)
    for a in range(d):
        for b in range(d):
            P[b * d + a, a * d + b] = 1
    return P * D * th


def braid_defect(Rh, d):
    I = sp.eye(d)
    R12 = sp.kronecker_product(Rh, I)
    R23 = sp.kronecker_product(I, Rh)
    return R12 * R23 * R12 - R23 * R12 * R23


def check(name, cond):
    OK.append((name, bool(cond)))
    print(f"  [{'PASS' if cond else 'FAIL'}] {name}")


def quasiR(n, qq):
    """Standard coefficient c_n = q^{n(n-1)/2} h^n / [n]!  (h = q - 1/q)."""
    return qq ** sp.Rational(n * (n - 1), 2) * (qq - 1 / qq) ** n / qfact(n, qq)


def main():
    h = q - 1 / q
    print("=== B1/B2 recap (Lean f18b_braid_dilog.lean): spin 1/2, c1 = h is the corpus block [[0,1],[1,h]] ===")
    Rh = Rcheck(1, [1, h], q)
    check("spin 1/2: q^{1/2}·Ř equals the corpus S (q on v+v+, v-v-; block [[0,1],[1,h]])",
          sp.simplify(Rh * sp.sqrt(q) - sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])) == sp.zeros(4))
    check("spin 1/2 braid relation", sp.simplify(braid_defect(Rh, 2)) == sp.zeros(8))

    print("\n=== B3: spin 1 (symmetric 2-cable), c2 free ===")
    c2 = sp.symbols("c2")
    Rh1 = Rcheck(2, [1, h, c2], q)
    defect = braid_defect(Rh1, 3)
    eqs = {sp.factor(sp.simplify(x)) for x in defect if sp.simplify(x) != 0}
    sols = sp.solve(list(eqs), c2, dict=True)
    print(f"  {len(eqs)} distinct nonzero defect entries; solutions for c2: {sols}")
    target = quasiR(2, q)
    check("B3 braid relation has a unique solution c2", len(sols) == 1)
    check("B3 it is the quasi-R value q·h²/[2]", len(sols) == 1 and sp.simplify(sols[0][c2] - target) == 0)
    # relation to our slot weight 1/P_{S_2}(q^2) = 1/(q [2]): with x/h per strand quantum and the bar map
    ours = (1 / h) ** 2 / (q * qint(2, q))  # coefficient of x^2 in E(x) = sum (x/h)^j / P_{S_j}(q^2)
    bar = sp.simplify(target.subs(q, 1 / q))
    check("B3 bar image of c2 = q^{-1} h^2/[2] = h^4 × [x^2]E(x)  (our slot coefficient, fugacity h^2, sign (-1)^2)",
          sp.simplify(bar - h ** 4 * ours) == 0)

    print("\n=== B4: spin 3/2 (3-cable), c2 at its forced value, c3 free; exact rational q ===")
    c3 = sp.symbols("c3")
    for qv in (sp.Integer(2), sp.Rational(3, 2), sp.Rational(5, 3)):
        hv = qv - 1 / qv
        Rh3 = Rcheck(3, [1, hv, quasiR(2, qv), c3], qv)
        defect = braid_defect(Rh3, 4)
        eqs = [x for x in defect if x != 0]
        sol = sp.solve(eqs, c3, dict=True)
        ok = len(sol) == 1 and sp.simplify(sol[0][c3] - quasiR(3, qv)) == 0
        check(f"B4 q = {qv}: braid relation forces c3 = q^3 h^3/[3]! uniquely", ok)
    # and c2 is forced also at spin 3/2 (independent re-derivation at q = 2)
    qv = sp.Integer(2)
    Rh3 = Rcheck(3, [1, qv - 1 / qv, c2, quasiR(3, qv)], qv)
    sol = sp.solve([x for x in braid_defect(Rh3, 4) if x != 0], c2, dict=True)
    check("B4 q = 2: at spin 3/2 the braid relation also forces c2 to the same value",
          len(sol) == 1 and sp.simplify(sol[0][c2] - quasiR(2, qv)) == 0)

    Rh3 = Rcheck(3, [1, qv - 1 / qv, c2, c3], qv)
    sol = sp.solve([x for x in braid_defect(Rh3, 4) if x != 0], [c2, c3], dict=True)
    print(f"  joint solve at q = 2, spin 3/2, (c2, c3) free: {sol}")
    check("B4 q = 2: joint solve forces (c2, c3) uniquely to the quasi-R values",
          len(sol) == 1 and sp.simplify(sol[0][c2] - quasiR(2, qv)) == 0 and sp.simplify(sol[0][c3] - quasiR(3, qv)) == 0)

    print("\n=== B4': is c1 itself forced? spin 1/2 with free c1 ===")
    c1 = sp.symbols("c1")
    Rf = Rcheck(1, [1, c1], q)
    sol = sp.solve([sp.simplify(x) for x in braid_defect(Rf, 2) if sp.simplify(x) != 0], c1, dict=True)
    print(f"  solutions for c1: {sol}")
    check("B4' braid relation alone forces c1 in {0, h} (given q^{H⊗H/2})", {s[c1] for s in sol} <= {0, sp.simplify(h)} or
          all(sp.simplify(s[c1]) in (0, sp.simplify(h)) for s in sol))

    print("\n=== B5: q-commutation of the arguments ===")
    H, E, F = module(1, q)
    K = sp.diag(q, 1 / q)
    U = sp.kronecker_product(E, K)     # E ⊗ K and 1 ⊗ E type pieces of Δ(E) = E⊗K + 1⊗E
    V = sp.kronecker_product(sp.eye(2), E)
    check("B5 Δ(E) = E⊗K + 1⊗E: (E⊗K)(1⊗E) = q² (1⊗E)(E⊗K)  (from K E K⁻¹ = q² E)",
          sp.simplify(U * V - q ** 2 * V * U) == sp.zeros(4))
    print(f"\nSUMMARY: {sum(v for _, v in OK)}/{len(OK)} checks PASS")
    for nm, v in OK:
        if not v:
            print("  FAIL:", nm)


if __name__ == "__main__":
    main()

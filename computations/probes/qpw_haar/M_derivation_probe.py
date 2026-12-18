"""Which invariance equations pin e_m=h(a^m d^m)? Use ONLY x=a^j d^j (j<=m) equations; exact Rationals."""
import invariance as I, sympy as sp
for qv in ['3/2', '2']:
    q = sp.Rational(qv); reduce, mul, delta = I.make(q)
    for m in range(1, 5):
        legs = {}; rows = []
        def col(w):
            return legs.setdefault(w, len(legs))
        eqs = []
        for j in range(1, m + 1):
            x = 'a' * j + 'd' * j
            byleft = {}
            for (w1, w2), c in delta(x).items():
                byleft.setdefault(w1, {}); byleft[w1][w2] = byleft[w1].get(w2, 0) + c
            # h(x) expands through reduce(x) into normal monomials
            hx = reduce(x)
            for w1, terms in byleft.items():
                eq = {}
                for w2, c in terms.items(): eq[w2] = eq.get(w2, 0) + c
                if w1 == '':
                    for w, c in hx.items(): eq[w] = eq.get(w, 0) - c
                eqs.append(eq)
        for e in eqs:
            for w in e: col(w)
        one = col('')
        M = sp.zeros(len(eqs) + 1, len(legs))
        for i, e in enumerate(eqs):
            for w, c in e.items(): M[i, legs[w]] = c
        M[len(eqs), one] = 1  # normalisation h(1)=1 handled below via affine
        # solve M v = rhs with rhs = e_last = 1
        rhs = sp.zeros(len(eqs) + 1, 1); rhs[len(eqs)] = 1
        ns = M.nullspace()
        # particular solution
        try:
            sol, params = M.gauss_jordan_solve(rhs)
            top = 'a' * m + 'd' * m
            val = sum(c * sol[legs[w]] for w, c in reduce(top).items() if w in legs)
            free = sol.free_symbols
            print(f"q={qv} m={m}: unknowns={len(legs)} eqs={len(eqs)} free params={len(params)} e_m =", sp.simplify(val),
                  "pinned" if not (val.free_symbols) else "NOT pinned", "expected", q**(-m) / sum(q**(m - 2*i) for i in range(m + 1)))
        except Exception as ex:
            print(qv, m, "inconsistent/err", ex)

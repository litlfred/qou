"""Colour A2 follow-ups T1-T3. Exact over Q(s, lam, x); q = s^2. Prereg: PREREGISTRATION.md (5e6e1e85e)."""
import itertools, json
import sympy as sp

s, lam, x = sp.symbols('s lam x', nonzero=True)
q = s**2
kron = sp.kronecker_product

def qint(n, v=q):
    return sp.simplify((v**n - v**(-n)) / (v - 1/v))

def zero(M):
    return M.applyfunc(sp.simplify) == sp.zeros(*M.shape)

# ---------- T1: two pivotal traces on the V-tower ----------
def jimbo2():
    R = sp.zeros(4)  # basis v0v0, v0v1, v1v0, v1v1 ; idx = 2i+j
    R[0, 0] = q; R[3, 3] = q
    R[2, 1] = 1            # v0v1 -> v1v0
    R[1, 2] = 1            # v1v0 -> v0v1 + (q - 1/q) v1v0
    R[2, 2] = q - 1/q
    return R

def gens(n):
    R = jimbo2()
    return [kron(kron(sp.eye(2**i), R), sp.eye(2**(n - i - 2))) for i in range(n - 1)]

def hecke_basis(n):
    G = gens(n)
    mats = {(): sp.eye(2**n)}
    frontier = [()]
    # breadth-first over reduced words via permutations
    perm_of = {(): tuple(range(n))}
    seen = {tuple(range(n)): ()}
    out = [((), sp.eye(2**n))]
    queue = [(tuple(range(n)), (), sp.eye(2**n))]
    while queue:
        p, w, M = queue.pop(0)
        for i in range(n - 1):
            pp = list(p); pp[i], pp[i + 1] = pp[i + 1], pp[i]; pp = tuple(pp)
            if pp not in seen:
                seen[pp] = w + (i,)
                MM = (M * G[i]).applyfunc(sp.expand)
                out.append((w + (i,), MM)); queue.append((pp, w + (i,), MM))
    return out

def T1():
    res = {}
    K = sp.diag(q, 1/q)
    for n in range(2, 5):
        basis = hecke_basis(n)
        for name, g in (('D', K), ('z3', q * lam * K)):
            gn = g
            for _ in range(n - 1): gn = kron(gn, g)
            d = gn.trace()
            res.setdefault(n, {})[name] = [sp.simplify((gn * M).trace() / d) for _, M in basis]
        res[n]['equal'] = all(sp.simplify(a - b) == 0 for a, b in zip(res[n]['D'], res[n]['z3']))
    # Markov ratio tau_{n+1}(x sigma_n)/tau_n(x) for x in H_n, n = 2,3, both pivotals
    markov = {}
    for name, g1 in (('D', K), ('z3', q * lam * K)):
        zs = set()
        for n in (2, 3):
            basis = hecke_basis(n)
            Gn1 = gens(n + 1)
            g_n = g1
            for _ in range(n - 1): g_n = kron(g_n, g1)
            g_n1 = kron(g_n, g1)
            for _, M in basis:
                tn = (g_n * M).trace() / g_n.trace()
                if sp.simplify(tn) == 0: continue
                Mx = kron(M, sp.eye(2)) * Gn1[n - 1]
                tn1 = (g_n1 * Mx).trace() / g_n1.trace()
                zs.add(sp.factor(sp.simplify(tn1 / tn)))
        markov[name] = [str(z) for z in zs]
    out = {f'n={n}_equal': res[n]['equal'] for n in res}
    out['markov_z'] = markov
    return out

# ---------- T2: eigenvalues of the aether braiding on W (x) W ----------
def T2():
    # sl2 braiding on V(x)V normalised as Jimbo/s : eigenvalues s, -s^-3 (q = s^2); x^{mn} bicharacter
    RV = jimbo2() / s
    out = {}
    for label, Rsl in (('R', RV), ('Rinv21', None)):
        if Rsl is None:
            Rsl = RV.inv()
        ev_VV = sorted(set(sp.simplify(e) for e in Rsl.eigenvals().keys()), key=str)
        ev = set()
        ev |= {sp.simplify(x**1 * e) for e in ev_VV}           # charges (1,1)
        ev |= {x**-2, -x**-2}                                   # V(x)L + L(x)V: scaled swap, charge 1*(-2)
        ev.add(x**4)                                            # L(x)L
        ev = list(ev)
        # For <= 2 distinct eigenvalues, every triple must contain a coincidence.
        # Solve: the two V(x)V eigenvalues must lie in {x^-2, -x^-2} (they are distinct for generic s).
        a, b = [sp.simplify(x * e) for e in ev_VV]
        sols = []
        for ta, tb in itertools.permutations([x**-2, -x**-2], 2):
            G = sp.groebner([sp.numer(sp.together(a - ta)), sp.numer(sp.together(b - tb))], x, s, order='lex')
            sols.append([str(sp.factor(g)) for g in G.exprs])
        out[label] = dict(eigen_VV=[str(e) for e in ev_VV], all_eigen=[str(e) for e in ev], groebner=sols)
    return out

# ---------- T3: S3 permutations and Lusztig T_i on the A2 vertex ----------
def gl3():
    n = 3
    E = []; F = []; Kc = []
    for k in range(2):
        Ek = sp.zeros(n); Fk = sp.zeros(n); Kk = sp.eye(n)
        Ek[k, k + 1] = 1; Fk[k + 1, k] = 1; Kk[k, k] = q; Kk[k + 1, k + 1] = 1/q
        E.append(Ek); F.append(Fk); Kc.append(Kk)
    return E, F, Kc

def vertex():
    n = 3
    R = sp.zeros(9)
    idx = lambda i, j: 3*i + j
    for i in range(3):
        for j in range(3):
            if i == j: R[idx(i, i), idx(i, i)] = q
            elif i < j: R[idx(j, i), idx(i, j)] = 1
            else:
                R[idx(j, i), idx(i, j)] = 1; R[idx(i, j), idx(i, j)] = q - 1/q
    B = sp.Matrix.vstack(kron(R, sp.eye(3)) + sp.eye(27)/q, kron(sp.eye(3), R) + sp.eye(27)/q)
    ns = B.nullspace(); assert len(ns) == 1
    return ns[0].applyfunc(sp.simplify)

def T3():
    v3 = vertex()
    out = {}
    fixes = {}
    for p in itertools.permutations(range(3)):
        P = sp.zeros(3)
        for i, j in enumerate(p): P[j, i] = 1
        w = kron(kron(P, P), P) * v3
        M = sp.Matrix.hstack(v3, w)
        prop = all(sp.simplify(m) == 0 for m in M.applyfunc(sp.simplify).extract(list(range(27)), [0, 1]).T.nullspace()[0:0]) if False else None
        # proportional iff rank 1
        r = sp.Matrix.hstack(v3, w).applyfunc(sp.simplify)
        minors = [sp.factor(sp.simplify(r[i, 0] * r[j, 1] - r[j, 0] * r[i, 1])) for i in range(27) for j in range(i + 1, 27)]
        nz = [m for m in minors if m != 0]
        fixes[str(p)] = 'line fixed' if not nz else 'moved: minors vanish iff ' + str(sp.factor(sp.gcd_list([sp.numer(sp.together(m)) for m in nz])))
    out['perm_on_vertex_line'] = fixes
    # Lusztig T''_{i,1}: T(v) = sum_{a-b+c=lambda} (-1)^b q^{b-ac} F^(a) E^(b) F^(c) v  (Lusztig 5.2.1) on weight-lambda vectors
    E, F, K = gl3()
    T = []
    for i in range(2):
        Ti = sp.zeros(3)
        for col in range(3):
            v = sp.zeros(3, 1); v[col] = 1
            lamb = 1 if col == i else (-1 if col == i + 1 else 0)   # <wt(e_col), alpha_i^vee>
            acc = sp.zeros(3, 1)
            for a, b, c in itertools.product(range(2), repeat=3):
                if a - b + c != lamb: continue
                acc += (-1)**b * q**(b - a*c) * (F[i]**a) * (E[i]**b) * (F[i]**c) * v
            Ti[:, col] = acc
        T.append(Ti.applyfunc(sp.simplify))
    out['T1'] = str(T[0]); out['T2'] = str(T[1])
    out['braid_relation'] = zero(T[0]*T[1]*T[0] - T[1]*T[0]*T[1])
    out['T1_squared'] = str((T[0]*T[0]).applyfunc(sp.simplify))
    out['T1_order_divides_2'] = zero(T[0]**2 - sp.eye(3))
    # Lusztig T_i on the module (C^3)^{x3}: same formula with the coproduct action
    # (Delta E = E x K + 1 x E, Delta F = F x 1 + K^-1 x F); T_i^{x3} is NOT the module action.
    def tens(A, B):
        return dict(E=kron(A['E'], B['K']) + kron(sp.eye(A['K'].shape[0]), B['E']),
                    F=kron(A['F'], sp.eye(B['K'].shape[0])) + kron(A['K'].inv(), B['F']),
                    K=kron(A['K'], B['K']))
    for i in range(2):
        X = dict(E=E[i], F=F[i], K=K[i])
        X3 = tens(tens(X, X), X)
        Ki = X3['K']
        def dp(M, n):
            return M**n / sp.factorial(1) / sp.prod([qint(k) for k in range(1, n + 1)]) if n else sp.eye(27)
        Tv = sp.zeros(27, 1)
        # v3 has weight 0 for alpha_i (K v3 = v3), so lambda = 0
        assert zero(Ki * v3 - v3)
        for a, b, c in itertools.product(range(4), repeat=3):
            if a - b + c != 0: continue
            Tv += (-1)**b * q**(b - a*c) * dp(X3['F'], a) * dp(X3['E'], b) * dp(X3['F'], c) * v3
        out[f'T{i+1}_module_action_on_vertex_equals_vertex'] = zero(Tv - v3)
    return out

if __name__ == '__main__':
    rep = dict(T1=T1(), T2=T2(), T3=T3())
    print(json.dumps(rep, indent=1, default=str))

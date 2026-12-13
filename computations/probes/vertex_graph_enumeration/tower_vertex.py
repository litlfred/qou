# Owner idea A (tower vertex). Preregistered in PREREGISTRATION_TOWER.md. Exact sympy, symbolic h, z.
# H_N(q) basis T_w, w in S_N as tuples; right multiplication by T_i: T_w T_i = T_{w s_i} (up) or T_{w s_i} + h T_w (down).
import json, sympy as sp
h, z = sp.symbols('h z')
def length(p): return sum(1 for i in range(len(p)) for j in range(i+1, len(p)) if p[i] > p[j])
def rs(p, i):
    q = list(p); q[i], q[i+1] = q[i+1], q[i]; return tuple(q)
def clean(x): return {w: sp.expand(c) for w, c in x.items() if sp.expand(c) != 0}
def add(x, y, s=1):
    r = dict(x)
    for w, c in y.items(): r[w] = r.get(w, 0) + s*c
    return clean(r)
def scal(x, a): return clean({w: a*c for w, c in x.items()})
def rmul_gen(x, i):
    out = {}
    for w, c in x.items():
        v = rs(w, i)
        out[v] = out.get(v, 0) + c
        if length(v) < length(w): out[w] = out.get(w, 0) + h*c
    return clean(out)
def rmul_inv(x, i): return add(rmul_gen(x, i), scal(x, h), -1)   # T_i^{-1} = T_i - h
def word(N, letters, x=None):
    x = x if x is not None else {tuple(range(N)): sp.Integer(1)}
    for l in letters:
        x = rmul_gen(x, l) if l >= 0 else rmul_inv(x, -l-1)   # l<0 encodes s_{-l-1}^{-1}
    return x
def mul(x, y, N):
    # x*y: expand y in basis, T_v = product of generators along a reduced word of v
    out = {}
    for v, c in y.items():
        out = add(out, scal(word(N, reduced(v), x), c))
    return out
def reduced(v):
    # reduced word for v: bubble sort from identity
    v = list(v); letters = []
    while True:
        for i in range(len(v)-1):
            if v[i] > v[i+1]:
                v[i], v[i+1] = v[i+1], v[i]; letters.append(i); break
        else: break
    return letters[::-1]
def E(x, n):
    # conditional expectation H_{n+1} -> H_n (last strand index n). w = u * c_j, c_j = s_{n-1} s_{n-2} ... s_j (0-indexed gens), u in S_n.
    out = {}
    for w, c in x.items():
        if w[n] == n:
            out = add(out, {w[:n]: c}); continue
        for j in range(n-1, -1, -1):
            u = w
            for k in range(j, n): u = rs(u, k)          # u = w c_j^{-1}, c_j^{-1} = s_j ... s_{n-1}
            if u[n] == n and length(w) == length(u) + (n - j):
                y = word(n, list(range(n-2, j-1, -1)), {u[:n]: z*c})   # z T_u T_{n-2}...T_j
                out = add(out, y); break
        else: raise RuntimeError('no coset rep')
    return out
def cont(k):
    a = [sp.Integer(0), sp.Integer(1)]
    while len(a) <= k: a.append(sp.expand(h*a[-1] + a[-2]))
    return a
def classes(x): return sorted({tuple(sorted(cyc(w))) for w in x})
def cyc(w):
    seen, out = set(), []
    for i in range(len(w)):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = w[j]; L += 1
        out.append(L)
    return out
res = {}
fermions = {'electron s0 s1 s0': [0, 1, 0], 'photon V = s0 s1^-1': [0, -2], 'bare strand': []}
for name, letters in fermions.items():
    f3 = word(3, letters)
    for bos, k in [('W', 4), ('Z', 6), ('H', 8)]:
        a = cont(k)
        # T1: include f in H_4, put sigma_3^k on strands (2,3), expect back
        f4 = {w + (3,): c for w, c in f3.items()}
        v4 = word(4, [2]*k, f4)
        t1 = E(v4, 3)
        tau = sp.expand(a[k]*z + a[k-1])
        t1_ok = add(t1, scal(f3, tau), -1) == {}
        # T2: overlap on strands (1,2)
        t2 = word(3, [1]*k, f3)
        pred = add(scal(word(3, [1], f3), a[k]), scal(f3, a[k-1]))
        res[f'{name} | {bos} (k={k})'] = dict(
            T1_diagonal_scalar=t1_ok, tau_k=str(tau),
            T2_matches_prediction=add(t2, pred, -1) == {},
            T2_classes=classes(t2), f_classes=classes(f3))
# T3: Jucys-Murphy J2 = s1 s0^2 s1 in H_3, and E_2(J2)
J2 = word(3, [1, 0, 0, 1])
pred = add({(0, 1, 2): sp.Integer(1)}, scal(add(word(3, [1]), word(3, [1, 0, 1])), h))
res['J2 = s1 s0^2 s1'] = dict(
    expansion={str(w): str(c) for w, c in J2.items()},
    equals_1_plus_h_s1_plus_s1s0s1=add(J2, pred, -1) == {})
EJ = E(J2, 2)
res['E_2(J2)'] = {str(w): str(sp.factor(c)) for w, c in EJ.items()}
# classes reached by k for T2 independent of k?
for name in fermions:
    sets = {k: res[f'{name} | {b} (k={k})']['T2_classes'] for b, k in [('W', 4), ('Z', 6), ('H', 8)]}
    res[f'P-A3 {name}: T2 class set independent of k'] = len({str(s) for s in sets.values()}) == 1
print(json.dumps(res, indent=1, default=str))
json.dump(res, open('tower_vertex_results.json', 'w'), indent=1, default=str)

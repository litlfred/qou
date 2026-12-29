"""Flattening fix for the 2-loop invariant (see PREREGISTRATION.md). One try."""
import itertools, json, random, sys
import sympy as sp, snappy, cypari
from _s2_reference import s2, exact_shape, rotate, rshape, split
pari = cypari.pari
random.seed(20261227)

def flattening(rows, targets, n):
    # unknowns (f_1..f_n, f''_1..f''_n); row: sum (a-b) f + (c-b) f'' = target - sum b
    M = [[row[3*t]-row[3*t+1] for t in range(n)] + [row[3*t+2]-row[3*t+1] for t in range(n)] for row in rows]
    Y = [targets[k] - sum(rows[k][3*t+1] for t in range(n)) for k in range(len(rows))]
    sol = pari.matsolvemod(pari.matrix(len(M), 2*n, [x for r in M for x in r]), 0, pari.Col(Y))
    if sol == 0:
        return None
    s = [int(x) for x in sol]
    return s[:n], s[n:]

def run(name, d, want=3, drops_wanted=2, max_tries=3000):
    M = snappy.Manifold(name)
    n, r = M.num_tetrahedra(), M.num_cusps()
    G = [list(map(int, row)) for row in M.gluing_equations()]
    edges, cusp = G[:n], G[n:]
    mer = [cusp[2*k] for k in range(r)]
    lon = [cusp[2*k+1] for k in range(r)]
    shapes = [exact_shape(complex(s), d) for s in M.tetrahedra_shapes('rect')]
    out, drops_used, tries = [], set(), 0
    drops = list(itertools.combinations(range(n), r)); random.shuffle(drops)
    for drop in drops:
        got = 0; local = 0
        while got < want and tries < max_tries and local < 300:
            tries += 1; local += 1
            rot = [random.randrange(3) for _ in range(n)]
            keep = [rotate(e, rot) for i, e in enumerate(edges) if i not in drop]
            ms = [rotate(m, rot) for m in mer]; ls = [rotate(l, rot) for l in lon]
            rows = keep + ms
            A = [[row[3*t]-row[3*t+1] for t in range(n)] for row in rows]
            B = [[row[3*t+2]-row[3*t+1] for t in range(n)] for row in rows]
            nu = [([2]*len(keep)+[0]*r)[k] - sum(rows[k][3*t+1] for t in range(n)) for k in range(n)]
            if sp.Matrix(B).det() == 0:
                continue
            allrows = [rotate(e, rot) for e in edges] + ms + ls
            fl = flattening(allrows, [2]*n + [0]*(2*r), n)
            if fl is None:
                print(name, 'no integer flattening', rot); continue
            f, fpp = fl
            assert sp.Matrix(A)*sp.Matrix(f) + sp.Matrix(B)*sp.Matrix(fpp) == sp.Matrix(nu)
            z = [rshape(shapes[t], rot[t]) for t in range(n)]
            v = s2(A, B, nu, f, z, -1)
            v0 = s2(A, B, nu, [0]*n, z, -1)
            out.append({'drop': list(drop), 'relabel': rot, 'f': f, 'S2': str(v), 'S2_with_f0': str(v0)})
            print(name, drop, rot, 'S2 =', v, '| f=0:', v0, flush=True)
            got += 1
        if got:
            drops_used.add(drop)
        if len(drops_used) >= drops_wanted:
            break
    return out

if __name__ == '__main__':
    res = {}
    gates = {}
    res['m004'] = run('m004', 3)
    cs = {str(abs(split(sp.sympify(x['S2']), 3)[1])) for x in res['m004']}
    gates['F1'] = {'abs_c': sorted(cs), 'pass': cs == {'11/216'}}
    f2 = True
    for name, d in (('m203', 3), ('m129', 1)):
        res[name] = run(name, d)
        vals = {x['S2'] for x in res[name]}
        gates[f'F2_{name}'] = {'distinct_S2': sorted(vals), 'pass': len(vals) == 1 and len(res[name]) >= 3}
        f2 &= gates[f'F2_{name}']['pass']
    gates['F2'] = f2
    if gates['F1']['pass'] and f2:
        res['L12n2208'] = run('L12n2208', 3, want=3, drops_wanted=1)
        vals = {x['S2'] for x in res['L12n2208']}
        gates['F3'] = {'distinct_S2': sorted(vals), 'invariant': len(vals) == 1}
    else:
        gates['F3'] = 'not run: an earlier gate failed'
    res['gates'] = gates
    json.dump(res, open('result.json', 'w'), indent=1)
    print(json.dumps(gates, indent=1))

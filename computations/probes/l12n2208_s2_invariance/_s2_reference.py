"""DG 2-loop S2 for m004 (gate), m203, L6a4 (Borromean). Exact sympy. See PREREGISTRATION.md."""
import itertools, json, warnings
warnings.filterwarnings('ignore')
import snappy
import sympy as sp

I = sp.I

def s2(A, B, nu, f, z, HS):
    A = sp.Matrix(A); B = sp.Matrix(B); nu = sp.Matrix(nu); f = sp.Matrix(f)
    N = A.shape[0]; Bi = B.inv(); R = range(N)
    zp = [sp.nsimplify(1 / (1 - zi)) for zi in z]
    H = HS * (Bi * A - sp.diag(*zp)); P = H.inv()
    Bn = Bi * nu
    if HS == -1:
        g1 = [(zp[i] - Bn[i]) / 2 for i in R]
    else:
        g1 = [(zp[i] + Bn[i]) / 2 for i in R]
    g2 = [z[i] * zp[i]**2 / 2 for i in R]
    g3 = [-z[i] * zp[i]**2 for i in R]
    g4 = [-z[i] * (1 + z[i]) * zp[i]**3 for i in R]
    s = sum(sp.Rational(1, 8) * g4[i] * P[i, i]**2 for i in R)
    s += sum(sp.Rational(1, 8) * P[i, i] * g3[i] * P[i, j] * g3[j] * P[j, j] for i in R for j in R)
    s += sum(sp.Rational(1, 12) * g3[i] * P[i, j]**3 * g3[j] for i in R for j in R)
    s += sum(sp.Rational(1, 2) * g1[i] * P[i, j] * g3[j] * P[j, j] for i in R for j in R)
    s += sum(sp.Rational(1, 2) * g2[i] * P[i, i] for i in R)
    s += sum(sp.Rational(1, 2) * g1[i] * P[i, j] * g1[j] for i in R for j in R)
    s += sp.Rational(1, 8) * (f.T * Bi * A * f)[0] - sp.Rational(1, 12) * sum(zp)
    return sp.nsimplify(sp.expand(sp.simplify(sp.expand_complex(s))))

def exact_shape(w, d):
    x = sp.nsimplify(round(w.real, 12), rational=True)
    y = sp.nsimplify(round(w.imag / (d ** 0.5), 12), rational=True)
    return x + y * sp.sqrt(d) * I

def nz_data(name, d):
    M = snappy.Manifold(name)
    n, r = M.num_tetrahedra(), M.num_cusps()
    G = [list(map(int, row)) for row in M.gluing_equations()]
    edges, cusp = G[:n], G[n:]
    mer = [cusp[2 * k] for k in range(r)]
    shapes = [exact_shape(complex(s), d) for s in M.tetrahedra_shapes('rect')]
    for s in shapes:
        assert sp.simplify(s * (1 - s)) != 0
    # numeric sanity of exact shapes
    for s, w in zip(shapes, M.tetrahedra_shapes('rect')):
        assert abs(complex(sp.N(s)) - complex(w)) < 1e-9
    return n, r, edges, mer, shapes

def rotate(row, rot):
    # rot[t] in {0,1,2}: relabel tetrahedron t's shape cyclically z -> z' -> z''
    out = []
    for t in range(len(rot)):
        a, b, c = row[3 * t:3 * t + 3]
        for _ in range(rot[t]):
            a, b, c = b, c, a
        out += [a, b, c]
    return out

def rshape(z, k):
    for _ in range(k):
        z = sp.nsimplify(1 / (1 - z))
    return z

def run(name, d, max_tries=4000):
    n, r, edges, mer, shapes = nz_data(name, d)
    results = []
    tries = 0
    for drop in itertools.combinations(range(n), r):
        keep = [e for i, e in enumerate(edges) if i not in drop]
        for rot in itertools.product(range(3), repeat=n):
            tries += 1
            if tries > max_tries:
                break
            rows = [rotate(e, rot) for e in keep] + [rotate(m, rot) for m in mer]
            targets = [2] * len(keep) + [0] * r
            A = [[row[3 * t] - row[3 * t + 1] for t in range(n)] for row in rows]
            B = [[row[3 * t + 2] - row[3 * t + 1] for t in range(n)] for row in rows]
            nu = [targets[k] - sum(rows[k][3 * t + 1] for t in range(n)) for k in range(n)]
            if sp.Matrix(B).det() == 0 or sp.Matrix(A).row_join(sp.Matrix(B)).rank() < n:
                continue
            z = [rshape(shapes[t], rot[t]) for t in range(n)]
            vals = {HS: s2(A, B, nu, [0] * n, z, HS) for HS in (-1, 1)}
            results.append((drop, rot, vals))
            if len(results) >= 3:
                return results
    return results

def split(v, d):
    v = sp.expand(v)
    c = sp.nsimplify(sp.im(v) / sp.sqrt(d))
    rr = sp.nsimplify(sp.re(v))
    return rr, c

if __name__ == '__main__':
    out = {}
    for name, d in [('m004', 3), ('m203', 3), ('L6a4', 1)]:
        res = run(name, d)
        rows = []
        for drop, rot, vals in res:
            row = {'dropped_edges': list(drop), 'relabel': list(rot)}
            for HS, v in vals.items():
                rr, c = split(v, d)
                row[f'HS{HS}'] = {'S2': str(v), 'r': str(rr), 'r_mod_1_24': str(sp.Mod(rr, sp.Rational(1, 24))), 'c': str(c)}
            rows.append(row)
        out[name] = rows
        print(name, json.dumps(rows, indent=1))

    c41 = sp.Rational(11, 216)  # 11/(72*sqrt3) = 11*sqrt3/216 -> coefficient of sqrt(-3)? recorded as |c|
    cands = []
    for name in ('m203', 'L6a4'):
        for row in out[name]:
            for HS in (-1, 1):
                c = sp.Rational(sp.nsimplify(row[f'HS{HS}']['c']))
                cands += [c, 6 * c]
    out['gate_m004_abs_c'] = sorted({str(abs(sp.Rational(sp.nsimplify(row[f'HS{HS}']['c'])))) for row in out['m004'] for HS in (-1, 1)})
    out['hits'] = [str(x) for x in cands if abs(x) == 12]
    out['pass'] = bool(out['hits'])
    json.dump(out, open('result.json', 'w'), indent=1)
    print('gate', out['gate_m004_abs_c'], 'hits', out['hits'])


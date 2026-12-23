"""Probe: 1->3 facet subdivision with energy shared by area. See preregistration.md (and its addendum).
Geometry in mpmath (60 dps, no float64); Kennelly-star algebra exact in sympy."""
import mpmath as mp, sympy as sp
def run(qv):
    with mp.workdps(max(60, mp.mp.dps)):
        return _run(qv)
def _run(qv):
    q = mp.mpf(qv); x, y, z = mp.mpf(1), q, 1/q          # c(a,b), c(b,c), c(c,a)
    s = x*y + y*z + z*x; r = mp.sqrt(s); kap = 2*r
    ca, cb = y/r, z/r                                     # cot at a (opp bc), at b (opp ca)
    A = mp.matrix([0, 0]); B = mp.matrix([1, 0]); C = mp.matrix([ca/(ca+cb), 1/(ca+cb)])
    dot = lambda u, v: u[0]*v[0]+u[1]*v[1]
    cr = lambda u, v: u[0]*v[1]-u[1]*v[0]
    D = lambda a, b, c: cr(b-a, c-a)
    cot = lambda o, u, v: dot(u-o, v-o)/cr(u-o, v-o)
    def bary(w): t = sum(w); return (w[0]*A+w[1]*B+w[2]*C)/t
    cents = {'q-barycentre': bary([1/y, 1/z, 1/x]), 'centroid': bary([1, 1, 1])}
    ax, ay, bx, by, cx, cy = A[0], A[1], B[0], B[1], C[0], C[1]
    d = 2*(ax*(by-cy)+bx*(cy-ay)+cx*(ay-by))
    cents['circumcentre'] = mp.matrix([((ax**2+ay**2)*(by-cy)+(bx**2+by**2)*(cy-ay)+(cx**2+cy**2)*(ay-by))/d,
                                      ((ax**2+ay**2)*(cx-bx)+(bx**2+by**2)*(ax-cx)+(cx**2+cy**2)*(bx-ax))/d])
    out = {'parent_weights(ab,bc,ca)': [mp.nstr(kap*cot(C, A, B)/2, 15), mp.nstr(kap*cot(A, B, C)/2, 15), mp.nstr(kap*cot(B, C, A)/2, 15)]}
    for name, P in cents.items():
        wPa = kap/2*(cot(B, P, A)+cot(C, A, P)); wPb = kap/2*(cot(A, B, P)+cot(C, P, B)); wPc = kap/2*(cot(B, C, P)+cot(A, P, C))
        wab, wbc, wca = kap/2*cot(P, A, B), kap/2*cot(P, B, C), kap/2*cot(P, C, A)
        W = wPa+wPb+wPc
        P1 = max(abs(wab+wPa*wPb/W-x), abs(wbc+wPb*wPc/W-y), abs(wca+wPc*wPa/W-z))
        Dt = D(A, B, C); fr = [D(P, A, B)/Dt, D(P, B, C)/Dt, D(P, C, A)/Dt]
        P2 = mp.mpf(0)
        for (fa, fb, fc) in [(1, 0, 0), (0, 1, 0), (3, -1, 2)]:
            fP = (wPa*fa+wPb*fb+wPc*fc)/W
            El = lambda o, u, v, fo, fu, fv: kap/2*(cot(o, u, v)*(fu-fv)**2+cot(u, v, o)*(fv-fo)**2+cot(v, o, u)*(fo-fu)**2)
            Ep = El(C, A, B, fc, fa, fb); kids = [El(P, A, B, fP, fa, fb), El(P, B, C, fP, fb, fc), El(P, C, A, fP, fc, fa)]
            P2 = max(P2, max(abs(k-f*Ep) for k, f in zip(kids, fr)), abs(sum(kids)-Ep))
        # P6: Kennelly full star (legs s/opposite side), energy per child averaged over unit-gradient directions
        La, Lb, Lc = s/y, s/z, s/x; Lt = La+Lb+Lc
        def kenn(g):
            f = [dot(g, A), dot(g, B), dot(g, C)]; gP = (La*f[0]+Lb*f[1]+Lc*f[2])/Lt
            ea, eb, ec = La*(f[0]-gP)**2, Lb*(f[1]-gP)**2, Lc*(f[2]-gP)**2
            return [(ea+eb)/2, (eb+ec)/2, (ec+ea)/2]
        e1, e2 = kenn(mp.matrix([1, 0])), kenn(mp.matrix([0, 1]))   # average over directions = (e(x)+e(y))/2
        avg = [(u+v)/2 for u, v in zip(e1, e2)]; tot = sum(avg)
        if name == 'circumcentre': out['_circ_fr'] = fr
        out[name] = {'area_fractions(ab,bc,ca)': [mp.nstr(f, 15) for f in fr],
                     'P1_kron_residual': mp.nstr(P1, 5), 'P2_area_split_residual': mp.nstr(P2, 5),
                     'P4_old_side_child_weights': [mp.nstr(w, 12) for w in (wab, wbc, wca)],
                     'P4_num_negative': sum(1 for w in (wab, wbc, wca) if w < 0),
                     'P6_kennelly_dir_avg_fractions': [mp.nstr(a/tot, 15) for a in avg]}
    v = mp.sqrt(q); t = [1/(v+1/v)**2, v/(v**3+v+1/v+1/v**3), (1/v)/(v**3+v+1/v+1/v**3)]
    fr = out.pop('_circ_fr')
    out['P5_circumcentre_formula_residual'] = mp.nstr(max(abs(fr[i]/fr[0]-t[i]/t[0]) for i in range(3)), 5)
    return out
for qv in ['1', '1.1', '2']:
    print('=== q =', qv)
    for k, v in run(qv).items(): print(' ', k, ':', v)
# P3 exact: Kennelly star child fractions depend on corner data (sympy, symbolic q)
q = sp.symbols('q', positive=True); x, y, z = 1, q, 1/q; s = sp.expand(x*y+y*z+z*x)
La, Lb, Lc = s/y, s/z, s/x
print('=== P3 Kennelly star, exact child energy fractions (ab,bc,ca)')
for f in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]:
    gP = (La*f[0]+Lb*f[1]+Lc*f[2])/(La+Lb+Lc)
    e = [La*(f[0]-gP)**2, Lb*(f[1]-gP)**2, Lc*(f[2]-gP)**2]; T = sum(e)
    print(' ', f, [sp.factor(sp.simplify(w/T)) for w in [(e[0]+e[1])/2, (e[1]+e[2])/2, (e[2]+e[0])/2]])
print('q-barycentre weights (a,b,c):', [sp.simplify(w/(1/y+1/z+1/x)) for w in (1/y, 1/z, 1/x)])

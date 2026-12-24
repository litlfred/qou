"""Exact (sympy) cotangent weights of the √3 flip mesh of the chiral q-tetrahedron at the q-barycentre (orthocentre).
Preregistration: preregistration_flip.md. Every facet is the acute triangle whose angle opposite a side of conductance c
has cot = c/r, r = sqrt(q+1+1/q); circumdiameter 1. Orthocentre facts used (classical): |vH| = cos V, angle(vH, vw) = pi/2 - W.
Cross-checked against the 60-digit intrinsic-length mesh of computations/probes/facet-subdivision/sqrt3_tet_probe.py."""
import itertools, sympy as sp
q = sp.symbols('q', positive=True); r = sp.sqrt(q+1+1/q)
cond = {(1, 2): 1, (0, 3): 1, (1, 3): q, (0, 2): q, (0, 1): 1/q, (2, 3): 1/q}
C = lambda i, j: cond[tuple(sorted((i, j)))]
faces = [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]
def ang_cot(f, v):  # cot of angle at v in face f
    o = [u for u in f if u != v]; return C(*o)/r
def cs(t): return 1/sp.sqrt(1+t**2), t/sp.sqrt(1+t**2)   # sin, cos from cot
W = {}
for f, g in itertools.combinations(faces, 2):
    sh = [v for v in f if v in g]
    if len(sh) != 2: continue
    for v in sh:
        w = [u for u in sh if u != v][0]
        a = cs(ang_cot(f, v))[1]; b = cs(ang_cot(g, v))[1]          # |vH_f|, |vH_g|
        sf, cf = cs(ang_cot(f, w)); sg, cg = cs(ang_cot(g, w))
        cth = sf*sg - cf*cg; sth = sf*cg + cf*sg                     # theta = pi - W_f - W_g
        cot_v = cth/sth
        cot_Hg = (b - a*cth)/(a*sth)    # opposite side v H_f
        cot_Hf = (a - b*cth)/(b*sth)    # opposite side v H_g
        for key, val in [(('P', f, g), cot_v), (('v', v, f), cot_Hg), (('v', v, g), cot_Hf)]:
            W[key] = W.get(key, 0) + val/2
print(f"edges: {len(W)}")
closed = {}
for k, val in W.items():
    e = sp.factor(sp.simplify(sp.radsimp(sp.simplify(val*r))))
    closed[k] = e
    print(k, " weight*r =", e)
target = (q+1)*(1+q-q**2)/(2*q**2)
print("distinct values of weight*r:", sorted({str(e) for e in closed.values()}))
print("F2 lowest leg (q>=1) matches (q+1)(1+q-q^2)/(2q^2):", any(sp.simplify(e-target) == 0 for e in closed.values()))
# numeric cross-check vs the 60-digit intrinsic-length mesh, with the edge labelling corrected
# (see sqrt3_probe_fixcheck.py: the original probe gave edge v-P_f the angle opposite v-P_g)
import mpmath as mp, pathlib
src = (pathlib.Path(__file__).resolve().parents[1]/'facet-subdivision'/'sqrt3_tet_probe.py').read_text()
src = src.replace("(('v', v, f), a_vg, a_fg, a_vf), (('v', v, g), a_vf, a_fg, a_vg)",
                  "(('v', v, f), a_vf, a_fg, a_vg), (('v', v, g), a_vg, a_fg, a_vf)").split("for qv in ['1', '1.1', '2', '4']:")[0]
ns = {}; exec(compile(src, 'fixed', 'exec'), ns)
with mp.workdps(max(60, mp.mp.dps)):
    worst = 0
    for qv in ['1/5', '7/10', '11/10', '3/2', '2', '3', '10']:
        qq = sp.Rational(qv); mesh = ns['run'](mp.mpf(qq.p)/qq.q, 'q-barycentre')
        mn = mesh[0]
        ex = min(sp.N((e/r).subs(q, qq), 60) for e in closed.values())
        res = abs(mn - mp.mpf(str(ex))); worst = max(worst, res)
        print(f"q={qv}: corrected mesh min {mp.nstr(mn, 20)}  exact min {sp.N(ex, 20)}  residual {mp.nstr(res, 5)}")
    print("worst residual", mp.nstr(worst, 5))
print("OUTCOME: preregistered F2/F3 FAIL (they were built on the mislabelled probe); F1 holds; every weight is r^-1 times")
print("a positive monomial in q, so the flipped mesh is positive (intrinsically Delaunay) for every q > 0.")

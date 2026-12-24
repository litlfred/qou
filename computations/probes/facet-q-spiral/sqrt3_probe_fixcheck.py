"""Check of the labelling in computations/probes/facet-subdivision/sqrt3_tet_probe.py (bean qou-fvb0).
In triangle (v, P_f, P_g) the weight of edge v-P_f must use the angle OPPOSITE that edge, i.e. the angle at P_g, which is
opposite the side of length |vP_f|. The original probe added the angle opposite |vP_g| instead. This file reruns the same
intrinsic-length construction (imported unchanged) with the corrected assignment and with the original one, at 60 digits."""
import mpmath as mp, itertools, importlib.util, io, contextlib, pathlib
p = pathlib.Path(__file__).resolve().parents[1]/'facet-subdivision'/'sqrt3_tet_probe.py'
src = p.read_text()
fixed = src.replace("(('v', v, f), a_vg, a_fg, a_vf), (('v', v, g), a_vf, a_fg, a_vg)",
                    "(('v', v, f), a_vf, a_fg, a_vg), (('v', v, g), a_vg, a_fg, a_vf)")
assert fixed != src, "pattern not found"
fixed = fixed.split("for qv in ['1', '1.1', '2', '4']:")[0]
ns = {}; exec(compile(fixed, 'fixed', 'exec'), ns)
spec = importlib.util.spec_from_file_location('s3', p); s3 = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(s3)
mp.mp.dps = 60
for cen in ['q-barycentre', 'centroid']:
    for qv in ['0.2', '0.5', '1', '1.1', '1.618', '2', '4', '10', '100']:
        m_fix, n, neg_fix = ns['run'](mp.mpf(qv), cen); m_old = s3.run(mp.mpf(qv), cen)[0]
        print(f"{cen:13} q={qv:6} corrected min {mp.nstr(m_fix, 15):22} original-labelling min {mp.nstr(m_old, 15):22} corrected nonpositive: {neg_fix if neg_fix else 'none'}")

print("=== centroid threshold with the corrected labelling")
f = lambda x: ns['run'](x, 'centroid')[0]
for lo, hi in [('2', '4'), ('0.2', '0.5')]:
    a, b = mp.mpf(lo), mp.mpf(hi); sa = f(a) > 0
    for _ in range(200):
        m = (a+b)/2
        if (f(m) > 0) == sa: a = m
        else: b = m
    t = (a+b)/2
    print(f"  sign change in ({lo},{hi}) at q = {mp.nstr(t, 40)}; findpoly {mp.findpoly(t, 4, maxcoeff=1000)}")

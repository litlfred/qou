"""SUPERSEDED 2026-12-04 (issue #11170). This probe imported run() from sqrt3_tet_probe.py while that file
swapped the two leg weights of each sqrt3 triangle. Its q-barycentre threshold (golden ratio, |q - 1/q| < 1)
and its w_min formula describe the mislabelled sum, not the mesh. The corrected mesh is positive for every
q > 0 (exact: sqrt3_exact_weights.py). The centroid threshold 1 + sqrt(3) is unaffected. With the corrected
run() the q-barycentre bracket assert below now fails by design; kept as the record of the wrong measurement.
"""
"""Alternative C (bean qou-fvb0): find the q where the sqrt3 edge-flip mesh of the chiral q-tetrahedron first gets a
nonpositive cotangent weight, and try to identify it as an algebraic number. Reuses run() from
computations/probes/facet-subdivision/sqrt3_tet_probe.py unchanged (imported by path). mpmath 60 dps."""
import mpmath as mp, importlib.util, io, contextlib, pathlib
p = pathlib.Path(__file__).resolve().parents[1]/'facet-subdivision'/'sqrt3_tet_probe.py'
spec = importlib.util.spec_from_file_location('s3', p); s3 = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(s3)
mp.mp.dps = 60
for cen, lo, hi in [('q-barycentre', '1.1', '2'), ('centroid', '2', '4')]:
    f = lambda q: s3.run(q, cen)[0]
    a, b = mp.mpf(lo), mp.mpf(hi)
    assert f(a) > 0 and f(b) < 0
    for _ in range(200):
        m = (a+b)/2
        if f(m) > 0: a = m
        else: b = m
    qs = (a+b)/2
    print(f"{cen}: min weight changes sign at q* = {mp.nstr(qs, 40)}  (bracket width {mp.nstr(b-a, 3)})")
    for deg in range(2, 9):
        poly = mp.findpoly(qs, deg, maxcoeff=10**6)
        if poly:
            print(f"   findpoly degree<={deg}: {poly}  residual {mp.nstr(mp.polyval(poly, qs), 5)}"); break
    else:
        print("   no integer polynomial of degree <= 8 with coefficients <= 1e6 found")
    print(f"   identify: {mp.identify(qs)}")

print("=== sign scan of the min weight, q-barycentre (|h| < 1 window test, h = q - 1/q)")
for qv in ['0.5', '0.6', '0.61', '0.62', '0.7', '1', '1.3', '1.6', '1.62', '2', '3', '5', '10']:
    q = mp.mpf(qv); m = s3.run(q, 'q-barycentre')[0]
    print(f"  q={qv:5} h={mp.nstr(q-1/q, 6):9} min weight {mp.nstr(m, 10)}")

print("=== closed form of the lowest weight (identified, not derived): w(q) = (q+1)(1-h)/(2q sqrt(s)) for q>=1,")
print("    mirrored w(1/q) for q<1; s = q+1+1/q, h = q-1/q. Residual against the 60-digit mesh value.")
for qv in ['0.3', '0.62', '0.9', '1.05', '1.1', '1.25', '1.618', '2', '7/3', '4', '11']:
    q = mp.mpf(mp.fraction(*map(int, qv.split('/')))) if '/' in qv else mp.mpf(qv)
    m = s3.run(q, 'q-barycentre')[0]
    f = lambda t: (t+1)*(1-(t-1/t))/(2*t*mp.sqrt(t+1+1/t))
    pred = f(q) if q >= 1 else f(1/q)
    print(f"  q={qv:6} mesh min {mp.nstr(m, 15):20} closed form {mp.nstr(pred, 15):20} residual {mp.nstr(m-pred, 5)}")

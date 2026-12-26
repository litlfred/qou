"""q-spiral rule for the 1->3 facet split (beans qou-bgho, qou-fvb0). Preregistration:
computations/probes/facet-q-spiral/preregistration.md. mpmath 60 dps; exact statements are the Lean lemmas in
MathlibExt/Electrical/FacetBrocardSpiral.lean. Facet (a,b,c), conductances c(ab)=1, c(bc)=q, c(ca)=1/q = kappa*cot(opposite angle)."""
import mpmath as mp
def cot(t): return mp.cos(t)/mp.sin(t)
def ang(u, v):  # unsigned angle between vectors
    return mp.acos((u[0]*v[0]+u[1]*v[1])/(mp.hypot(*u)*mp.hypot(*v)))
def tri(q):
    s = q+1+1/q; r = mp.sqrt(s)
    x, y, z = q/r, 1/(q*r), 1/r          # cot A (opp bc), cot B (opp ca), cot C (opp ab); xy+yz+zx = 1
    A, B, C = mp.acot(x), mp.acot(y), mp.acot(z)
    a, b, c = mp.sin(A), mp.sin(B), mp.sin(C)   # side lengths opp A,B,C (circumdiameter 1)
    Pa = (mp.mpf(0), mp.mpf(0)); Pb = (c, mp.mpf(0)); Pc = (b*mp.cos(A), b*mp.sin(A))
    return dict(q=q, s=s, x=x, y=y, z=z, A=A, B=B, C=C, a=a, b=b, c=c, Pa=Pa, Pb=Pb, Pc=Pc)
def bary(T, w):
    W = sum(w); return tuple((w[0]*T['Pa'][k]+w[1]*T['Pb'][k]+w[2]*T['Pc'][k])/W for k in range(2))
def sub(u, v): return (u[0]-v[0], u[1]-v[1])
def report(qv):
    T = tri(mp.mpf(qv)); a, b, c = T['a'], T['b'], T['c']; Pa, Pb, Pc = T['Pa'], T['Pb'], T['Pc']
    x, y, z = T['x'], T['y'], T['z']
    # S1: trig-Ceva equal-offset cubic f(w) = prod(w - cot) - prod(pair sums) and its factorisation
    w = x+y+z
    f = lambda t: (t-x)*(t-y)*(t-z) - (x+y)*(y+z)*(z+x)
    res_fact = max(abs(f(t) - (t-w)*(t*t+1)) for t in [mp.mpf(-2), mp.mpf('0.3'), mp.mpf(5)])
    # first Brocard point (a->b, b->c, c->a): barycentric (1/b^2 : 1/c^2 : 1/a^2) per Wikipedia/MathWorld (c^2a^2 : a^2b^2 : b^2c^2)
    Om = bary(T, (1/b**2, 1/c**2, 1/a**2)); Om2 = bary(T, (1/c**2, 1/a**2, 1/b**2))
    offs = [ang(sub(Om, Pa), sub(Pb, Pa)), ang(sub(Om, Pb), sub(Pc, Pb)), ang(sub(Om, Pc), sub(Pa, Pc))]
    om = mp.acot(w)
    res_off = max(abs(o-om) for o in offs)
    # S2: cot omega = sqrt(q+1+1/q)
    res_s2 = abs(w - mp.sqrt(T['s']))
    # spiral check: z(t) = Om + (V-Om) e^{(-cot om + i) t * sign}; tangent at t=0 along V->next
    sp = []
    for V, N in [(Pa, Pb), (Pb, Pc), (Pc, Pa)]:
        d = mp.mpc(*sub(V, Om)); lam = mp.mpc(-cot(om), -1)   # clockwise or counter: pick the sign matching
        tang = lam*d; tn = mp.mpc(*sub(N, V))
        sp.append(abs(mp.im(tang/tn)) / abs(tang/tn))   # 0 iff parallel
        sp_dir = mp.re(tang/tn) > 0
    lam2 = mp.mpc(-cot(om), 1)
    sp2 = [abs(mp.im(lam2*mp.mpc(*sub(V, Om))/mp.mpc(*sub(N, V)))) for V, N in [(Pa, Pb), (Pb, Pc), (Pc, Pa)]]
    # S3 orthocentre (q-barycentre) vs Brocard
    H = bary(T, (1/x, 1/y, 1/z)); dist = mp.hypot(*sub(H, Om))
    # S4 cotangent split at Omega: old side child weight = cot(angle at Omega facing side), compare to parent cots
    oldw = {'ab': cot(ang(sub(Pa, Om), sub(Pb, Om))), 'bc': cot(ang(sub(Pb, Om), sub(Pc, Om))), 'ca': cot(ang(sub(Pc, Om), sub(Pa, Om)))}
    parent = {'ab': z, 'bc': x, 'ca': y}
    # areas (child on side) = barycentric weight of opposite vertex
    wts = (1/b**2, 1/c**2, 1/a**2); W = sum(wts)
    area = {'bc': wts[0]/W, 'ca': wts[1]/W, 'ab': wts[2]/W}
    # closed form in q: 1/a^2 ∝ 1+x^2 = (x+y)(x+z)
    cf = ((y+x)*(y+z), (z+x)*(z+y), (x+y)*(x+z)); CF = sum(cf)
    res_area = max(abs(cf[i]/CF - wts[i]/W) for i in range(3))
    # Kron + area exactness at Omega: Dirichlet energy of affine field on children vs parent (cot FEM)
    def E(p1, p2, p3, g):  # energy of affine field with gradient g on triangle = area*|g|^2
        ar = abs((p2[0]-p1[0])*(p3[1]-p1[1])-(p3[0]-p1[0])*(p2[1]-p1[1]))/2
        return ar*(g[0]**2+g[1]**2)
    g = (mp.mpf('0.7'), mp.mpf('-1.3'))
    res_split = abs(E(Pa, Pb, Om, g)+E(Pb, Pc, Om, g)+E(Pc, Pa, Om, g)-E(Pa, Pb, Pc, g))
    # S5 mirror: q -> 1/q swaps labels b<->a ... compare Brocard of mirror with second Brocard of original
    T2 = tri(1/mp.mpf(qv)); w2 = T2['x']+T2['y']+T2['z']
    print(f"=== q = {qv}")
    print(f"  cubic factorisation residual        {mp.nstr(res_fact, 5)}")
    print(f"  cot omega = cotA+cotB+cotC = {mp.nstr(w, 20)}, omega = {mp.nstr(mp.degrees(om), 15)} deg")
    print(f"  S1 Brocard offsets - omega residual {mp.nstr(res_off, 5)}")
    print(f"  S2 cot omega - sqrt(q+1+1/q)        {mp.nstr(res_s2, 5)}; per-turn spiral contraction exp(2 pi cot w) = {mp.nstr(mp.exp(2*mp.pi*w), 10)}")
    print(f"  spiral tangent parallel residuals   lam=-cot-i: {[mp.nstr(t,5) for t in sp]}  lam=-cot+i: {[mp.nstr(t,5) for t in sp2]}")
    print(f"  S3 |orthocentre - Brocard| (circumdiam 1) {mp.nstr(dist, 12)}")
    print(f"  S4 old-side child weights at Omega  { {k: mp.nstr(v, 12) for k, v in oldw.items()} }")
    print(f"     parent cot weights               { {k: mp.nstr(v, 12) for k, v in parent.items()} }")
    print(f"     area fractions (child on side)   { {k: mp.nstr(v, 15) for k, v in area.items()} }  closed-form residual {mp.nstr(res_area, 5)}")
    print(f"     area split energy residual       {mp.nstr(res_split, 5)}")
    print(f"  S5 cot omega(q) - cot omega(1/q)    {mp.nstr(w-w2, 5)}")
with mp.workdps(max(60, mp.mp.dps)):
    for qv in ['1', '1.1', '2', '3']:
        report(qv)

    print("=== S4/S5 explicit residuals and closed forms")
    for qv in ['1.1', '2', '3']:
        q = mp.mpf(qv); T = tri(q); a, b, c = T['a'], T['b'], T['c']; Pa, Pb, Pc = T['Pa'], T['Pb'], T['Pc']
        Om = bary(T, (1/b**2, 1/c**2, 1/a**2))
        oldw = [cot(ang(sub(Pa, Om), sub(Pb, Om))), cot(ang(sub(Pb, Om), sub(Pc, Om))), cot(ang(sub(Pc, Om), sub(Pa, Om)))]
        # old side gets minus the parent cot of the cyclically preceding side: ab <- ca (y), bc <- ab (z), ca <- bc (x)
        r4 = max(abs(oldw[0]+T['y']), abs(oldw[1]+T['z']), abs(oldw[2]+T['x']))
        # closed-form area fractions (bc, ca, ab) = (q^2+1, q^2+q, q^3+q)/((q+1)(q^2+q+1))
        wts = (1/b**2, 1/c**2, 1/a**2); W = sum(wts); D = (q+1)*(q*q+q+1)
        r_area = max(abs(wts[0]/W-(q*q+1)/D), abs(wts[1]/W-(q*q+q)/D), abs(wts[2]/W-(q**3+q)/D))
        # mirror: facet at 1/q with vertices a<->b swapped is the reflection of this one; its first Brocard point,
        # read in the original labels, must be the SECOND Brocard point here: compare barycentric weights
        M = tri(1/q); am, bm, cm = M['a'], M['b'], M['c']
        first_m = (1/bm**2, 1/cm**2, 1/am**2)          # in mirror labels (a',b',c') = (b,a,c)
        first_m_in_orig = (first_m[1], first_m[0], first_m[2])
        second = (1/c**2, 1/a**2, 1/b**2)
        nm = lambda v: tuple(t/sum(v) for t in v)
        r5 = max(abs(u-v) for u, v in zip(nm(first_m_in_orig), nm(second)))
        side_match = max(abs(am-b), abs(bm-a), abs(cm-c))
        print(f"q={qv}: S4 old side = -(preceding parent side) residual {mp.nstr(r4,5)}; area closed form residual {mp.nstr(r_area,5)};"
              f" mirror sides residual {mp.nstr(side_match,5)}; S5 mirror first Brocard = second Brocard residual {mp.nstr(r5,5)}")

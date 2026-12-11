# R21: defect drift diagnosis; see preregistration-R21-defect-drift-diagnosis.md
from math import sqrt
Eh = 219474.6313632; eV = 8065.543937
D0 = {"H2": [36118.0696, 31956.9034, 28031.0670, 24335.6787, 20867.7039, 17626.1400, 14612.2901],
      "D2": [36748.3634, 33754.7463, 30880.2430, 28122.7615, 25480.6486, 22952.7114, 20538.2479]}
me_mp = 1836.15267343; mp, md = 1.007276466621, 2.013553212745
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
DQ = 4.50243*eV
def G(w, wx, v): return w*(v+.5) - wx*(v+.5)**2
def rel_vqd(w, wx, E):
    out = []
    for v in range(len(E)):
        t = E[v] - E[0] + G(w, wx, 0)
        # solve w(u+1/2) - wx(u+1/2)^2 = t, smaller root
        y = (w - sqrt(w*w - 4*wx*t))/(2*wx); out.append(y - .5 - v)
    return out
for m in ("H2", "D2"):
    E = [D0[m][0]-t for t in D0[m]]
    d2 = E[2]-2*E[1]+E[0]; wx3 = -d2/2; w3 = E[1]-E[0] + 2*wx3
    wR15 = 4205.8596*(1 if m == "H2" else sqrt(mu["H2"]/mu["D2"])); wxR15 = wR15**2/(4*DQ)
    wR20 = sqrt(2*DQ/Eh/mu[m])*Eh; wxR20 = Eh/(2*mu[m])
    print(m)
    sp = {}
    for tag, w, wx in (("M3 measured 3-level Morse", w3, wx3), ("R15", wR15, wxR15), ("R20", wR20, wxR20)):
        d = rel_vqd(w, wx, E); sp[tag[:3]] = max(abs(t) for t in d)
        print('  %-26s w=%.2f wx=%.3f delta=%s max|delta|=%.4f' % (tag, w, wx, ' '.join('%+.4f' % t for t in d), sp[tag[:3]]))
    D3 = [E[v+3]-3*E[v+2]+3*E[v+1]-E[v] for v in range(4)]
    print('  D3(v)/|D2(0)| =', ' '.join('%+.4f' % (t/abs(d2)) for t in D3), '; wy = D3(0)/6 = %.3f cm^-1' % (D3[0]/6))
    for t in ("R15", "R20"):
        frac = sp["M3 "]/sp[t]
        print('  shape share of %s drift = %.2f -> %s' % (t, frac, 'mainly SHAPE' if frac >= 0.5 else 'mainly SCALE'))

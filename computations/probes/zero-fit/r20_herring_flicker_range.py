# R20: Morse a = 1/a0 (Herring-Flicker), QOU depth; see preregistration-R20-herring-flicker-range.md
from math import sqrt
Eh = 219474.6313632; eV = 8065.543937
D = 4.50243*eV/Eh  # in E_h
me_mp = 1836.15267343; mp, md = 1.007276466621, 2.013553212745
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
D0 = {"H2": [36118.0696, 31956.9034, 28031.0670, 24335.6787, 20867.7039, 17626.1400, 14612.2901],
      "D2": [36748.3634, 33754.7463, 30880.2430, 28122.7615, 25480.6486, 22952.7114, 20538.2479]}
def rep(tag, p, o):
    m = (p-o)/o*100; print('  %s: pred %.3f obs %.3f miss %+.2f %% %s' % (tag, p, o, m, 'PASS' if abs(m) < 10 else 'FAIL'))
for m in ("H2", "D2"):
    a = 1.0; om = a*sqrt(2*D/mu[m])*Eh; wx = a*a/(2*mu[m])*Eh; x = wx/om
    E = [D0[m][0]-t for t in D0[m]]
    print(m, ': omega %.2f cm^-1, omega x %.3f, x %.5f, depth n %.2f' % (om, wx, x, 1/x-2))
    rep('(i) omega x vs -D2(0)/2', wx, -(E[2]-2*E[1]+E[0])/2)
    rep('(ii) nu1', om-2*wx, E[1]-E[0])
    vD = 1/(2*x) - 0.5; Dcm = D*Eh
    d = [vD - v - sqrt(D0[m][v]/wx) for v in range(7)]
    sp = max(d)-min(d)
    print('  (iii) VQD delta(v) = %s ; spread %.4f %s' % (' '.join('%+.3f' % t for t in d), sp, 'PASS' if sp < 0.10 else 'FAIL'))

# R19: VQD test of R15 Morse ladder; see preregistration-R19-quantum-defect.md
from math import sqrt
eV = 8065.543937  # cm^-1 per eV (CODATA)
D = 4.50243*eV
w_H2 = 4205.8596
mp, md = 1.007276466621, 2.013553212745
D0 = {"H2": [36118.0696, 31956.9034, 28031.0670, 24335.6787, 20867.7039, 17626.1400, 14612.2901],
      "D2": [36748.3634, 33754.7463, 30880.2430, 28122.7615, 25480.6486, 22952.7114, 20538.2479]}
w = {"H2": w_H2, "D2": w_H2*sqrt((mp/2)/(md/2))}
def vqd(m, Dep):
    om = w[m]; x = om/(4*Dep); wx = om*x; vD = 1/(2*x) - 0.5
    d = [vD - v - sqrt(D0[m][v]/wx) for v in range(7)]
    n = len(d); mv = (n-1)/2; md_ = sum(d)/n
    slope = sum((v-mv)*(d[v]-md_) for v in range(n))/sum((v-mv)**2 for v in range(n))
    return x, d, md_, slope
for m in ("H2", "D2"):
    x, d, mean, slope = vqd(m, D)
    sp = max(d) - min(d)
    print('%s (QOU depth): x=%.5f delta(v)=%s' % (m, x, ' '.join('%+.4f' % t for t in d)))
    print('   V1 spread %.4f -> %s ; mean %+.4f ; slope %+.4f per quantum' % (sp, 'PASS' if sp < 0.10 else 'FAIL', mean, slope))
# information: Wang D_e (R12b, 0.1391 E_h) instead of QOU depth
Dw = 0.1391*219474.6313632
for m in ("H2", "D2"):
    x, d, mean, slope = vqd(m, Dw)
    print('info %s (Wang D_e): x=%.5f spread %.4f mean %+.4f slope %+.4f' % (m, x, max(d)-min(d), mean, slope))

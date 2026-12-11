# R25: tower-resonance depth; see preregistration-R25-tower-resonance-depth.md
from math import log, sqrt
q0 = 1.10997858275; me_mp = 1836.15267343; mp, md = 1.007276466621, 2.013553212745
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2, "HD": me_mp*md/(mp+md)}
obs = {"H2": 0.02757, "D2": 0.01984, "HD": 0.02404}
for tag, div in (('(a) mode index, rate q0', 2), ('(b) level index, rate q0^2', 4)):
    print(tag)
    n = {m: log(mu[m])/(div*log(q0)) for m in mu}
    for m in ("H2", "D2", "HD"):
        x = 1/(n[m]+2); miss = (x-obs[m])/obs[m]*100
        print('  %s: n = %.3f, x = %.5f vs %.5f miss %+.1f %% %s' % (m, n[m], x, obs[m], miss, 'PASS' if abs(miss) < 10 else 'FAIL'))
    r = (n["D2"]+2)/(n["H2"]+2); need = sqrt(mu["D2"]/mu["H2"])
    print('  (S) (n_D2+2)/(n_H2+2) = %.4f vs BO %.4f miss %+.1f %% %s' % (r, need, (r-need)/need*100, 'PASS' if abs(r-need)/need < 0.10 else 'FAIL'))

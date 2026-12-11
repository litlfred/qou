# R22: QOU depth read as D0; see preregistration-R22-depth-reading.md
from math import sqrt
Eh = 219474.6313632; eV = 8065.543937
D0in = 4.50243*eV
me_mp = 1836.15267343; mp, md = 1.007276466621, 2.013553212745
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
D0 = {"H2": [36118.0696, 31956.9034, 28031.0670, 24335.6787, 20867.7039, 17626.1400, 14612.2901],
      "D2": [36748.3634, 33754.7463, 30880.2430, 28122.7615, 25480.6486, 22952.7114, 20538.2479]}
wWang = {"H2": 4205.8596, "D2": 4205.8596*sqrt(mu["H2"]/mu["D2"])}
def rep(tag, p, o):
    m = (p-o)/o*100; print('    %s: pred %.3f obs %.3f miss %+.2f %% %s' % (tag, p, o, m, 'PASS' if abs(m) < 10 else 'FAIL'))
def ladder(frame, m, De):
    if frame == 'A': w = sqrt(2*De/Eh/mu[m])*Eh; wx = Eh/(2*mu[m])
    else: w = wWang[m]; wx = w*w/(4*De)
    return w, wx
for frame in ('A', 'B'):
    De = D0in
    for _ in range(200):
        w, wx = ladder(frame, "H2", De); De = D0in + w/2 - wx/4
    print('Frame %s: De = %.2f cm^-1 = %.5f eV' % (frame, De, De/eV))
    for m in ("H2", "D2"):
        w, wx = ladder(frame, m, De); x = wx/w; E = [D0[m][0]-t for t in D0[m]]
        print('  %s: omega %.2f, omega x %.3f, x %.5f, depth n %.2f' % (m, w, wx, x, 1/x-2))
        rep('(i) nu1', w-2*wx, E[1]-E[0])
        if frame == 'B': rep('(ii) omega x', wx, -(E[2]-2*E[1]+E[0])/2)
        if m == "D2": rep('(iii) D0(D2)', De - (w/2 - wx/4), D0[m][0])
        vD = 1/(2*x) - .5; d = [vD - v - sqrt(D0[m][v]/wx) for v in range(7)]; sp = max(d)-min(d)
        print('    (iv) VQD delta(v) = %s ; spread %.4f %s' % (' '.join('%+.3f' % t for t in d), sp, 'PASS' if sp < 0.10 else 'FAIL'))

# R16: winding-quantised (Bohr) H2 curve; see preregistration-R16-winding-bohr.md
import mpmath as mp
mp.mp.dps = 40
n1 = n2 = 1
def E(cfg, R, rho, z):
    rA = mp.sqrt(rho**2 + (z - R/2)**2); rB = mp.sqrt(rho**2 + (z + R/2)**2)
    if cfg == 'A':   # z1=z2=z, phi=pi
        r12 = 2*rho; pot = -2*(1/rA + 1/rB)
    elif cfg == 'B': # z1=-z2=z, phi=pi
        r12 = 2*mp.sqrt(rho**2 + z**2); pot = -2*(1/rA + 1/rB)
    else:            # C: z1=-z2=z, phi=0
        r12 = 2*abs(z); pot = -2*(1/rA + 1/rB)
    return (n1**2 + n2**2)/(2*rho**2) + pot + 1/r12 + 1/R
def stat(cfg, R, guess):
    f = lambda r, z: E(cfg, R, r, z)
    g = lambda r, z: [mp.diff(lambda t: f(t, z), r), mp.diff(lambda t: f(r, t), z)]
    sol = mp.findroot(g, guess)
    return sol[0], sol[1], f(sol[0], sol[1])
def curve(cfg, R, guess):
    r, z, e = stat(cfg, R, guess); return e, (r, z)
if __name__ == '__main__':
    # scan each configuration, tracking the stationary point by continuation
    out = {}
    for cfg, g0 in (('A', (1.0, 0.0)), ('B', (0.9, 0.3)), ('C', (0.9, 0.6))):
        g = g0; rows = []
        for i in range(0, 80):
            R = mp.mpf('0.6') + mp.mpf(i)/20
            try:
                r, z, e = stat(cfg, R, g); g = (r, z); rows.append((R, e, r, z))
            except Exception as ex:
                rows.append((R, None, None, None))
        out[cfg] = rows
    for cfg, rows in out.items():
        print('config', cfg)
        for R, e, r, z in rows[::6]:
            print('  R=%.2f E=%s rho=%s z=%s' % (R, mp.nstr(e, 8) if e is not None else '-', mp.nstr(r, 6) if r is not None else '-', mp.nstr(z, 6) if z is not None else '-'))

def analyse():
    mp.mp.dps = 50
    # B branch with z != 0: try guesses near the nuclei
    for R in (mp.mpf(1.1), mp.mpf(2), mp.mpf(4)):
        for zg in (R/4, R/2):
            try:
                r, z, e = stat('B', R, (mp.mpf('0.9'), zg)); print('B branch R=%s rho=%s z=%s E=%s' % (mp.nstr(R,3), mp.nstr(r,6), mp.nstr(z,6), mp.nstr(e,10)))
            except Exception as ex: print('B branch R=%s zg=%s: no root' % (mp.nstr(R,3), mp.nstr(zg,3)))
    EA = lambda R: E('A', R, mp.findroot(lambda r: mp.diff(lambda t: E('A', R, t, 0), r), 1), 0)
    re = mp.findroot(lambda R: mp.diff(EA, R), mp.mpf('1.1'))
    Emin = EA(re)
    k = mp.diff(EA, re, 2); d3 = mp.diff(EA, re, 3); d4 = mp.diff(EA, re, 4)
    Einf = mp.mpf(-1)  # C branch limit, two Bohr atoms (checked numerically below)
    print('C branch E(R=40)=', mp.nstr(curve('C', mp.mpf(40), (1, 20))[0], 12))
    De = Einf - Emin
    mu = mp.mpf('1836.15267343')/2; mD = mp.mpf('1836.15267343')*mp.mpf('2.01410177812')/mp.mpf('1.00727646688')/2
    Eh_cm = mp.mpf('219474.6313632'); Dqou = mp.mpf('4.50243')/mp.mpf('27.211386245988')
    obs = dict(re=1.4011, De=0.1745, wxB=1.994, xH2=0.02757, xD2=0.01984)
    def rep(tag, p, o):
        m = (p - o)/o*100; print('%s: pred %s obs %s miss %+.1f %% %s' % (tag, mp.nstr(p, 6), o, float(m), 'PASS' if abs(m) < 10 else 'FAIL'))
    print('E(r_e) =', mp.nstr(Emin, 10), ' k =', mp.nstr(k, 8), ' E3 =', mp.nstr(d3, 8), ' E4 =', mp.nstr(d4, 8))
    for label, D in (('PRIMARY (curve D_e)', De), ('SECONDARY (QOU depth 4.50243 eV)', Dqou)):
        print('--', label)
        Delta = k*re**2/(2*D); l = mp.sqrt(D/k)
        c3 = d3*l**3/(6*D); c4 = d4*l**4/(24*D)
        dun = (mp.mpf(15)/2*c3**2 - 3*c4)*(re/l)**2
        if label.startswith('PRIMARY'):
            rep('(i) r_e/a0', re, obs['re']); rep('(ii) D_e/E_h', De, obs['De'])
        rep('(iii) omega_e x_e/B_e (Morse = Delta)', Delta, obs['wxB'])
        for tag, m_, o in (('(iv) x H2', mu, obs['xH2']), ('(v) x D2', mD, obs['xD2'])):
            w = mp.sqrt(k/m_); x = w/(4*D); rep(tag, x, o)
            if tag.startswith('(iv)'): print('   info: omega_e H2 = %s cm^-1 (obs 4401); depth n = %s' % (mp.nstr(w*Eh_cm, 6), mp.nstr(1/x - 2, 4)))
        print('   info: Dunham read-off (15c3^2/2-3c4)(r_e/l)^2 = %s (c3=%s c4=%s; Morse c3=-0.3536 c4=0.1458)' % (mp.nstr(dun, 6), mp.nstr(c3, 5), mp.nstr(c4, 5)))
if __name__ == "__main__": analyse()

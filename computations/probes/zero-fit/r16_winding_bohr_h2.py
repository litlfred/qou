# R16: winding-quantised (Bohr) H2 curve; see preregistration-R16-winding-bohr.md
# Exact (sympy), see exact_inputs.py. The energy function is algebraic in (R, rho, z).
# - Planar branch (A, and B at z = 0): the rho-stationarity -2/rho^3 - 1/(2 rho^2) + 4 rho/c^3 = 0,
#   c = sqrt(rho^2 + R^2/4), solves in closed form, c^3 = 8 rho^4/(4 + rho) (real R needs rho > 4/7), so the branch is the
#   exact algebraic curve rho -> (R(rho), E(rho)); r_e is a rational cut of dE/drho and the
#   R-derivatives at r_e follow by series reversion (exact Taylor coefficients).
# - B at z = 0 is a stationary point exactly (E_B is even in z), so the B rows of the scan are the
#   planar rows with z = 0 exactly.
# - Off-plane stationary points (C, and B with z != 0) are nested rational cuts: for each rational
#   z the rho-stationarity is cut to width 2^-50, and dE/dz along that cut is cut in z (the first
#   sign change on an exact rational sample list).
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mpmath
import sympy as sp
from sympy import sqrt, cbrt, Rational as Rat
from exact_inputs import MEAS, fl, rational_cut, sign_cut, smul, r_derivatives, SER_N

R_, r_, z_ = sp.symbols('R rho z', positive=True)
n1 = n2 = 1


def E(cfg):
    rA = sqrt(r_**2 + (z_ - R_/2)**2); rB = sqrt(r_**2 + (z_ + R_/2)**2)
    if cfg == 'A':   # z1=z2=z, phi=pi
        r12 = 2*r_
    elif cfg == 'B': # z1=-z2=z, phi=pi
        r12 = 2*sqrt(r_**2 + z_**2)
    else:            # C: z1=-z2=z, phi=0
        r12 = 2*z_
    return Rat(n1**2 + n2**2, 2)/r_**2 - 2*(1/rA + 1/rB) + 1/r12 + 1/R_


def nstr(x, n):
    """Display of an exact value to n significant digits (as printed before)."""
    return mpmath.nstr(mpmath.mpf(fl(x)), n)


# planar branch as the exact curve rho -> (R(rho), E(rho))
c = cbrt(8*r_**4/(4 + r_))
R_of = 2*sqrt(c**2 - r_**2)
E_of = 1/r_**2 - 4/c + 1/(2*r_) + 1/R_of


def planar(R):
    """(rho, E) of the planar stationary point at rational R: cut of R(rho) - R."""
    lo, hi = rational_cut(lambda t: R_of.subs(r_, t) - R, Rat(3, 5), 4, 60)
    rho = (lo + hi)/2
    return rho, E_of.subs(r_, rho)


def offplane(cfg, R, zs):
    """(rho, z, E) of an off-plane stationary point at rational R, or None: nested cuts."""
    e = E(cfg).subs(R_, R)
    er, ez = sp.diff(e, r_), sp.diff(e, z_)
    rho_s = [Rat(k, 10) for k in range(1, 60)]

    def rho_at(z):
        cut = sign_cut(lambda t: er.subs({r_: t, z_: z}), rho_s, 50)
        return (cut[0] + cut[1])/2
    cut = sign_cut(lambda t: ez.subs({r_: rho_at(t), z_: t}), zs)
    if cut is None:
        return None
    z = (cut[0] + cut[1])/2; rho = rho_at(z)
    return rho, z, e.subs({r_: rho, z_: z})


if __name__ == '__main__':
    # scan each configuration at R = 0.6 + i/20, every 6th of i = 0..79 as printed before
    Rs = [Rat(3, 5) + Rat(i, 20) for i in range(0, 80, 6)]
    rows = {'A': [], 'B': [], 'C': []}
    for R in Rs:
        rho, e = planar(R)
        rows['A'].append((R, e, rho, 0)); rows['B'].append((R, e, rho, 0))
        rc, zc, ec = offplane('C', R, [Rat(k, 20) for k in range(1, 200)])
        rows['C'].append((R, ec, rc, zc))
    for cfg, rr in rows.items():
        print('config', cfg)
        for R, e, r, z in rr:
            print('  R=%.2f E=%s rho=%s z=%s' % (fl(R), nstr(e, 8), nstr(r, 6), nstr(z, 6)))


def analyse():
    for R in (Rat(11, 10), Rat(2), Rat(4)):
        rho, e = planar(R)
        print('B branch R=%s rho=%s z=%s E=%s' % (nstr(R, 3), nstr(rho, 6), 0, nstr(e, 10)))
        off = offplane('B', R, [R*Rat(k, 32) for k in range(1, 33)])
        if off is None:
            print('B branch R=%s: no off-plane root (z = R k/32, k = 1..32)' % nstr(R, 3))
        else:
            print('B branch R=%s rho=%s z=%s E=%s' % (nstr(R, 3), nstr(off[0], 6), nstr(off[1], 6), nstr(off[2], 10)))
    # r_e: dE/drho = 0 along the planar curve, a rational cut; derivatives by series reversion
    dE = sp.diff(E_of, r_)
    lo, hi = sign_cut(lambda t: dE.subs(r_, t), [Rat(k, 20) for k in range(16, 24)])
    rho0 = (lo + hi)/2
    Rser, Eser = [], []
    dR, dEk = R_of, E_of
    for k in range(SER_N + 1):
        Rser.append(dR.subs(r_, rho0)/sp.factorial(k)); Eser.append(dEk.subs(r_, rho0)/sp.factorial(k))
        dR, dEk = sp.diff(dR, r_), sp.diff(dEk, r_)
    re, Emin = Rser[0], Eser[0]
    k, d3, d4 = r_derivatives(Rser, Eser)
    Einf = -1  # C branch limit, two Bohr atoms (checked below)
    print('C branch E(R=40)=', nstr(offplane('C', Rat(40), [Rat(k, 4) for k in range(72, 100)])[2], 12))
    De = Einf - Emin
    mp_me = MEAS["mp_me"]
    mu = mp_me/2; mD = mp_me*MEAS["md_u_r16"]/MEAS["mp_u_r16"]/2
    Eh_cm = MEAS["Eh_cm"]; Dqou = MEAS["D_QOU_H2_eV"]/MEAS["Eh_eV"]
    obs = dict(re=MEAS["re_H2"], De=MEAS["De_H2"], wxB=MEAS["wxB_H2"], xH2=MEAS["x_H2"], xD2=MEAS["x_D2"])

    def rep(tag, p, o):
        m = fl((p - o)/o*100)
        print('%s: pred %s obs %s miss %+.1f %% %s' % (tag, nstr(p, 6), format(fl(o), 'g'), m, 'PASS' if abs(m) < 10 else 'FAIL'))
    print('E(r_e) =', nstr(Emin, 10), ' k =', nstr(k, 8), ' E3 =', nstr(d3, 8), ' E4 =', nstr(d4, 8))
    for label, D in (('PRIMARY (curve D_e)', De), ('SECONDARY (QOU depth 4.50243 eV)', Dqou)):
        print('--', label)
        Delta = k*re**2/(2*D); l = sqrt(D/k)
        c3 = d3*l**3/(6*D); c4 = d4*l**4/(24*D)
        dun = (Rat(15, 2)*c3**2 - 3*c4)*(re/l)**2
        if label.startswith('PRIMARY'):
            rep('(i) r_e/a0', re, obs['re']); rep('(ii) D_e/E_h', De, obs['De'])
        rep('(iii) omega_e x_e/B_e (Morse = Delta)', Delta, obs['wxB'])
        for tag, m_, o in (('(iv) x H2', mu, obs['xH2']), ('(v) x D2', mD, obs['xD2'])):
            w = sqrt(k/m_); x = w/(4*D); rep(tag, x, o)
            if tag.startswith('(iv)'):
                print('   info: omega_e H2 = %s cm^-1 (obs 4401); depth n = %s' % (nstr(w*Eh_cm, 6), nstr(1/x - 2, 4)))
        print('   info: Dunham read-off (15c3^2/2-3c4)(r_e/l)^2 = %s (c3=%s c4=%s; Morse c3=-0.3536 c4=0.1458)' % (nstr(dun, 6), nstr(c3, 5), nstr(c4, 5)))


if __name__ == "__main__":
    analyse()

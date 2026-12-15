"""Round-2 probe, preregistered in PREREG-round2.md. mpmath, 40 digits."""
import mpmath as mp
mp.mp.dps = 40
out = []
def pr(*a):
    s = ' '.join(str(v) for v in a); print(s); out.append(s)

ALPHA_INV_QOU = mp.mpf('137.035999174')   # QOU Form C (Conditional), ACCURACY.md
MP_ME = mp.mpf('1836.152673426')          # calibration input 2
NEFF = mp.mpf('3.044')                    # standard physics, not QOU
z3 = mp.zeta(3)
NU = 7*NEFF/8*(mp.mpf(4)/11)**(mp.mpf(4)/3)   # rho_nu/rho_gamma

# S1
kappa = mp.mpf('-6.8333902914')
for b in ['1e-3', '3e-3', '1e-2']:
    pr(f"S1 |dalpha/alpha|<={b} -> |u|<={mp.nstr(mp.mpf(b)/abs(kappa),4)}  (nearest q-ILP edge u=1.525e-3; baryon edges u~0.35)")

def saha_y(eta, alpha):
    # (pi^2/(2 z3 eta)) * (y/(pi alpha^2))^{3/2} * e^{-y} = x^2/(1-x) = 1/2
    f = lambda y: mp.log(mp.pi**2/(2*z3*eta)) + mp.mpf(3)/2*mp.log(y/(mp.pi*alpha**2)) - y - mp.log(mp.mpf(1)/2)
    return mp.findroot(f, 40)

def ratios(eta, fc, alpha):
    y = saha_y(eta, alpha)
    R = 45*z3/(2*mp.pi**4) * eta * MP_ME * (2*y/alpha**2)
    yr = mp.mpf(4)/3 * R * (1+fc) / (1+NU)            # a_rec/a_eq
    I_s = mp.quad(lambda t: 1/(mp.sqrt(1+t)*mp.sqrt(3*(1+R*t/yr))), [0, yr])
    I_p = 2*(mp.sqrt(1+yr)-1)                          # int_0^yr dt/sqrt(1+t)
    rho1 = I_s/I_p
    rho2 = I_s*mp.sqrt(1+yr)/yr
    return y, R, yr, 1/mp.sqrt(3*(1+R)), rho1, rho2

alpha = 1/ALPHA_INV_QOU
pr("S3 columns: eta fc | B/T_rec T_rec[eV, m_e=0.51099895 MeV for display] R_rec a_rec/a_eq c_s/c rho1=r_s/tau rho2=r_s*aH/c")
for fc in [0, 5]:
    for e in ['1e-11', '1e-10', '3e-10', '6e-10', '1e-9', '3e-9', '1e-8']:
        y, R, yr, cs, r1, r2 = ratios(mp.mpf(e), fc, alpha)
        T_eV = alpha**2*mp.mpf('0.51099895e6')/2/y
        pr(f"S3 {e} {fc} | {mp.nstr(y,6)} {mp.nstr(T_eV,5)} {mp.nstr(R,5)} {mp.nstr(yr,5)} {mp.nstr(cs,5)} {mp.nstr(r1,5)} {mp.nstr(r2,5)}")

# S4: sensitivity to alpha at eta=6e-10, fc=5
e0, fc0 = mp.mpf('6e-10'), 5
r1a = ratios(e0, fc0, alpha)[4]
r1b = ratios(e0, fc0, alpha*(1+mp.mpf('1e-6')))[4]
pr("S4 dln rho1/dln alpha =", mp.nstr((mp.log(r1b)-mp.log(r1a))/mp.log(1+mp.mpf('1e-6')), 6))
for de in ['1e-2']:
    r1c = ratios(e0*(1+mp.mpf(de)), fc0, alpha)[4]
    pr("S4 dln rho1/dln eta =", mp.nstr((mp.log(r1c)-mp.log(r1a))/mp.log(1+mp.mpf(de)), 6))
open(__file__.replace('.py', '.out.txt'), 'w').write('\n'.join(out)+'\n')

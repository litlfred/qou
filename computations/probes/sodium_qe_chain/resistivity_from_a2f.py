"""Sodium rho(T) from a ph.x/matdyn alpha^2F (declared fallback, not EPW).

Material-side probe: the inputs are DFT outputs, not QOU quantities.
Formula (Allen; lowest-order variational, isotropic):
  1/tau(T) = (4 pi k_B T / hbar) * Int d(omega)/omega a2F_tr(omega) (x/sinh x)^2,
  x = hbar omega / (2 k_B T),   rho = 1 / (eps0 * omega_p^2 * tau).
Deviation: a2F_tr is approximated by a2F (no (1 - v.v'/v^2) weight), and
omega_p is the free-electron value at the DFT lattice constant.
Usage: python3 resistivity_from_a2f.py a2F.dosN a_bohr
"""
import sys
from mpmath import mp, mpf, pi, sinh, sqrt

mp.dps = 30
HBAR = mpf("1.054571817e-34"); KB = mpf("1.380649e-23"); E = mpf("1.602176634e-19")
ME = mpf("9.1093837015e-31"); EPS0 = mpf("8.8541878128e-12")
RY_J = mpf("2.1798723611035e-18"); BOHR = mpf("5.29177210903e-11")

def load(fn):
    w, f = [], []
    for line in open(fn):
        s = line.split()
        if not s or s[0].startswith("#") or not s[0][0].isdigit():
            continue
        w.append(mpf(s[0])); f.append(mpf(s[1]))
    return w, f

def main():
    fn, a = sys.argv[1], mpf(sys.argv[2]) * BOHR
    w, f = load(fn)
    n = 2 / a**3                       # bcc, one valence electron per atom
    wp2 = n * E**2 / (EPS0 * ME)
    print("omega_p (eV) free-electron:", mp.nstr(HBAR * sqrt(wp2) / E, 6))
    lam = 0
    for i in range(1, len(w)):
        if w[i] > 0:
            lam += 2 * f[i] / w[i] * (w[i] - w[i - 1])
    print("lambda_tr ~ lambda =", mp.nstr(lam, 6))
    for T in (mpf(80), mpf(150), mpf(200), mpf(295)):
        s = 0
        for i in range(1, len(w)):
            if w[i] <= 0:
                continue
            om = w[i] * RY_J / HBAR
            x = HBAR * om / (2 * KB * T)
            s += f[i] / w[i] * (x / sinh(x))**2 * (w[i] - w[i - 1])
        inv_tau = 4 * pi * KB * T / HBAR * s
        rho = inv_tau / (EPS0 * wp2)
        print("T", int(T), "rho (muOhm cm)", mp.nstr(rho * 1e8, 5))

main()

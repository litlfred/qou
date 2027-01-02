"""Q_beta epsilon, y3: the four routes (owner: "try all options"), preregistered.

Preregistration: /mnt/project-files/y3-routes/preregistration.md (written before this ran),
copied into docs/audits/2026-12-03-y3-four-routes.md.
Every candidate listed there is printed here, hit or miss. Probe only: no witness, no row.
Comparison values (CODATA, m_e, m_pi, alpha) appear only here, never in Lean.
"""
import mpmath as mp
from qou_substrate.constants import q_at

from qou_substrate.precision import set_compute_dps
set_compute_dps(max(40, mp.mp.dps))
q = mp.mpf(str(q_at()))
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
me = +_CODATA_M_E
Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
mpi = mp.mpf("139.57039")
alpha = 1/mp.mpf("137.035999177")
h = q - 1/q
b2 = q + 1/q
hb = 1 - 1/q
pref = h*b2/2
yD = (q**4 + 1)/(q**2 + 1)**2
G = mp.catalan
vol41 = 2*mp.clsin(2, mp.pi/3)
volB = 8*G
fact3 = b2*(q**2 + 1 + q**-2)
E00 = me/(q*(q - 1))
mmu = me*vol41/hb**2
scales = [
    ("S1 E0 order-zero  m_e/(q(q-1))", E00),
    ("S2 E0 tower       S1/(1-hbar_q^2)", E00/(1 - hb**2)),
    ("S3 Lambda = Vol(B3) m_e = 8G m_e", volB*me),
    ("S4 m_e", me),
    ("S5 m_e/hbar_q^2", me/hb**2),
    ("S6 m_mu = m_e Vol(4_1)/hbar_q^2", mmu),
    ("S7 mass channel 2 m_mu [3]!/q^3", 2*mmu*fact3/q**3),
    ("S8 m_pi (CAL-3)", mpi),
]
need = Qc/(pref*yD)
print("Route 1. eps = Markov at z_D (y_D = %s). Needed scale E = %s MeV = %s m_e"
      % (mp.nstr(yD, 10), mp.nstr(need, 10), mp.nstr(need/me, 8)))
for nm, E in scales:
    Q = pref*yD*E
    print("  %-38s E = %-14s Q_beta = %-14s %s %%  (needed/E = %s)"
          % (nm, mp.nstr(E, 8), mp.nstr(Q, 8), mp.nstr((Q/Qc - 1)*100, 5), mp.nstr(need/E, 6)))

print("\nRoute 2. label C: a trace on the isospin-1/2 block (y3 = y111 = 0) gives tau(Delta_S) = 0,"
      " so Q_beta = 0 (-100 %). Lean: QBetaIsospinHalfBlind.tau_deltaS_isospinHalf.")

cJ2 = (q**2 + 1)**2*(q**4 + 1)/(q**4 + q**2 + 1)**2
print("\nRoute 3. label B: y3 = cJ/2 = %s (in the gap (y_D, 1): %s)" % (mp.nstr(cJ2, 10), yD < cJ2 < 1))
zB = ((q**2 + 1)*cJ2 + q**2 - 1)/(2*q)
y111B = q**2*(zB - q)*((q**2 + 1)*zB - q**3)/((q**2 + 1)*(q**4 + q**2 + 1))
print("  the H3 Markov trace with that tau(J) has z = %s, y111 = %s (non-positive)" % (mp.nstr(zB, 10), mp.nstr(y111B, 6)))
cand = {}
for nm, E in (("order-zero", E00), ("tower", E00/(1 - hb**2))):
    Q = pref*cJ2*E
    cand["cJ/2 " + nm] = Q
    print("  Q_beta (%s E0) = %s  %s %%" % (nm, mp.nstr(Q, 10), mp.nstr((Q/Qc - 1)*100, 5)))
for nm, E in (("order-zero", E00), ("tower", E00/(1 - hb**2))):
    cand["augmentation " + nm] = pref*1*E

W0 = 1 + Qc/me

def _int_comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den



def _fermi_spectrum_average(W0, alpha_em):
    """Exact analytic spectrum average int_1^{W0} f(W) F(W) dW / int_1^{W0} f(W) dW
    with f(W) = W sqrt(W^2-1) (W0-W)^2 and F(W) = x/(1 - e^{-x}), x = 2 pi alpha W / sqrt(W^2-1).
    Denominator has exact elementary antiderivative; numerator splits at x = pi into
    exact Bernoulli series on [t_c, t_hi] and exact exponential-integral E_n series on [0, t_c].
    """
    a = 2 * mp.pi * alpha_em
    I_den = mp.sqrt(W0**2 - 1) * (2 * W0**4 - 9 * W0**2 - 8) / 60 + W0 * mp.acosh(W0) / 4
    tc = a / mp.sqrt(mp.pi**2 - a**2)
    t_hi = mp.sqrt(W0**2 - 1)
    K = 55

    def _p_int(n, lo, hi):
        return mp.log(hi / lo) if n == -1 else (hi**(n + 1) - lo**(n + 1)) / (n + 1)

    B = {}
    s_hi, s_lo = mp.sqrt(1 + t_hi**2), mp.sqrt(1 + tc**2)
    B[0] = ((t_hi * s_hi + mp.asinh(t_hi)) - (tc * s_lo + mp.asinh(tc))) / 2
    B[1] = (s_hi**3 - s_lo**3) / 3
    for n in range(2, 6):
        bd = t_hi**(n - 1) * s_hi**3 - tc**(n - 1) * s_lo**3
        B[n] = (bd - (n - 1) * B[n - 2]) / (n + 2)
    B[-1] = (s_hi - mp.asinh(1 / t_hi)) - (s_lo - mp.asinh(1 / tc))
    B[-2] = (-s_hi / t_hi + mp.asinh(t_hi)) - (-s_lo / tc + mp.asinh(tc))
    for m in range(3, 2 * K + 3):
        bd = t_hi**(-(m - 1)) * s_hi**3 - tc**(-(m - 1)) * s_lo**3
        B[-m] = (-bd - (m - 4) * B[-(m - 2)]) / (m - 1)

    def _int_even(p, k):
        return mp.fsum(_int_comb(k, j) * _p_int(p + 2 * j, tc, t_hi) for j in range(k + 1))

    def _int_odd(p, k):
        return mp.fsum(_int_comb(k, j) * B[p + 2 * j] for j in range(k + 1))

    I_hi = (W0**2 + 1) * _p_int(2, tc, t_hi) + _p_int(4, tc, t_hi) - 2 * W0 * B[2]
    I_hi += (a / 2) * ((W0**2 + 1) * B[1] + B[3] - 2 * W0 * _int_even(1, 1))
    for k in range(1, K + 1):
        coeff = mp.bernoulli(2 * k) / mp.factorial(2 * k) * (a ** (2 * k))
        I_hi += coeff * ((W0**2 + 1) * _int_even(2 - 2 * k, k)
                         + _int_even(4 - 2 * k, k) - 2 * W0 * _int_odd(2 - 2 * k, k))

    I_lo = a * ((W0**2 + 1) * (s_lo**3 - 1) / 3
                + ((s_lo**5 - 1) / 5 - (s_lo**3 - 1) / 3)
                - 2 * W0 * (tc**2 / 2 + tc**4 / 4))
    R = 16

    def _pmul(p, q):
        out = [mp.mpf(0)] * (R + 1)
        for i, ai in enumerate(p):
            if ai == 0:
                continue
            for j, bj in enumerate(q):
                if i + j <= R:
                    out[i + j] += ai * bj
        return out

    s_ser = [mp.mpf(0)] * (R + 1)
    for j in range(R // 2 + 1):
        s_ser[2 * j] = mp.binomial(mp.mpf("0.5"), j)
    w_sq = [mp.mpf(0)] * (R + 1)
    w_sq[0] = W0**2 + 1
    w_sq[2] = mp.mpf(1)
    for i in range(R + 1):
        w_sq[i] -= 2 * W0 * s_ser[i]
    P_ser = [mp.mpf(0)] + _pmul(s_ser, w_sq)[:R]
    h_ser = [mp.mpf(0)] * (R + 1)
    for j in range(1, R // 2 + 1):
        if 2 * j - 1 <= R:
            h_ser[2 * j - 1] = mp.binomial(mp.mpf("0.5"), j)

    for m in range(1, 28):
        u_ser = [-m * a * c for c in h_ser]
        Q_m = [mp.mpf(0)] * (R + 1)
        Q_m[0] = mp.mpf(1)
        for n in range(1, R + 1):
            Q_m[n] = mp.fsum(k * u_ser[k] * Q_m[n - k] for k in range(1, n + 1)) / n
        PQ = _pmul(P_ser, Q_m)
        z = m * a / tc
        ez = mp.exp(-z)
        E = [None, mp.e1(z)]
        for n in range(1, R + 2):
            E.append((ez - z * E[n]) / n)
        I_lo += a * mp.fsum(PQ[r] * (tc ** (r + 1)) * E[r + 2] for r in range(R + 1) if PQ[r] != 0)
    return (I_hi + I_lo) / I_den


Fbar = _fermi_spectrum_average(W0, alpha)
print("\nRoute 4 (reading only). F-bar = %s, applied as F and 1/F:" % mp.nstr(Fbar, 8))
for nm, Q in cand.items():
    print("  %-24s bare %s %%   xF %s %%   /F %s %%" % (nm, mp.nstr((Q/Qc - 1)*100, 5),
          mp.nstr((Q*Fbar/Qc - 1)*100, 5), mp.nstr((Q/Fbar/Qc - 1)*100, 5)))

"""Q_beta epsilon: which chirality expectations y3 = tau(J) can a Markov trace on H_3 give?

Companion of QOU/Confinement/QBetaChiralityMarkovGap.lean (sorry-free).
Exact part (sympy over Q(q, z)): the Markov family's weights and tau(J) = y3 - y111
in closed form, and the fibre-dimension family z_N = q^N/[N]_q.
Numerical part (mpmath, 40 dps, proton pin): the value Q_beta would need, compared
with every Markov value.  The comparison values (CODATA Q_beta, m_e) appear only here,
never in the Lean.

Physics reading (not a proof input): the non-relativistic Fermi function averaged over
the neutron spectrum, and the shape x/(1 - e^-x) at eight q-natural x, listed in full.

Probe only: writes no witness, changes no row.
"""
import sympy as sp
import mpmath as mp

from qou_substrate.precision import set_compute_dps
set_compute_dps(max(40, mp.mp.dps))
checks = []

q, z, a, b, c = sp.symbols("q z a b c", positive=True)
qi = 1 / q
sol = sp.solve([a + 2*b + c - 1,
                q*a + (q - qi)*b - qi*c - z,
                q**2*a - b + qi**2*c - z**2], [a, b, c], dict=True)[0]
tauJ = sp.factor(sp.simplify(sol[a] - sol[c]))
checks.append(("tau(J) affine: (q^2+1) tau(J) = 2qz + 1 - q^2",
               sp.simplify((q**2 + 1)*tauJ - (2*q*z + 1 - q**2)) == 0))
checks.append(("y21 closed form",
               sp.simplify((q**4 + q**2 + 1)*sol[b] + q*(z - q)*(q*z + 1)) == 0))
checks.append(("y111 closed form",
               sp.simplify((q**2 + 1)*(q**4 + q**2 + 1)*sol[c]
                           - q**2*(z - q)*((q**2 + 1)*z - q**3)) == 0))
zD = q**3/(q**2 + 1)
checks.append(("tau(J) at z_D = (q^4+1)/(q^2+1)^2",
               sp.simplify(tauJ.subs(z, zD) - (q**4 + 1)/(q**2 + 1)**2) == 0))
checks.append(("tau(J) at z = q is 1", sp.simplify(tauJ.subs(z, q) - 1) == 0))

from qou_substrate.constants import q_at
q0 = mp.mpf(str(q_at()))
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
me = +_CODATA_M_E      # CODATA 2022, comparison only
Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))         # CODATA Q_beta, comparison only
h = q0 - 1/q0
b2 = q0 + 1/q0
E0 = me/(q0*(q0 - 1))
E0t = E0/(1 - ((q0 - 1)/q0)**2)
pref = h*b2/2
need0 = Qc/(pref*E0)
needt = Qc/(pref*E0t)
yD = (q0**4 + 1)/(q0**2 + 1)**2
print("needed tau(J): order-zero E0", mp.nstr(need0, 12), " tower E0", mp.nstr(needt, 12))
print("y_D =", mp.nstr(yD, 12))
checks.append(("needed value lies strictly inside (y_D, 1) for both E0",
               yD < needt < need0 < 1))

def zstar(t):
    return ((q0**2 + 1)*t + q0**2 - 1)/(2*q0)
for nm, t in (("order-zero", need0), ("tower", needt)):
    zs = zstar(t)
    y111 = q0**2*(zs - q0)*((q0**2 + 1)*zs - q0**3)/((q0**2 + 1)*(q0**4 + q0**2 + 1))
    print(nm, ": Markov z hitting it =", mp.nstr(zs, 12), " (z_D =", mp.nstr(q0**3/(q0**2+1), 12),
          ", q =", mp.nstr(q0, 12), ")  y111 =", mp.nstr(y111, 12))
    checks.append((nm + ": the Markov trace that hits it has y111 < 0", y111 < 0))

def qn(N):
    return (q**N - q**-N)/(q - q**-1)
print("\nfibre-dimension family z_N = q^N/[N]_q (tau(J), Q_beta order-zero / tower):")
prev = mp.mpf(2)
for N in list(range(1, 9)) + ["inf"]:
    zN = q*(1 - q**-2) if N == "inf" else q**N/qn(N)
    v = sp.simplify(tauJ.subs(z, zN))
    vn = mp.mpf(str(sp.N(v.subs(q, sp.Float(str(q0), 45)), 45)))
    print("  N=%-4s tau(J)=%s  %s %%  %s %%" % (N, mp.nstr(vn, 10),
          mp.nstr((pref*vn*E0/Qc - 1)*100, 5), mp.nstr((pref*vn*E0t/Qc - 1)*100, 5)))
    if N != "inf":
        checks.append(("N=%s monotone decreasing" % N, vn < prev))
        prev = vn

alpha = 1/mp.mpf("137.035999177")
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
    """Exact analytic spectrum average int_1^{W0} f(W) F(W) dW / int_1^{W0} f(W) dW."""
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
print("\nReading: spectrum-averaged non-relativistic Fermi function (Z = 1):", mp.nstr(Fbar, 10))
print("Reading: needed / y_D =", mp.nstr(need0/yD, 10), "(order-zero)", mp.nstr(needt/yD, 10), "(tower)")
g = lambda x: x/(1 - mp.e**(-x))
for nm, x in (("ln q", mp.log(q0)), ("2 ln q", 2*mp.log(q0)), ("h", h), ("hbar_q", 1 - 1/q0),
              ("ln[2]", mp.log(b2)), ("2 ln[2]", 2*mp.log(b2)), ("2 pi alpha", 2*mp.pi*alpha),
              ("1", mp.mpf(1))):
    print("  x = %-10s x/(1-e^-x) = %s" % (nm, mp.nstr(g(x), 8)))

print()
ok = True
for name, res in checks:
    print(("PASS " if res else "FAIL ") + name)
    ok = ok and bool(res)
print("%d/%d" % (sum(1 for _, r in checks if r), len(checks)))
raise SystemExit(0 if ok else 1)

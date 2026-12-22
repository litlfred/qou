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

mp.mp.dps = 40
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
def F(W):
    p = mp.sqrt(W**2 - 1)
    x = 2*mp.pi*alpha*W/p
    return x/(1 - mp.e**(-x))
f = lambda W: mp.sqrt(W**2 - 1)*W*(W0 - W)**2
Fbar = mp.quad(lambda W: f(W)*F(W), [1, W0])/mp.quad(f, [1, W0])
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

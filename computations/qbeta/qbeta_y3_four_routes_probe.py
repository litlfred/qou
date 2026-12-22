"""Q_beta epsilon, y3: the four routes (owner: "try all options"), preregistered.

Preregistration: /mnt/project-files/y3-routes/preregistration.md (written before this ran),
copied into docs/audits/2026-12-03-y3-four-routes.md.
Every candidate listed there is printed here, hit or miss. Probe only: no witness, no row.
Comparison values (CODATA, m_e, m_pi, alpha) appear only here, never in Lean.
"""
import mpmath as mp
from qou_substrate.constants import q_at

mp.mp.dps = 40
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
def F(W):
    p = mp.sqrt(W**2 - 1)
    x = 2*mp.pi*alpha*W/p
    return x/(1 - mp.e**(-x))
f = lambda W: mp.sqrt(W**2 - 1)*W*(W0 - W)**2
Fbar = mp.quad(lambda W: f(W)*F(W), [1, W0])/mp.quad(f, [1, W0])
print("\nRoute 4 (reading only). F-bar = %s, applied as F and 1/F:" % mp.nstr(Fbar, 8))
for nm, Q in cand.items():
    print("  %-24s bare %s %%   xF %s %%   /F %s %%" % (nm, mp.nstr((Q/Qc - 1)*100, 5),
          mp.nstr((Q*Fbar/Qc - 1)*100, 5), mp.nstr((Q/Fbar/Qc - 1)*100, 5)))

"""Q_beta epsilon, y3: can label B be derived as the decay channel? Preregistered.

Preregistration: /mnt/project-files/y3-routes/label-b-preregistration.md (written before this
ran), copied into docs/audits/2026-12-03-y3-label-b-decay-channel.md.
Lean: QOU/Confinement/QBetaLabelBDecayChannel.lean. This probe re-derives every Lean identity
symbolically (sympy, exact) on the explicit matrices, then evaluates at the proton pin (mpmath).
Probe only: no witness, no row. CODATA and m_e appear only in the comparison block.
"""
import sympy as sp
import mpmath as mp
from qou_substrate.constants import q_at

checks = []
def check(name, ok):
    checks.append((name, bool(ok))); print(("PASS " if ok else "FAIL ") + name)

q = sp.symbols("q", positive=True); qi = 1/q; h = q - qi
Z = sp.zeros(3)
def fb(a, b, c, d): return sp.Matrix(sp.BlockMatrix([[a, b], [c, d]]))
# NeutronFourStrand block (C-lep): N = (uddu, dudu, dduu), P = (uudd, udud, duud)
A1 = sp.Matrix([[q, 0, 0], [0, 0, 1], [0, 1, h]]); A2 = sp.Matrix([[0, 1, 0], [1, h, 0], [0, 0, q]])
B1, B2 = A2, A1
E = sp.Matrix([[0, 1, 0], [0, 0, 1], [0, 0, 0]]); Et = E.T
s1 = fb(B1, Z, Z, A1); s2 = fb(B2, Z, Z, A2)
s3 = fb(sp.diag(h, h, q), E, Et, sp.diag(q, 0, 0))
s3i = fb(sp.diag(0, 0, qi), E, Et, sp.diag(qi, -h, -h))
I6 = sp.eye(6)
zero = lambda M: sp.simplify(M) == sp.zeros(*M.shape)
check("block: Hecke relations", all(zero(M*M - h*M - I6) for M in (s1, s2, s3)))
check("block: braid relations", zero(s1*s2*s1 - s2*s1*s2) and zero(s2*s3*s2 - s3*s2*s3) and zero(s1*s3 - s3*s1))
check("block: s3 * s3inv = 1", zero(s3*s3i - I6))
PN = fb(sp.eye(3), Z, Z, Z); PP = I6 - PN
J4 = s3*s2*s1*s1*s2*s3
J4NP = sp.Matrix([[q**2-1, q**3-q, 0], [q**3-q, 0, q**3-q], [0, q**3-q, q**4-q**2]])
check("J4 N->P block = J4NP (Lean J4_NP_block)", zero(J4[:3, 3:] - J4NP))
check("[PN, J4] != 0 (Lean PN_J4_not_comm)", not zero(PN*J4 - J4*PN))
D = q**4 + q**2 + 1
v = sp.Matrix([1, q, q**2]); eN = v*v.T/D
check("eN idempotent, trace 1", zero(eN*eN - eN) and sp.simplify(eN.trace() - 1) == 0)
check("B1 eN = q eN, B2 eN = q eN", zero(B1*eN - q*eN) and zero(B2*eN - q*eN))
eNb = fb(eN, Z, Z, Z)
r3 = sp.simplify((eNb*s3*PP*s3).trace())
check("n->p->n round trip, (3) sector = (q^2+1)/(q^4+q^2+1)", sp.simplify(r3 - (q**2+1)/D) == 0)
check("same through s3^-1", sp.simplify((eNb*s3*PP*s3i).trace() - r3) == 0)
r_all = sp.simplify((PN*s3*PP*s3).trace()/3)
check("n->p->n round trip, whole N, per state = 2/3", r_all == sp.Rational(2, 3))
eN21 = fb(sp.eye(3) - eN, Z, Z, Z)
r21 = sp.simplify((eN21*s3*PP*s3).trace()/2)
print("  (2,1) sector, per state:", sp.factor(r21))

# FlavourDoubletFour (3,1) rep: label B with the weak vertex
s3f = sp.diag(q, -qi, q)
Ja = sp.Matrix([[q**2/D, -(q**4+1)/D, 0], [-q**2/D, (q**4+1)/D, 0], [0, 0, 0]])
Jb = sp.Matrix([[(q**4+1)/D, (q**4+1)/D, 0], [q**2/D, q**2/D, 0], [0, 0, 0]])
weak = s3f - h*(s3f + qi*sp.eye(3))/(q + qi)
check("weakAt s3 = diag(q^-1, -q^-1, q^-1)", zero(weak - sp.diag(qi, -qi, qi)))
cJ2 = (q**2+1)**2*(q**4+1)/D**2
check("label B bare = cJ/2", sp.simplify((Ja*s3f*Jb*s3f).trace() - cJ2) == 0)
wB = sp.simplify((Ja*weak*Jb*weak).trace())
check("label B weak = 4(q^4+1)/D^2", sp.simplify(wB - 4*(q**4+1)/D**2) == 0)

# Comparison block (reading only)
with mp.workdps(max(40, mp.mp.dps)):
    qq = mp.mpf(str(q_at()))
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = +_CODATA_M_E; Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
    hh = qq - 1/qq; pref = hh*(qq + 1/qq)/2
    E00 = me/(qq*(qq - 1)); E0t = E00/(1 - (1 - 1/qq)**2)
    rows = [("y_D (ruled, Markov z_D)", (qq**4+1)/(qq**2+1)**2),
            ("cJ/2 (label B, bare letter)", (qq**2+1)**2*(qq**4+1)/(qq**4+qq**2+1)**2),
            ("label B through weak vertex", 4*(qq**4+1)/(qq**4+qq**2+1)**2),
            ("n<->p round trip, (3) sector", (qq**2+1)/(qq**4+qq**2+1)),
            ("n<->p round trip, (2,1) sector", sp.lambdify(q, r21, "mpmath")(qq)),
            ("n<->p round trip, whole N", mp.mpf(2)/3)]
    print("\n%-34s %-22s %-12s %-12s" % ("y3 reading", "value", "Q_b order-0", "Q_b tower"))
    for name, y in rows:
        a = (pref*y*E00/Qc - 1)*100; b = (pref*y*E0t/Qc - 1)*100
        print("%-34s %-22s %s %%    %s %%" % (name, mp.nstr(y, 15), mp.nstr(a, 6), mp.nstr(b, 6)))
    n_ok = sum(ok for _, ok in checks)
    print("\n%d/%d checks" % (n_ok, len(checks)))
    raise SystemExit(0 if n_ok == len(checks) else 1)

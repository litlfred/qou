"""Q_beta epsilon (y3): the lambda <-> lambda' symmetric point of the Markov traces on H_3.

Companion of QOU/Confinement/QBetaChiralitySymmetricPoint.lean.
Preregistration: /mnt/project-files/y3-symmetric-point/preregistration.md (P1-P4).

The automorphism  # : sigma -> -sigma^{-1}  of H_n(q) (normalisation
sigma^2 = (q - q^-1) sigma + 1; Goldman-Iwahori / Kazhdan-Lusztig involution, the
lambda <-> lambda^T transposition symmetry of coloured HOMFLY, Gukov-Stosic
arXiv:1304.3481 section 3) sends chi_lambda to chi_lambda'.  On the block weights of a
trace it swaps y3 <-> y111.  Michel's theorem then says the fixed point of # on the
Markov line is critical for every #-invariant function of z.

Exact part (sympy over Q(q, z)): P1-P4.
Numerical part (mpmath, 40 dps, proton pin): the weights at the symmetric point and the
Q_beta value it gives.  CODATA Q_beta and m_e enter only the comparison line, never the Lean.

Probe only: writes no witness, changes no row.
"""
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(40)
checks = []

q, z, a, b, c = sp.symbols("q z a b c", positive=True)
qi = 1 / q
h = q - qi


def markov_weights(zz):
    sol = sp.solve([a + 2*b + c - 1,
                    q*a + (q - qi)*b - qi*c - zz,
                    q**2*a - b + qi**2*c - zz**2], [a, b, c], dict=True)[0]
    return sol[a], sol[b], sol[c]


y3, y21, y111 = markov_weights(z)

# P1: the swap of a Markov solution at z is the Markov solution at h - z.
s3, s21, s111 = markov_weights(h - z)
checks.append(("P1 swap(y(z)) = y(h - z)",
               all(sp.simplify(u - v) == 0 for u, v in ((y111, s3), (y21, s21), (y3, s111)))))
zstar_sol = sp.solve(sp.Eq(z, h - z), z)
zstar = sp.simplify(zstar_sol[0])
checks.append(("P1 unique fixed point z* = (q^2-1)/(2q)",
               len(zstar_sol) == 1 and sp.simplify(zstar - (q**2 - 1)/(2*q)) == 0))

# P2: tau(J) is odd under #, so zero at z*.
tauJ = sp.simplify(y3 - y111)
checks.append(("P2 tau(J)(h - z) = -tau(J)(z)",
               sp.simplify(tauJ.subs(z, h - z) + tauJ) == 0))
checks.append(("P2 tau(J)(z*) = 0", sp.simplify(tauJ.subs(z, zstar)) == 0))
# Michel: tau(J)^2 is #-invariant and critical at z*.
checks.append(("Michel: d/dz tau(J)^2 = 0 at z*",
               sp.simplify(sp.diff(tauJ**2, z).subs(z, zstar)) == 0))

# P3: positivity at z*, for every q > 0.
w3, w21, w111 = (sp.factor(sp.simplify(e.subs(z, zstar))) for e in (y3, y21, y111))
print("weights at z*:  y3 =", w3, "  y21 =", w21, "  y111 =", w111)
checks.append(("P3 y3 = y111 at z*", sp.simplify(w3 - w111) == 0))
checks.append(("P3 y21(z*) closed form (q^2+1)^2/(4(q^4+q^2+1))",
               sp.simplify(w21 - (q**2 + 1)**2/(4*(q**4 + q**2 + 1))) == 0))
checks.append(("P3 y111(z*) closed form (q^4+1)/(4(q^4+q^2+1)) > 0",
               sp.simplify(w111 - (q**4 + 1)/(4*(q**4 + q**2 + 1))) == 0))

# P4: convention D (y111 = 0) and symmetry (y3 = y111) on the Markov line.
roots_y111 = sp.solve(sp.numer(sp.together(y111)), z)
checks.append(("P4 no Markov z has y3 = y111 = 0 for q > 0",
               all(sp.simplify(r - zstar) != 0 for r in roots_y111)
               and sp.solve(sp.numer(sp.together(zstar - q**3/(q**2 + 1))), q) == []))

# Numerical part at the proton pin.
from qou_substrate.constants import q_at  # noqa: E402
q0 = mp.mpf(str(q_at()))
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
me = +_CODATA_M_E      # CODATA 2022, comparison only
Qc = mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))         # CODATA Q_beta, comparison only
hn = q0 - 1/q0
b2 = q0 + 1/q0
E0 = me/(q0*(q0 - 1))
pref = hn*b2/2
zs = (q0**2 - 1)/(2*q0)
zD = q0**3/(q0**2 + 1)
ys = [mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 45)), 45))) for e in (w3, w21, w111)]
print("q0 =", mp.nstr(q0, 15), " z* =", mp.nstr(zs, 15), " z_D =", mp.nstr(zD, 15))
print("y3 = y111 =", mp.nstr(ys[0], 15), " y21 =", mp.nstr(ys[1], 15),
      " check norm:", mp.nstr(ys[0] + 2*ys[1] + ys[2] - 1, 5))
tJ = ys[0] - ys[2]
Qsym = pref*tJ*E0
print("tau(J)(z*) =", mp.nstr(tJ, 5), " Q_beta(z*) =", mp.nstr(Qsym, 5),
      "MeV  (comparison:", mp.nstr((Qsym/Qc - 1)*100, 6), "%)")
checks.append(("numeric: Q_beta at z* is 0 (to 30 digits)", abs(Qsym) < mp.mpf(10)**-30))
checks.append(("numeric: all weights positive at q0", all(y > 0 for y in ys)))

for name, ok in checks:
    print(("PASS " if ok else "FAIL ") + name)
print("%d/%d" % (sum(ok for _, ok in checks), len(checks)))

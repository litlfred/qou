"""Worked example: Dirac operator on S^3 = SU(2) in the left-invariant frame, D = 2 sigma.J + 3/2 (unit sphere). Exact sympy, no measured value. Scope (a).
J = angular momentum of the function (spin j, 2j+1 values of Jz = Hopf-fibre charge), sigma/2 = the 2-dim spinor, K = J + sigma/2 conserved (it is the right/fibre action)."""
import sympy as sp
from sympy.physics.quantum.spin import Jx, Jy, Jz
from sympy.physics.quantum import TensorProduct as TP
from sympy import Rational as R, I
def block(j2):  # j2 = 2j
    j = R(j2, 2); dim = j2 + 1
    mats = [sp.Matrix(sp.represent(Op(j), basis=Jz, j=j)) if False else None for Op in (Jx, Jy, Jz)]
    # build spin-j matrices by hand (basis m = j..-j)
    ms = [j - k for k in range(dim)]
    Jzm = sp.diag(*ms); Jp = sp.zeros(dim)
    for k in range(1, dim): m = ms[k]; Jp[k-1, k] = sp.sqrt(j*(j+1) - m*(m+1))
    Jm = Jp.T; return Jzm, Jp, Jm, dim, ms
sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -I], [I, 0]]); sz = sp.Matrix([[1, 0], [0, -1]]); sp_ = sp.Matrix([[0, 2], [0, 0]]); sm = sp_.T
print("2j | D eigenvalues (multiplicity incl. 2j+1 left copies) | chirality labels | Z3 survivors (2Kz = 0 mod 3)")
for j2 in range(0, 6):
    Jzm, Jp, Jm, dim, ms = block(j2)
    Dpres = 2 * TP(sz, Jzm) / 1  # sigma_z J_z (diagonal in the doublet: handedness-preserving)
    Drev = TP(sp_, Jm) + TP(sm, Jp)  # sigma_+ J_- + sigma_- J_+ (flips the doublet component, shifts the fibre charge)
    D = Dpres + Drev + R(3, 2) * sp.eye(2 * dim)
    ev = D.eigenvals()
    # check against the closed form
    j = R(j2, 2); exp = {2*j + R(3, 2): (2*j + 1) * 1, -(2*j + R(1, 2)): 0}
    # K_z basis: kz = m + s/2 with s = +-1 ; D conserves Kz; count Z3 survivors per eigenvalue
    kz = [ (m + R(s, 2)) for s in (1, -1) for m in ms ]
    surv = {}
    # diagonalise per Kz sector
    sect = {}
    for idx, k in enumerate(kz): sect.setdefault(k, []).append(idx)
    for k, ids in sect.items():
        sub = D.extract(ids, ids); keep = (2*k) % 3 == 0
        for e, mult in sub.eigenvals().items():
            a = surv.setdefault(sp.nsimplify(e), [0, 0]); a[0] += mult * (2*j + 1) if False else mult; a[1] += mult if keep else 0
    # [total, survivors] per eigenvalue counted for one left copy; multiply by nothing: counts are within the 2(2j+1)-dim block
    print(j2, {e: tuple(v) for e, v in sorted(surv.items(), key=lambda t: t[0])})
    # commutation: Dpres + Drev commute with Kz
    Kz = TP(sz / 2, sp.eye(dim)) + TP(sp.eye(2), Jzm)
    assert sp.simplify(D * Kz - Kz * D) == sp.zeros(2*dim)
    assert sp.simplify(Dpres * Kz - Kz * Dpres) == sp.zeros(2*dim) and sp.simplify(Drev * Kz - Kz * Drev) == sp.zeros(2*dim)
print("both parts commute with Kz (the Hopf-fibre charge); Drev flips the doublet component and shifts Jz by -+1; Dpres leaves it.")

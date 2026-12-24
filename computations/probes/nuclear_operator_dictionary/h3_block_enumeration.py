#!/usr/bin/env python3
"""Every Wedderburn block of H_3(q), and every dictionary operator in every block.

Exact arithmetic in Q(q) with sympy. No float, no measured value, nothing fitted.

H_3(q) = End(S_[3]) + End(S_[2,1]) + End(S_[1^3]),  6 = 1 + 4 + 1.
Quantum Schur-Weyl on V^{(x)3}, V = C^2 (u, d):
  V^{(x)3} = S_[3] (x) W_{3/2}  +  S_[2,1] (x) W_{1/2}  +  S_[1^3] (x) 0,   8 = 1*4 + 2*2 + 1*0.
Hecke operators act on the S_lambda factor; isospin, charge and Fermi act on the W factor.

Sections
  1. The three blocks; Hecke and braid relations.
  2. Completeness: the six words T_w map onto the 6-dim block algebra (rank 6);
     explicit preimages of the central idempotents and of the four [2,1] matrix units.
  3. Convention-D weights and the trace; y_lambda = dim_q W_lambda / [2]^3 (the quantum trace).
  4. Hecke-side operators, block by block.
  5. W-side operators (isospin, charge, Fermi, Coulomb pair sum), block by block,
     checked against the Jimbo R-matrix on V^{(x)3}.
  6. Operators with no entry.
"""
import json
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
two = q + 1 / q  # [2]_q
out = {"checks": {}, "blocks": {}, "hecke_side": {}, "w_side": {}, "no_entry": {}}


def S(x):
    return sp.factor(sp.simplify(sp.together(x)))


def M(A):
    return sp.Matrix(A).applyfunc(S)


def zero(A):
    return all(sp.simplify(sp.together(e)) == 0 for e in sp.Matrix(A))


def check(name, ok, detail=""):
    out["checks"][name] = {"pass": bool(ok), "detail": str(detail)}
    print(("PASS " if ok else "FAIL ") + name + ("  " + str(detail) if detail else ""))


# ------------------------------------------------------------------ 1. blocks
class H3:
    """An element of H_3(q) as its images in the three blocks."""

    def __init__(self, a3, m21, a111):
        self.a3, self.m21, self.a111 = S(a3), M(m21), S(a111)

    def __mul__(self, o):
        if not isinstance(o, H3):
            return H3(self.a3 * o, self.m21 * o, self.a111 * o)
        return H3(self.a3 * o.a3, self.m21 * o.m21, self.a111 * o.a111)

    __rmul__ = __mul__

    def __add__(self, o):
        return H3(self.a3 + o.a3, self.m21 + o.m21, self.a111 + o.a111)

    def __sub__(self, o):
        return self + (-1) * o

    def inv(self):
        return H3(1 / self.a3, self.m21.inv(), 1 / self.a111)

    def vec(self):  # coordinates in End(S_[3]) + End(S_[2,1]) + End(S_[1^3])
        return [self.a3] + list(self.m21) + [self.a111]

    def eq(self, o):
        return all(sp.simplify(a - b) == 0 for a, b in zip(self.vec(), o.vec()))

    def dump(self):
        return {"[3]": str(self.a3), "[2,1]": str(self.m21.tolist()), "[1,1,1]": str(self.a111)}


one = H3(1, sp.eye(2), 1)
s0 = H3(q, [[q, 0], [0, -1 / q]], -1 / q)
s1 = H3(q, [[-1 / (q**3 + q), (q**4 + q**2 + 1) / (q**2 + 1) ** 2], [1, q**3 / (q**2 + 1)]], -1 / q)

check("1.hecke.s0", (s0 * s0).eq(h * s0 + one), "s^2 = h s + 1")
check("1.hecke.s1", (s1 * s1).eq(h * s1 + one))
check("1.braid", (s0 * s1 * s0).eq(s1 * s0 * s1))
check("1.irreducible_21", sp.simplify((s0.m21 * s1.m21 - s1.m21 * s0.m21)[0, 1]) != 0,
      "s0, s1 do not commute on [2,1], so the 2-dim block is irreducible")
out["blocks"] = {
    "[3]": {"dim_S": 1, "sigma": "q", "W": "spin 3/2, dim 4"},
    "[2,1]": {"dim_S": 2, "sigma0": str(s0.m21.tolist()), "sigma1": str(s1.m21.tolist()),
              "W": "spin 1/2, dim 2"},
    "[1,1,1]": {"dim_S": 1, "sigma": "-1/q", "W": "none (dim 0; sl2 has no third antisymmetric power of C^2)"},
}

# ------------------------------------------------------------------ 2. completeness
words = {"1": one, "s0": s0, "s1": s1, "s0s1": s0 * s1, "s1s0": s1 * s0, "s0s1s0": s0 * s1 * s0}
B = sp.Matrix([w.vec() for w in words.values()]).T  # 6x6, columns = T_w
detB = S(B.det())
check("2.rank6", detB != 0, f"det of the 6 words in block coordinates = {detB}")


def preimage(target):
    c = B.LUsolve(sp.Matrix(target.vec())).applyfunc(S)
    return {k: str(v) for k, v in zip(words, c)}, c


P3 = H3(1, sp.zeros(2), 0)
P21 = H3(0, sp.eye(2), 0)
P111 = H3(0, sp.zeros(2), 1)
idem = {}
for nm, P in (("P_[3]", P3), ("P_[2,1]", P21), ("P_[1,1,1]", P111)):
    d, c = preimage(P)
    idem[nm] = d
    rebuilt = sum((ci * w for ci, w in zip(c, words.values())), H3(0, sp.zeros(2), 0))
    check(f"2.idempotent.{nm}", rebuilt.eq(P) and (P * P).eq(P))
check("2.idempotents_sum_to_1", (P3 + P21 + P111).eq(one))
units = {}
for i in range(2):
    for j in range(2):
        E = sp.zeros(2)
        E[i, j] = 1
        units[f"E{i+1}{j+1}_[2,1]"] = preimage(H3(0, E, 0))[0]
out["completeness"] = {"det_words": str(detB), "central_idempotents": idem, "matrix_units_21": units,
                       "count": "6 = 1 + 4 + 1"}

# ------------------------------------------------------------------ 3. convention-D trace
z = q**3 / (q**2 + 1)
y3, y21, y111 = sp.symbols("y3 y21 y111")


def tr(x, ys=(y3, y21, y111)):
    return ys[0] * x.a3 + ys[1] * x.m21.trace() + ys[2] * x.a111


sol = sp.solve([tr(one) - 1, tr(s0) - z, tr(s0 * s1) - z**2], [y3, y21, y111], dict=True)[0]
Y = (S(sol[y3]), S(sol[y21]), S(sol[y111]))
check("3.weights", Y[2] == 0 and sp.simplify(Y[0] - (q**4 + 1) / (q**2 + 1) ** 2) == 0
      and sp.simplify(Y[1] - q**2 / (q**2 + 1) ** 2) == 0, f"y = {Y}")
qint = lambda n: S((q**n - q**-n) / (q - 1 / q))
check("3.y_is_qdim_over_2cubed", sp.simplify(Y[0] - qint(4) / two**3) == 0
      and sp.simplify(Y[1] - qint(2) / two**3) == 0,
      "y_[3] = [4]/[2]^3, y_[2,1] = [2]/[2]^3, y_[1,1,1] = 0 = dim_q 0 / [2]^3")
check("3.sum_dimS_y_is_1", sp.simplify(1 * Y[0] + 2 * Y[1] + 1 * Y[2] - 1) == 0)
check("3.markov_s0s1s0", sp.simplify(tr(s0 * s1 * s0, Y) - z * tr(s0 * s0, Y)) == 0,
      "tr(x s1) = z tr(x) for x = s0^2 in H_2")
out["trace_D"] = {"z": str(z), "y": {"[3]": str(Y[0]), "[2,1]": str(Y[1]), "[1,1,1]": str(Y[2])},
                  "reading": "y_lambda = dim_q W_lambda / [2]^3: tr_D is the normalised quantum trace on V^(x)3"}

# ------------------------------------------------------------------ 4. Hecke side
e0, e1 = q * one - s0, q * one - s1
L2 = s0 * s0
L3 = s1 * s0 * s0 * s1
w0 = s0 * s1 * s0
twist = w0 * w0
gv = s0 * s1.inv()
V3 = gv * gv * gv
p0, p1, p01 = sp.symbols("phi0 phi1 phi01")
photon = one + p0 * s0 + p1 * s1 + p01 * gv
hecke = {
    "1": one, "sigma0": s0, "sigma1": s1, "sigma0^-1": s0.inv(), "sigma1^-1": s1.inv(),
    "sigma0 sigma1": s0 * s1, "sigma1 sigma0": s1 * s0, "w0 = sigma0 sigma1 sigma0": w0,
    "e0 = q - sigma0 (cup-cap)": e0, "e1 = q - sigma1": e1,
    "JM L2 = sigma0^2": L2, "JM L3 = sigma1 sigma0^2 sigma1": L3,
    "full twist (w0)^2": twist, "photon vertex sigma0 sigma1^-1": gv,
    "photon 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1": photon,
    "proton core V^3 = (sigma0 sigma1^-1)^3": V3,
    "pair exchange P_12 (q-deformed) = sigma0": s0, "pair exchange P_23 = sigma1": s1,
    "isospin Casimir T^2 = 15/4 P_[3] + 3/4 P_[2,1]": sp.Rational(15, 4) * P3 + sp.Rational(3, 4) * P21,
}
for nm, x in hecke.items():
    out["hecke_side"][nm] = {**x.dump(), "tr_D": str(S(tr(x, Y)))}
check("4.twist_central", all(zero(twist.m21 * g.m21 - g.m21 * twist.m21) for g in (s0, s1))
      and zero(twist.m21 - twist.m21[0, 0] * sp.eye(2)), f"[2,1]: {S(twist.m21[0, 0])}")
check("4.twist_scalars", sp.simplify(twist.a3 - q**6) == 0 and sp.simplify(twist.a111 - q**-6) == 0
      and sp.simplify(twist.m21[0, 0] - 1) == 0, "q^6, 1, q^-6")
check("4.JM_sum_central", zero((L2 + L3).m21 * s0.m21 - s0.m21 * (L2 + L3).m21)
      and zero((L2 + L3).m21 * s1.m21 - s1.m21 * (L2 + L3).m21))
check("4.e_rank", e0.a3 == 0 and sp.simplify(e0.a111 - two) == 0 and e0.m21.rank() == 1,
      "e kills [3], is [2] on [1,1,1], rank 1 on [2,1]")
check("4.TL_quotient", (e0 * e1 * e0 - e0).a111 != 0 and zero((e0 * e1 * e0 - e0).m21) and (e0 * e1 * e0 - e0).a3 == 0,
      "e0 e1 e0 - e0 lives only on [1,1,1], so convention D (y_[1,1,1]=0) is the TL quotient")
check("4.V3_not_central_on_21", not zero(V3.m21 - V3.m21[0, 0] * sp.eye(2)),
      "the proton core is not a scalar on [2,1]: it carries more than its block label")
cp = {}
for nm in ("sigma0 sigma1", "w0 = sigma0 sigma1 sigma0", "photon vertex sigma0 sigma1^-1",
           "proton core V^3 = (sigma0 sigma1^-1)^3"):
    lam = sp.symbols("lam")
    cp[nm] = str(sp.factor((hecke[nm].m21 - lam * sp.eye(2)).det()))
out["hecke_side_charpoly_21"] = cp

# ------------------------------------------------------------------ 5. W side, Jimbo check
A = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])  # basis uu, ud, du, dd
I2 = sp.eye(2)
R1 = sp.kronecker_product(A, I2)
R2 = sp.kronecker_product(I2, A)
check("5.jimbo_hecke", zero(R1 * R1 - h * R1 - sp.eye(8)) and zero(R2 * R2 - h * R2 - sp.eye(8)))
check("5.jimbo_braid", zero(R1 * R2 * R1 - R2 * R1 * R2))


def rho(x_word):
    m = sp.eye(8)
    for g in x_word:
        m = m * {"0": R1, "1": R2}[g]
    return m


Kq = sp.diag(q, 1 / q)
K3 = sp.kronecker_product(sp.kronecker_product(Kq, Kq), Kq)
qtr = None
for nm, K in (("K", K3), ("K^-1", K3.inv())):
    vals = [S((K * rho(w)).trace() / two**3) for w in ("", "0", "01")]
    if all(sp.simplify(a - b) == 0 for a, b in zip(vals, (1, z, z**2))):
        qtr = nm
check("5.tr_D_is_quantum_trace", qtr is not None,
      f"tr_D(x) = Tr({qtr} rho(x)) / [2]^3 on V^(x)3, checked on 1, s0, s0 s1")
# Hecke character from V^(x)3 multiplicities: chi_V = 4 chi_[3] + 2 chi_[2,1] + 0 chi_[1,1,1]
for wn, wd in (("1", ""), ("s0", "0"), ("s0s1", "01"), ("w0", "010")):
    x = words.get(wn, one) if wn != "w0" else w0
    ok = sp.simplify(rho(wd).trace() - (4 * x.a3 + 2 * x.m21.trace() + 0 * x.a111)) == 0
    check(f"5.schur_weyl_character.{wn}", ok)
# isospin on W, block by block
Tz3 = sp.diag(sp.Rational(3, 2), sp.Rational(1, 2), -sp.Rational(1, 2), -sp.Rational(3, 2))
Tz21 = sp.diag(sp.Rational(1, 2), -sp.Rational(1, 2))


def Eq(n):  # q-raising on the (n+1)-dim irrep, basis m = j, j-1, ..., -j (unnormalised: [k][n-k+1])
    E = sp.zeros(n + 1)
    for k in range(1, n + 1):
        E[k - 1, k] = S(qint(k) * qint(n - k + 1))
    return E


def Fq(n):
    F = sp.zeros(n + 1)
    for k in range(1, n + 1):
        F[k, k - 1] = 1
    return F


wside = {}
for lab, n, Tz in (("[3]", 3, Tz3), ("[2,1]", 1, Tz21)):
    E, F = Eq(n), Fq(n)
    Q = sp.Rational(1, 2) * sp.eye(n + 1) + Tz
    sum_e2 = sp.Rational(5, 6) * sp.eye(n + 1) + Tz / 3
    C = (Q * Q - sum_e2) / 2
    T2 = sp.Rational(n, 2) * (sp.Rational(n, 2) + 1) * sp.eye(n + 1)
    wside[lab] = {"dim_W": n + 1, "T_z": str(Tz.tolist()), "T_+ (q-raising, Fermi +)": str(E.tolist()),
                  "T_- (Fermi -)": str(F.tolist()), "charge Q = 1/2 + T_z": str(Q.tolist()),
                  "Coulomb pair sum C = (Q^2 - sum e_i^2)/2": str(C.tolist()), "T^2": str(T2.tolist())}
    KW = sp.diag(*[q ** (2 * Tz[i, i]) for i in range(n + 1)])
    check(f"5.uq_relation.{lab}", zero(E * F - F * E - (KW - KW.inv()) / (q - 1 / q)),
          "[E,F] = (K - K^-1)/(q - q^-1), K = q^{2 T_z}")
wside["[1,1,1]"] = {"dim_W": 0, "all isospin operators": "0 (empty space)"}
out["w_side"] = wside
Qn = sp.Rational(1, 2) * sp.eye(2) + Tz21
Cn = (Qn * Qn - (sp.Rational(5, 6) * sp.eye(2) + Tz21 / 3)) / 2
check("5.nucleon_charges", Qn == sp.diag(1, 0) and Cn == sp.diag(0, -sp.Rational(1, 3)),
      "W_[2,1]: T_z=+1/2 -> Q=1, C=0 (proton); T_z=-1/2 -> Q=0, C=-1/3 (neutron); word-independent")
e = sp.Matrix([[0, 1], [0, 0]]); f = e.T; k = sp.diag(q, 1 / q)
kp = lambda *ms: sp.kronecker_product(sp.kronecker_product(ms[0], ms[1]), ms[2])
cop = None
for nm, (DE, DF) in {
        "E(x)K + 1(x)E": (kp(e, k, k) + kp(I2, e, k) + kp(I2, I2, e), kp(f, I2, I2) + kp(k.inv(), f, I2) + kp(k.inv(), k.inv(), f)),
        "E(x)1 + K(x)E": (kp(e, I2, I2) + kp(k, e, I2) + kp(k, k, e), kp(f, k.inv(), k.inv()) + kp(I2, f, k.inv()) + kp(I2, I2, f)),
}.items():
    if all(zero(X * R - R * X) for X in (DE, DF, K3) for R in (R1, R2)):
        cop = nm
check("5.isospin_commutes_with_hecke", cop is not None,
      f"Delta^3(E), Delta^3(F), K^(x)3 commute with R1, R2 (coproduct {cop}): isospin acts as 1 (x) X on "
      "S_lambda (x) W_lambda, so a Tower observable tr_D(x) sees only the block label (T^2), never T_z, T_+-, Q, C")
check("5.dimension_count", 1 * 4 + 2 * 2 + 1 * 0 == 8, "8 = 1*4 + 2*2 + 1*0")

# ------------------------------------------------------------------ 6. no entry
out["no_entry"] = {
    "Gamow-Teller sum_i sigma_i tau_i^+-": "needs a spin factor; V^(x)3 here is flavour only",
    "magnetic moment sum_i mu_i": "needs spin",
    "spin S, S^2": "no spin space in this model",
    "tensor S_12": "needs spin and a direction",
    "spin-orbit L.S": "needs spin and orbital space",
    "Majorana (space exchange) / Bartlett (spin exchange)": "no space or spin coordinate to exchange",
    "charge-symmetry breaking": "absent under Jimbo (charge symmetric); present as order-h per crossing "
                                 "in the transfer-matrix alphabet; owner's choice of model pending",
    "pairing (seniority)": "needs more than 3 strands / an orbital label",
}
for k in out["no_entry"]:
    print("NO ENTRY  " + k)

n_pass = sum(c["pass"] for c in out["checks"].values())
print(f"\n{n_pass}/{len(out['checks'])} checks pass")
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "exact symbolic computation in sympy over Q(q); reads no numerical q0"
Path(__file__).with_name("h3-block-enumeration.witness.json").write_text(json.dumps(out, indent=1))

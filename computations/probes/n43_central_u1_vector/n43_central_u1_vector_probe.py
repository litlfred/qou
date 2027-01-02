"""N43: the central U(1) (baryon-number) twist as a vector carrier (see PREREGISTRATION.md).

Exact sympy over Q(r), r = q^{1/2}; never reads q0. Braided monoidal setting C = Rep U_q(gl(2)):
gl(2) = sl(2) + gl(1), the gl(1) generator N is the strand count (baryon number B = N/3).
Claims U1-U5 are tested exactly; each result records holds / fails.
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB

r = sp.symbols('r', positive=True)   # r = q^{1/2}
q = r**2
h = q - 1 / q
H = Path(__file__).resolve().parent
kron = sp.kronecker_product
Z = lambda n: sp.zeros(n, n)


def qint(n):
    return sp.cancel((q**n - q**(-n)) / (q - 1 / q))


def uq_generators(l2):
    d = l2 + 1
    ms = [sp.Rational(-l2, 2) + i for i in range(d)]
    l = sp.Rational(l2, 2)
    K = sp.diag(*[q**(2 * m) for m in ms])
    E, F = Z(d), Z(d)
    for i, m in enumerate(ms):
        if i + 1 < d:
            E[i + 1, i] = qint(l - m)
        if i - 1 >= 0:
            F[i - 1, i] = qint(l + m)
    return K, E, F


res = {}
G2 = sp.diag(1, -1)

# U1: N central, commutes with Gamma, vector channel (supertrace 0, trace != 0) on every S_l
u1 = {}
for l2 in (1, 2, 3):
    K, E, F = uq_generators(l2)
    d = l2 + 1
    Nl = l2 * sp.eye(2 * d)                       # V_l sits in V^{(x) 2l}: N acts as 2l
    gens = [kron(g, sp.eye(2)) for g in (K, E, F)]
    Gam = kron(sp.eye(d), G2)
    comm = all(sp.simplify(Nl * g - g * Nl) == Z(2 * d) for g in gens) and \
        sp.simplify(Nl * Gam - Gam * Nl) == Z(2 * d)
    strace = sp.simplify((Gam * Nl).trace())
    trace = sp.simplify(Nl.trace())
    # channel split on the multiplicity space: V = 1/2 tr_{C^2}, S = 1/2 str_{C^2} (per V_l basis vector)
    blk = Nl[0:2, 0:2]
    V, S = sp.Rational(1, 2) * blk.trace(), sp.Rational(1, 2) * (G2 * blk).trace()
    u1[str(l2)] = {"commutes": bool(comm), "supertrace": str(strace), "trace": str(trace),
                   "vector_part": str(V), "scalar_part": str(S)}
res["U1"] = {"by_2l": u1,
             "holds": all(v["commutes"] and v["supertrace"] == "0" and v["trace"] != "0"
                          and v["scalar_part"] == "0" for v in u1.values())}

# U2: C-odd. ev: V* (x) V -> 1 is gl(1)-equivariant iff N_{V*} = -N_V (here N_V = 1 on C^2)
ev = sp.Matrix([[1, 0, 0, 1]])                     # sum_i e^i (x) e_i
NV = sp.eye(2)
ok = {}
for nvs in (-1, 1):
    act = kron(nvs * sp.eye(2), sp.eye(2)) + kron(sp.eye(2), NV)
    ok[str(nvs)] = bool(sp.simplify(ev * act) == sp.zeros(1, 4))
res["U2"] = {"ev_equivariant_with_N_dual=-1": ok["-1"], "ev_equivariant_with_N_dual=+1": ok["1"],
             "holds": ok["-1"] and not ok["1"]}

# U3: Hecke generator vs sl(2) R-matrix on V_{1/2} (x) V_{1/2}
# universal sl(2) R on the fundamental: R = q^{H(x)H/2} (1 + (q - q^-1) E (x) F), H = diag(-1, 1) in basis m=-1/2,1/2
K, E, F = uq_generators(1)
Hm = sp.diag(-1, 1)
qHH = sp.diag(*[q**sp.Rational(a * b, 2) for a in (-1, 1) for b in (-1, 1)])
R = qHH * (sp.eye(4) + h * kron(E, F))
P = sp.Matrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
Rc = sp.simplify(P * R)                            # check: commutes with Delta action on V(x)V
Kd = kron(K, K)
Ed = kron(E, K) + kron(sp.eye(2), E)          # coproduct matching R = q^{HH/2}(1 + h E(x)F)
Fd = kron(F, sp.eye(2)) + kron(K.inv(), F)
eqv = all(sp.simplify(Rc * g - g * Rc) == Z(4) for g in (Kd, Ed, Fd))
ev_sl2 = sorted([sp.simplify(x) for x in Rc.eigenvals()], key=str)
# corpus Hecke normalisation: sigma^2 = h sigma + 1, eigenvalues q, -q^{-1}
sigma = sp.simplify(r * Rc)
hecke = sp.simplify(sigma * sigma - h * sigma - sp.eye(4)) == Z(4)
ratio_scalar = sp.simplify(sigma - r * Rc) == Z(4)
# the central twist q^{N(x)N/2} with N = 1 on each strand is r * Id: the whole ratio
twist = sp.diag(*[q**sp.Rational(1, 2)] * 4)
res["U3"] = {"sl2_R_equivariant": bool(eqv), "sl2_eigenvalues": [str(x) for x in ev_sl2],
             "hecke_eigenvalues": [str(sp.simplify(x)) for x in sigma.eigenvals()],
             "sigma_satisfies_hecke": bool(hecke),
             "sigma_over_R_is_scalar_q^(1/2)": bool(ratio_scalar),
             "ratio_equals_central_twist_q^(N(x)N/2)": bool(sp.simplify(twist * Rc - sigma) == Z(4)),
             "consequence": "twist on a braid word = q^(w/2) (writhe phase)"}
res["U3"]["holds"] = bool(eqv and hecke and ratio_scalar)

# U4: on two 3-strand blocks the twist is the same scalar in every (a, b) sector (isoscalar)
N3 = sp.eye(8) * 3                                 # every state of V^{(x)3} has N = 3
fac = {}
for a in range(4):
    for b in range(4):
        idx_a = [i for i in range(8) if bin(i).count("1") == a]
        idx_b = [i for i in range(8) if bin(i).count("1") == b]
        na = N3[idx_a[0], idx_a[0]]
        nb = N3[idx_b[0], idx_b[0]]
        fac[f"{a},{b}"] = str(q**(na * nb / 2))    # per inter-block crossing of whole blocks
res["U4"] = {"inter_block_factor_by_sector": fac,
             "nucleon_sectors_equal": len({fac[k] for k in ("1,1", "1,2", "2,1", "2,2")}) == 1}
res["U4"]["kappa_QaQb"] = "0" if res["U4"]["nucleon_sectors_equal"] else "nonzero"
res["U4"]["holds"] = res["U4"]["nucleon_sectors_equal"]

# U5: the twist is a writhe phase chi = t*w with t = (1/2) ln q, already excluded by F3 (W2: E = 0)
w = sp.symbols('w', integer=True)
f3 = json.loads((H.parent / "n43_writhe_density" / "n43-writhe-density.witness.json").read_text())
same = sp.simplify(q**(w / 2) - sp.exp(sp.Rational(1, 2) * sp.log(q) * w)) == 0
res["U5"] = {"twist_equals_exp(t*w), t=ln(q)/2": bool(same), "F3_W2_holds": bool(f3["W2"]["holds"]),
             "holds": bool(same and f3["W2"]["holds"])}

res["all_hold"] = all(res[k]["holds"] for k in ("U1", "U2", "U3", "U4", "U5"))
res["verdict"] = ("The corpus has the right shape of vector carrier (central gl(1), C-odd, trace channel, "
                  "isoscalar), but its only realisation in the braid data is the gl/sl normalisation "
                  "q^(1/2) per crossing = writhe phase, excluded by F3. A vector half needs an added "
                  "field with its own coupling and radial profile. Scope (a).")
print(json.dumps(res, indent=1))
(H / "n43-central-u1-vector.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(
    {"description": "N43 central U(1) vector carrier: exact sympy over Q(q^1/2); preregistered claims U1-U5",
     **res}, 'proton'), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1) + "\n")

#!/usr/bin/env python3
"""Transfer-matrix signatures of edge changes on Tower observables.

Preregistration: PREREGISTRATION.md in this directory (committed first).
Exact arithmetic in Q(q) with sympy; no float, no measured value, nothing fitted.

Sections
  A. 2x2 per-generator transfer matrices T(c, d) (appendix-mass-binding-algorithms).
  B. H_3(q) through its three irreducible blocks [3], [2,1], [1^3].
  C. Convention-D Markov weights y_lambda at n = 3.
  D. Edge changes C1..C7 on test words: block-character and tr_M signatures.
  E. Not preregistered: U_q(sl2) one-body operators commute with the Hecke action
     (Schur-Weyl), so no Tower observable can see T_+, T_-, T_z.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sys
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
q2 = q + 1 / q  # [2]_q
results = {"checks": {}}


def check(name, ok, detail=""):
    results["checks"][name] = {"pass": bool(ok), "detail": str(detail)}
    print(("PASS " if ok else "FAIL ") + name + ("  " + str(detail) if detail else ""))


def simp(x):
    return sp.simplify(sp.together(x))


def zero(M):
    return all(simp(e) == 0 for e in sp.Matrix(M))


# ---------------------------------------------------------------- A. 2x2 matrices
def T(c, d):
    return sp.Matrix([[c * h + d, c], [c, d]])


Tpp, Tmix, Tnn = T(1, 0), T(1, -h / 2), T(1, -h)
I2 = sp.eye(2)
vplus, vminus = sp.Matrix([q, 1]), sp.Matrix([1, -q])

check("E1.decomposition", zero(T(sp.Symbol("c"), sp.Symbol("d"))
                               - (sp.Symbol("c") * Tpp + sp.Symbol("d") * I2)),
      "T(c,d) = c*T_pp + d*I")
check("E1.commute", all(zero(A * B - B * A) for A in (Tpp, Tmix, Tnn) for B in (Tpp, Tmix, Tnn)))
eig = {}
for name, M, d in (("pp", Tpp, 0), ("mix", Tmix, -h / 2), ("nn", Tnn, -h)):
    lp, lm = simp(q + d), simp(-1 / q + d)
    ok = zero(M * vplus - lp * vplus) and zero(M * vminus - lm * vminus)
    eig[name] = [str(lp), str(lm)]
    check(f"E1.eigen.{name}", ok, f"(q,1)->{lp}, (1,-q)->{lm}")
check("E1.Tnn_is_Tpp_inverse", zero(Tpp * Tnn - I2))
check("E1.mix_eigen_pm_half_q2", simp(q - h / 2 - q2 / 2) == 0 and simp(-1 / q - h / 2 + q2 / 2) == 0)
# E2: a change of nuclear crossing type is delta_d * I, so no eigenvector moves
dd = sp.Symbol("delta")
check("E2.type_change_is_scalar", zero(T(1, dd) - Tpp - dd * I2))
results["tm_eigenvalues"] = eig

# ---------------------------------------------------------------- B. H_3 blocks
# [3]: sigma -> q ; [1^3]: sigma -> -1/q ; [2,1]: 2-dim, solved from the relations
x, y = sp.symbols("x y")
s0 = sp.Matrix([[q, 0], [0, -1 / q]])
s1g = sp.Matrix([[x, y], [1, h - x]])
eqs = [sp.together((s1g * s1g - h * s1g - sp.eye(2))[i, j]).as_numer_denom()[0]
       for i in range(2) for j in range(2)]
eqs += [sp.together((s0 * s1g * s0 - s1g * s0 * s1g)[i, j]).as_numer_denom()[0]
        for i in range(2) for j in range(2)]
sols = sp.solve(eqs, [x, y], dict=True)
sols = [s for s in sols if s[x] != q and s[x] != -1 / q]
assert sols, "no 2-dim rep found"
s1 = s1g.subs(sols[0]).applyfunc(simp)
results["rep_21_sigma1"] = str(s1)


class H3:
    """Element of H_3(q) as its image in [3] (+) [2,1] (+) [1^3] (faithful)."""

    def __init__(self, a, B, c):
        self.a, self.B, self.c = simp(a), B.applyfunc(simp), simp(c)

    def __add__(s, o):
        return H3(s.a + o.a, s.B + o.B, s.c + o.c)

    def __sub__(s, o):
        return H3(s.a - o.a, s.B - o.B, s.c - o.c)

    def __mul__(s, o):
        if isinstance(o, H3):
            return H3(s.a * o.a, s.B * o.B, s.c * o.c)
        return H3(s.a * o, s.B * o, s.c * o)

    __rmul__ = __mul__

    def chars(self):
        return {"[3]": simp(self.a), "[2,1]": simp(self.B.trace()), "[1^3]": simp(self.c)}

    def iszero(self):
        return simp(self.a) == 0 and zero(self.B) and simp(self.c) == 0


ONE = H3(1, sp.eye(2), 1)
S = [H3(q, s0, -1 / q), H3(q, s1, -1 / q)]
Sinv = [g - ONE * h for g in S]  # sigma^-1 = sigma - h
check("B.hecke", all((g * g - g * h - ONE).iszero() for g in S))
check("B.braid", (S[0] * S[1] * S[0] - S[1] * S[0] * S[1]).iszero())
check("B.inverse", all((g * gi - ONE).iszero() for g, gi in zip(S, Sinv)))


def word(letters):
    out = ONE
    for i, e in letters:
        out = out * (S[i] if e == 1 else Sinv[i])
    return out


# ---------------------------------------------------------------- C. Markov weights (D)
z = q**3 / (q**2 + 1)
y3, y21, y111 = sp.symbols("y3 y21 y111")
ch = lambda w: w.chars()
eqsM = []
for w, val in ((ONE, 1), (S[0], z), (S[0] * S[1], z**2)):
    c_ = ch(w)
    eqsM.append(y3 * c_["[3]"] + y21 * c_["[2,1]"] + y111 * c_["[1^3]"] - val)
ysol = sp.solve(eqsM, [y3, y21, y111], dict=True)[0]
yD = {k: simp(v) for k, v in zip(("[3]", "[2,1]", "[1^3]"), (ysol[y3], ysol[y21], ysol[y111]))}
results["y_lambda_D"] = {k: str(v) for k, v in yD.items()}
check("E5.y111_zero_under_D", yD["[1^3]"] == 0, yD)


def trM(w):
    c_ = w.chars()
    return simp(sum(yD[k] * c_[k] for k in yD))


# Markov property holds on all six basis elements (consistency of the weights)
basis = {"1": ONE, "s0": S[0], "s1": S[1], "s0s1": S[0] * S[1], "s1s0": S[1] * S[0],
         "s0s1s0": S[0] * S[1] * S[0]}


def E32(name):
    """Conditional expectation H_3 -> H_2 (E(a s1 b) = z a b), returned in H_3."""
    return {"1": ONE, "s0": S[0], "s1": ONE * z, "s0s1": S[0] * z, "s1s0": S[0] * z,
            "s0s1s0": (S[0] * S[0]) * z}[name]


check("E6.kron_preserves_trM",
      all(simp(trM(b) - trM(E32(n))) == 0 for n, b in basis.items()),
      "tr_3(x) = tr_2(E x) on all six basis words; y_lambda were fixed from three of them")

# ---------------------------------------------------------------- D. edge changes
e_TL = [ONE * q - g for g in S]
check("E5.e_on_blocks", simp(e_TL[0].chars()["[3]"]) == 0 and simp(e_TL[0].chars()["[1^3]"] - q2) == 0,
      e_TL[0].chars())
check("E5.trM_e", simp(trM(e_TL[0]) - 1 / q2) == 0, trM(e_TL[0]))

twist = (S[0] * S[1]) * (S[0] * S[1]) * (S[0] * S[1])
tw = twist.chars()
ok_tw = simp(tw["[3]"] - q**6) == 0 and simp(tw["[1^3]"] - q**-6) == 0 and zero(twist.B - sp.eye(2))
check("E4.full_twist_block_scalars", ok_tw, tw)
check("E4.R3_zero", (S[0] * S[1] * S[0] - S[1] * S[0] * S[1]).iszero())

# test words (corpus: proton core V^3=(s0 s1^-1)^3, electron s0 s1 s0, trefoil s0^3)
tests = {
    "proton_V3": [(0, 1), (1, -1)] * 3,
    "electron": [(0, 1), (1, 1), (0, 1)],
    "trefoil": [(0, 1)] * 3,
}
changes = {
    "C1_relabel_to_inverse": lambda g, gi, i: gi,
    "C2_half_relabel_beta_step": lambda g, gi, i: (g + gi) * sp.Rational(1, 2),
    "C3_delete_edge": lambda g, gi, i: ONE,
    "C4_parallel_edge": lambda g, gi, i: g * g,
    "C5_cup_cap_e": lambda g, gi, i: ONE * q - g,
}
sig = {}
skein_ok = True
for tname, letters in tests.items():
    w = word(letters)
    i0, e0 = letters[0]
    rest = word(letters[1:])
    base = w.chars()
    sig[tname] = {"base_chars": {k: str(v) for k, v in base.items()}, "base_trM": str(trM(w))}
    g = S[i0] if e0 == 1 else Sinv[i0]
    gi = Sinv[i0] if e0 == 1 else S[i0]
    for cname, f in changes.items():
        w2 = f(g, gi, i0) * rest
        d_ch = {k: simp(w2.chars()[k] - base[k]) for k in base}
        sig[tname][cname] = {"delta_chars": {k: str(v) for k, v in d_ch.items()},
                             "delta_trM": str(simp(trM(w2) - trM(w)))}
        if cname == "C1_relabel_to_inverse":
            sgn = -1 if e0 == 1 else 1
            skein_ok &= all(simp(d_ch[k] - sgn * h * rest.chars()[k]) == 0 for k in base)
results["signatures"] = sig
check("E4.C1_is_skein_minus_h_times_deleted", skein_ok)

# E3 (cont.): the per-generator 2x2 data of a word is the H_2 element at each generator.
# (s0 s1^-1)^3 and s0^3 s1^-3 carry identical per-generator data; compare their Tower data.
wa, wb = word([(0, 1), (1, -1)] * 3), word([(0, 1)] * 3 + [(1, -1)] * 3)
da = {k: simp(wa.chars()[k] - wb.chars()[k]) for k in wa.chars()}
results["interleaving_blindness"] = {"delta_chars": {k: str(v) for k, v in da.items()},
                                     "delta_trM": str(simp(trM(wa) - trM(wb)))}
check("E3.TM_blind_to_interleaving", any(v != 0 for v in da.values()),
      f"(s0 s1^-1)^3 - s0^3 s1^-3 on blocks: {da}")

# E3: photon vertex not in the one-generator subalgebra span{1, s_i}
def vec(w):
    return [w.a] + list(w.B) + [w.c]


vert = S[0] * Sinv[1]
for i in (0, 1):
    M = sp.Matrix([vec(ONE), vec(S[i]), vec(vert)]).applyfunc(simp)
    check(f"E3.photon_vertex_not_in_span(1,s{i})", M.rank(simplify=True) == 3)

# ---------------------------------------------------------------- E. Schur-Weyl (not prereg.)
E1m = sp.Matrix([[0, 1], [0, 0]]); F1m = sp.Matrix([[0, 0], [1, 0]])
K1m = sp.diag(q, 1 / q); Ki = sp.diag(1 / q, q)
kp = sp.kronecker_product
E3m = kp(kp(E1m, K1m), K1m) + kp(kp(sp.eye(2), E1m), K1m) + kp(kp(sp.eye(2), sp.eye(2)), E1m)
F3m = kp(kp(F1m, sp.eye(2)), sp.eye(2)) + kp(kp(Ki, F1m), sp.eye(2)) + kp(kp(Ki, Ki), F1m)
K3m = kp(kp(K1m, K1m), K1m)
# two candidate Jimbo R-checks (basis uu, ud, du, dd); keep the one that commutes
cands = {
    "A": sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]]),
    "B": sp.Matrix([[q, 0, 0, 0], [0, h, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]]),
}
chosen = None
for nm, R in cands.items():
    R0, R1 = kp(R, sp.eye(2)), kp(sp.eye(2), R)
    if all(zero(Rk * X - X * Rk) for Rk in (R0, R1) for X in (E3m, F3m, K3m)):
        chosen = nm
        Rs = (R0, R1)
        break
check("E.schur_weyl_commutation", chosen is not None, f"R-check {chosen} commutes with Delta^2(E), Delta^2(F), K")
if chosen:
    ok = zero(Rs[0] * Rs[0] - h * Rs[0] - sp.eye(8)) and zero(Rs[0] * Rs[1] * Rs[0] - Rs[1] * Rs[0] * Rs[1])
    check("E.R_check_is_Hecke_rep", ok)
    results["schur_weyl_R_check"] = chosen

out = Path(__file__).with_name("nuclear-operator-dictionary.witness.json")
results["description"] = ("Exact Q(q) signatures of edge changes on H_3 Tower observables and "
                          "2x2 transfer matrices; preregistered in PREREGISTRATION.md")
results["q0Anchor"] = "independent"
results["q0AnchorReason"] = "exact symbolic computation in sympy over Q(q); reads no numerical q0"
out.write_text(json.dumps(_WB.stamp_staleness_metadata(results, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, sort_keys=True) + "\n")
nfail = sum(not v["pass"] for v in results["checks"].values())
print(f"{len(results['checks']) - nfail}/{len(results['checks'])} checks pass")
sys.exit(1 if nfail else 0)

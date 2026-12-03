"""Chiral holonomy of the braid connection on the smallest nuclear cycles.

Preregistration: `PREREGISTRATION.md` in this directory (own commit, before this file).

Tests the owner hypothesis that a handed (mirror-odd) holonomy of the Hecke/braid connection
around cycles of the nuclear graph carries an energy that is missing from binding, and whether it
can separate pp / nn / np (charge-symmetry breaking) or the two orientations of the tetrahedron.

Everything is exact sympy in a symbolic q. No energy scale, no q0, no measured value: chiral
energies are reported in units of ln q. Scope (a) except where a proved invariant is named.

Setting: V = C^2 with the Jimbo braiding R (eigenvalues q, -1/q), basis e (T_z = +1/2),
f (T_z = -1/2); sigma_i acts on strands (i, i+1) of V^{(x)n}.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))

try:
    from witness_base import WitnessBuilder  # noqa: E402
except ImportError:  # pragma: no cover
    WitnessBuilder = None

q = sp.symbols("q", positive=True)
x = sp.symbols("x")
h = q - 1 / q

R = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
RINV = sp.simplify(R.inv())
K = sp.diag(q, 1 / q)


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out


def sigma(i, n, sign=1):
    """sigma_i^{sign} on V^{(x)n}, strands (i, i+1), i = 1..n-1."""
    mats = [sp.eye(2)] * (i - 1) + [R if sign > 0 else RINV] + [sp.eye(2)] * (n - i - 1)
    return kron(*mats)


def word_matrix(word, n):
    m = sp.eye(2 ** n)
    for (i, s) in word:
        m = m * sigma(i, n, s)
    return m


def weight_indices(n, mu2):
    """Basis indices of V^{(x)n} with 2*T_z = mu2 (bit 0 = e, bit 1 = f)."""
    out = []
    for idx in range(2 ** n):
        bits = [(idx >> (n - 1 - k)) & 1 for k in range(n)]
        if sum(1 if b == 0 else -1 for b in bits) == mu2:
            out.append(idx)
    return out


def restrict(m, idx):
    return m.extract(idx, idx)


def mirror(expr):
    return sp.simplify(expr.subs(q, 1 / q))


# ---------------------------------------------------------------- E1 / E2 ----------------
def e1_e2(n, max_len=4):
    letters = [(i, s) for i in range(1, n) for s in (1, -1)]
    KN = kron(*([K] * n))
    words = [()]
    for L in range(1, max_len + 1):
        words += list(itertools.product(letters, repeat=L))
    e1_fail, e2_fail, n_words = [], [], 0
    mats = {}
    for w in words:
        mats[w] = word_matrix(w, n)
    for w, m in mats.items():
        n_words += 1
        for mu2 in range(1, n + 1):
            if (n - mu2) % 2:
                continue
            ip, im = weight_indices(n, mu2), weight_indices(n, -mu2)
            tp = sp.simplify(restrict(m, ip).trace())
            tm = sp.simplify(restrict(m, im).trace())
            if sp.simplify(tp - tm) != 0:
                e1_fail.append((w, mu2))
            kp = sp.simplify(restrict(KN * m, ip).trace())
            km = sp.simplify(restrict(KN * m, im).trace())
            if km != 0 and sp.simplify(kp / km - q ** (2 * mu2)) != 0:
                e2_fail.append((w, mu2))
    return {"n": n, "words": n_words, "e1_failures": len(e1_fail), "e2_failures": len(e2_fail)}


# ---------------------------------------------------------------- E3 ---------------------
def block_eigen(n, cyc, mu2, full_twist_value):
    """Char poly of the cycle holonomy on the block where Delta^2 = full_twist_value,
    inside the weight space 2T_z = mu2."""
    idx = weight_indices(n, mu2)
    C = restrict(word_matrix(cyc, n), idx)
    D2 = restrict(word_matrix(tuple((i, 1) for i in range(1, n)) * n, n), idx)  # (s1..s_{n-1})^n
    # projector onto the Delta^2 = full_twist_value eigenspace
    ev = list(D2.eigenvals().keys())
    P = sp.eye(len(idx))
    for e in ev:
        if sp.simplify(e - full_twist_value) != 0:
            P = P * (D2 - e * sp.eye(len(idx))) / (full_twist_value - e)
    P = sp.simplify(P)
    basis = P.columnspace()
    B = sp.Matrix.hstack(*basis)
    Cb = sp.simplify((B.T * B).inv() * B.T * C * B)
    cp = sp.factor(Cb.charpoly(x).as_expr())
    return {"dim": B.shape[1], "charpoly": str(cp), "full_twist_eigs_in_weight": [str(sp.factor(e)) for e in ev]}


def e3():
    out = {}
    # n = 3: Delta^2 = q^6 on (3) [T=3/2], 1 on (2,1) [T=1/2]
    c3 = ((1, 1), (2, 1))
    out["n3_T1/2_c3"] = block_eigen(3, c3, 1, sp.Integer(1))
    out["n3_T3/2_c3"] = block_eigen(3, c3, 1, q ** 6)
    out["n3_T1/2_c3_mirror"] = block_eigen(3, ((1, -1), (2, -1)), 1, sp.Integer(1))
    # n = 4: (4) q^12, (3,1) q^4, (2,2) 1 ; T = 0 block is (2,2)
    c4 = ((1, 1), (2, 1), (3, 1))
    out["n4_T0_c4"] = block_eigen(4, c4, 0, sp.Integer(1))
    out["n4_T0_face123"] = block_eigen(4, ((1, 1), (2, 1)), 0, sp.Integer(1))
    out["n4_T0_face234"] = block_eigen(4, ((2, 1), (3, 1)), 0, sp.Integer(1))
    # a non-adjacent face {1,2,4}: conjugate s3 s2 s3^-1 route -> word s1 s3 s2 s3^-1
    out["n4_T0_face124"] = block_eigen(4, ((1, 1), (3, 1), (2, 1), (3, -1)), 0, sp.Integer(1))
    out["n4_T0_c4_mirror"] = block_eigen(4, ((1, -1), (2, -1), (3, -1)), 0, sp.Integer(1))
    return out


def modulus_one(cp_str):
    """True if every root of the char poly is a root of unity (cyclotomic factors in x only)."""
    cp = sp.sympify(cp_str, locals={"q": q, "x": x})
    if cp.free_symbols - {x}:
        return False
    roots = sp.Poly(cp, x).all_roots()
    return all(sp.simplify(sp.Abs(r) - 1) == 0 for r in roots)


# ---------------------------------------------------------------- E4 ---------------------
def qint(n):
    return (q ** n - q ** (-n)) / (q - 1 / q)


def qfact(n):
    out = sp.Integer(1)
    for k in range(1, n + 1):
        out *= qint(k)
    return out


def tri_sq(a, b, c):
    """Square of the triangle coefficient, twice-spins a, b, c."""
    return qfact((a + b - c) // 2) * qfact((a - b + c) // 2) * qfact((-a + b + c) // 2) / qfact((a + b + c) // 2 + 1)


def admissible(a, b, c):
    return (a + b + c) % 2 == 0 and a <= b + c and b <= a + c and c <= a + b


def sixj_parts(j1, j2, j3, j4, j5, j6):
    """q-Racah formula (Kirillov-Reshetikhin), twice-spins. Returns (prefactor^2, sum)."""
    pre2 = tri_sq(j1, j2, j3) * tri_sq(j1, j5, j6) * tri_sq(j4, j2, j6) * tri_sq(j4, j5, j3)
    a = [(j1 + j2 + j3) // 2, (j1 + j5 + j6) // 2, (j4 + j2 + j6) // 2, (j4 + j5 + j3) // 2]
    b = [(j1 + j2 + j4 + j5) // 2, (j2 + j3 + j5 + j6) // 2, (j3 + j1 + j6 + j4) // 2]
    s = sp.Integer(0)
    for z in range(max(a), min(b) + 1):
        den = sp.Integer(1)
        for ai in a:
            den *= qfact(z - ai)
        for bi in b:
            den *= qfact(bi - z)
        s += (-1) ** z * qfact(z + 1) / den
    return pre2, s


def e4(max_twice_spin=3):
    checked, failures = 0, []
    rng = range(0, max_twice_spin + 1)
    for js in itertools.product(rng, repeat=6):
        j1, j2, j3, j4, j5, j6 = js
        if not (admissible(j1, j2, j3) and admissible(j1, j5, j6)
                and admissible(j4, j2, j6) and admissible(j4, j5, j3)):
            continue
        pre2, s = sixj_parts(*js)
        checked += 1
        if sp.simplify(pre2 - pre2.subs(q, 1 / q)) != 0 or sp.simplify(s - s.subs(q, 1 / q)) != 0:
            failures.append(js)
    # framing: balancing theta_{V(x)V} = R^2 (theta_V (x) theta_V); ratio of the j=2 and j=0 twists
    ev = R.eigenvals()
    ratio = sp.simplify((q ** 2) / (q ** -2))  # R^2 eigenvalues on sym (q^2) and antisym (q^-2)
    r2 = sorted([sp.simplify(e ** 2) for e in ev], key=lambda e: sp.limit(e, q, 2))
    return {"sixj_checked": checked, "sixj_bar_failures": len(failures),
            "R_squared_eigs": [str(e) for e in r2],
            "theta2_over_theta0": str(ratio)}


# ---------------------------------------------------------------- E5 ---------------------
def e5():
    KK = kron(K, K)
    w = R ** 3
    wm = RINV ** 3
    tq = sp.factor((KK * w).trace())
    tqm = sp.factor((KK * wm).trace())
    per_weight = {}
    for mu2 in (2, 0, -2):
        idx = weight_indices(2, mu2)
        per_weight[mu2] = (str(sp.factor(restrict(w, idx).trace())), str(sp.factor(restrict(wm, idx).trace())))
    return {"qtrace_s1^3": str(tq), "qtrace_s1^-3": str(tqm),
            "mirror_equals_bar": sp.simplify(tqm - tq.subs(q, 1 / q)) == 0,
            "chiral": sp.simplify(tq - tqm) != 0,
            "weight_traces_(w, mirror)": {str(k): v for k, v in per_weight.items()}}


def main():
    res = {"E1_E2": [e1_e2(3, 4), e1_e2(4, 3)], "E3": e3(), "E4": e4(3), "E5": e5()}
    e3r = res["E3"]
    checks = {
        "E1_no_word_tells_mu_from_minus_mu": all(r["e1_failures"] == 0 for r in res["E1_E2"]),
        "E2_cartan_ratio_word_independent": all(r["e2_failures"] == 0 for r in res["E1_E2"]),
        "E3_triangle_T1/2_unit_modulus": modulus_one(e3r["n3_T1/2_c3"]["charpoly"]),
        "E3_tetrahedron_T0_c4_unit_modulus": modulus_one(e3r["n4_T0_c4"]["charpoly"]),
        "E3_tetrahedron_T0_faces_unit_modulus": all(
            modulus_one(e3r[k]["charpoly"]) for k in ("n4_T0_face123", "n4_T0_face234", "n4_T0_face124")),
        "E4_sixj_bar_invariant": res["E4"]["sixj_bar_failures"] == 0,
        "E5_chiral_holonomy_exists": res["E5"]["chiral"],
    }
    print(json.dumps(res, indent=1, default=str))
    for k, v in checks.items():
        print(f"check {k}: {'PASS' if v else 'FAIL'}")
    if WitnessBuilder is not None:
        wb = WitnessBuilder("chiral-holonomy", engine="sympy")
        wb.set_description(
            "Chiral (mirror-odd) holonomy of the Jimbo braid connection on the smallest nuclear "
            "cycles (n = 3 triangle, n = 4 tetrahedron): charge symmetry of every word on weight "
            "spaces, block moduli of cycle holonomies, bar-invariance of the planar q-6j, and a "
            "chiral sigma_1^3. Exact sympy, symbolic q, no energy scale, no measured value. Scope (a).")
        wb.add_data("results", json.loads(json.dumps(res, default=str)))
        for k, v in checks.items():
            wb.add_assertion(name=k, computed=str(int(bool(v))), expected="1", tolerance=0,
                             source="preregistered expectation, PREREGISTRATION.md")
        print(f"witness: {wb.save({'q0Anchor': 'independent', 'q0AnchorReason': 'symbolic q, no q0 enters'})}")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    raise SystemExit(main())

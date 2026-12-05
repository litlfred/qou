#!/usr/bin/env python3
"""bring54_s5_isotypic_probe -- S5 isotypic content of the Bring {5,4} cochains.

Bean qou-sscx (FLR9: Riera-Rodriguez 1992 through the formalise-literature
process).  Riera and Rodriguez, Pacific J. Math. 154 (1992) p. 182, give the
integral action of Aut+(Bring) = S5 on H_1(Bring; Z) by 8x8 matrices A, B and
state that it is twice the 4-dimensional irreducible they call chi6, with
generators a, b (Lean: QOU.BringsSurface.RieraRodriguez, sorry-free).

This probe asks the generalisation question for the map built in
bring54_map.py: S5 acts on darts by LEFT multiplication, which commutes with
the right multiplications defining sigma, alpha, phi, so it is an
orientation-preserving map automorphism.  It acts on C^0, C^1, C^2 by signed
permutation matrices that commute with d0, d1 and hence with every Hodge
Laplacian (unit inner products).  For each Laplacian and each irreducible
factor f of its characteristic polynomial we compute the character of S5 on
ker f(Delta) EXACTLY (rational nullspace basis B, solve P_g B = B X, take
tr X) at one element per conjugacy class, and decompose against the S5
character table by the exact inner product.

Checks:
  K1  the left action preserves vertices, edges (with sign) and faces and
      commutes with d0, d1.
  K2  the harmonic space ker Delta_1 (dim 8) is 2 x (4-dim irreducible).
  K3  that irreducible is the one Riera-Rodriguez's a, b realise: b has order
      2 and trace -2, which singles out std (x) sign among the 4-dim irreps,
      and the probe's harmonic character equals 2 x (std (x) sign).
  K4  Hodge bookkeeping: char(C^1) = char(ker Delta_1) + char(C^0) - 1
      + char(C^2) - 1, classwise.
  K5  isotypic decomposition of every eigenspace (factor) of Delta_0 and
      Delta_2, reported, with dimension sums checked.
All arithmetic is integer/rational; no float enters.
"""
import itertools
import pathlib
import sys
from fractions import Fraction

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / p) for p in
                ("computations", "computations/probes", "computations/substrate",
                 "tools/qou-substrate/python")]

import sympy  # noqa: E402

from bring54_map import build, mul  # noqa: E402

ASSERTS = []


def check(label, ok, detail=""):
    ASSERTS.append((label, bool(ok), detail))
    print(f"[{'ok' if ok else 'FAIL'}] {label}{(' -- ' + detail) if detail else ''}")


M = build()
V, E, F = M["V"], M["E"], M["F"]
S5 = list(itertools.permutations(range(5)))
idx = {g: i for i, g in enumerate(S5)}
vert_of, face_of, edge_of, rep = M["vert_of"], M["face_of"], M["edge_of"], M["rep"]
d0 = sympy.Matrix(M["d0"])
d1 = sympy.Matrix(M["d1"])


def cycle_type(g):
    seen, ct = set(), []
    for i in range(5):
        if i in seen:
            continue
        n, x = 0, i
        while x not in seen:
            seen.add(x)
            x, n = g[x], n + 1
        ct.append(n)
    return tuple(sorted(ct, reverse=True))


# classes: e, (12), (12)(34), (123), (123)(45), (1234), (12345)
CLASSES = [(1, 1, 1, 1, 1), (2, 1, 1, 1), (2, 2, 1), (3, 1, 1), (3, 2), (4, 1), (5,)]
SIZES = [1, 10, 15, 20, 20, 30, 24]
TABLE = {
    "triv": [1, 1, 1, 1, 1, 1, 1],
    "sign": [1, -1, 1, 1, -1, -1, 1],
    "std4": [4, 2, 0, 1, -1, 0, -1],
    "std4xsign": [4, -2, 0, 1, 1, 0, -1],
    "five": [5, 1, 1, -1, 1, -1, 0],
    "fivexsign": [5, -1, 1, -1, -1, 1, 0],
    "six": [6, 0, -2, 0, 0, 0, 1],
}
reps = {}
for g in S5:
    reps.setdefault(cycle_type(g), g)
assert sorted(reps) == sorted(CLASSES)


def act_matrices(g):
    gi = idx[g]
    P0 = sympy.zeros(V, V)
    P1 = sympy.zeros(E, E)
    P2 = sympy.zeros(F, F)
    ok = True
    for d in range(120):
        gd = idx[mul(g, S5[d])]
        P0[vert_of[gd], vert_of[d]] = 1
        P2[face_of[gd], face_of[d]] = 1
    for e in range(E):
        gd = idx[mul(g, S5[rep[e]])]
        e2, s = edge_of[gd]
        P1[e2, e] = s
    ok = ok and (d0 * P0 == P1 * d0) and (d1 * P1 == P2 * d1)
    return P0, P1, P2, ok


ACT = {ct: act_matrices(reps[ct]) for ct in CLASSES}
check("K1 left S5 action is a map automorphism commuting with d0, d1",
      all(ACT[ct][3] for ct in CLASSES),
      "checked at one element of each of the 7 conjugacy classes")

L0 = d0.T * d0
L1 = d0 * d0.T + d1.T * d1
L2 = d1 * d1.T


def char_on(subspace_basis, P):
    B = subspace_basis
    X = (B.T * B).inv() * B.T * (P * B)
    assert P * B == B * X, "subspace not invariant"
    return X.trace()


def decompose(chi):
    out = {}
    for name, row in TABLE.items():
        m = sum(Fraction(int(s)) * Fraction(int(c)) * Fraction(int(r))
                for s, c, r in zip(SIZES, chi, row)) / 120
        assert m.denominator == 1
        if m:
            out[name] = int(m)
    return out


lam = sympy.symbols("lam")


def factor_decomp(L, which):
    n = L.shape[0]
    fpoly = sympy.factor_list(L.charpoly(lam).as_expr())[1]
    rows = []
    for f, mult in fpoly:
        fM = sympy.zeros(n, n)
        coeffs = sympy.Poly(f, lam).all_coeffs()
        for c in coeffs:  # Horner
            fM = fM * L + c * sympy.eye(n)
        ns = fM.nullspace()
        B = sympy.Matrix.hstack(*ns)
        chi = [int(char_on(B, ACT[ct][which])) for ct in CLASSES]
        rows.append((sympy.sstr(f), mult, len(ns), chi, decompose(chi)))
    return rows


# K2/K3: harmonic space
Bh = sympy.Matrix.hstack(*L1.nullspace())
chi_h = [int(char_on(Bh, ACT[ct][1])) for ct in CLASSES]
dec_h = decompose(chi_h)
check("K2 ker Delta_1 is twice one 4-dim irreducible",
      Bh.shape[1] == 8 and len(dec_h) == 1 and list(dec_h.values()) == [2]
      and TABLE[list(dec_h)[0]][0] == 4,
      f"character {chi_h}, decomposition {dec_h}")

# Riera-Rodriguez chi6 generators (p. 182), transcribed in the Lean file
a = sympy.Matrix([[0, 0, 0, 1], [-1, 0, 0, -1], [0, -1, 0, 1], [0, 0, -1, -1]])
b = sympy.Matrix([[1, 0, 0, 0], [-1, -1, 0, 0], [1, 0, -1, 0], [-1, 0, 0, -1]])
rr_ok = (a**5 == sympy.eye(4) and b**2 == sympy.eye(4) and (a * b)**4 == sympy.eye(4)
         and b.trace() == -2 and b != sympy.eye(4))
check("K3 Riera-Rodriguez chi6 is std (x) sign, and so is the probe's harmonic summand",
      rr_ok and dec_h == {"std4xsign": 2},
      "b is an involution with trace -2; among the 4-dim irreps only std(x)sign "
      "takes -2 on an involution (on transpositions); harmonic decomposition "
      f"{dec_h}")

chi_c = {k: [int(ACT[ct][k].trace()) for ct in CLASSES] for k in (0, 1, 2)}
check("K4 Hodge bookkeeping C^1 = H + (C^0 - 1) + (C^2 - 1)",
      all(chi_c[1][i] == chi_h[i] + chi_c[0][i] - 1 + chi_c[2][i] - 1 for i in range(7)),
      f"C^0 {decompose(chi_c[0])}; C^1 {decompose(chi_c[1])}; C^2 {decompose(chi_c[2])}")

D0 = factor_decomp(L0, 0)
D2 = factor_decomp(L2, 2)
for name, D, n in (("Delta_0", D0, V), ("Delta_2", D2, F)):
    for f, mult, dim, chi, dec in D:
        print(f"  {name} factor {f} (mult {mult}): dim {dim}, {dec}")
check("K5 eigenspace dimensions sum and match multiplicities x degree",
      sum(r[2] for r in D0) == V and sum(r[2] for r in D2) == F
      and all(r[2] == r[1] * sympy.degree(sympy.sympify(r[0]), lam) for r in D0 + D2))

failures = [x for x in ASSERTS if not x[1]]
print(f"\n=== {len(ASSERTS)-len(failures)}/{len(ASSERTS)} checks ok" if not failures
      else f"\n=== FAILURES: {failures}")

try:
    from witness_base import WitnessBuilder
except ImportError as e:
    print(f"witness skipped: {e}")
    WitnessBuilder = None
if WitnessBuilder is not None:
    w = WitnessBuilder("bring54-s5-isotypic")
    w.set_description(
        "S5 isotypic decomposition of the cochains of the regular {5,4} map "
        "(Bring's surface): the 8 harmonic 1-cochains carry 2 x (std (x) sign), "
        "the 4-dim irreducible realised by Riera-Rodriguez 1992's chi6, and the "
        "decomposition of every eigenspace of Delta_0 and Delta_2. Exact.")
    w.add_data("classes", [list(c) for c in CLASSES])
    w.add_data("harmonic_character", chi_h)
    w.add_data("harmonic_decomposition", dec_h)
    w.add_data("cochain_decompositions", {f"C{k}": decompose(chi_c[k]) for k in (0, 1, 2)})
    w.add_data("Delta_0_eigenspaces", [dict(factor=r[0], multiplicity=r[1], dim=r[2],
                                            character=r[3], decomposition=r[4]) for r in D0])
    w.add_data("Delta_2_eigenspaces", [dict(factor=r[0], multiplicity=r[1], dim=r[2],
                                            character=r[3], decomposition=r[4]) for r in D2])
    for label, ok, detail in ASSERTS:
        w.add_assertion(f"{label}{' -- ' + detail if detail else ''}",
                        computed="true" if ok else "false", expected="true")
    w.save({"q0Anchor": "independent",
            "q0AnchorReason": "pure combinatorics of the S5 map; no q enters"})
    print("witness written")
sys.exit(1 if failures else 0)

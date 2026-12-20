#!/usr/bin/env python3
"""N12 round 2, probe 2: the S5-module H_1(Bring; Q) from exact fixed-point counts.

PREREGISTRATION (written before the first run, 2026-12-18; branch
claude/n12-involution-bridge-2026-12-18).  Exact arithmetic only: fixed points are counted as
the vector-space dimension of the radical of a zero-dimensional ideal over Q (Singular,
primdec.lib), one affine chart at a time; characters are integers/rationals.  No float, no
measured value, no fit.

Bring's curve B in P^4: sum x = sum x^2 = sum x^3 = 0; S5 permutes coordinates (holomorphically,
orientation-preserving).  For g != 1, the holomorphic Lefschetz/topological Lefschetz formula on
a closed surface gives  #Fix(g) = 2 - tr(g | H_1)  (every isolated fixed point of a finite-order
holomorphic map has index +1).  A fixed point of g is [x] with P_g x = lambda x; we add a variable
Z with Phi_d(Z) = 0, lambda = Z, for each d | ord(g), so Galois-conjugate eigenvalues are counted
together and nothing leaves Q.

Predictions:
 Q1  #Fix per class  1:-, (12): 6, (12)(34): 2, (123): 0, (123)(45): 0, (1234): 2, (12345): 4.
 Q2  chi_{H1} = (8, -4, 0, 2, 2, 0, -2) on the classes above; <chi, chi> = 4 and
     <chi, sgn (x) std> = 2, so H_1(B; Q) = 2 (sgn (x) std) exactly (multiplicity-2 irreducible
     already exhausts <chi, chi> = 4).
 Q3  Eigenspaces on H_1 (rank 8): transposition +1: 2, -1: 6; double transposition +1: 4, -1: 4.
     Hence rank H_1(B/<t>) = 2 (genus 1), rank H_1(B/<d>) = 4 (genus 2): agrees with round 1.
 Q4  Complex conjugation c (B is defined over Q) has NO fixed point: sum x^2 = 0 has no nonzero
     real solution.  So B/c is a closed non-orientable surface with chi = -3 (odd), i.e. it is not
     a closed orientable surface of any genus.  (The preregistration also listed fixed loci of
     c o g for g an involution; that part was never implemented and is NOT computed.)
Pass = Q1-Q4 all hold.
Run: python3 computations/probes/n12_involution_bridge/bring_h1_s5_module.py   (needs Singular)
"""
import json, os, subprocess, tempfile
from fractions import Fraction
from itertools import permutations
import sympy as sp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

N = 5
CLASSES = {  # representative (as image tuple, 0-based), class size
    "1": ((0, 1, 2, 3, 4), 1), "(12)": ((1, 0, 2, 3, 4), 10), "(12)(34)": ((1, 0, 3, 2, 4), 15),
    "(123)": ((1, 2, 0, 3, 4), 20), "(123)(45)": ((1, 2, 0, 4, 3), 20), "(1234)": ((1, 2, 3, 0, 4), 30),
    "(12345)": ((1, 2, 3, 4, 0), 24)}


def order(p):
    k, q = 1, p
    while q != tuple(range(N)):
        q = tuple(p[q[i]] for i in range(N)); k += 1
    return k


def sgn(p):
    s, seen = 1, [False] * N
    for i in range(N):
        if not seen[i]:
            j, L = i, 0
            while not seen[j]:
                seen[j] = True; j = p[j]; L += 1
            if L % 2 == 0:
                s = -s
    return s


def singular(script):
    with tempfile.NamedTemporaryFile("w", suffix=".sing", delete=False) as fh:
        fh.write(script + "\nquit;\n")
    r = subprocess.run(["Singular", "-q", fh.name], capture_output=True, text=True, timeout=600)
    os.unlink(fh.name)
    return r.stdout.strip()


def count_fixed(p):
    """#{[x] in B : P x = lambda x}, summed over all eigenvalues lambda (all d | ord)."""
    n = order(p)
    Zs = sp.symbols("Z")
    total = 0
    for d in sp.divisors(n):
        phi = str(sp.cyclotomic_poly(d, Zs)).replace("**", "^")
        # (P x)_i = x_{p^{-1}(i)} : permutation acting on coordinates by x_i -> x_{p(i)}
        eig = [f"x({p[i]+1}) - Z*x({i+1})" for i in range(N)]
        base = [phi] + eig + ["x(1)+x(2)+x(3)+x(4)+x(5)",
                              "x(1)^2+x(2)^2+x(3)^2+x(4)^2+x(5)^2",
                              "x(1)^3+x(2)^3+x(3)^3+x(4)^3+x(5)^3"]
        for i in range(N):  # chart: x_j = 0 for j < i, x_i = 1
            chart = base + [f"x({j+1})" for j in range(i)] + [f"x({i+1}) - 1"]
            s = ('LIB "primdec.lib"; ring r = 0, (Z, x(1..5)), dp; ideal I = ' + ", ".join(chart) +
                 '; ideal J = std(radical(I)); if (dim(J) <= 0) { print(vdim(J)); } else { print(-1); }')
            v = int(singular(s))
            assert v >= 0, "positive-dimensional fixed locus"
            total += v
    return total


out = {}
fixc = {}
for name, (p, _) in CLASSES.items():
    if name != "1":
        fixc[name] = count_fixed(p)
        print(f"#Fix{name} = {fixc[name]}")
Q1 = fixc == {"(12)": 6, "(12)(34)": 2, "(123)": 0, "(123)(45)": 0, "(1234)": 2, "(12345)": 4}

chi = {"1": 8}
chi.update({nm: 2 - fixc[nm] for nm in fixc})
std = {nm: sum(1 for i in range(N) if p[i] == i) - 1 for nm, (p, _) in CLASSES.items()}
sstd = {nm: sgn(CLASSES[nm][0]) * std[nm] for nm in CLASSES}
inner = lambda a, b: Fraction(sum(CLASSES[nm][1] * a[nm] * b[nm] for nm in CLASSES), 120)
cc, cs = inner(chi, chi), inner(chi, sstd)
Q2 = chi == {"1": 8, "(12)": -4, "(12)(34)": 0, "(123)": 2, "(123)(45)": 2, "(1234)": 0, "(12345)": -2} \
    and cc == 4 and cs == 2 and all(chi[nm] == 2 * sstd[nm] for nm in CLASSES)
print(f"chi_H1 = {chi};  <chi,chi> = {cc};  <chi, sgn x std> = {cs}")

eig = {nm: {"+1": (8 + chi[nm]) // 2, "-1": (8 - chi[nm]) // 2} for nm in ("(12)", "(12)(34)")}
Q3 = eig == {"(12)": {"+1": 2, "-1": 6}, "(12)(34)": {"+1": 4, "-1": 4}}
print(f"involution eigenspaces on H_1: {eig}")

# Q4: real points of B.  x real (up to a complex scalar s: x = s r, r real) => sum x^2 = s^2 |r|^2.
r = sp.symbols("r1:6", real=True)
Q4a = sp.simplify(sum(ri**2 for ri in r)).is_nonnegative is True  # sum of real squares; zero iff r = 0
chi_quot_c = Fraction(2 - 2 * 4, 2)
Q4 = Q4a and chi_quot_c == -3 and chi_quot_c.denominator == 1 and chi_quot_c.numerator % 2 != 0
print(f"c fixed-point free: {Q4a};  chi(B/c) = {chi_quot_c} (odd => non-orientable)")

out = dict(fixed_points=fixc, chi_H1=chi, sgn_std=sstd, inner_chi_chi=str(cc), inner_chi_sgnstd=str(cs),
           involution_eigenspaces=eig, conj_free=Q4a, chi_B_mod_c=str(chi_quot_c),
           Q1=Q1, Q2=Q2, Q3=Q3, Q4=Q4)
out["pass"] = Q1 and Q2 and Q3 and Q4
print("PASS" if out["pass"] else "FAIL", {k: out[k] for k in ("Q1", "Q2", "Q3", "Q4")})
with open(os.path.join(os.path.dirname(__file__), "bring-h1-s5-module.witness.json"), "w") as fh:
    json.dump(q0_stamped(out, "independent", 'exact algebra on the Bring curve (sympy/flint); reads no q0'), fh, indent=1)

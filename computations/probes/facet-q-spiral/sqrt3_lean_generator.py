"""Generator of folio/quantum-observable-universe/lean/QOU/Electrical/FacetSqrt3Flip.lean (issue #11170, bean qou-fvb0;
ring-first restatement, bean qou-en17).

Exact sympy: writes each of the 18 sqrt3-flip weights with q = p^2, n = sqrt(p^4+p^2+1), m = sqrt((p^2+1)(p^4+1)),
checks it is r^-1 times a monomial, and emits a Lean proof over a commutative ring in which p, n, m are units.

Every quotient is `x * Ring.inverse y`. Write iP, iN, iM for the inverses of p, n, m. Each other inverse that occurs
(of p^2 + 1, and of the sums and products inside `apexCot` / `legCot`) is replaced by a closed form C in p, n, m,
iP, iN, iM, justified by `x * C = 1`. Every identity E = 0 that the proofs need is then certified as follows:
multiply by U = p^a n^b m^c, rewrite each monomial with p iP = n iN = m iM = 1 (cofactors written out), and divide
the remaining polynomial in p, n, m by the Groebner basis {n^2 - (p^4+p^2+1), m^2 - (p^2+1)(p^4+1)} (leading
terms coprime). The Lean file it writes is then checked by `lean`."""
import pathlib
import itertools
import sympy as sp

p, n, m = sp.symbols('p n m', positive=True)
iP, iN, iM = sp.symbols('iP iN iM')
N2 = p**4 + p**2 + 1
M2 = (p**2 + 1) * (p**4 + 1)
q = p**2
cond = {(1, 2): 1, (0, 3): 1, (1, 3): q, (0, 2): q, (0, 1): 1 / q, (2, 3): 1 / q}
C = lambda i, j: cond[tuple(sorted((i, j)))]
faces = [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]

# Each facet quantity: (value in p, n, m; Lean text; atomic form in p, n, m, iP, iN, iM).
# The atomic form of n / (p^2 + 1) uses 1 / (p^2 + 1) = (p^4 + 1) / m^2.
COT = {1: (p / n, "p * Ring.inverse n", p * iN),
       q: (p**3 / n, "p ^ 3 * Ring.inverse n", p**3 * iN),
       1 / q: (1 / (n * p), "Ring.inverse p * Ring.inverse n", iP * iN)}
SIN = {q: (n / m, "n * Ring.inverse m", n * iM),
       1 / q: (n * p / m, "n * p * Ring.inverse m", n * p * iM),
       1: (n / (q + 1), "n * Ring.inverse (p ^ 2 + 1)", n * (p**4 + 1) * iM**2)}


def cot_sin(f, v):
    o = [u for u in f if u != v]
    c = C(*o)
    return COT[c], SIN[c]


def L(e):
    return str(e).replace('**', '^')


def certify(E):
    """Certificate for E = 0, E a polynomial in p, n, m, iP, iN, iM with integer coefficients.
    Returns (a, b, c, cofactors for hiP, hiN, hiM, hn2, hm2) with p^a n^b m^c E = sum cof * (lhs - rhs)."""
    E = sp.Poly(sp.expand(E), p, n, m, iP, iN, iM)
    if E.is_zero:
        return (0, 0, 0, [0, 0, 0, 0, 0])
    a = max(mon[3] for mon in E.monoms())
    b = max(mon[4] for mon in E.monoms())
    c = max(mon[5] for mon in E.monoms())
    PP, NN, MM = p * iP, n * iN, m * iM
    geo = lambda X, k: sum((X**t for t in range(k)), sp.Integer(0))
    cof = [sp.Integer(0)] * 3
    H = sp.Integer(0)
    for (x, y, z, i, j, k), co in E.terms():
        x, y, z = x + a, y + b, z + c
        rest = co * p**(x - i) * n**(y - j) * m**(z - k)
        H += rest
        # P^i N^j M^k - 1 = (P - 1) geo(P, i) N^j M^k + (N - 1) geo(N, j) M^k + (M - 1) geo(M, k)
        cof[0] += rest * geo(PP, i) * NN**j * MM**k
        cof[1] += rest * geo(NN, j) * MM**k
        cof[2] += rest * geo(MM, k)
    H = sp.expand(H)
    qs, rem = sp.reduced(H, [n**2 - N2, m**2 - M2], n, m, p, order='lex')
    assert sp.expand(rem) == 0, rem
    allc = [sp.expand(x) for x in cof] + [sp.expand(qs[0]), sp.expand(qs[1])]
    lhs = sp.expand(p**a * n**b * m**c * E.as_expr())
    chk = (allc[0] * (p * iP - 1) + allc[1] * (n * iN - 1) + allc[2] * (m * iM - 1)
           + allc[3] * (n**2 - N2) + allc[4] * (m**2 - M2))
    assert sp.expand(lhs - chk) == 0
    return (a, b, c, allc)


def lc(cert):
    a, b, c, cs = cert
    names = ["hiP", "hiN", "hiM", "hn2", "hm2"]
    terms = [f"({L(x)}) * {h}" for x, h in zip(cs, names) if x != 0]
    return a, b, c, (" + ".join(terms) if terms else "0")


def closed_inverse(x):
    """Closed form of 1 / x for x in p, n, m, iP, iN, iM: substitute the atoms, take the reciprocal, and map each
    factor of the denominator to its inverse in atoms."""
    val = sp.factor(sp.together(1 / x.subs({iP: 1 / p, iN: 1 / n, iM: 1 / m})))
    num, den = sp.fraction(val)
    inv = {p: iP, n: iN, m: iM, p**2 + 1: (p**4 + 1) * iM**2, p**4 + 1: (p**2 + 1) * iM**2,
           p**4 + p**2 + 1: iN**2}
    const, facs = sp.factor_list(den)
    out = num / const
    for fac, k in facs:
        out = out * inv[fac]**k
    out = sp.expand(out)
    assert all(cf.is_integer for cf in sp.Poly(out, p, n, m, iP, iN, iM).coeffs()), out
    return out


def unit_step(name, xL, x):
    """Lean lines that rewrite `Ring.inverse (xL)` to its closed form."""
    cinv = closed_inverse(x)
    a, b, c, body = lc(certify(x * cinv - 1))
    return (f"  have {name} : Ring.inverse ({xL}) = {L(cinv)} :=\n"
            f"    inverse_eq_of_mul_eq_one (sub_eq_zero.mp (eq_zero_of_mul_pow hiP hiN hiM {a} {b} {c}\n"
            f"      (by linear_combination {body})))\n")


def post(s):
    """Lean text of an argument after `generalize` and the rewrite of `Ring.inverse (p ^ 2 + 1)`."""
    return (s.replace("Ring.inverse (p ^ 2 + 1)", f"({L(closed_inverse(p**2 + 1))})").replace("Ring.inverse p", "iP")
            .replace("Ring.inverse n", "iN").replace("Ring.inverse m", "iM"))


HEAD = '''import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import MathlibExt.RingInversePos

/-!
# The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

Refine each facet of the chiral q-tetrahedron (side conductances `c₁₂ = c₀₃ = 1`, `c₁₃ = c₀₂ = q`,
`c₀₁ = c₂₃ = q⁻¹`) at its orthocentre `H_f` (the Kennelly q-barycentre) and flip the six old edges. The new
mesh has six centre–centre edges `H_f H_g` and twelve vertex–centre legs `v H_f`.

Every facet is the acute triangle whose angle opposite a side of conductance `c` has `cot = c / r`,
`r² = q + 1 + q⁻¹`, scaled to circumdiameter `1`. Write `q = p²`, `n = √(p⁴ + p² + 1)`,
`m = √((p² + 1)(p⁴ + 1))`; then `1 / r = p / n` and the three sines are `n / m`, `n p / m`, `n / (p² + 1)`.

**Input taken as classical, not formalised here.** In a triangle with circumdiameter `1`, `|v H| = cos V`, and the
segment `v H` makes the angle `π/2 − W` with the side `v w`. Unfolding the two facets on the hinge `v w`, the
triangle `(v, H_f, H_g)` therefore has apex angle `π − W_f − W_g` at `v`, whose cotangent is `apexCot`, and the
cotangent of its angle at `H_g` is `legCot`, written through cotangents `t` and sines `s` of the facet angles
(`cos = t · s`, valid because the facets are acute). A cotangent weight is half the sum of the two cotangents
opposite an edge.

**Statements.** Each of the eighteen weights equals `r⁻¹` times a positive monomial: the centre–centre edge
replacing an old edge of conductance `c` has weight `c / r`, and each leg has weight `1/r`, `q²/r` or `q⁻²/r`
(written with `p`). The identities hold over every commutative ring in which `p`, `n`, `m` are units and `n`, `m`
satisfy their defining squares; a quotient is written `x * Ring.inverse y`, and each identity is stated for twice
the weight. Only `all_weights_pos` uses an order: every weight is positive for every `q > 0`, so the flipped mesh
is intrinsically Delaunay (Bobenko–Springborn 2007, Prop. 17). Computation and 60-digit cross-check:
`computations/probes/facet-q-spiral/sqrt3_exact_weights.py`; this file is written by `sqrt3_lean_generator.py`.
Issue #11170, beans `qou-fvb0`, `qou-en17`.
-/

namespace MathlibExt.Electrical.FacetSqrt3Flip

section Ring

variable {K : Type*} [CommRing K]

/-- `Ring.inverse x = c` once `x * c = 1`. -/
theorem inverse_eq_of_mul_eq_one {x c : K} (h : x * c = 1) : Ring.inverse x = c := by
  calc Ring.inverse x = Ring.inverse x * (x * c) := by rw [h, mul_one]
    _ = (Ring.inverse x * x) * c := by ring
    _ = c := by rw [Ring.inverse_mul_cancel x (isUnit_of_mul_eq_one x c h), one_mul]

/-- An element killed by a product of units is zero. -/
theorem eq_zero_of_mul_pow {p n m iP iN iM E : K} (hiP : p * iP = 1) (hiN : n * iN = 1) (hiM : m * iM = 1)
    (a b c : ℕ) (h : p ^ a * n ^ b * m ^ c * E = 0) : E = 0 := by
  calc E = (p * iP) ^ a * (n * iN) ^ b * (m * iM) ^ c * E := by rw [hiP, hiN, hiM]; simp
    _ = iP ^ a * iN ^ b * iM ^ c * (p ^ a * n ^ b * m ^ c * E) := by ring
    _ = 0 := by rw [h, mul_zero]

/-- Cotangent of the angle at `v` of the flip triangle `(v, H_f, H_g)`: the apex angle is `π − W_f − W_g`. -/
noncomputable def apexCot (twf twg : K) : K := (1 - twf * twg) * Ring.inverse (twf + twg)

/-- Cotangent of the angle at `H_g` of the flip triangle `(v, H_f, H_g)`, from the facet cotangents `t` and sines
`s` of the angles at `v` and `w` in the facets `f` and `g`. -/
noncomputable def legCot (tvf svf twf swf tvg svg twg swg : K) : K :=
  (twf * twg - 1) * Ring.inverse (twf + twg) +
    tvg * svg * Ring.inverse (tvf * svf * swf * swg * (twf + twg))
'''

HYPS = ("(p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)\n"
        "    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1))")

PRE = '''  have hiP : p * Ring.inverse p = 1 := Ring.mul_inverse_cancel p hp
  have hiN : n * Ring.inverse n = 1 := Ring.mul_inverse_cancel n hn
  have hiM : m * Ring.inverse m = 1 := Ring.mul_inverse_cancel m hm
'''


def gen_proof(defname, calls, rhs_atomic):
    """calls: list of lists of (lean text, atomic sympy) argument pairs, one list per `defname` call."""
    s = f"  unfold {defname}\n" + PRE
    uses_A = any("Ring.inverse (p ^ 2 + 1)" in t for call in calls for t, _ in call)
    s += ("  generalize Ring.inverse p = iP at hiP ⊢\n  generalize Ring.inverse n = iN at hiN ⊢\n"
          "  generalize Ring.inverse m = iM at hiM ⊢\n")
    if uses_A:
        s += unit_step("hA", "p ^ 2 + 1", p**2 + 1) + "  rw [hA]\n"
    names, total, k = [], sp.Integer(0), 0
    for call in calls:
        T = [post(t) for t, _ in call]
        A = [a for _, a in call]
        if defname == "apexCot":
            twf, twg = A
            x = twf + twg
            k += 1
            s += unit_step(f"h{k}", f"{T[0]} + {T[1]}", x)
            names.append(f"h{k}")
            total += (1 - twf * twg) * closed_inverse(x)
        else:
            tvf, svf, twf, swf, tvg, svg, twg, swg = A
            x1 = twf + twg
            x2 = tvf * svf * swf * swg * (twf + twg)
            x1L = f"{T[2]} + {T[6]}"
            x2L = f"{T[0]} * ({T[1]}) * ({T[3]}) * ({T[7]}) * ({T[2]} + {T[6]})"
            s += unit_step(f"h{k + 1}", x1L, x1) + unit_step(f"h{k + 2}", x2L, x2)
            names += [f"h{k + 1}", f"h{k + 2}"]
            k += 2
            total += (twf * twg - 1) * closed_inverse(x1) + tvg * svg * closed_inverse(x2)
    s += f"  rw [{', '.join(names)}]\n"
    a, b, c, body = lc(certify(total - 2 * rhs_atomic))
    s += (f"  exact sub_eq_zero.mp (eq_zero_of_mul_pow hiP hiN hiM {a} {b} {c}\n"
          f"    (by linear_combination {body}))\n")
    return s


# Weight * n / p is a power of q; the weight's Lean text and atomic form.
RHS = {sp.Integer(1): ("p * Ring.inverse n", p * iN), q: ("p ^ 3 * Ring.inverse n", p**3 * iN),
       1 / q: ("Ring.inverse p * Ring.inverse n", iP * iN), q**2: ("p ^ 5 * Ring.inverse n", p**5 * iN),
       1 / q**2: ("Ring.inverse p ^ 3 * Ring.inverse n", iP**3 * iN)}

Wd, P = {}, {}
for f, g in itertools.combinations(faces, 2):
    sh = [v for v in f if v in g]
    if len(sh) != 2:
        continue
    v, w = sh
    P[(f, g)] = (v, w)
    for a_, b_ in [(v, w), (w, v)]:
        Wd.setdefault((a_, f), []).append((f, g, a_, b_))
        Wd.setdefault((a_, g), []).append((g, f, a_, b_))


def leg_args(f, g, v, w):
    (tvf, svf), (twf, swf), (tvg, svg), (twg, swg) = cot_sin(f, v), cot_sin(f, w), cot_sin(g, v), cot_sin(g, w)
    return [tvf, svf, twf, swf, tvg, svg, twg, swg]


def weight_over_r(calls, kind):
    """Exact weight times n / p, after n, m are replaced by their square roots."""
    tot = 0
    for A in calls:
        e = [x[0] for x in A]
        if kind == "leg":
            tvf, svf, twf, swf, tvg, svg, twg, swg = e
            tot += (twf * twg - 1) / (twf + twg) + tvg * svg / (tvf * svf * swf * swg * (twf + twg))
        else:
            twf, twg = e
            tot += (1 - twf * twg) / (twf + twg)
    sub = {n: sp.sqrt(N2), m: sp.sqrt(M2)}
    return sp.factor(sp.simplify(sp.radsimp((tot / 2).subs(sub) * sp.sqrt(N2) / p)))


nm = lambda k: str(k).replace('(', '').replace(')', '').replace(', ', '_').replace(',', '_')
out = [HEAD]
for key, lst in Wd.items():
    calls = [leg_args(*x) for x in lst]
    rL, rA = RHS[weight_over_r(calls, "leg")]
    lhs = " + ".join("legCot " + " ".join(f"({t})" for _, t, _ in A) for A in calls)
    out.append(f"set_option maxHeartbeats 4000000 in\n/-- Leg weight of `v H_f`, (v, f) = {key}: twice the weight. -/\n"
               f"theorem leg_{nm(key)} {HYPS} :\n    {lhs} = 2 * ({rL}) := by\n"
               + gen_proof("legCot", [[(t, at) for _, t, at in A] for A in calls], rA))
for (f, g), (v, w) in P.items():
    calls = [[cot_sin(f, w)[0], cot_sin(g, w)[0]], [cot_sin(f, v)[0], cot_sin(g, v)[0]]]
    rL, rA = RHS[weight_over_r(calls, "apex")]
    lhs = " + ".join("apexCot " + " ".join(f"({t})" for _, t, _ in A) for A in calls)
    nmk = f"centre_{''.join(map(str, f))}_{''.join(map(str, g))}"
    out.append(f"set_option maxHeartbeats 4000000 in\n/-- Centre–centre weight of `H_f H_g`, (f, g) = ({f}, {g}), which replaces the old edge "
               f"{tuple(sorted(set(f) ^ set(g)))}: twice the weight. -/\n"
               f"theorem {nmk} {HYPS} :\n    {lhs} = 2 * ({rL}) := by\n"
               + gen_proof("apexCot", [[(t, at) for _, t, at in A] for A in calls], rA))
out.append('''end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

open MathlibExt.RingInversePos in
/-- Every weight of the flipped mesh is `r⁻¹` times a positive monomial, so all eighteen are positive for every
`q = p² > 0`: the five values that occur are `p / n`, `p³ / n`, `1 / (p n)`, `p⁵ / n` and `1 / (p³ n)`. -/
theorem all_weights_pos (p n : K) (hp : 0 < p) (hn : 0 < n) (hpu : IsUnit p) (hnu : IsUnit n) :
    0 < p * Ring.inverse n ∧ 0 < p ^ 3 * Ring.inverse n ∧ 0 < Ring.inverse p * Ring.inverse n ∧
      0 < p ^ 5 * Ring.inverse n ∧ 0 < Ring.inverse p ^ 3 * Ring.inverse n := by
  have hiP := ringInverse_pos hp hpu
  have hiN := ringInverse_pos hn hnu
  exact ⟨mul_pos hp hiN, mul_pos (pow_pos hp 3) hiN, mul_pos hiP hiN, mul_pos (pow_pos hp 5) hiN,
    mul_pos (pow_pos hiP 3) hiN⟩

end Order

end MathlibExt.Electrical.FacetSqrt3Flip
''')
target = (pathlib.Path(__file__).resolve().parents[3]
          / 'folio/quantum-observable-universe/lean/QOU/Electrical/FacetSqrt3Flip.lean')
target.write_text("\n".join(out))
print("wrote", target)

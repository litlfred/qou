# Every bad q of the λ = −1 cube is an algebraic unit (2027-01-01)

**Statement.** Fix a depth n ≥ 1. If the even/odd block of the q-Racah recoupling matrix loses full
column rank at q, then q is a root of a polynomial in ℤ[q] whose leading and constant coefficients are
±1. So every point of Z is an algebraic unit. In particular no rational q other than ±1, and no
transcendental q, lies in Z, and at every such q the cube Λ³_σ M(−1) vanishes in every depth.

**This settles rational (and non-unit) q only.** It says nothing about the production value q₀ unless
q₀ is taken as a rational number, or shown not to be an algebraic unit. Nothing measured enters.

Work in b = q². Entries R_y(x) = R_y(μ(x); α, α, α, α | b), α = b^{−n−1}, 0 ≤ x, y ≤ n.

**Step 1 (recurrence coefficients).** The q-Racah recurrence gives R_{y+1} = P_y(x) R_y − c_y R_{y−1},
R_0 = 1, R_{−1} = 0, with c_y = C_y/A_y and P_y = (A_y + C_y + μ(x))/A_y. Put m = n − y ≥ 1.
Reading off the lowest powers of b factor by factor:
- c_y = b^{2m+1}(1 + O(b)).
- P_y = (1 − 1/Â) + c_y + (1/Â)(b^x + b^{2n+1−x} − b^{2n+1}) with 1/Â = (1 − b^{2m})(1 − b^{2m+1}) / ((1 − b^m)²(1 − b^{m+n+1})²),
  so P_y = b^x + … if x < m, −b^m + … if x = m, −2b^m + … if x > m (all other terms have higher order).

**Step 2 (lowest term of every entry).** With s = x + y − n and h(s) = s(s−1)/2 for s ≥ 1, 0 otherwise:
  R_y(x) = (−1)^{max(0,s)} b^{xy − h(s)} (1 + O(b)).
Induction on y. For x + y < n the P-term dominates by order 2(n − y − x) + 1. For x + y = n the P-term
dominates by order 1 and brings the sign −1. For x + y > n the two terms tie in order, with coefficients
−2(−1)^s and (−1)^s, whose sum (−1)^{s+1} is not zero. Checked against the exact entries to depth 7.

**Step 3 (lowest term of the block determinant).** Write xy − h(s) = a(x) + a(y) + w(x, y) with
a(t) = −t²/2 + (n + ½)t − n(n+1)/4 and w = s(s−1)/2 for s ≤ 0, w = 0 for s ≥ 0. So w ≥ 0, and w = 0 exactly
when x + y ≥ n. The lowest term of a square minor is therefore (the product of the b^{a}) times the
determinant of the matrix of leading signs on the entries with x + y ≥ n, and zeros elsewhere.
- Odd n: rows y even, columns x odd; x + y ≥ n means x ≥ n − y: anti-triangular, anti-diagonal
  x = n − y with sign +1. Determinant ±1.
- Even n: the minor on rows y = 2, 4, …, n: x ≥ n + 1 − y: anti-triangular, anti-diagonal sign −1.
  Determinant ±1. (One nonvanishing maximal minor gives full column rank.)

**Step 4 (top term).** Under b → 1/b (with b^x, b^y, b^n inverted), P_y and c_y are unchanged
(identity of rational functions in independent symbols, checked by computer algebra), so every entry,
and the determinant, is unchanged. The top coefficient equals the lowest one: ±1.

**Step 5 (rational root step).** Denominators are products of 1 − b^k, whose ends are ±1. So the
numerator of the determinant (odd n) or of the chosen minor (even n) is an integer polynomial with end
coefficients ±1; each irreducible factor has end coefficients ±1, so each root is an algebraic unit.
Lean: UnitEnds.isUnit_of_homogeneous_root (a root a : b with a, b coprime has a, b units) and
UnitEnds.isUnit_det_of_antiTriangular (Step 3's determinant), both over any commutative ring.

**Transfer to λ = −1.** The proof of prop:verma-cube-lambda-minus-one needs the λ = n block of full
rank, and otherwise only that q is not a root of unity. An algebraic non-unit is not a root of unity.

**Lean status.** The Lean lives in the fork litlfred/mathlib4, MathlibContrib/RingTheory/LowestTerm and MathlibContrib/QuantumAlgebra/QRacah (fork PR 54), per the placement rule for general results; qou pins that head.
- Steps 1 and 2 (lowest term of every entry): `QRacahLeads.qRacah_entry_lead`, over any commutative
  ring with inverses of the 1 − X^k; built on `LowestTerm.entry_lead`. Standard axioms only.
  That the normalised coefficients there equal C/A and (A + C + μ)/A is checked as an identity of rational
  functions in independent symbols (`normalised_coeffs_check.py`).
- Step 3 (lowest term of the block determinant, odd depth, and of the chosen minor, even depth):
  `QRacahBlock.odd_block_lead`, `even_minor_lead`, from `LowestTerm.det_lead` (lowest term of a
  determinant, by reduction modulo X) and `UnitEnds.isUnit_det_of_antiTriangular`. Standard axioms only.
- Step 4 (q → 1/q): `QRacahLeads.cc_invariant`, `PP_invariant`, `qRacah_entry_top` (also `inv_symbolic.py`).
- The identification of the normalised coefficients with C/A and (A + C + μ)/A: `QRacahLeads.cc_eq`, `PP_eq` (also `normalised_coeffs_check.py`).
- Still by hand: specialising to integer power series and passing from the lowest coefficient to the end coefficients of the numerator.
- Step 5: `UnitEnds.isUnit_of_homogeneous_root`.

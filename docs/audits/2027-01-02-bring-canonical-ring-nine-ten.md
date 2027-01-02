# Does Bring's canonical ring give the 9 and 10 of 1/α = q[9][10]? Rule first, then the test

Date: 2027-01-02. Work item qou-vwl3. Session https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV.
Owner, verbatim (relayed by swarm manager #2): "We need a rule from the axioms that produces the numerator,
9, 10 and the division together ... no number should be picked to fit."

## 1. The rule, committed before any value is computed

**Objects.** Bring's curve B, genus 4, canonically embedded in P(H⁰(K)) = P³ as a quadric Q and a cubic
(prop:aether-classical-limit-canonical-ring). In degree 2 the Koszul sequence is exact:

    0 → ⟨Q⟩ → Sym² H⁰(K) → H⁰(2K) → 0,        dimensions 1, 10, 9 = 3g − 3.

**Rule R (q-version of a dimension).** The q-version of dim V is the graded character ch_q(V) = Σ_i q^{w_i}
for a grading of V by integer or half-integer weights w_i that the structure supplies (a one-parameter group
acting on V compatibly with the maps above). The candidate is

    1/α  =?  q · ch_q(H⁰(2K)) · ch_q(Sym² H⁰(K)),

to be compared with q · [9]_q · [10]_q, [n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹) (the corpus convention,
notation register). The test asks whether some grading in the classes below gives ch_q(H⁰(2K)) = [9]_q and
ch_q(Sym² H⁰(K)) = [10]_q. No grading is chosen by its value at q₀.

**Classes tested (fixed now):**
- C1. Gradings by a one-parameter group of automorphisms of B (acting on H⁰(K)).
- C2. Any grading of H⁰(K) by weights for which the degree-2 Koszul sequence is graded and exact
  (weights on Sym² induced from H⁰(K); ⟨Q⟩ one weight; H⁰(2K) the quotient).
- C3. The grading by the diagonal torus of SL₂ × SL₂ acting on the quantum-matrix coordinates a, b, c, d
  of the cone on which R lies (prop:aether-classical-limit-canonical-ring, item 2).
- C4. The principal grading: H⁰(K) the 4-dimensional irreducible of SL₂, character [4]_q.

**Predictions written before computing:** C1 is empty (finite automorphism group); C2 is excluded by the
exactness of the sequence if [10]_q − [9]_q is not a single monomial; C3 and C4 give definite q-characters
whose values at q₀ will be reported whatever they are.

## 2. Results (computed after §1 was committed in c3aab7531b1)

**C1 — empty.** A curve of genus g ≥ 2 has a finite automorphism group (Hurwitz), so B has no
one-parameter group of automorphisms; the only grading it supplies is the trivial one, with characters 10 and 9.
The finite symmetries give a ℤ/5 grading (the Fourier coordinates a, b, c, d of
prop:aether-classical-limit-canonical-ring have weights 1, 2, 3, 4 mod 5), whose characters are values at a
fifth root of unity, not polynomials in q.

**C2 — excluded, and more.** [10]_q − [9]_q is not a monomial: q⁹([10]_q − [9]_q) equals 19 at q = −1,
while a monomial equals ±1 (Lean: `QOU.BringsSurface.CanonicalKoszulQIntegerNoGo.diff_ne_monomial`,
lean-direct exit 0, axioms propext, Classical.choice, Quot.sound). Since the Koszul sequence forces
ch(Sym² H⁰(K)) − ch(H⁰(2K)) = ch⟨Q⟩, a single monomial, no grading gives both characters at once.
Stronger, and not needing exactness: no grading of a 4-dimensional space has ch(Sym²) = [10]_q.
The ten exponents of [10]_q are −9, −7, …, 9, each once. The weights would then satisfy 2w₁ = −9, 2w₄ = 9,
w₁ + w₂ = −7, so w = (−9/2, −5/2, w₃, 9/2); the sum −5 is 2w₂, so w₁ + w₃ = −3 and w₃ = 3/2, and then
w₁ + w₄ = 0 is even, which is not an exponent of [10]_q. The same holds for the geometric {10}_q =
1 + q + … + q⁹: its largest exponent 9 would be 2w₄, so w₄ = 9/2, while its smallest 0 = 2w₁ makes w₁ an
integer, and w₁ + w₄ would not be an integer. An exhaustive search over half-integer weights in [−9/2, 9/2]
confirms both (0 solutions each).

**C3 — quantum-matrix torus.** H⁰(K) = V₁/₂ ⊠ V₁/₂ (weights 2, 0, 0, −2), the quadric ad − bc has weight 0:
ch(Sym²) = [3]_q² + 1, ch(H⁰(2K)) = [3]_q². At q₀ = 1.1099785827513808: 10.26415 and 9.26415;
q · ch(H⁰(2K)) · ch(Sym²) = 105.5463, against q[9][10] = 136.8232.

**C4 — principal grading.** ch(H⁰(K)) = [4]_q gives ch(Sym²) = [7]_q + [3]_q (10.669 at q₀), which has no
invariant quadric (Sym² V₃/₂ = V₃ ⊕ V₁), so the quadric is at best a weight vector of weight w; then
ch(H⁰(2K)) = [7]_q + [3]_q − q^w, never [9]_q (by C2). Values of q · ch(H⁰(2K)) · ch(Sym²) at q₀ for
w = 6, 4, …, −6: 104.20, 108.37, 111.76, 114.50, 116.74, 118.55, 120.02.

## 3. Verdict and scope

**No-go, for every grading.** Within rule R — the q-version of a dimension is a graded character — Bring's
degree-two Koszul data cannot give [9]_q and [10]_q: not both at once for any grading compatible with the
sequence (Lean), and not even [10]_q for Sym² alone, in either q-integer convention. What survives is the
classical coincidence the lead pointed at: 3g − 3 = 2g + 1 and g(g+1)/2 = 2g + 2 both hold exactly at
g = 4, so the dimensions 9 and 10 of H⁰(2K) and Sym² H⁰(K) equal the crossing numbers of T(2,9) and T(3,5).
That is an equality of integers with no rule behind it here; it does not produce the q-integers, the
numerator q, or the division.

**Not covered.** A q-version that is not a graded character (for example a quantum dimension in a braided
category in which H⁰(K) is a non-trivial object, or a q-deformed canonical ring that is not a graded
vector space with a torus action). The quantum-matrix cone of prop:aether-classical-limit-canonical-ring is
the natural place to try the first; its classical torus (C3) does not give [9] and [10].

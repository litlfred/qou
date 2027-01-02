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

# Preregistration: coloured strands and the −12 (2026-12-26, bean qou-694w)

Follows `computations/probes/proton_trace_class`. Owner, 2026-12-26: "Use all strands". Written and committed
before the script. Scope (a). Nothing is wired.

Strands carry the N-dimensional representation of U_q(sl₂) (N = 2 is the uncoloured case).

## Part A (exact, no measurement): coloured constants

For three strands of the same colour N, the traces of the braid group action are the combinations of the
block characters χ_J, one for each summand J of the tensor cube. Words: proton `(σ₁σ₂⁻¹)³`, figure-eight
`(σ₁σ₂⁻¹)²`, electron `σ₁σ₂σ₁`, muon `σ₁⁴σ₂⁻¹`, tau `σ₁²σ₂⁻¹σ₁σ₂⁻¹` and `σ₁⁶σ₂⁻¹`. For N = 2 and N = 3:

- A1. Rank of the character table on the lepton words, on the lepton words with the figure-eight, and with the
  proton word added. A trace that vanishes on the first set and not on the proton exists over Q(q) exactly
  when the proton row is independent of the others.
- A2. If it exists for the figure-eight alone: can the proton value be a nonzero constant with weights in
  Z[q, q⁻¹] localised at the quantum integers? The test is whether some value of q other than 0 and the roots
  of unity makes the proton row a combination of the figure-eight row. If one exists, the answer is no.

**Reported either way.** Known: for N = 2 the answers are "independent" and "no" (golden point). For N = 3
I expect more freedom, so that A2 may turn to "yes".

## Part B (comparison): coloured Borromean candidates

Replace `tr_M(V³)` by the normalised coloured Jones polynomial of the Borromean rings with colours
(N₁, N₂, N₃) (Habiro's formula), drop the constant, keep `2 v s/ħ²`. All triples 2 ≤ N₁ ≤ N₂ ≤ N₃ ≤ 6:
**35 candidates**, no free parameter beyond the listed colours. Pin, target and pass line as in
`proton_trace_class`: q₀ from the fine-structure constant, CODATA 2022, 1 ppm.

**Known before the run.** By hand, the leading term gives a value within about 0.05 % of the target for (2,2,4),
and larger misses for (2,2,3) and (2,3,3). I expect no candidate to pass at 1 ppm. Nothing in the corpus selects a
colour triple, so a near miss is a look-elsewhere effect of 35 trials and is not evidence.

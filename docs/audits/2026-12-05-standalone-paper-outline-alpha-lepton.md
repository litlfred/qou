# Outline: standalone paper on the α_EM / charged-lepton chain (draft, doc only)

**Date:** 2026-12-05 · **Companion:** `2026-12-05-outside-review-alpha-lepton-standalone-paper.md`
**Status:** outline for the owner's review. No production row, content block or Lean file changes.
Working title: *A one-parameter braided-trace family for α_EM and the charged-lepton masses:
algebra, conditional formulas, and an honest comparison.* 12–15 pages.

## Rules the paper keeps

- Proof statements contain no measured value. Every comparison is in a separate section and in the
  Python script, never inside a theorem or Lean statement.
- Labels follow the corpus: Proved / Derived / Conditional / Selected / Reading. Nothing is
  promoted by this paper.
- Priority is credited: Koide, Foot, Brannen, Sumino for Q = 2/3; Eddington, Wyler for
  numerical α formulas (to be checked against the sources before submission).

## Sections

1. **Introduction.** What is claimed, in one paragraph: a conditional structure result and a
   numerical coincidence at one pin. What is not claimed: zero-fit, a derivation of α, a new
   m_τ prediction.
2. **Algebra (Proved).** Quantum integers; `∑[2m]_q = P_N`, parabolic index, Sym² identity for
   every N; rank-2 fibre from unitarity (cited premises named); Temperley–Lieb collapse of
   three-row weights at convention D.
3. **Koide (Proved algebra, named choice, negative first).** Q = n²/(3(n²−2)), equal to 2/3 at
   n = 2. The twisted Markov trace gives Q(q₀) = 0.659538 and is excluded. The untwisted
   open-strand trace gives 2/3. State plainly that the untwisted trace was isolated after the
   twisted one failed, and that the premise is the traciality of the generation weight.
4. **The formula for α (Conditional).** Form B and Form C, every choice listed: index 9,
   prefactor q, `2/(3π)`, `H = [2]_q/(8π)`, `−h²`, and the two-loop Bloch defect. Include the
   family result that α's index and the meson's index are two values of one family.
5. **Hopf-electron shells (Proved for the defined family).** `2l+1`, `Δl = ±1`, `(−1)^m`, stated
   as properties of the chosen words `e_n`.
6. **Comparison, kept apart from the proofs.**
   - How q₀ is fixed: `2·Vol(4₁)·F_Bor(q)/ℏ_q² − 12 = m_p/m_e`. **The integer 12 is not derived**;
     list the failed routes.
   - α⁻¹: −0.365 ppb (−2.4σ) Form B, −0.024 ppb (−0.16σ) Form C at the proton pin.
   - **Proton versus muon pin:** at the muon pin α⁻¹ is +79 ppb (+515σ) off, and m_μ is +211 ppb
     (+9.7σ) off at the proton pin. One disagreement, stated in the abstract.
   - m_τ/m_e: Koide's relation fed two masses, +61 ppm, which is Koide's own residual.
   - v: −29 ppb is 0.11σ because σ(v) = 256 ppb, so weak evidence.
   - Look-elsewhere: the count of formula alternatives tried is not recorded; say so.
7. **Discussion and limits.** What would falsify it; what would close the 12 and the pin
   disagreement; what the owner has ruled and what remains a choice.

## Minimal verification repo

- Lean: `ParabolicPairFamily`, `KoideFibreDimension`, `KoideFiniteQSectorDriftExclusion`,
  `OpenStrandTraceUniqueness`, `KoideIdempotentRankProtectionAndWhiteheadBridge`,
  `ConventionD…ThreeRows`, `TwoComponentSeifertOrbitalAndSpinStats`, with their import cone;
  `#print axioms` for each in CI.
- Python: one `mpmath` file taking `m_e`, `m_p/m_e`, and the integers (9, 10, 12) and printing the
  table of §6, plus the muon-pin variant. No Lean statement imports it.
- README: every named choice with an ID and its label.

## Open before drafting prose

1. Whether the paper may use the word "Derived" for m_τ's Q = 2/3 given the selection history
   (owner call).
2. Verify all literature items against the sources (not re-fetched in this session).
3. A recorded count of the α formulas tried, if one can be reconstructed from beans and audits.

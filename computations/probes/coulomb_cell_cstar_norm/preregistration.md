# Preregistration: the Coulomb cell c as a C*-norm of one γγ vertex

**Date:** 2026-12-03, written before any computation in this directory.
**Thread:** "Derive the Coulomb cell radius c". **Follows:** #11007, #11013, #11015.

## Question

On main, c = q₀² is a Conditional row on `CellFibreSteps`. The γγ rule forces the count (one vertex
V = σᵢσᵢ₊₁⁻¹, two letters, PR #11013). The value rests on the owner's 2026-12-03 ruling that a
length uses unsigned holonomy (q per crossing). This probe asks whether the corpus itself supplies a
canonical "unsigned" quantity: the C*-norm of H_n(q) at real q > 1, where σᵢ* = σᵢ and the
irreducibles are Young's seminormal orthogonal (symmetric) form.

## Predictions (stated before computing)

- **P1.** ‖σᵢ‖ = ‖σᵢ⁻¹‖ = q in every irrep of H₃(q) where they act nontrivially, for q > 1. So
  "q per crossing, whatever the sign" is the C*-norm of one letter, not a choice.
- **P2.** The spectral radius of V is 1 in every irrep of H₃(q) at q₀ (trivial and sign: V ↦ 1;
  the (2,1) block has trace −(1+h²), det 1, and 1+h² < 2 at q₀, so V is elliptic there).
  So every *spectral* (signed, trace-type) length of V is 1, i.e. c = 1.
- **P3.** ‖V‖ (C*-norm) lies strictly between 1 and q², because the top singular vector of σᵢ is
  not the top singular vector of σᵢ₊₁⁻¹. No numeric value is predicted.

## Reading, fixed in advance

- If P1–P3 hold, the C*-structure gives three canonical numbers for one vertex: 1 (spectral),
  ‖V‖ (norm of the composite), q² (sum of letter log-norms, i.e. path length). The owner's
  "unsigned" ruling is then the path-length reading, and the open part narrows to
  "path length versus displacement". That is a reduction, not a derivation of c.
- No measured value enters any statement. The mirror-pair comparison, if run, is labelled
  comparison only and does not choose between the three.
- If P1 fails, the C*-route does not support the unsigned rule and that is reported.

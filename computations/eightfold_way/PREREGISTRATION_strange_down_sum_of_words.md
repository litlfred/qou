# Preregistration: strange/down ratio from a quark built as a sum of words

Date: 2026-12-11. Thread "Settle the kaon-pion ratio status". Bean qou-mk34. PR #13431.

## Question

Every route for m_K²/m_π² = [3]_q[4]_q reduces to μ_s/μ_d = 2[3][4] − 1, which is 23 at q = 1
(audit `docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md` §4–§6). No single braid word
under the trace mass gives it (§6). This probe asks whether a quark built as a sum of words gives it.

## Rule, fixed before evaluation

The sum must be forced by structure, as the photon's is, and must not be chosen to reach 23.
Free coefficients are not allowed: with free coefficients any value can be reached, which is fitting.

* **Rule R1 (subword expansion, unit coefficients).** A particle with word w = g₁⋯g_L is assigned
  the element ∏ᵢ (1 + gᵢ) of the Hecke algebra, the sum of all ordered subwords of w with
  coefficient 1. This is the photon's pattern 1 + σ₀ + σ₁ + σ₀σ₁ with every φ set to 1.
* **Mass.** The trace mass of `def:mass-identity`, extended linearly (the trace is linear).
* **Words.** The corpus quark reading: generation k has word part descending from the lepton link
  T(2,2k), i.e. σ₁^{2k} on two strands; d is generation 1, s is generation 2. Both share the
  weight line, so the weight part cancels in μ_s/μ_d.
* **Evaluation point.** q = 1 only. A route that fails at q = 1 fails for the exact ratio.
* **Pass criterion.** μ_s/μ_d at q = 1 equals 23. Anything else is a scope-(a) negative.
  No measured value is used and no alternative is chosen by its miss.

The result goes in the Lean file `QOU/EightfoldWay/StrangeDownRatioSumOfWords.lean` and audit §7.

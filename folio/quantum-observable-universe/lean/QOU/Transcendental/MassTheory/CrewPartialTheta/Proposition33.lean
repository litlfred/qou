import QOU.Transcendental.MassTheory.CrewPartialTheta.Proposition33.ExpansionOfOdd

/-!
# Partial theta series of torus knots: Proposition 3.3

-- Ref: [crew-fantini-goswami-osburn-wheeler2023] S. Crew, A. Fantini, A. Goswami, R. Osburn,
-- C. Wheeler, *Resurgence and partial theta series*, arXiv:2304.07001v3, Proposition 3.3.

An integer `k` which `s` and `t` do not divide is `±(n't ± m's)` modulo `2st` for one pair
`(n', m')` in `𝒟(s,t)`, so the sum has one term. The source counts the residues; here the pair is
constructed.

Archimedean step: T2 ftilde_chi_expansion
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- **Proposition 3.3** of S. Crew, A. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence and
partial theta series*: for coprime `s`, `t` and every integer `k`,
`χ̃_{s,t}^{(n,m)}(k) = -√(st/8) Σ S_{n,m}^{n',m'} χ_{s,t}^{(n',m')}(k)`, with the sum over
`(n', m')` in `𝒟(s,t)`. Here `𝒟(s,t)` is `𝒟₁(s,t)` for odd `s` and `𝒟₂(s,t)` for odd `t`; if both
are odd, the formula holds for either choice, as in the source. It holds for all `n` and `m`.

Cited result: arxiv-2304.07001v3#proposition:3.3 -/
theorem ftilde_chi_expansion (hst : s.Coprime t) (hs : 0 < s) (ht : 0 < t) (k : ℤ) :
    (Odd s → ftilde (2 * s * t) ((n * t - m * s : ℤ).natAbs) (n * t + m * s) k =
      -(Real.sqrt (s * t / 8) : ℂ) *
        ∑ p ∈ pairs₁ s t, smat s t (n, m) p * chi ℂ s t p.1 p.2 k) ∧
    (Odd t → ftilde (2 * s * t) ((n * t - m * s : ℤ).natAbs) (n * t + m * s) k =
      -(Real.sqrt (s * t / 8) : ℂ) *
        ∑ p ∈ pairs₂ s t, smat s t (n, m) p * chi ℂ s t p.1 p.2 k) := by
  refine ⟨fun h => (ftilde_chi hs ht k).trans (expansion_of_odd hst h ht k), fun h => ?_⟩
  rw [ftilde_chi hs ht k, mul_comm (sin _), expansion_of_odd hst.symm h hs k, sum_pairs₂,
    mul_comm (t : ℝ) s]
  congr 1
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [chi_swap, smat, smat, mul_comm (t : ℝ) s, Prod.fst_swap, Prod.snd_swap,
    show m * p.2 + n * p.1 + 1 = n * p.1 + m * p.2 + 1 by ring]
  ring

end QOU.MassTheory.CrewPartialTheta

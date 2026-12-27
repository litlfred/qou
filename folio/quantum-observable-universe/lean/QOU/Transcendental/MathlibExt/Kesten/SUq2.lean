import CompactQuantumMetrics.OqSU2CompactQuantumGroup
import QOU.Transcendental.CompactQuantumMetrics.OqSU2PeterWeylL2
import QOU.Transcendental.MathlibExt.Kesten.Banica

/-!
# `SU_q(2)` over the complex numbers

For real `q ≠ 0, ±1` (`GenericReal`) the algebra `O_q(SU(2))` over `ℂ`, with the conjugate-linear star of
`CompactQuantumMetrics.OqSU2ConjugateStar`, is a compact quantum group (`suq2`). This file only takes the square roots `len n i` of the
norms in `ℝ`. The construction, the fusion graph (the half-line) and coamenability are in
`CompactQuantumMetrics.OqSU2CompactQuantumGroup`, over a commutative ring and an archimedean ordered commutative ring.

`suq2_norm`: the fusion graph of `U^1` has norm `2`.

Archimedean step: T3 suq2_norm

-- Ref: [woronowicz1987]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false

namespace MathlibExt.SUq2

open Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.AlgebraicSubstrate.OqSU2.CompactQuantumGroup

variable (Q : GenericReal)

/-- The parameter `q` and the lengths `√m_i` in `ℂ`. -/
noncomputable def param : Param ℂ where
  q := Units.map (algebraMap ℝ ℂ : ℝ →* ℂ) Q.q
  star_q := Complex.conj_ofReal _
  generic n hn := by
    have := (Q.generic n hn).map (algebraMap ℝ ℂ)
    rwa [map_sub, map_pow, map_one] at this
  len n i := Units.map (algebraMap ℝ ℂ : ℝ →* ℂ) (len Q n i)
  star_len n i := Complex.conj_ofReal _
  len_sq n i hi := by
    have h : ((len Q n i * len Q n i : ℝˣ) : ℝ) = norm Q.q n i := by
      rw [len, dif_pos hi, Units.val_mul, Units.val_mk0, Real.mul_self_sqrt (norm_pos Q.q hi).le]
    have h1 : norm (Units.map (algebraMap ℝ ℂ : ℝ →* ℂ) Q.q) n i = algebraMap ℝ ℂ (norm Q.q n i) := by
      simp only [SpinCorep.norm, step, jk, map_prod, map_mul, map_pow, map_sum, ← map_inv]
      rfl
    rw [h1, ← h, ← map_mul]; rfl

/-- **`SU_q(2)` as a compact quantum group**, for real `q ≠ 0, ±1`. -/
noncomputable def suq2 : CompactQuantumGroup.{0, 0, 0} (OqSU2 ℂ (param Q).q) :=
  positive (param Q) (q := Q.q) Q.generic rfl fun z hz => by
    rw [CompactQuantumGroup.normSq_eq]; exact pow_pos (norm_pos_iff.2 hz) 2

/-- The fusion graph of the fundamental corepresentation has norm `2`, its dimension. -/
theorem suq2_norm (𝕜 : Type*) [RCLike 𝕜] :
    ‖((suq2 Q).fusionGraph (u := spin (param Q) 1) (star_character (param Q))).l2op 𝕜‖ = 2 := by
  rw [((suq2 Q).banica 𝕜 (generates (param Q)) (star_character (param Q))).1 (coamenable (param Q) _ _ _)]
  simp

end MathlibExt.SUq2

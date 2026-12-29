import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th4Eq

/-!
# Theta nullvalues: `th2_eq`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th2_eq`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem th2_eq {τ : ℂ} (h : 0 < τ.im) : th2 τ = 2 * cexp (π * I * τ / 4) * serU (nome τ) := by
  have h1 : HasSum (fun n : ℕ => nome τ ^ (n * (n + 1))) (serU (nome τ)) := by
    refine Summable.hasSum ?_
    refine Summable.of_norm_bounded (summable_geometric_of_lt_one (norm_nonneg _)
      (norm_nome_lt h)) fun n => ?_
    rw [norm_pow]
    exact pow_le_pow_of_le_one (norm_nonneg _) (norm_nome_lt h).le
      (Nat.le_mul_of_pos_right n (by omega))
  have h2 : HasSum (fun n : ℤ => jacobiTheta₂_term n (τ / 2) τ)
      (serU (nome τ) + serU (nome τ)) := by
    refine HasSum.of_nat_of_neg_add_one (h1.congr_fun fun n => ?_) (h1.congr_fun fun n => ?_)
    · rw [jacobiTheta₂_term, nome, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    · rw [jacobiTheta₂_term, nome, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [th2, show jacobiTheta₂ (τ / 2) τ = _ from h2.tsum_eq]; ring

end

end MathlibExt.SingularModuli

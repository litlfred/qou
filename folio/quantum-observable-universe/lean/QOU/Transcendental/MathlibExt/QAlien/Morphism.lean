import QOU.Transcendental.MathlibExt.QAlien.Morphism.IsMorphismDegEq

/-!
# Morphisms respect the filtration by the slopes

Archimedean step: T1 IsMorphism.up
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- **Functoriality of the slope filtration.** A morphism is block triangular. -/
theorem IsMorphism.up {q : ℂ} (hq : 1 < ‖q‖) {f : ℂ → A.E →L[ℂ] B.E} (hf : IsMorphism q A B f) :
    ∀ z, z ≠ 0 → Up A.σ B.σ 0 (f z) := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  obtain ⟨a, ha⟩ := A.σ.s.bddBelow
  obtain ⟨b, hb⟩ := B.σ.s.bddAbove
  have hbase : ∀ z, Up A.σ B.σ (-((b - a).toNat : ℤ)) (f z) := fun z μ ν hν x => by
    by_cases hμ : μ ∈ B.σ.s
    · by_cases hν' : ν ∈ A.σ.s
      · have h1 := ha hν'
        have h2 := hb hμ
        have h3 := Int.self_le_toNat (b - a)
        exfalso; linarith
      · rw [A.σ.P_eq_zero hν', ContinuousLinearMap.zero_apply, map_zero, map_zero]
    · rw [B.σ.P_eq_zero hμ, ContinuousLinearMap.zero_apply]
  have key : ∀ n : ℕ, (∀ z, z ≠ 0 → Up A.σ B.σ (-(n : ℤ)) (f z)) →
      ∀ z, z ≠ 0 → Up A.σ B.σ 0 (f z) := fun n => by
    induction n with
    | zero => intro h; simpa using h
    | succ n ih =>
      intro h
      refine ih fun z hz => ?_
      have h0 : deg A.σ B.σ (-((n + 1 : ℕ) : ℤ)) (f z) = 0 := by
        refine raising_eq_zero hq n.succ_ne_zero (mero_deg hf.mero _) (fun z hz => ?_) hz
        rw [← hf.deg_eq hq0 h hz, smul_smul, ← zpow_natCast, ← zpow_add₀ hz, add_neg_cancel,
          zpow_zero, one_smul]
      have h1 := (h z hz).sub_deg
      rw [h0, sub_zero] at h1
      exact h1.mono (by push_cast; linarith)
  exact key _ fun z _ => hbase z

end QModule

end MathlibExt.QAlien

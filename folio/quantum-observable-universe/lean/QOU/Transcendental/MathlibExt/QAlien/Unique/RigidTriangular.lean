import QOU.Transcendental.MathlibExt.QAlien.Unique.DegComp

/-!
# Uniqueness of strictly triangular solutions: `rigid_triangular`

A step of `Unique`.

Archimedean step: T1 rigid_triangular
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- A strictly triangular holomorphic solution of `T(q z) A₀(c) = (B₀(c) + W(z)) T(z)` vanishes if
`c` is not resonant. -/
theorem rigid_triangular {q c : ℂ} (hq : q ≠ 0) (hc : c ≠ 0) (hr : NonResonant q c A B)
    {T : ℂ → A.E →L[ℂ] B.E} {K : ℂ → B.E →L[ℂ] B.E} (hT : DifferentiableOn ℂ T {0}ᶜ)
    (hup : ∀ z, z ≠ 0 → Up A.σ B.σ 1 (T z)) (hK : ∀ z, Up B.σ B.σ 1 (K z))
    (he : ∀ z, z ≠ 0 → (T (q * z)).comp (A.gr c) = (B.gr c + K z).comp (T z)) {z : ℂ}
    (hz : z ≠ 0) : T z = 0 := by
  have key : ∀ k : ℕ, ∀ z, z ≠ 0 → Up A.σ B.σ (k + 1) (T z) := by
    intro k
    induction k with
    | zero => simpa using hup
    | succ k ih =>
      have hd : ∀ z, z ≠ 0 → deg A.σ B.σ (k + 1) (T z) = 0 := fun z hz => by
        refine rigid hq hc hr (holo_deg hT _) (fun z => (Up.deg _ _).mono (by linarith))
          (fun z hz => ?_) hz
        have h1 : ∀ X : A.E →L[ℂ] B.E, deg A.σ B.σ (k + 1) (X.comp (A.gr c)) =
            (deg A.σ B.σ (k + 1) X).comp (A.gr c) := fun X =>
          deg_comp (b := ContinuousLinearMap.id ℂ _) (gr_apply_P c) (fun _ _ => rfl) _ X
        have h2 : ∀ X : A.E →L[ℂ] B.E, deg A.σ B.σ (k + 1) ((B.gr c).comp X) =
            (B.gr c).comp (deg A.σ B.σ (k + 1) X) := fun X =>
          deg_comp (a := ContinuousLinearMap.id ℂ _) (fun _ _ => rfl) (gr_apply_P c) _ X
        rw [← h1, ← h2, he z hz, ContinuousLinearMap.add_comp]
        refine ext_blk A.σ B.σ fun μ ν x => ?_
        rw [blk_deg, blk_deg]
        split_ifs with h
        · rw [ContinuousLinearMap.add_apply, map_add,
            ((hK z).comp (ih z hz)) μ ν (by linarith) x, add_zero]
        · rfl
      intro z hz
      have h3 := (ih z hz).sub_deg
      rw [hd z hz, sub_zero] at h3
      exact_mod_cast h3
  obtain ⟨N, hN⟩ := exists_height A.σ B.σ
  exact hN _ ((key N z hz).mono (by linarith))

end QModule

end MathlibExt.QAlien

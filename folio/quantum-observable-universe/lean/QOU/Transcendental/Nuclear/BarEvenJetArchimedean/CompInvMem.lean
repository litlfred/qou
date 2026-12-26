import QOU.Transcendental.Nuclear.BarEvenJetArchimedean
import QOU.Nuclear.BarEvenJet
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BarEvenJetArchimedean`, step 2 of 3: `comp_inv_mem`

Split from `QOU.Transcendental.Nuclear.BarEvenJetArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 comp_inv_mem
-/


namespace QOU.QBeta.BarEvenJet

open DualNumber TrivSqZeroExt


theorem comp_inv_mem {f : ℝ → ℝ} (hf : f ∈ diffAtOne) : (fun x => f x⁻¹) ∈ diffAtOne := by
  show DifferentiableAt ℝ (fun x => f x⁻¹) 1
  have hf1 : DifferentiableAt ℝ f ((1 : ℝ)⁻¹) := by rw [inv_one]; exact hf
  exact hf1.comp (1 : ℝ) hasDerivAt_inv_one.differentiableAt

/-- The bar involution `f ↦ f ∘ (·)⁻¹` on `diffAtOne`. -/
noncomputable def realBar : diffAtOne →+* diffAtOne where
  toFun f := ⟨fun x => f.1 x⁻¹, comp_inv_mem f.2⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The first-order jet `f ↦ f(1) + f'(1) ε`. -/
noncomputable def realJet : diffAtOne →+* DualNumber ℝ where
  toFun f := (f.1 1, deriv f.1 1)
  map_one' := by
    ext
    · rfl
    · show deriv (fun _ : ℝ => (1 : ℝ)) 1 = 0
      simp
  map_mul' f g := by
    ext
    · simp [TrivSqZeroExt.fst_mul]
    · simp only [DualNumber.snd_mul, TrivSqZeroExt.fst_mk, TrivSqZeroExt.snd_mk]
      show deriv (fun x => f.1 x * g.1 x) 1 = _
      have h : HasDerivAt (fun x => f.1 x * g.1 x)
          (deriv f.1 1 * g.1 1 + f.1 1 * deriv g.1 1) 1 :=
        (f.2.hasDerivAt).mul (g.2.hasDerivAt)
      rw [h.deriv]
      ring
  map_zero' := by
    ext
    · rfl
    · show deriv (fun _ : ℝ => (0 : ℝ)) 1 = 0
      simp
  map_add' f g := by
    ext
    · rfl
    · show deriv (fun x => f.1 x + g.1 x) 1 = deriv f.1 1 + deriv g.1 1
      have h : HasDerivAt (fun x => f.1 x + g.1 x) (deriv f.1 1 + deriv g.1 1) 1 :=
        HasDerivAt.add f.2.hasDerivAt g.2.hasDerivAt
      exact h.deriv

/-- **The real instance.** -/
noncomputable def realFixedPointJet : FixedPointJet diffAtOne ℝ where
  ι := realBar
  jet := realJet
  jet_ι f := by
    ext
    · show f.1 (1 : ℝ)⁻¹ = f.1 1
      rw [inv_one]
    · show deriv (fun x => f.1 x⁻¹) 1 = -deriv f.1 1
      have hf1 : HasDerivAt f.1 (deriv f.1 1) ((1 : ℝ)⁻¹) := by
        rw [inv_one]; exact f.2.hasDerivAt
      have := (hf1.comp (1 : ℝ) hasDerivAt_inv_one).deriv
      first | exact this | simpa [Function.comp_def] using this | (convert this using 2 <;> simp [Function.comp_def])


end QOU.QBeta.BarEvenJet

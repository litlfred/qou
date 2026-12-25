import QOU.Transcendental.MathlibExt.CompactSurface.Differential.DFMeromorphic

/-!
# The quotient of a holomorphic 1-form by `dF`: `order_dF`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 order_dF
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- **The order of `dF`**: `ord F - 1` at a pole, and `ord (F - c) - 1` where `F` has the
value `c`. -/
theorem order_dF {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (x : X.X) :
    ∃ m : ℤ, meromorphicOrderAt (dF F x) (chartAt ℂ x x) = m ∧
      ((ord x F < 0 ∧ m = ord x F - 1) ∨
        ∃ c : ℂ, Near (ord x) 1 (F - algebraMap ℂ _ c) ∧ m = ord x (F - algebraMap ℂ _ c) - 1) := by
  have hF0 : F ≠ 0 := fun h => hF ⟨0, by rw [map_zero, h]⟩
  rcases lt_or_ge (ord x F) 0 with h | h
  · refine ⟨_, ?_, .inl ⟨h, rfl⟩⟩
    exact order_deriv (regular_mem F x) h.ne (ordAt_eq_of_mk (mk_regular F) hF0 x)
  · obtain ⟨c, hc⟩ := hasValues x F (.inr h)
    have h0 : F - algebraMap ℂ _ c ≠ 0 := fun h0 => hF ⟨c, (sub_eq_zero.1 h0).symm⟩
    have h1 := hc.resolve_left h0
    refine ⟨_, ?_, .inr ⟨c, hc, rfl⟩⟩
    set f : merFun X.X := ⟨regular F, regular_mem F⟩ - algebraMap ℂ (merFun X.X) c with hf
    have h2 : mk f = F - algebraMap ℂ _ c := by rw [hf, map_sub, mk_regular, mk.commutes]
    have h3 := order_deriv (f.2 x) (by omega) (ordAt_eq_of_mk h2 h0 x)
    have h4 : deriv (fun w => (f : X.X → ℂ) ((chartAt ℂ x).symm w)) = dF F x := by
      funext w
      exact deriv_sub_const (f := inChart (regular F) x) c
    rwa [h4] at h3

end CompactSurface

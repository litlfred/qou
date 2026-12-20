import QOU.Transcendental.MathlibExt.CechChernClassH2.IsRealLiftConjLift
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 5 of 11: `chernClass_conj`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chernClass_conj
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

variable (s : ∀ i, (contPresheaf X (Multiplicative ℝ)).obj (op (U i)))

variable (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (hγ' : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    γ'.ev i j a b = (expExtension X).π.app (op T)
        ((contPresheaf X (Multiplicative ℝ)).map a.op (s i)) * γ.ev i j a b *
      ((expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map b.op (s j)))⁻¹)

include hγ' in
/-- **Gauge invariance of `c₁` at cochain level.** Conjugating `γ` by
`h = exp(i s)` and its lift by `s` leaves the Chern 2-cochain unchanged. -/
theorem chernClass_conj :
    chernClass γ' (conjLift ξ s) (isRealLift_conjLift γ ξ hξ s γ' hγ') =
      chernClass γ ξ hξ := by
  ext i j k T a b c
  apply (expExtension X).injective (op T)
  have e1 := (expExtension X).obstruction_spec γ' (conjLift ξ s)
    (isRealLift_conjLift γ ξ hξ s γ' hγ') i j k a b c
  have e2 := (expExtension X).obstruction_spec γ ξ hξ i j k a b c
  rw [← mul_inv_eq_iff_eq_mul] at e1 e2
  change _ = (expExtension X).ι.app (op T) ((expExtension X).obstruction γ' (conjLift ξ s)
    (isRealLift_conjLift γ ξ hξ s γ' hγ') |>.ev i j k a b c) at e1
  change (expExtension X).ι.app (op T) ((expExtension X).obstruction γ' (conjLift ξ s)
    (isRealLift_conjLift γ ξ hξ s γ' hγ') |>.ev i j k a b c) =
    (expExtension X).ι.app (op T) ((expExtension X).obstruction γ ξ hξ |>.ev i j k a b c)
  rw [← e1, ← e2]
  letI : CommGroup ((contPresheaf X (Multiplicative ℝ)).obj (op T)) :=
    { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
  simp only [conjLift]
  set Si := (contPresheaf X (Multiplicative ℝ)).map a.op (s i)
  set Sj := (contPresheaf X (Multiplicative ℝ)).map b.op (s j)
  set Sk := (contPresheaf X (Multiplicative ℝ)).map c.op (s k)
  calc Si * ξ.ev i j a b * Sj⁻¹ * (Sj * ξ.ev j k b c * Sk⁻¹) * (Si * ξ.ev i k a c * Sk⁻¹)⁻¹
      = ξ.ev i j a b * ξ.ev j k b c * (ξ.ev i k a c)⁻¹ * ((Si * Si⁻¹) * (Sj * Sj⁻¹) * (Sk * Sk⁻¹)) := by
        rw [mul_inv, mul_inv, inv_inv]; ac_rfl
    _ = ξ.ev i j a b * ξ.ev j k b c * (ξ.ev i k a c)⁻¹ := by simp

end Cech

end CentralExtension

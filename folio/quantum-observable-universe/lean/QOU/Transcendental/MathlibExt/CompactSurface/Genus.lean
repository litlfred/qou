import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace
import QOU.Transcendental.MathlibExt.CompactSurface.Places
import QOU.MathlibExt.RiemannHurwitz.CoordinateDifferential

/-!
# The two genera agree

`genus_eq`: the dimension of the space of holomorphic 1-forms is the genus of the field of
meromorphic functions, defined by divisors.

Archimedean step: T3 genus_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section field

variable [Algebra (Polynomial ℂ) (Mero X.X)] [Algebra (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower (Polynomial ℂ) (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower ℂ (Polynomial ℂ) (Mero X.X)]
  [IsScalarTower ℂ (RatFunc ℂ) (Mero X.X)] [FiniteDimensional (RatFunc ℂ) (Mero X.X)]
  [Algebra.IsSeparable (RatFunc ℂ) (Mero X.X)]

/-- The coordinate is transcendental. -/
theorem coordinate_not_const {k E : Type*} [Field k] [Field E] [Algebra k E]
    [Algebra (Polynomial k) E] [Algebra (RatFunc k) E] [IsScalarTower (Polynomial k) (RatFunc k) E]
    [IsScalarTower k (Polynomial k) E] :
    algebraMap (Polynomial k) E Polynomial.X ∉ Set.range (algebraMap k E) := by
  rintro ⟨c, hc⟩
  rw [IsScalarTower.algebraMap_apply k (Polynomial k) E] at hc
  have h1 : Function.Injective (algebraMap (Polynomial k) E) := by
    rw [IsScalarTower.algebraMap_eq (Polynomial k) (RatFunc k) E]
    exact (algebraMap (RatFunc k) E).injective.comp (IsFractionRing.injective _ _)
  exact Polynomial.X_ne_C c (h1 hc).symm

/-- **The genus of the surface is the genus of its function field.** -/
theorem genus_eq : QOU.BringsSurface.ReyesCaroccaCorrected.genus X =
    RiemannRoch.genus ℂ (Mero X.X) := by
  have hF := coordinate_not_const (k := ℂ) (E := Mero X.X)
  obtain ⟨δ, h1, h2, h3⟩ := coordinate_divisor (k := ℂ) (F := Mero X.X)
  rw [genus_eq_finrank hF, ← h1]
  have h4 : dSpace (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X) = L ℂ (Mero X.X) δ := by
    have key : ∀ (p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X))) (x : X.X),
        pord p = ord x → meromorphicOrderAt
          (dF (algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X) x) (chartAt ℂ x x) =
            (dcoeff δ p : ℤ) := fun p x hpx => by
      obtain ⟨m, hm, h | ⟨c, hc, h⟩⟩ := order_dF hF x
      · rw [hm, h3 p (by rw [hpx]; exact h.1), hpx, h.2]
      · rw [hm, h2 p c (by rw [hpx]; exact hc), hpx, h]
    ext h
    by_cases h0 : h = 0
    · rw [h0]; exact iff_of_true (zero_mem _) (zero_mem _)
    rw [mem_L_iff_pord h0]
    constructor
    · intro hh p
      obtain ⟨x, hx⟩ := mem_curvePoints_iff_ord.1 (pord_mem_curvePoints (k := ℂ) p)
      have := (hh x _ (key p x hx)).resolve_left h0
      rwa [hx]
    · intro hh x m hm
      obtain ⟨p, hp⟩ := mem_curvePoints_iff.1 (ord_mem x)
      rw [key p x hp.symm] at hm
      have h5 : dcoeff δ p = m := by exact_mod_cast hm
      rw [← h5, hp]
      exact .inr (hh p)
  rw [h4]

end field

end CompactSurface

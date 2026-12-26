import QOU.MathlibExt.BringGenus.LowDegreeModel
import QOU.MathlibExt.BringGenus.CanonicalMap

/-!
# Bring's curve is not hyperelliptic, for every coordinate

`IsBring.finrank_L_eq_one`: let `F` be a function field over `k` with `IsBring k z`, `2 ≠ 0`,
`5 ≠ 0` and a primitive fifth root of unity in `k`, made finite and separable over `k(y)` by any
coordinate `y`. Then `l(D) = 1` for every effective divisor `D` of degree at most 2.

The canonical model (`model_canonical`, Y2) lives in the coordinate `x` of the Kummer model
`t⁵x²(x − 1) = −(x + 1)`. A copy of `F` carries that coordinate; `bring_finrank_L_eq_one` (N2)
gives the statement there, and `transfer` moves it to the given coordinate along the
correspondence of places of K5, which keeps degrees and the spaces `L(D)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain

namespace RiemannRoch

namespace Hyperelliptic

/-- A copy of a field, to carry a second coordinate. -/
def Copy (F : Type*) : Type _ := F

instance {F : Type*} [Field F] : Field (Copy F) := inferInstanceAs (Field F)

instance {k F : Type*} [CommRing k] [IsDomain k] [Field F] [Algebra k F] : Algebra k (Copy F) :=
  inferInstanceAs (Algebra k F)

/-- The copy is the same field over `k`. -/
def copyEquiv (k F : Type*) [Field k] [Field F] [Algebra k F] : Copy F ≃ₐ[k] F where
  toFun x := x
  invFun x := x
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

section transfer

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
  {F₂ : Type*} [Field F₂] [Algebra k F₂] [Algebra k[X] F₂]
  [Algebra (RatFunc k) F₂] [IsScalarTower k[X] (RatFunc k) F₂] [IsScalarTower k k[X] F₂]
  [IsScalarTower k (RatFunc k) F₂] [FiniteDimensional (RatFunc k) F₂]
  [Algebra.IsSeparable (RatFunc k) F₂]

/-- "`l(D) = 1` for every effective `D` of degree at most 2" does not depend on the coordinate. -/
theorem transfer (e : F ≃ₐ[k] F₂)
    (h : ∀ D : Divisor (chart₁ k F) (chart₂ k F), 0 ≤ D → deg k D ≤ 2 →
      Module.finrank k (L k F D) = 1)
    (D₂ : Divisor (chart₁ k F₂) (chart₂ k F₂)) (hD : 0 ≤ D₂) (hdeg : deg k D₂ ≤ 2) :
    Module.finrank k (L k F₂ D₂) = 1 := by
  obtain ⟨π, hπ⟩ := exists_place_equiv e
  set f := ((divEquiv k F₂).symm D₂).equivMapDomain π.symm with hfdef
  have hf : f.equivMapDomain π = (divEquiv k F₂).symm D₂ := by
    ext q; simp [f, Finsupp.equivMapDomain_apply]
  have hD₂ : divEquiv k F₂ (f.equivMapDomain π) = D₂ := by
    rw [hf, AddEquiv.apply_symm_apply]
  have h1 := finrank_L_congr hπ f
  have h2 := deg_congr hπ f
  rw [hD₂] at h1 h2
  rw [← h1]
  refine h _ ?_ (h2 ▸ hdeg)
  rw [dcoeff_le]
  intro p
  have h3 := (dcoeff_le.1 hD) (π p)
  have h4 : dcoeff (divEquiv k F₂ ((divEquiv k F₂).symm D₂)) (π p) =
      ((divEquiv k F₂).symm D₂) (π p) := dcoeff_divEquiv _ _
  rw [AddEquiv.apply_symm_apply] at h4
  rw [dcoeff_divEquiv, hfdef, Finsupp.equivMapDomain_apply, Equiv.symm_symm, ← h4]
  simpa [dcoeff] using h3

end transfer

/-- **Bring's curve is not hyperelliptic.** For every coordinate making an `IsBring` field `F`
finite and separable over `k(y)`, every effective divisor of degree at most 2 has `l(D) = 1`:
`F` has no function of degree 2. -/
theorem IsBring.finrank_L_eq_one {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
    [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F]
    {z : Fin 5 → F} (hz : IsBring k z) {ζ : k} (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0)
    (h5 : (5 : k) ≠ 0) (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D)
    (hdeg : deg k D ≤ 2) : Module.finrank k (L k F D) = 1 := by
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  have hmM : IsBringModel (F := Copy F) k x t := hm
  have hkM : ∀ f : Copy F, IsAlgebraic k f → f ∈ Set.range (algebraMap k (Copy F)) :=
    fun f hf => hz.closed' h2 h5 f hf
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, hX, -, -⟩ := hmM.exists_functionField hζ h2 h5
  have hm' : IsBringModel (F := Copy F) k (algebraMap k[X] (Copy F) X) t := hX ▸ hmM
  obtain ⟨W, hRR, -, hW, hLW, -⟩ := model_canonical hm' hζ h2 h5
  have hM : ∀ D : Divisor (chart₁ k (Copy F)) (chart₂ k (Copy F)), 0 ≤ D → deg k D ≤ 2 →
      Module.finrank k (L k (Copy F) D) = 1 :=
    fun D hD hdeg => bring_finrank_L_eq_one k (Copy F) hkM hm' W hRR hW (by rw [hLW]; rfl) D hD
      hdeg
  exact transfer (copyEquiv k F) hM D hD hdeg

end Hyperelliptic

end RiemannRoch

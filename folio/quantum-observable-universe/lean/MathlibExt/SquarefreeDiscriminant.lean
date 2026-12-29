import Mathlib.NumberTheory.NumberField.Discriminant.Defs
import Mathlib.RingTheory.Discriminant
import Mathlib.Algebra.Squarefree.Basic
import Mathlib.LinearAlgebra.Determinant

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A squarefree polynomial discriminant is the field discriminant

Let `f ∈ ℤ[X]` be monic and irreducible over `ℚ`, `K = ℚ[X]/(f)` with root `ξ`. If the
discriminant `d` of the power basis `1, ξ, ξ², …` is a squarefree integer, then `d` is the
discriminant of `K` and `ℤ[ξ]` is the ring of integers (`discr_eq_of_squarefree`,
`integralClosure_eq_adjoin_of_squarefree`). The proof is `d = det(P)² · d_K`, with `P` the
integer matrix of the powers of `ξ` in an integral basis.

For a cubic `X³ + aX² + bX + c` the discriminant of the power basis is
`a²b² - 4b³ - 4a³c + 18abc - 27c²` (`discr_cubic`).
-/

set_option autoImplicit false

open Polynomial Module NumberField

namespace MathlibExt.SquarefreeDiscriminant

variable (f : ℤ[X]) [hirr : Fact (Irreducible (f.map (Int.castRingHom ℚ)))]

/-- The number field `ℚ[X]/(f)`. -/
abbrev Fld : Type := AdjoinRoot (f.map (Int.castRingHom ℚ))

/-- The power basis `1, ξ, ξ², …`. -/
noncomputable abbrev pb : PowerBasis ℚ (Fld f) := AdjoinRoot.powerBasis hirr.out.ne_zero

instance : FiniteDimensional ℚ (Fld f) := (pb f).finite

instance : NumberField (Fld f) where
  to_charZero := charZero_of_injective_algebraMap (algebraMap ℚ (Fld f)).injective
  to_finiteDimensional := inferInstance

theorem isIntegral_root (hm : f.Monic) :
    IsIntegral ℤ (AdjoinRoot.root (f.map (Int.castRingHom ℚ))) := by
  refine ⟨f, hm, ?_⟩
  have h := AdjoinRoot.eval₂_root (f.map (Int.castRingHom ℚ))
  rw [eval₂_map] at h
  rw [← h]
  congr 1

/-- The powers of `ξ`, as integers of `K`. -/
noncomputable def pow (hm : f.Monic) (i : Fin (pb f).dim) : 𝓞 (Fld f) :=
  ⟨AdjoinRoot.root (f.map (Int.castRingHom ℚ)) ^ (i : ℕ), (isIntegral_root f hm).pow _⟩

theorem key (hm : f.Monic) {d : ℤ} (hd : Algebra.discr ℚ (pb f).basis = d)
    (hsq : Squarefree d) :
    discr (Fld f) = d ∧ Submodule.span ℤ (Set.range (pow f hm)) = ⊤ := by
  have hcard : Fintype.card (Free.ChooseBasisIndex ℤ (𝓞 (Fld f))) = (pb f).dim := by
    rw [← finrank_eq_card_chooseBasisIndex, RingOfIntegers.rank, (pb f).finrank]
  let e : Free.ChooseBasisIndex ℤ (𝓞 (Fld f)) ≃ Fin (pb f).dim :=
    Fintype.equivFinOfCardEq hcard
  let ω := (RingOfIntegers.basis (Fld f)).reindex e
  let ω' := (integralBasis (Fld f)).reindex e
  set P := ω.toMatrix (pow f hm)
  have hP : ω'.toMatrix (pb f).basis = P.map (algebraMap ℤ ℚ) := by
    ext i j
    change _ = algebraMap ℤ ℚ (P i j)
    simp only [Basis.toMatrix_apply, P, ω, ω']
    have h : (pb f).basis j = algebraMap (𝓞 (Fld f)) (Fld f) (pow f hm j) := by
      exact (pb f).basis_eq_pow j
    rw [Basis.repr_reindex_apply, Basis.repr_reindex_apply, h, integralBasis_repr_apply]
  have hdisc : (d : ℚ) = (P.det : ℚ) ^ 2 * (discr (Fld f) : ℚ) := by
    have h1 := Algebra.discr_of_matrix_vecMul (A := ℚ) ω' (ω'.toMatrix (pb f).basis)
    rw [Basis.toMatrix_map_vecMul, hd, hP] at h1
    rw [h1, coe_discr, show Algebra.discr ℚ ω' = Algebra.discr ℚ (integralBasis (Fld f)) from ?_]
    · congr 2
      exact (RingHom.map_det (algebraMap ℤ ℚ) P).symm
    · rw [Basis.coe_reindex, Algebra.discr_reindex]
  have hdiscZ : d = P.det ^ 2 * discr (Fld f) := by exact_mod_cast hdisc
  have hunit : IsUnit P.det := hsq P.det ⟨discr (Fld f), by rw [← sq]; exact hdiscZ⟩
  refine ⟨?_, ((Basis.is_basis_iff_det ω).mpr (by rwa [Basis.det_apply])).2⟩
  rw [hdiscZ, Int.isUnit_sq hunit, one_mul]

/-- **A squarefree power-basis discriminant is the discriminant of the field.** -/
theorem discr_eq_of_squarefree (hm : f.Monic) {d : ℤ} (hd : Algebra.discr ℚ (pb f).basis = d)
    (hsq : Squarefree d) : discr (Fld f) = d := (key f hm hd hsq).1

/-- **… and `ℤ[ξ]` is the ring of integers.** -/
theorem integralClosure_eq_adjoin_of_squarefree (hm : f.Monic) {d : ℤ}
    (hd : Algebra.discr ℚ (pb f).basis = d) (hsq : Squarefree d) :
    integralClosure ℤ (Fld f)
      = Algebra.adjoin ℤ {AdjoinRoot.root (f.map (Int.castRingHom ℚ))} := by
  refine le_antisymm (fun z hz => ?_)
    (Algebra.adjoin_le (Set.singleton_subset_iff.mpr (isIntegral_root f hm)))
  have h : (⟨z, hz⟩ : 𝓞 (Fld f)) ∈ Submodule.span ℤ (Set.range (pow f hm)) :=
    (key f hm hd hsq).2 ▸ Submodule.mem_top
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℤ).mp h
  have hz' : z = ∑ i, c i • AdjoinRoot.root (f.map (Int.castRingHom ℚ)) ^ ((i : Fin _) : ℕ) := by
    have := congrArg (algebraMap (𝓞 (Fld f)) (Fld f)) hc
    rw [map_sum] at this
    rw [show z = algebraMap (𝓞 (Fld f)) (Fld f) ⟨z, hz⟩ from rfl, ← this]
    exact Finset.sum_congr rfl fun i _ => by rw [map_zsmul]; rfl
  rw [hz']
  exact Subalgebra.sum_mem _ fun i _ => Subalgebra.zsmul_mem _
    (Subalgebra.pow_mem _ (Algebra.self_mem_adjoin_singleton ℤ _) _) _

/-! ## Cubics -/

/-- Three distinct roots of `X³ + aX² + bX + c` in a domain satisfy the Vieta relations, so the
square of their difference product is the discriminant. -/
theorem sq_diff_prod_of_roots {E : Type*} [CommRing E] [IsDomain E] {a b c x y z : E}
    (hx : x ^ 3 + a * x ^ 2 + b * x + c = 0) (hy : y ^ 3 + a * y ^ 2 + b * y + c = 0)
    (hz : z ^ 3 + a * z ^ 2 + b * z + c = 0) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    ((y - x) * (z - x) * (z - y)) ^ 2
      = a ^ 2 * b ^ 2 - 4 * b ^ 3 - 4 * a ^ 3 * c + 18 * a * b * c - 27 * c ^ 2 := by
  have h1 : x ^ 2 + x * y + y ^ 2 + a * (x + y) + b = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr hxy) (by linear_combination hx - hy)
  have h2 : x ^ 2 + x * z + z ^ 2 + a * (x + z) + b = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr hxz) (by linear_combination hx - hz)
  have h3 : x + y + z + a = 0 :=
    mul_left_cancel₀ (sub_ne_zero.mpr hyz) (by linear_combination h1 - h2)
  have ha : a = -(x + y + z) := by linear_combination h3
  have hb : b = x * y + x * z + y * z := by
    rw [ha] at h1; linear_combination h1
  have hc : c = -(x * y * z) := by
    rw [ha, hb] at hx; linear_combination hx
  rw [ha, hb, hc]; ring

theorem prod_three {E : Type*} [CommRing E] {ι : Type*} (g : ι → E) :
    ∀ (n : ℕ) (_ : n = 3) (e : Fin n ≃ ι), ∃ i j k : ι, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
      ∏ r : Fin n, ∏ s ∈ Finset.Ioi r, (g (e s) - g (e r)) ^ 2
        = ((g j - g i) * (g k - g i) * (g k - g j)) ^ 2 := by
  rintro n rfl e
  refine ⟨e 0, e 1, e 2, e.injective.ne (by decide), e.injective.ne (by decide),
    e.injective.ne (by decide), ?_⟩
  rw [Fin.prod_univ_three, show Finset.Ioi (0 : Fin 3) = {1, 2} by decide,
    show Finset.Ioi (1 : Fin 3) = {2} by decide, show Finset.Ioi (2 : Fin 3) = ∅ by decide,
    Finset.prod_pair (by decide), Finset.prod_singleton, Finset.prod_empty]
  ring

/-- **The discriminant of the power basis of a cubic.** -/
theorem discr_cubic (a b c : ℤ) (hf : f = X ^ 3 + C a * X ^ 2 + C b * X + C c) :
    Algebra.discr ℚ (pb f).basis
      = ((a ^ 2 * b ^ 2 - 4 * b ^ 3 - 4 * a ^ 3 * c + 18 * a * b * c - 27 * c ^ 2 : ℤ) : ℚ) := by
  let E := AlgebraicClosure ℚ
  have hdeg : f.natDegree = 3 := by rw [hf]; compute_degree!
  have hm : f.Monic := by rw [hf]; monicity!
  have hdim : (pb f).dim = 3 := by
    rw [AdjoinRoot.powerBasis_dim, hm.natDegree_map, hdeg]
  have hcard : Fintype.card (Fld f →ₐ[ℚ] E) = (pb f).dim := by
    rw [AlgHom.card, (pb f).finrank]
  have hgen : (pb f).gen = AdjoinRoot.root (f.map (Int.castRingHom ℚ)) :=
    AdjoinRoot.powerBasis_gen _
  have hroot : ∀ φ : Fld f →ₐ[ℚ] E,
      φ (pb f).gen ^ 3 + (a : E) * φ (pb f).gen ^ 2 + (b : E) * φ (pb f).gen + (c : E) = 0 := by
    intro φ
    have h0 := AdjoinRoot.eval₂_root (f.map (Int.castRingHom ℚ))
    rw [← hgen, eval₂_map] at h0
    have h := (congrArg (eval₂ ((AdjoinRoot.of (f.map (Int.castRingHom ℚ))).comp
      (Int.castRingHom ℚ)) (pb f).gen) hf).symm.trans h0
    simp only [eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C] at h
    have h2 := congrArg φ h
    simpa using h2
  obtain ⟨i, j, k, hij, hik, hjk, hprod⟩ := prod_three (fun φ : Fld f →ₐ[ℚ] E => φ (pb f).gen)
    _ hdim (Fintype.equivFinOfCardEq hcard).symm
  have hinj : ∀ {φ ψ : Fld f →ₐ[ℚ] E}, φ ≠ ψ → φ (pb f).gen ≠ ψ (pb f).gen :=
    fun h e => h ((pb f).algHom_ext e)
  apply (algebraMap ℚ E).injective
  rw [Algebra.discr_powerBasis_eq_prod ℚ E (pb f) (Fintype.equivFinOfCardEq hcard).symm, hprod,
    sq_diff_prod_of_roots (hroot i) (hroot j) (hroot k) (hinj hij) (hinj hik) (hinj hjk)]
  push_cast
  simp

end MathlibExt.SquarefreeDiscriminant

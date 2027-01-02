import MathlibExt.DualQuasiBialgebra.BraidedIntegral
import MathlibExt.DualQuasiBialgebra.ProductAntipode

/-!
# The integral of a product and of lines

A functional `h` on a bialgebra is invariant on both sides (`Integral`), and detects every element if `h(a b) = 0` for every
`b` only for `a = 0` (`Detects`).

* `prodIntegral h h'`: the functional `a ⊗ b ↦ h(a) h'(b)` on a product. It is invariant if both are
  (`integral_prod`), and detects every element if both do and the second factor is a free module (`detects_prod`).
* `lineIntegral`: the coefficient of the unit charge on a group algebra. It is invariant and detects every element.

The commutative ring `R` is arbitrary.
-/

set_option autoImplicit false

open TensorProduct HopfTransmutation

namespace DualQuasiBialgebra

universe u

section Product

variable {R H K : Type u} [CommRing R] [Ring H] [HopfAlgebra R H] [Ring K] [HopfAlgebra R K]

/-- The functional `a ⊗ b ↦ h(a) h'(b)`. -/
noncomputable def prodIntegral (h : H →ₗ[R] R) (h' : K →ₗ[R] R) : H ⊗[R] K →ₗ[R] R :=
  (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map h h'

variable {h : H →ₗ[R] R} {h' : K →ₗ[R] R}

theorem prodIntegral_tmul (a : H) (b : K) : prodIntegral h h' (a ⊗ₜ[R] b) = h a * h' b := rfl

/-- **The product of two invariant integrals is invariant.** -/
theorem integral_prod (hh : Integral h) (hh' : Integral h') : Integral (R := R) (H := H ⊗[R] K) (prodIntegral h h') where
  left t := by
    have key : ∀ (x : H ⊗[R] H) (y : K ⊗[R] K), TensorProduct.rid R (H ⊗[R] K) (TensorProduct.map .id (prodIntegral h h')
        (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R H H K K (x ⊗ₜ y))) =
          TensorProduct.rid R H (TensorProduct.map .id h x) ⊗ₜ[R] TensorProduct.rid R K (TensorProduct.map .id h' y) := by
      intro x y
      induction x with
      | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
      | tmul x x' =>
        induction y with
        | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
        | tmul y y' => exact (TensorProduct.smul_tmul_smul (h x') (h' y') x y).symm
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | tmul a b =>
      rw [TensorProduct.comul_tmul]
      refine (key _ _).trans ?_
      rw [hh.left, hh'.left]
      exact TensorProduct.smul_tmul_smul _ _ _ _
  right t := by
    have key : ∀ (x : H ⊗[R] H) (y : K ⊗[R] K), TensorProduct.lid R (H ⊗[R] K) (TensorProduct.map (prodIntegral h h') .id
        (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R H H K K (x ⊗ₜ y))) =
          TensorProduct.lid R H (TensorProduct.map h .id x) ⊗ₜ[R] TensorProduct.lid R K (TensorProduct.map h' .id y) := by
      intro x y
      induction x with
      | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
      | tmul x x' =>
        induction y with
        | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
        | tmul y y' => exact (TensorProduct.smul_tmul_smul (h x) (h' y) x' y').symm
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | tmul a b =>
      rw [TensorProduct.comul_tmul]
      refine (key _ _).trans ?_
      rw [hh.right, hh'.right]
      exact TensorProduct.smul_tmul_smul _ _ _ _

/-- **The product of two integrals detects every element**, if both do and the second factor is a free module. -/
theorem detects_prod [Module.Free R K] (hh : Detects h) (hh' : Detects h') : Detects (R := R) (H := H ⊗[R] K) (prodIntegral h h') := by
  intro t ht
  obtain ⟨g, rfl⟩ := TensorProduct.eq_repr_basis_right (Module.Free.chooseBasis R K) t
  set e := Module.Free.chooseBasis R K
  have h0 : ∀ b : H, (g.sum fun i a => h (a * b) • e i) = 0 := fun b => hh' _ fun c => by
    have h1 := ht (b ⊗ₜ[R] c)
    simp only [Finsupp.sum, Finset.sum_mul, Algebra.TensorProduct.tmul_mul_tmul, map_sum, prodIntegral_tmul] at h1 ⊢
    refine .trans (Finset.sum_congr rfl fun i _ => ?_) h1
    rw [smul_mul_assoc, map_smul, smul_eq_mul]
  have h1 : g = 0 := Finsupp.ext fun i => by
    by_cases hi : i ∈ g.support
    · exact hh _ fun b => linearIndependent_iff'.1 e.linearIndependent g.support (fun i => h (g i * b)) (h0 b) i hi
    · exact Finsupp.notMem_support_iff.1 hi
  rw [h1, Finsupp.sum_zero_index]

end Product

section Line

variable {R G : Type u} [CommRing R] [CommGroup G]

variable (R G) in
/-- The coefficient of the unit charge. -/
noncomputable def lineIntegral : MonoidAlgebra R G →ₗ[R] R :=
  Finsupp.lapply 1 ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem lineIntegral_δ_one : lineIntegral R G (δ R 1) = 1 := Finsupp.single_eq_same

theorem lineIntegral_δ_ne {g : G} (h : g ≠ 1) : lineIntegral R G (δ R g) = 0 := Finsupp.single_eq_of_ne h.symm

/-- **The coefficient of the unit charge is invariant on both sides.** -/
theorem integral_line : Integral (R := R) (H := MonoidAlgebra R G) (lineIntegral R G) := by
  have key : ∀ g : G, lineIntegral R G (δ R g) • δ R g = lineIntegral R G (δ R g) • (1 : MonoidAlgebra R G) := fun g => by
    by_cases h : g = 1
    · subst h; rfl
    · rw [lineIntegral_δ_ne h, zero_smul, zero_smul]
  refine ⟨LinearMap.congr_fun (f := (TensorProduct.rid R _).toLinearMap ∘ₗ TensorProduct.map .id (lineIntegral R G) ∘ₗ
      Coalgebra.comul) (g := LinearMap.toSpanSingleton R _ 1 ∘ₗ lineIntegral R G) (δ_ext fun g => ?_),
    LinearMap.congr_fun (f := (TensorProduct.lid R _).toLinearMap ∘ₗ TensorProduct.map (lineIntegral R G) .id ∘ₗ
      Coalgebra.comul) (g := LinearMap.toSpanSingleton R _ 1 ∘ₗ lineIntegral R G) (δ_ext fun g => ?_)⟩
  · change TensorProduct.rid R _ (TensorProduct.map .id (lineIntegral R G) (Coalgebra.comul (δ R g))) = _
    rw [(groupLike_δ g).1]
    exact key g
  · change TensorProduct.lid R _ (TensorProduct.map (lineIntegral R G) .id (Coalgebra.comul (δ R g))) = _
    rw [(groupLike_δ g).1]
    exact key g

/-- **The coefficient of the unit charge detects every element.** -/
theorem detects_line : Detects (R := R) (H := MonoidAlgebra R G) (lineIntegral R G) := fun a ha => by
  refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
  have h : lineIntegral R G (a * MonoidAlgebra.single g⁻¹ 1) = a.coeff g :=
    (MonoidAlgebra.coeff_mul_single_apply a 1 g⁻¹ 1).trans (by rw [_root_.one_mul, inv_inv, _root_.mul_one])
  exact h.symm.trans (ha _)

end Line

end DualQuasiBialgebra

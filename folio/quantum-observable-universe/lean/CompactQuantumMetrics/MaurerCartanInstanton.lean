import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.Tactic.Group
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# The instanton of Belavin, Polyakov, Schwartz and Tyupkin on a Hopf algebra

On `ℝ⁴` without the origin, that is, on a cylinder over `SU(2)`, the classical instanton is `f g⁻¹ dg` with
`f = r² / (1 + r²)`. The formula makes sense for every Hopf algebra `H` over a commutative ring and every
differential graded algebra `Ω` of forms with a map `H → Ω`. Here `g⁻¹ dg` is the Maurer–Cartan form
`ω(h) = Σ S(h₁) d h₂`, and a gauge field is a linear map `H → Ω` with curvature `dA + A * A` for the
convolution product.

* `maurer_cartan`: `dω = - ω * ω`.
* `curvature_eq`: the gauge field `A = s w ω`, with `w (1 + s) = 1` and `ds = 2 s T`, has curvature
  `s w² (2 T ω + dω)`. Here `s` stands for `r²` and `T` for `dr / r`.
* `self_dual`: if a star operator exchanges `2 T ω(h)` and `dω(h)`, the curvature is self-dual.
* `exists_star`: such a star exists on `T V ⊕ W` when `2` is invertible and `d : V → W` is bijective, with
  `V` the invariant one-forms and `W` the invariant two-forms.

The group need not be commutative, and no deformation parameter occurs.
-/

namespace CompactQuantumMetrics.MaurerCartanInstanton

open WithConv TensorProduct

/-! ### Pure gauge in a differential ring -/

/-- A ring with a parity `E` and an odd derivation `δ` of square zero. -/
structure IsDifferential {C : Type*} [Ring C] (E : C →+* C) (δ : C →+ C) : Prop where
  leibniz : ∀ a b, δ (a * b) = δ a * b + E a * δ b
  sq : ∀ a, δ (δ a) = 0

theorem pure_gauge {C : Type*} [Ring C] {E : C →+* C} {δ : C →+ C} (h : IsDifferential E δ) {u v : C}
    (hvu : v * u = 1) (huv : u * v = 1) (hv : E v = v) : δ (v * δ u) = -(v * δ u * (v * δ u)) := by
  have h1 : δ 1 = 0 := by simpa using h.leibniz 1 1
  have h2 : δ v * u + v * δ u = 0 := by rw [← h1, ← hvu, h.leibniz, hv]
  have h3 : δ v = -(v * δ u * v) := by
    calc δ v = δ v * u * v := by rw [mul_assoc, huv, mul_one]
      _ = -(v * δ u * v) := by rw [eq_neg_of_add_eq_zero_left h2, neg_mul]
  rw [h.leibniz, h.sq, mul_zero, add_zero, h3]
  noncomm_ring

/-! ### Gauge fields on a Hopf algebra -/

variable {R H Ω : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] [Ring Ω] [Algebra R Ω]

/-- A differential graded algebra, with the parity `ε` in place of the grading. -/
structure IsDGA (ε : Ω →ₐ[R] Ω) (d : Ω →ₗ[R] Ω) : Prop where
  leibniz : ∀ a b, d (a * b) = d a * b + ε a * d b
  sq : ∀ a, d (d a) = 0

variable (d : Ω →ₗ[R] Ω) (j : H →ₐ[R] Ω)

/-- The functions on the group, with values in the forms. -/
def u : WithConv (H →ₗ[R] Ω) := toConv j.toLinearMap
/-- Their inverse, from the antipode. -/
def v : WithConv (H →ₗ[R] Ω) := toConv (j.toLinearMap ∘ₗ HopfAlgebra.antipode R)
/-- The differential of a gauge field. -/
def dc (A : WithConv (H →ₗ[R] Ω)) : WithConv (H →ₗ[R] Ω) := toConv (d ∘ₗ A.ofConv)
/-- **The Maurer–Cartan form** `ω(h) = Σ S(h₁) d h₂`. -/
noncomputable def mc : WithConv (H →ₗ[R] Ω) := v j * dc d (u j)
/-- The curvature `dA + A * A`. -/
noncomputable def curv (A : WithConv (H →ₗ[R] Ω)) : WithConv (H →ₗ[R] Ω) := dc d A + A * A
/-- A gauge field multiplied by a function. -/
def scale (f : Ω) (A : WithConv (H →ₗ[R] Ω)) : WithConv (H →ₗ[R] Ω) :=
  toConv (LinearMap.mulLeft R f ∘ₗ A.ofConv)

theorem v_mul_u : v j * u j = (1 : WithConv (H →ₗ[R] Ω)) := by
  have h := LinearMap.algHom_comp_convMul_distrib j (toConv (HopfAlgebra.antipode R (A := H)))
    (toConv (LinearMap.id : H →ₗ[R] H))
  rw [LinearMap.antipode_mul_id, LinearMap.algHom_comp_convOne] at h
  exact (congrArg toConv h).symm

theorem u_mul_v : u j * v j = (1 : WithConv (H →ₗ[R] Ω)) := by
  have h := LinearMap.algHom_comp_convMul_distrib j (toConv (LinearMap.id : H →ₗ[R] H))
    (toConv (HopfAlgebra.antipode R (A := H)))
  rw [LinearMap.id_mul_antipode, LinearMap.algHom_comp_convOne] at h
  exact (congrArg toConv h).symm

/-- The parity on gauge fields. -/
def par (ε : Ω →ₐ[R] Ω) : WithConv (H →ₗ[R] Ω) →+* WithConv (H →ₗ[R] Ω) where
  toFun A := toConv (ε.toLinearMap ∘ₗ A.ofConv)
  map_one' := congrArg toConv (LinearMap.algHom_comp_convOne ε)
  map_mul' A B := congrArg toConv (LinearMap.algHom_comp_convMul_distrib ε A B)
  map_zero' := by ext; simp
  map_add' A B := by ext; simp

/-- The differential on gauge fields, as an additive map. -/
def del : WithConv (H →ₗ[R] Ω) →+ WithConv (H →ₗ[R] Ω) where
  toFun := dc d
  map_zero' := by ext; simp [dc]
  map_add' A B := by ext; simp [dc]

variable {d j} {ε : Ω →ₐ[R] Ω}

theorem isDifferential (h : IsDGA ε d) :
    IsDifferential (par ε : WithConv (H →ₗ[R] Ω) →+* _) (del d) where
  leibniz A B := by
    ext x
    show d ((A * B) x) = (dc d A * B) x + (par ε A * dc d B) x
    obtain 𝓡 := Coalgebra.Repr.arbitrary R x
    rw [𝓡.convMul_apply, 𝓡.convMul_apply, 𝓡.convMul_apply, map_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => h.leibniz _ _
  sq A := by ext x; exact h.sq _

/-- **The Maurer–Cartan equation** `dω = - ω * ω` for every Hopf algebra and every calculus. -/
theorem maurer_cartan (h : IsDGA ε d) (hj : ∀ x, ε (j x) = j x) : dc d (mc d j) = -(mc d j * mc d j) :=
  pure_gauge (isDifferential h) (v_mul_u j) (u_mul_v j) (by ext x; exact hj _)

theorem scale_mul (f g : Ω) (hg : ∀ x, g * x = x * g) (A B : WithConv (H →ₗ[R] Ω)) :
    scale f A * scale g B = scale (f * g) (A * B) := by
  ext x
  show (scale f A * scale g B) x = f * g * (A * B) x
  obtain 𝓡 := Coalgebra.Repr.arbitrary R x
  rw [𝓡.convMul_apply, 𝓡.convMul_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  show f * A _ * (g * B _) = f * g * (A _ * B _)
  rw [mul_assoc f, ← mul_assoc (A _) g, ← hg (A _)]
  simp only [mul_assoc]

/-- The profile `f = s w` of the instanton satisfies `df = 2 s w² T`. -/
theorem d_profile (h : IsDGA ε d) {s w T : Ω} (hsc : ∀ x, s * x = x * s) (hwc : ∀ x, w * x = x * w)
    (hs : ε s = s) (hwe : ε w = w) (hw : w * (1 + s) = 1) (hds : d s = 2 * s * T) :
    d (s * w) = s * w ^ 2 * (2 * T) := by
  have h1 : d 1 = 0 := by simpa using h.leibniz 1 1
  have h2 : d w * (1 + s) + w * d s = 0 := by
    have h0 := h.leibniz w (1 + s)
    rw [hw, h1, hwe, map_add, h1, zero_add] at h0
    exact h0.symm
  have h3 : d w = -(w * d s * w) := by
    have hw' : (1 + s) * w = 1 := by rw [← hwc, hw]
    calc d w = d w * (1 + s) * w := by rw [mul_assoc, hw', mul_one]
      _ = -(w * d s * w) := by rw [eq_neg_of_add_eq_zero_left h2, neg_mul]
  have h4 : w = w ^ 2 + s * w ^ 2 := by
    calc w = w * (1 + s) * w := by rw [hw, one_mul]
      _ = w ^ 2 + s * w ^ 2 := by rw [mul_add, mul_one, hwc s]; noncomm_ring
  have h5 : d s * w = w * d s := (hwc _).symm
  calc d (s * w) = w * d s - s * (w * w) * d s := by
        rw [h.leibniz, hs, h3, mul_assoc w, h5]; noncomm_ring
    _ = (w - s * w ^ 2) * d s := by rw [pow_two]; noncomm_ring
    _ = w ^ 2 * d s := by rw [sub_eq_of_eq_add h4]
    _ = s * w ^ 2 * (2 * T) := by
        have h6 : w ^ 2 * s = s * w ^ 2 := (hsc _).symm
        rw [hds, ← hsc 2, mul_assoc s, ← mul_assoc, h6]

/-- **The instanton on a Hopf algebra.** With `s` in the place of `r²` and `T` in the place of `dr / r`, the gauge
field `s w ω` has curvature `s w² (2 T ω + dω)`. -/
theorem curvature_eq (h : IsDGA ε d) (hj : ∀ x, ε (j x) = j x) {s w T : Ω} (hsc : ∀ x, s * x = x * s)
    (hwc : ∀ x, w * x = x * w) (hs : ε s = s) (hwe : ε w = w) (hw : w * (1 + s) = 1)
    (hds : d s = 2 * s * T) (x : H) :
    curv d (scale (s * w) (mc d j)) x = s * w ^ 2 * (2 * (T * mc d j x) + d (mc d j x)) := by
  have hfc : ∀ x, s * w * x = x * (s * w) := fun x => by rw [mul_assoc, hwc, ← mul_assoc, hsc, mul_assoc]
  have h1 : mc d j * mc d j = -dc d (mc d j) := by rw [maurer_cartan h hj, neg_neg]
  have h4 : s * w - s * w * (s * w) = s * w ^ 2 := by
    have h5 : w - w * s * w = w ^ 2 := by
      have : w * (1 + s) * w = w := by rw [hw, one_mul]
      rw [mul_add, mul_one, add_mul] at this
      rw [pow_two]; exact sub_eq_of_eq_add this.symm
    rw [← h5, mul_sub]; simp only [mul_assoc]
  show d (s * w * mc d j x) + (scale (s * w) (mc d j) * scale (s * w) (mc d j)) x = _
  rw [scale_mul _ _ hfc, h1, h.leibniz, d_profile h hsc hwc hs hwe hw hds, map_mul, hs, hwe]
  show _ + s * w * (s * w) * -(d (mc d j x)) = _
  calc _ = s * w ^ 2 * (2 * (T * mc d j x)) + (s * w - s * w * (s * w)) * d (mc d j x) := by noncomm_ring
    _ = _ := by rw [h4, mul_add]

/-- **Self-duality.** A star operator that is linear over the function `s w²` and exchanges `2 T ω(h)` with `dω(h)`
fixes the curvature. -/
theorem self_dual (h : IsDGA ε d) (hj : ∀ x, ε (j x) = j x) {s w T : Ω} (hsc : ∀ x, s * x = x * s)
    (hwc : ∀ x, w * x = x * w) (hs : ε s = s) (hwe : ε w = w) (hw : w * (1 + s) = 1)
    (hds : d s = 2 * s * T) (star : Ω →+ Ω) (hl : ∀ y, star (s * w ^ 2 * y) = s * w ^ 2 * star y)
    (h1 : ∀ x : H, star (2 * (T * mc d j x)) = d (mc d j x))
    (h2 : ∀ x : H, star (d (mc d j x)) = 2 * (T * mc d j x)) (x : H) :
    star (curv d (scale (s * w) (mc d j)) x) = curv d (scale (s * w) (mc d j)) x := by
  rw [curvature_eq h hj hsc hwc hs hwe hw hds, hl, map_add, h1, h2, add_comm]

/-- **The star operator.** Let `V` be the invariant one-forms and `W` the invariant two-forms, with `d : V → W`
bijective, and let `2` be invertible. On `V × W`, which stands for `T V ⊕ W`, there is exactly one linear star of
square one that sends `2 T θ` to `dθ`. -/
theorem exists_star {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (D : V ≃ₗ[R] W) (two : Rˣ) (h2 : (two : R) = 2) :
    ∃! S : (V × W) →ₗ[R] (V × W), (∀ x, S (S x) = x) ∧ ∀ θ : V, S ((2 : R) • θ, 0) = (0, D θ) := by
  have h3 : ((two⁻¹ : Rˣ) : R) * 2 = 1 := by rw [← h2]; exact two.inv_mul
  have h4 : (2 : R) * ((two⁻¹ : Rˣ) : R) = 1 := by rw [mul_comm, h3]
  refine ⟨LinearMap.prod ((2 : R) • (D.symm.toLinearMap ∘ₗ LinearMap.snd R V W))
    (((two⁻¹ : Rˣ) : R) • (D.toLinearMap ∘ₗ LinearMap.fst R V W)), ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨a, b⟩
    refine Prod.ext ?_ ?_
    · simp [smul_smul, h4]
    · simp [smul_smul, h3]
  · intro θ
    refine Prod.ext ?_ ?_
    · simp
    · simp [smul_smul, h3]
  · rintro S ⟨hS, hT⟩
    have e1 : ∀ a : V, S (a, 0) = (0, ((two⁻¹ : Rˣ) : R) • D a) := fun a => by
      have := hT (((two⁻¹ : Rˣ) : R) • a)
      rwa [smul_smul, h4, one_smul, map_smul] at this
    have e2 : ∀ b : W, S (0, b) = ((2 : R) • D.symm b, 0) := fun b => by
      have := hS ((2 : R) • D.symm b, 0)
      rwa [hT, D.apply_symm_apply] at this
    refine LinearMap.ext ?_
    rintro ⟨a, b⟩
    have : ((a, b) : V × W) = (a, 0) + (0, b) := by simp
    rw [this, map_add, e1, e2]
    simp

end CompactQuantumMetrics.MaurerCartanInstanton

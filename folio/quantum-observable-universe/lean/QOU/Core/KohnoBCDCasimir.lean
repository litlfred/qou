import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The trace-form Casimir of a subalgebra of `End W`, as a projection

Stage 2 of Kohno's Theorem 1.2.8 in types B, C, D (`QOU.Mass.KohnoThm128.KohnoBCD`): the
residues of the KZ connection are the Casimir `Ω = Σ_a X_a ⊗ Y_a` of `𝔤 ⊆ End W` for the trace
form, with `(X_a)` a spanning family of `𝔤` and `(Y_a)` its trace-dual family. This file proves
the identity that computes `Ω` without choosing the basis: for every `Z ∈ End W`,

`Σ_a tr(Y_a Z) X_a = π Z`,

where `π` is the projection of `End W` onto `𝔤` along the trace-orthogonal complement of `𝔤`
(`sum_trace_smul_eq_proj`). For `𝔤 = so(B)` or `sp(B)`, `π Z = (Z − Z†)/2`, which gives
`Ω = (P − K)/2` on `W ⊗ W`.

## Base ring (§7c)

Over any field: the identity uses only the dual-basis relations and the cyclicity of the trace.
-/

namespace QOU.Core.KohnoBCD

open Module

section Ring

variable {K W : Type*} [CommRing K] [AddCommGroup W] [Module K W]

/-- **The Casimir as a projection.** Let `g ⊆ End W` be a subspace and `π` a linear map onto
`g` that fixes `g` and whose kernel part `Z − π Z` is trace-orthogonal to `g`. If `(X_a)`
spans `g`, each `Y_a ∈ g`, and `tr(X_a Y_b) = δ_ab`, then `Σ_a tr(Y_a Z) X_a = π Z` for every
`Z`. -/
theorem sum_trace_smul_eq_proj (g : Submodule K (Module.End K W))
    (π : Module.End K W →ₗ[K] Module.End K W) (hπg : ∀ Z, π Z ∈ g)
    (hπperp : ∀ Z, ∀ Y ∈ g, LinearMap.trace K W (Y * (Z - π Z)) = 0)
    {r : ℕ} (X Y : Fin r → Module.End K W) (hY : ∀ a, Y a ∈ g)
    (hspan : g ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0)
    (Z : Module.End K W) :
    ∑ a, LinearMap.trace K W (Y a * Z) • X a = π Z := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp (hspan (hπg Z))
  have htr : ∀ a, LinearMap.trace K W (Y a * Z) = c a := by
    intro a
    have h0 := hπperp Z (Y a) (hY a)
    rw [mul_sub, map_sub, sub_eq_zero] at h0
    rw [h0, ← hc, Finset.mul_sum, map_sum]
    simp only [mul_smul_comm, map_smul, LinearMap.trace_mul_comm K (Y a), hdual,
      smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  simp only [htr]
  exact hc

end Ring

/-! ## The orthogonal and symplectic cases -/

section Form

variable {K W : Type*} [Field K] [AddCommGroup W] [Module K W] [FiniteDimensional K W]
variable (B : LinearMap.BilinForm K W) (hB : B.Nondegenerate)

/-- The `B`-adjoint `Z†`: `B (Z† x) y = B x (Z y)`. -/
noncomputable abbrev adj (Z : Module.End K W) : Module.End K W :=
  B.leftAdjointOfNondegenerate hB Z

theorem adj_apply_left (Z : Module.End K W) (x y : W) : B (adj B hB Z x) y = B x (Z y) :=
  B.isAdjointPairLeftAdjointOfNondegenerate hB Z x y

theorem adj_eq_conj (Z : Module.End K W) :
    adj B hB Z = (B.toDual hB).symm.conj (Module.Dual.transpose (R := K) Z) := by
  refine LinearMap.ext fun x => (B.toDual hB).injective ?_
  refine LinearMap.ext fun y => ?_
  show B.toDual hB (adj B hB Z x) y = B.toDual hB ((B.toDual hB).symm
    (Module.Dual.transpose (R := K) Z (B.toDual hB x))) y
  rw [LinearEquiv.apply_symm_apply, LinearMap.BilinForm.toDual_def, adj_apply_left]
  rfl

/-- **`tr Z† = tr Z`.** -/
theorem trace_adj (Z : Module.End K W) : LinearMap.trace K W (adj B hB Z) = LinearMap.trace K W Z := by
  rw [adj_eq_conj, LinearMap.trace_conj', LinearMap.trace_transpose']

theorem adj_unique {Z A : Module.End K W} (h : ∀ x y, B (A x) y = B x (Z y)) : adj B hB Z = A :=
  ((B.isAdjointPair_iff_eq_of_nondegenerate hB A Z).mp h).symm

theorem adj_mul (Y Z : Module.End K W) : adj B hB (Y * Z) = adj B hB Z * adj B hB Y :=
  adj_unique B hB fun x y => by
    simp only [Module.End.mul_apply, adj_apply_left]

theorem adj_sub (Y Z : Module.End K W) : adj B hB (Y - Z) = adj B hB Y - adj B hB Z :=
  adj_unique B hB fun x y => by
    simp only [LinearMap.sub_apply, map_sub, LinearMap.sub_apply, adj_apply_left]

theorem adj_add (Y Z : Module.End K W) : adj B hB (Y + Z) = adj B hB Y + adj B hB Z :=
  adj_unique B hB fun x y => by
    simp only [LinearMap.add_apply, map_add, LinearMap.add_apply, adj_apply_left]

theorem adj_zero : adj B hB 0 = 0 :=
  adj_unique B hB fun x y => by simp

theorem adj_smul (c : K) (Z : Module.End K W) : adj B hB (c • Z) = c • adj B hB Z :=
  adj_unique B hB fun x y => by
    simp only [LinearMap.smul_apply, map_smul, LinearMap.smul_apply, adj_apply_left]

/-- `Z†† = Z` for a symmetric (`ε = 1`) or alternating (`ε = −1`) form, or any form with
`B x y = ε B y x`. -/
theorem adj_adj {ε : K} (hsym : ∀ x y, B x y = ε * B y x) (Z : Module.End K W) :
    adj B hB (adj B hB Z) = Z :=
  adj_unique B hB fun x y => by
    rw [hsym x, adj_apply_left, hsym (Z x)]

/-- The Lie algebra `so(B)` (`ε = 1`) or `sp(B)` (`ε = −1`): `Z† = −Z`. -/
def skewSub : Submodule K (Module.End K W) where
  carrier := {Z | adj B hB Z = -Z}
  add_mem' {Y Z} hY hZ := by
    show adj B hB (Y + Z) = -(Y + Z)
    rw [adj_add, hY.out, hZ.out, neg_add]
  zero_mem' := by
    show adj B hB 0 = -0
    rw [adj_zero, neg_zero]
  smul_mem' c Z hZ := by
    show adj B hB (c • Z) = -(c • Z)
    rw [adj_smul, hZ.out, smul_neg]

/-- The projection `π Z = (Z − Z†)/2` onto `skewSub`. -/
noncomputable def skewProj : Module.End K W →ₗ[K] Module.End K W where
  toFun Z := (2 : K)⁻¹ • (Z - adj B hB Z)
  map_add' Y Z := by rw [adj_add, add_sub_add_comm, smul_add]
  map_smul' c Z := by rw [adj_smul, ← smul_sub, smul_comm, RingHom.id_apply]

variable {ε : K} (hsym : ∀ x y, B x y = ε * B y x)
include hsym

theorem skewProj_mem (Z : Module.End K W) : skewProj B hB Z ∈ skewSub B hB := by
  show adj B hB ((2 : K)⁻¹ • (Z - adj B hB Z)) = -((2 : K)⁻¹ • (Z - adj B hB Z))
  rw [adj_smul, adj_sub, adj_adj B hB hsym, ← smul_neg, neg_sub]

theorem trace_mul_adj {Y : Module.End K W} (hY : Y ∈ skewSub B hB) (Z : Module.End K W) :
    LinearMap.trace K W (Y * adj B hB Z) = - LinearMap.trace K W (Y * Z) := by
  rw [← trace_adj B hB, adj_mul, adj_adj B hB hsym, hY.out, mul_neg, map_neg,
    LinearMap.trace_mul_comm]

theorem trace_mul_sub_skewProj (h2 : (2 : K) ≠ 0) (Z : Module.End K W) :
    ∀ Y ∈ skewSub B hB, LinearMap.trace K W (Y * (Z - skewProj B hB Z)) = 0 := by
  intro Y hY
  have : Z - skewProj B hB Z = (2 : K)⁻¹ • (Z + adj B hB Z) := by
    show Z - (2 : K)⁻¹ • (Z - adj B hB Z) = _
    rw [smul_sub, smul_add]
    have hZ : Z = (2 : K)⁻¹ • Z + (2 : K)⁻¹ • Z := by
      rw [← add_smul, ← two_mul, mul_inv_cancel₀ h2, one_smul]
    nth_rw 1 [hZ]
    abel
  rw [this, mul_smul_comm, map_smul, mul_add, map_add, trace_mul_adj B hB hsym hY, add_neg_cancel,
    smul_zero]

/-- **The trace-form Casimir of `so(B)` or `sp(B)`.** For a nondegenerate form with
`B x y = ε B y x` (`ε = ±1`), in characteristic `≠ 2`, and a family `(X_a)` spanning
`𝔤 = so(B)` or `sp(B)` with trace-dual family `(Y_a)` in `𝔤`:
`Σ_a tr(Y_a Z) X_a = (Z − Z†)/2` for every `Z ∈ End W`. -/
theorem sum_trace_smul_eq_skewProj (h2 : (2 : K) ≠ 0) {r : ℕ} (X Y : Fin r → Module.End K W)
    (hY : ∀ a, Y a ∈ skewSub B hB) (hspan : skewSub B hB ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0)
    (Z : Module.End K W) :
    ∑ a, LinearMap.trace K W (Y a * Z) • X a = (2 : K)⁻¹ • (Z - adj B hB Z) :=
  sum_trace_smul_eq_proj (skewSub B hB) (skewProj B hB) (skewProj_mem B hB hsym)
    (trace_mul_sub_skewProj B hB hsym h2) X Y hY hspan hdual Z

/-! ## The Casimir on `W ⊗ W` -/

open TensorProduct

/-- The Casimir operator `Ω = Σ_a X_a ⊗ Y_a` on `W ⊗ W`. -/
noncomputable def casimirOp {r : ℕ} (X Y : Fin r → Module.End K W) : Module.End K (W ⊗[K] W) :=
  ∑ a, TensorProduct.map (X a) (Y a)

/-- Contraction of the second factor with `φ ∈ W*`. -/
noncomputable def contr2 (φ : Module.Dual K W) : W ⊗[K] W →ₗ[K] W :=
  (TensorProduct.rid K W).toLinearMap ∘ₗ TensorProduct.map LinearMap.id φ

omit hsym in
theorem trace_mul_smulRight (Y : Module.End K W) (φ : Module.Dual K W) (u : W) :
    LinearMap.trace K W (Y * φ.smulRight u) = φ (Y u) := by
  have : Y * φ.smulRight u = φ.smulRight (Y u) := by
    ext x; simp [Module.End.mul_apply]
  have h2 : φ.smulRight (Y u) = dualTensorHom K W W (φ ⊗ₜ Y u) := by
    ext x; simp [dualTensorHom_apply]
  rw [this, h2, LinearMap.trace_eq_contract_apply, contractLeft_apply]

omit hsym in
theorem adj_smulRight (φ : Module.Dual K W) (u : W) (v : W) :
    adj B hB (φ.smulRight u) v = B v u • (B.toDual hB).symm φ := by
  have h : adj B hB (φ.smulRight u) = ((B.flip u).smulRight ((B.toDual hB).symm φ)) := by
    refine adj_unique B hB fun x y => ?_
    simp only [LinearMap.smulRight_apply, map_smul,
      LinearMap.smul_apply, smul_eq_mul, LinearMap.BilinForm.apply_toDual_symm_apply]
    show B x u * φ y = φ y * B x u
    ring
  rw [h]; rfl

/-- **`Ω = (P − K)/2` on `W ⊗ W`, contracted.** For every `v, u ∈ W` and `φ ∈ W*`, contracting
the second factor of `Ω(v ⊗ u)` with `φ` gives `(φ(v) u − B(v, u) φ♭)/2`, `φ♭ = B⁻¹ φ`: the
flip `P(v ⊗ u) = u ⊗ v` contributes `φ(v) u`, and the contraction `K(v ⊗ u) = B(v, u) c_B`,
`c_B` the Casimir tensor of `B`, contributes `B(v, u) φ♭`. -/
theorem contr2_casimirOp (h2 : (2 : K) ≠ 0) {r : ℕ} (X Y : Fin r → Module.End K W)
    (hY : ∀ a, Y a ∈ skewSub B hB) (hspan : skewSub B hB ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0)
    (φ : Module.Dual K W) (v u : W) :
    contr2 φ (casimirOp X Y (v ⊗ₜ u)) = (2 : K)⁻¹ • (φ v • u - B v u • (B.toDual hB).symm φ) := by
  have h := congrArg (fun T : Module.End K W => T v)
    (sum_trace_smul_eq_skewProj B hB hsym h2 X Y hY hspan hdual (φ.smulRight u))
  simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smul_apply, trace_mul_smulRight,
    LinearMap.sub_apply, LinearMap.smulRight_apply] at h
  rw [adj_smulRight] at h
  rw [← h]
  simp [casimirOp, contr2, map_sum]

omit [FiniteDimensional K W] hsym in
theorem contr2_tmul (φ : Module.Dual K W) (x y : W) : contr2 φ (x ⊗ₜ y) = φ y • x := by
  simp [contr2]

omit [FiniteDimensional K W] hsym in
/-- A tensor of `W ⊗ W` is determined by its contractions on the second factor. -/
theorem eq_of_contr2 {t t' : W ⊗[K] W} (h : ∀ φ, contr2 φ t = contr2 φ t') : t = t' := by
  classical
  let b := Module.Basis.ofVectorSpace K W
  have key : ∀ (s : W ⊗[K] W) (i j), (b.tensorProduct b).repr s (i, j)
      = b.coord i (contr2 (b.coord j) s) := by
    intro s i j
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul x y =>
      rw [Module.Basis.tensorProduct_repr_tmul_apply, contr2_tmul, map_smul]
      simp [mul_comm]
    | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
  refine (b.tensorProduct b).repr.injective (Finsupp.ext fun ⟨i, j⟩ => ?_)
  rw [key, key, h]

omit hsym in
/-- The Casimir tensor `c_B = Σ_i b_i♭ ⊗ b_i` of the form: `contr2 φ c_B = φ♭`. -/
noncomputable def casimirTensor : W ⊗[K] W :=
  ∑ i, (B.toDual hB).symm ((Module.finBasis K W).coord i) ⊗ₜ Module.finBasis K W i

omit hsym in
theorem contr2_casimirTensor (φ : Module.Dual K W) :
    contr2 φ (casimirTensor B hB) = (B.toDual hB).symm φ := by
  rw [casimirTensor, map_sum]
  simp only [contr2_tmul, ← map_smul, ← map_sum]
  congr 1
  exact (Module.finBasis K W).sum_dual_apply_smul_coord φ

omit hsym in
/-- The contraction `K(v ⊗ u) = B(v, u) c_B`. -/
noncomputable def contraction : Module.End K (W ⊗[K] W) :=
  (TensorProduct.lift B).smulRight (casimirTensor B hB)

/-- **`Ω = (P − K)/2`.** The trace-form Casimir of `so(B)` (`ε = 1`) or `sp(B)` (`ε = −1`) on
`W ⊗ W` is half of the flip `P` minus the contraction `K`. -/
theorem casimirOp_eq (h2 : (2 : K) ≠ 0) {r : ℕ} (X Y : Fin r → Module.End K W)
    (hY : ∀ a, Y a ∈ skewSub B hB) (hspan : skewSub B hB ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0) :
    casimirOp X Y
      = (2 : K)⁻¹ • ((TensorProduct.comm K W W).toLinearMap - contraction B hB) := by
  refine TensorProduct.ext' fun v u => eq_of_contr2 fun φ => ?_
  rw [contr2_casimirOp B hB hsym h2 X Y hY hspan hdual]
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, map_smul, map_sub,
    LinearEquiv.coe_coe, TensorProduct.comm_tmul, contr2_tmul, contraction,
    LinearMap.smulRight_apply, TensorProduct.lift.tmul, contr2_casimirTensor]

/-! ## The relations of `P` and `K`, and the eigenvalues of `Ω` -/

/-- `P c_B = ε c_B`. -/
theorem comm_casimirTensor :
    TensorProduct.comm K W W (casimirTensor B hB) = ε • casimirTensor B hB := by
  refine eq_of_contr2 fun φ => ?_
  rw [map_smul, contr2_casimirTensor, casimirTensor, map_sum, map_sum]
  simp only [TensorProduct.comm_tmul, contr2_tmul]
  set w := (B.toDual hB).symm φ
  have h : ∀ i, φ ((B.toDual hB).symm ((Module.finBasis K W).coord i))
      = ε * (Module.finBasis K W).coord i w := by
    intro i
    have e1 : φ ((B.toDual hB).symm ((Module.finBasis K W).coord i))
        = B w ((B.toDual hB).symm ((Module.finBasis K W).coord i)) := by
      rw [LinearMap.BilinForm.apply_toDual_symm_apply]
    rw [e1, hsym, LinearMap.BilinForm.apply_toDual_symm_apply]
  simp only [h, mul_smul, ← Finset.smul_sum]
  congr 1
  simpa only [Module.Basis.coord_apply] using (Module.finBasis K W).sum_repr w

omit hsym in
/-- `B(c_B) = dim W`. -/
theorem lift_casimirTensor :
    TensorProduct.lift B (casimirTensor B hB) = (Module.finrank K W : K) := by
  rw [casimirTensor, map_sum]
  simp only [TensorProduct.lift.tmul, LinearMap.BilinForm.apply_toDual_symm_apply,
    Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_same,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]

/-- `K P = ε K`. -/
theorem contraction_comp_comm :
    contraction B hB ∘ₗ (TensorProduct.comm K W W).toLinearMap = ε • contraction B hB := by
  refine TensorProduct.ext' fun v u => ?_
  simp only [contraction, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.comm_tmul,
    LinearMap.smulRight_apply, TensorProduct.lift.tmul, LinearMap.smul_apply, smul_smul, hsym u v]

/-- `P K = ε K`. -/
theorem comm_comp_contraction :
    (TensorProduct.comm K W W).toLinearMap ∘ₗ contraction B hB = ε • contraction B hB := by
  refine LinearMap.ext fun t => ?_
  simp only [contraction, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.smulRight_apply,
    map_smul, comm_casimirTensor B hB hsym, LinearMap.smul_apply, smul_comm ε]

omit hsym in
/-- `K² = (dim W) K`. -/
theorem contraction_sq :
    contraction B hB ∘ₗ contraction B hB = (Module.finrank K W : K) • contraction B hB := by
  refine LinearMap.ext fun t => ?_
  simp only [contraction, LinearMap.comp_apply, LinearMap.smulRight_apply, map_smul,
    lift_casimirTensor, LinearMap.smul_apply, smul_comm ((TensorProduct.lift B) t)]

/-- **The eigenvalue of `Ω` on the invariant line.** `Ω c_B = ((ε − dim W)/2) c_B`. -/
theorem casimirOp_casimirTensor (h2 : (2 : K) ≠ 0) {r : ℕ} (X Y : Fin r → Module.End K W)
    (hY : ∀ a, Y a ∈ skewSub B hB) (hspan : skewSub B hB ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0) :
    casimirOp X Y (casimirTensor B hB)
      = ((2 : K)⁻¹ * (ε - Module.finrank K W)) • casimirTensor B hB := by
  rw [casimirOp_eq B hB hsym h2 X Y hY hspan hdual]
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearEquiv.coe_coe,
    comm_casimirTensor B hB hsym, contraction, LinearMap.smulRight_apply, lift_casimirTensor,
    ← sub_smul, smul_smul]

/-- **On the kernel of `K`, `Ω = P/2`**, so `Ω = 1/2` on the symmetric part and `−1/2` on the
antisymmetric part of `ker K`. -/
theorem casimirOp_of_contraction_eq_zero (h2 : (2 : K) ≠ 0) {r : ℕ}
    (X Y : Fin r → Module.End K W)
    (hY : ∀ a, Y a ∈ skewSub B hB) (hspan : skewSub B hB ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K W (X a * Y b) = if a = b then 1 else 0)
    {t : W ⊗[K] W} (ht : contraction B hB t = 0) :
    casimirOp X Y t = (2 : K)⁻¹ • TensorProduct.comm K W W t := by
  rw [casimirOp_eq B hB hsym h2 X Y hY hspan hdual]
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, LinearEquiv.coe_coe, ht, sub_zero]

end Form

end QOU.Core.KohnoBCD

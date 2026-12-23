import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Contraction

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

end Form

end QOU.Core.KohnoBCD

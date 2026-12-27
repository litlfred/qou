import MathlibExt.TensorChannelLegs
import Mathlib.LinearAlgebra.Contraction
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Coefficients of a coaction on `End V`, without a basis

`A` is a coalgebra over a commutative ring `R` and `ρ : M → M ⊗ A` a linear map, in use a coaction.
`coeff ρ` is the map `φ ⊗ m ↦ φ(m₀) m₁` on `M* ⊗ M`. Let `t : M* ⊗ M` correspond to the identity
of `M` (such a `t` exists exactly when `M` is finitely generated projective). Then `endCoeff ρ t` is
the same map on `End M`: `a ↦ coeff ρ ((1 ⊗ a) t)`. No basis is used, and the value on `End M` does
not depend on `t` (`endCoeff_dualTensorHom`).

* `endCoeff_comm`: `C_N (f ∘ a) = C_M (a ∘ f)` for a comodule map `f : M → N` and any `a : N → M`.
  For `M = N` this is the FRT relation: crossing on one side of `End M` is crossing on the other.
* `endCoeff_map`: for the product coaction, `C (a ⊗ b) = C a * C b`.
* `endCoeff_comp_actR`, `endCoeff_actR_comp`: multiplication on the left and on the right of `End M`
  become the two leg actions on `A`, which commute.
* `endCoeff_channels`: if `iₖ : V → M` and `pⱼ : M → V` are comodule maps with `pⱼ ∘ iₖ = gⱼₖ`, then
  `C_M (∑ hₖⱼ iₖ ∘ a ∘ pⱼ) = (∑ hₖⱼ gⱼₖ) C_V a`.
* `spread`, for `h = g⁻¹`: the state `∑ hₖⱼ iₖ ∘ a ∘ pⱼ` is `a` on each channel (`spread_comp`), it
  commutes on the channels with every endomorphism that preserves them (`spread_commute`), and it is
  read as (number of channels) times `C_V a` (`endCoeff_spread`). `endCoeff_two_channels` is the case
  of three strands with a cup and a cap.
-/

set_option autoImplicit false

open TensorProduct

namespace Coalgebra

variable {R A M N V : Type*} [CommRing R]
variable [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup V] [Module R V]

section Coefficient

variable [AddCommGroup A] [Module R A]

/-- `m ↦ φ(m₀) m₁` as a map in `φ`. -/
noncomputable def coeffAux (ρ : M →ₗ[R] M ⊗[R] A) : Module.Dual R M →ₗ[R] M →ₗ[R] A where
  toFun φ := (TensorProduct.lid R A).toLinearMap ∘ₗ φ.rTensor A ∘ₗ ρ
  map_add' φ ψ := by ext m; simp [LinearMap.rTensor_add]
  map_smul' r φ := by ext m; simp [LinearMap.rTensor_smul]

/-- `φ ⊗ m ↦ φ(m₀) m₁`. -/
noncomputable def coeff (ρ : M →ₗ[R] M ⊗[R] A) : Module.Dual R M ⊗[R] M →ₗ[R] A :=
  TensorProduct.lift (coeffAux ρ)

@[simp] theorem coeff_tmul (ρ : M →ₗ[R] M ⊗[R] A) (φ : Module.Dual R M) (m : M) :
    coeff ρ (φ ⊗ₜ m) = TensorProduct.lid R A (φ.rTensor A (ρ m)) := rfl

/-- The coefficient of an endomorphism. -/
noncomputable def endCoeff (ρ : M →ₗ[R] M ⊗[R] A) (t : Module.Dual R M ⊗[R] M) :
    Module.End R M →ₗ[R] A where
  toFun a := coeff ρ (a.lTensor _ t)
  map_add' a b := by simp [LinearMap.lTensor_add]
  map_smul' r a := by simp [LinearMap.lTensor_smul]

theorem endCoeff_apply (ρ : M →ₗ[R] M ⊗[R] A) (t : Module.Dual R M ⊗[R] M) (a : Module.End R M) :
    endCoeff ρ t a = coeff ρ (a.lTensor _ t) := rfl

/-- `(1 ⊗ (φ ⊗ m)) t = (φ ∘ t) ⊗ m`. -/
theorem lTensor_dualTensorHom (t : Module.Dual R M ⊗[R] M) (s : Module.Dual R M ⊗[R] N)
    (ht : dualTensorHom R M M t = LinearMap.id) :
    (dualTensorHom R M N s).lTensor _ t = s := by
  refine TensorProduct.induction_on s (by simp) (fun φ n => ?_) (fun x y hx hy => by
    rw [map_add, LinearMap.lTensor_add, LinearMap.add_apply, hx, hy])
  have h : ∀ u : Module.Dual R M ⊗[R] M,
      (dualTensorHom R M N (φ ⊗ₜ n)).lTensor _ u = (φ ∘ₗ dualTensorHom R M M u) ⊗ₜ n := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun ψ m => ?_) (fun x y hx hy => by
      rw [map_add, map_add, hx, hy, LinearMap.comp_add, add_tmul])
    have : φ ∘ₗ dualTensorHom R M M (ψ ⊗ₜ m) = φ m • ψ := by
      ext x; simp [mul_comm]
    rw [this]; simp [smul_tmul]
  rw [h, ht, LinearMap.comp_id]

/-- **Independence of `t`.** On `φ ⊗ m`, the coefficient is `φ(m₀) m₁`. -/
theorem endCoeff_dualTensorHom (ρ : M →ₗ[R] M ⊗[R] A) (t : Module.Dual R M ⊗[R] M)
    (ht : dualTensorHom R M M t = LinearMap.id) (s : Module.Dual R M ⊗[R] M) :
    endCoeff ρ t (dualTensorHom R M M s) = coeff ρ s := by
  rw [endCoeff_apply, lTensor_dualTensorHom t s ht]

/-- Every map out of `M` comes from `M* ⊗ N`. -/
theorem exists_dualTensorHom (t : Module.Dual R M ⊗[R] M)
    (ht : dualTensorHom R M M t = LinearMap.id) (a : M →ₗ[R] N) :
    ∃ s, dualTensorHom R M N s = a := by
  refine ⟨a.lTensor _ t, ?_⟩
  have h : ∀ u : Module.Dual R M ⊗[R] M,
      dualTensorHom R M N (a.lTensor _ u) = a ∘ₗ dualTensorHom R M M u := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun ψ m => ?_) (fun x y hx hy => by
      rw [map_add, map_add, map_add, hx, hy, LinearMap.comp_add])
    ext x; simp
  rw [h, ht, LinearMap.comp_id]

/-- **Exchange.** For `f` a comodule map, `f` on one side of `End` is `f` on the other. -/
theorem endCoeff_comm (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : N →ₗ[R] N ⊗[R] A)
    (t : Module.Dual R M ⊗[R] M) (t' : Module.Dual R N ⊗[R] N)
    (ht : dualTensorHom R M M t = LinearMap.id) (ht' : dualTensorHom R N N t' = LinearMap.id)
    (f : M →ₗ[R] N) (hf : ρ' ∘ₗ f = f.rTensor A ∘ₗ ρ) (a : N →ₗ[R] M) :
    endCoeff ρ' t' (f ∘ₗ a) = endCoeff ρ t (a ∘ₗ f) := by
  obtain ⟨s, rfl⟩ := exists_dualTensorHom t' ht' a
  refine TensorProduct.induction_on s (by simp) (fun φ m => ?_) (fun x y hx hy => by
    rw [map_add, LinearMap.comp_add, LinearMap.add_comp, map_add, map_add, hx, hy])
  have h1 : f ∘ₗ dualTensorHom R N M (φ ⊗ₜ m) = dualTensorHom R N N (φ ⊗ₜ f m) := by
    ext x; simp
  have h2 : dualTensorHom R N M (φ ⊗ₜ m) ∘ₗ f = dualTensorHom R M M ((φ ∘ₗ f) ⊗ₜ m) := by
    ext x; simp
  have h3 := LinearMap.congr_fun hf m
  simp only [LinearMap.comp_apply] at h3
  rw [h1, h2, endCoeff_dualTensorHom ρ' t' ht', endCoeff_dualTensorHom ρ t ht, coeff_tmul,
    coeff_tmul, h3, LinearMap.rTensor_comp_apply]

section Channels

variable {K : Type*} [Fintype K]

/-- **Reading through channels.** -/
theorem endCoeff_channels (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : V →ₗ[R] V ⊗[R] A)
    (t : Module.Dual R M ⊗[R] M) (t' : Module.Dual R V ⊗[R] V)
    (ht : dualTensorHom R M M t = LinearMap.id) (ht' : dualTensorHom R V V t' = LinearMap.id)
    (i : K → V →ₗ[R] M) (p : K → M →ₗ[R] V) (hi : ∀ k, ρ ∘ₗ i k = (i k).rTensor A ∘ₗ ρ')
    (g h : K → K → R) (hg : ∀ j k, p j ∘ₗ i k = g j k • LinearMap.id) (a : Module.End R V) :
    endCoeff ρ t (∑ k, ∑ j, h k j • (i k ∘ₗ a ∘ₗ p j)) =
      (∑ k, ∑ j, h k j * g j k) • endCoeff ρ' t' a := by
  simp only [map_sum, map_smul, Finset.sum_smul]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => ?_
  rw [endCoeff_comm ρ' ρ t' t ht' ht (i k) (hi k), LinearMap.comp_assoc, hg, LinearMap.comp_smul,
    LinearMap.comp_id, map_smul, smul_smul]

/-- The endomorphism that is `a` on every channel. -/
noncomputable def spread (i : K → V →ₗ[R] M) (p : K → M →ₗ[R] V) (h : K → K → R)
    (a : Module.End R V) : Module.End R M := ∑ k, ∑ j, h k j • (i k ∘ₗ a ∘ₗ p j)

theorem sum_comp_linear (f : K → V →ₗ[R] M) (x : N →ₗ[R] V) : (∑ k, f k) ∘ₗ x = ∑ k, f k ∘ₗ x := by
  ext; simp

theorem comp_sum_linear (x : M →ₗ[R] N) (f : K → V →ₗ[R] M) : x ∘ₗ (∑ k, f k) = ∑ k, x ∘ₗ f k := by
  ext; simp

variable [DecidableEq K]

theorem spread_comp (i : K → V →ₗ[R] M) (p : K → M →ₗ[R] V) (g h : K → K → R)
    (hg : ∀ j k, p j ∘ₗ i k = g j k • LinearMap.id)
    (hh : ∀ k l, ∑ j, h k j * g j l = if k = l then 1 else 0) (a : Module.End R V) (l : K) :
    spread i p h a ∘ₗ i l = i l ∘ₗ a := by
  have e : ∀ k j, (h k j • (i k ∘ₗ a ∘ₗ p j)) ∘ₗ i l = (h k j * g j l) • (i k ∘ₗ a) := by
    intro k j
    rw [LinearMap.smul_comp, LinearMap.comp_assoc, LinearMap.comp_assoc, hg, LinearMap.comp_smul,
      LinearMap.comp_id, LinearMap.comp_smul, smul_smul]
  simp only [spread, sum_comp_linear, e, ← Finset.sum_smul, hh, ite_smul, one_smul, zero_smul,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- **Exchange invariance.** On the channels, the state commutes with every `σ` that maps the span
of the channels to itself, in use every braid of the strands. -/
theorem spread_commute (i : K → V →ₗ[R] M) (p : K → M →ₗ[R] V) (g h : K → K → R)
    (hg : ∀ j k, p j ∘ₗ i k = g j k • LinearMap.id)
    (hh : ∀ k l, ∑ j, h k j * g j l = if k = l then 1 else 0) (a : Module.End R V)
    (σ : Module.End R M) (s : K → K → R) (hσ : ∀ l, σ ∘ₗ i l = ∑ k, s k l • i k) (l : K) :
    (σ ∘ₗ spread i p h a) ∘ₗ i l = (spread i p h a ∘ₗ σ) ∘ₗ i l := by
  rw [LinearMap.comp_assoc, LinearMap.comp_assoc, spread_comp i p g h hg hh, ← LinearMap.comp_assoc,
    hσ, sum_comp_linear, comp_sum_linear]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [LinearMap.smul_comp, LinearMap.comp_smul, spread_comp i p g h hg hh]

/-- **The state is read as one strand**, once per channel. -/
theorem endCoeff_spread (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : V →ₗ[R] V ⊗[R] A)
    (t : Module.Dual R M ⊗[R] M) (t' : Module.Dual R V ⊗[R] V)
    (ht : dualTensorHom R M M t = LinearMap.id) (ht' : dualTensorHom R V V t' = LinearMap.id)
    (i : K → V →ₗ[R] M) (p : K → M →ₗ[R] V) (hi : ∀ k, ρ ∘ₗ i k = (i k).rTensor A ∘ₗ ρ')
    (g h : K → K → R) (hg : ∀ j k, p j ∘ₗ i k = g j k • LinearMap.id)
    (hh : ∀ k l, ∑ j, h k j * g j l = if k = l then 1 else 0) (a : Module.End R V) :
    endCoeff ρ t (spread i p h a) = (Fintype.card K : R) • endCoeff ρ' t' a := by
  rw [spread, endCoeff_channels ρ ρ' t t' ht ht' i p hi g h hg]
  simp [hh]

omit [Fintype K] [DecidableEq K] in
/-- **Two channels with a zigzag.** Let `pₖ ∘ iₖ = d` and `pⱼ ∘ iₖ = 1` for `j ≠ k`, as for the two
places of a cup and a cap with loop value `d` on three strands. Then the state with the inverse
weights, scaled by `d² - 1`, is read as `2 (d² - 1)` times the one-strand state. -/
theorem endCoeff_two_channels (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : V →ₗ[R] V ⊗[R] A)
    (t : Module.Dual R M ⊗[R] M) (t' : Module.Dual R V ⊗[R] V)
    (ht : dualTensorHom R M M t = LinearMap.id) (ht' : dualTensorHom R V V t' = LinearMap.id)
    (i₁ i₂ : V →ₗ[R] M) (p₁ p₂ : M →ₗ[R] V)
    (h₁ : ρ ∘ₗ i₁ = i₁.rTensor A ∘ₗ ρ') (h₂ : ρ ∘ₗ i₂ = i₂.rTensor A ∘ₗ ρ') (d : R)
    (e₁₁ : p₁ ∘ₗ i₁ = d • LinearMap.id) (e₂₂ : p₂ ∘ₗ i₂ = d • LinearMap.id)
    (e₁₂ : p₁ ∘ₗ i₂ = LinearMap.id) (e₂₁ : p₂ ∘ₗ i₁ = LinearMap.id) (a : Module.End R V) :
    endCoeff ρ t (d • (i₁ ∘ₗ a ∘ₗ p₁) - i₁ ∘ₗ a ∘ₗ p₂ - i₂ ∘ₗ a ∘ₗ p₁ + d • (i₂ ∘ₗ a ∘ₗ p₂)) =
      (2 * (d ^ 2 - 1)) • endCoeff ρ' t' a := by
  have r : ∀ (i : V →ₗ[R] M) (p : M →ₗ[R] V), ρ ∘ₗ i = i.rTensor A ∘ₗ ρ' →
      endCoeff ρ t (i ∘ₗ a ∘ₗ p) = endCoeff ρ' t' (a ∘ₗ p ∘ₗ i) := fun i p h => by
    rw [endCoeff_comm ρ' ρ t' t ht' ht i h, LinearMap.comp_assoc]
  rw [map_add, map_sub, map_sub, map_smul, map_smul, r _ _ h₁, r _ _ h₁, r _ _ h₂, r _ _ h₂,
    e₁₁, e₂₂, e₁₂, e₂₁]
  simp only [LinearMap.comp_smul, LinearMap.comp_id, map_smul]
  module

end Channels

end Coefficient

section Legs

variable [AddCommGroup A] [Module R A] [Coalgebra R A]

/-- The action of a functional through the coaction, `m ↦ m₀ χ(m₁)`. -/
noncomputable def actR (ρ : M →ₗ[R] M ⊗[R] A) (χ : A →ₗ[R] R) : Module.End R M :=
  (TensorProduct.rid R M).toLinearMap ∘ₗ χ.lTensor M ∘ₗ ρ

variable (ρ : M →ₗ[R] M ⊗[R] A)
  (hρ : ∀ m, TensorProduct.assoc R M A A (ρ.rTensor A (ρ m)) = comul.lTensor M (ρ m))
  (t : Module.Dual R M ⊗[R] M) (ht : dualTensorHom R M M t = LinearMap.id)

include hρ ht

/-- **Left multiplication** on `End M` acts through the second leg of `A`, the factor `a₂`. -/
theorem endCoeff_actR_comp (χ : A →ₗ[R] R) (a : Module.End R M) :
    endCoeff ρ t (actR ρ χ ∘ₗ a) = onSecond χ (endCoeff ρ t a) := by
  obtain ⟨s, rfl⟩ := exists_dualTensorHom t ht a
  refine TensorProduct.induction_on s (by simp) (fun φ m => ?_) (fun x y hx hy => by
    rw [map_add, LinearMap.comp_add, map_add, map_add, map_add, hx, hy])
  have h1 : actR ρ χ ∘ₗ dualTensorHom R M M (φ ⊗ₜ m) =
      dualTensorHom R M M (φ ⊗ₜ actR ρ χ m) := by ext x; simp
  rw [h1, endCoeff_dualTensorHom ρ t ht, endCoeff_dualTensorHom ρ t ht, coeff_tmul, coeff_tmul]
  let G : M ⊗[R] (A ⊗[R] A) →ₗ[R] A := (TensorProduct.lid R A).toLinearMap ∘ₗ
    TensorProduct.map φ ((TensorProduct.rid R A).toLinearMap ∘ₗ χ.lTensor A)
  have e1 : ∀ u : M ⊗[R] A, TensorProduct.lid R A (φ.rTensor A (ρ (TensorProduct.rid R M
      (χ.lTensor M u)))) = G (TensorProduct.assoc R M A A (ρ.rTensor A u)) := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun x c => ?_) (fun x y hx hy => by
      simp only [map_add, hx, hy])
    have : ∀ v : M ⊗[R] A, χ c • TensorProduct.lid R A (φ.rTensor A v) =
        G (TensorProduct.assoc R M A A (v ⊗ₜ[R] c)) := by
      intro v
      refine TensorProduct.induction_on v (by simp) (fun x z => ?_) (fun s t hs ht => by
        simp only [map_add, smul_add, add_tmul, hs, ht])
      simp [G, smul_smul]
    simpa only [LinearMap.lTensor_tmul, rid_tmul, map_smul, LinearMap.rTensor_tmul] using this (ρ x)
  have e2 : ∀ u : M ⊗[R] A, onSecond χ (TensorProduct.lid R A (φ.rTensor A u)) =
      G (comul.lTensor M u) := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun x c => ?_) (fun x y hx hy => by
      simp only [map_add, hx, hy])
    simp [G, onSecond]
  have h2 : actR ρ χ m = TensorProduct.rid R M (χ.lTensor M (ρ m)) := rfl
  rw [h2, e1, e2, hρ]

/-- **Right multiplication** on `End M` acts through the first leg of `A`, the factor `a₁`. -/
theorem endCoeff_comp_actR (χ : A →ₗ[R] R) (a : Module.End R M) :
    endCoeff ρ t (a ∘ₗ actR ρ χ) = onFirst χ (endCoeff ρ t a) := by
  obtain ⟨s, rfl⟩ := exists_dualTensorHom t ht a
  refine TensorProduct.induction_on s (by simp) (fun φ m => ?_) (fun x y hx hy => by
    rw [map_add, LinearMap.add_comp, map_add, map_add, map_add, hx, hy])
  have h1 : dualTensorHom R M M (φ ⊗ₜ m) ∘ₗ actR ρ χ =
      dualTensorHom R M M ((φ ∘ₗ actR ρ χ) ⊗ₜ m) := by ext x; simp
  rw [h1, endCoeff_dualTensorHom ρ t ht, endCoeff_dualTensorHom ρ t ht, coeff_tmul, coeff_tmul]
  let G : M ⊗[R] (A ⊗[R] A) →ₗ[R] A := (TensorProduct.lid R A).toLinearMap ∘ₗ
    TensorProduct.map φ ((TensorProduct.lid R A).toLinearMap ∘ₗ χ.rTensor A)
  have e1 : ∀ u : M ⊗[R] A, TensorProduct.lid R A ((φ ∘ₗ actR ρ χ).rTensor A u) =
      G (TensorProduct.assoc R M A A (ρ.rTensor A u)) := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun x c => ?_) (fun x y hx hy => by
      simp only [map_add, hx, hy])
    have : ∀ v : M ⊗[R] A, φ (TensorProduct.rid R M (χ.lTensor M v)) • c =
        G (TensorProduct.assoc R M A A (v ⊗ₜ[R] c)) := by
      intro v
      refine TensorProduct.induction_on v (by simp) (fun x z => ?_) (fun s t hs ht => by
        simp only [map_add, add_smul, add_tmul, hs, ht])
      simp [G, smul_smul]
    simpa only [LinearMap.rTensor_tmul, lid_tmul, LinearMap.comp_apply] using this (ρ x)
  have e2 : ∀ u : M ⊗[R] A, onFirst χ (TensorProduct.lid R A (φ.rTensor A u)) =
      G (comul.lTensor M u) := by
    intro u
    refine TensorProduct.induction_on u (by simp) (fun x c => ?_) (fun x y hx hy => by
      simp only [map_add, hx, hy])
    simp [G, onFirst]
  rw [e1, e2, hρ]

/-- A functional that acts on `M` by `-1` acts by `-1` through both legs of every coefficient. -/
theorem legs_neg_one (χ : A →ₗ[R] R) (hχ : actR ρ χ = -LinearMap.id) (a : Module.End R M) :
    onFirst χ (endCoeff ρ t a) = -endCoeff ρ t a ∧
      onSecond χ (endCoeff ρ t a) = -endCoeff ρ t a := by
  rw [← endCoeff_comp_actR ρ hρ t ht, ← endCoeff_actR_comp ρ hρ t ht, hχ]
  simp

end Legs

section Product

variable [Ring A] [Algebra R A]

/-- The product coaction `m ⊗ n ↦ m₀ ⊗ n₀ ⊗ m₁ n₁`. -/
noncomputable def prodCoaction (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : N →ₗ[R] N ⊗[R] A) :
    M ⊗[R] N →ₗ[R] (M ⊗[R] N) ⊗[R] A :=
  (LinearMap.mul' R A).lTensor (M ⊗[R] N) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R M A N A).toLinearMap ∘ₗ TensorProduct.map ρ ρ'

/-- **Strands multiply.** The coefficient of `a ⊗ b` is the product of the coefficients. -/
theorem endCoeff_map (ρ : M →ₗ[R] M ⊗[R] A) (ρ' : N →ₗ[R] N ⊗[R] A)
    (t : Module.Dual R M ⊗[R] M) (t' : Module.Dual R N ⊗[R] N)
    (T : Module.Dual R (M ⊗[R] N) ⊗[R] (M ⊗[R] N))
    (ht : dualTensorHom R M M t = LinearMap.id) (ht' : dualTensorHom R N N t' = LinearMap.id)
    (hT : dualTensorHom R (M ⊗[R] N) (M ⊗[R] N) T = LinearMap.id)
    (a : Module.End R M) (b : Module.End R N) :
    endCoeff (prodCoaction ρ ρ') T (TensorProduct.map a b) = endCoeff ρ t a * endCoeff ρ' t' b := by
  obtain ⟨s, rfl⟩ := exists_dualTensorHom t ht a
  obtain ⟨s', rfl⟩ := exists_dualTensorHom t' ht' b
  refine TensorProduct.induction_on s (by simp) (fun φ m => ?_) (fun x y hx hy => by
    rw [map_add, TensorProduct.map_add_left, map_add, map_add, add_mul, hx, hy])
  refine TensorProduct.induction_on s' (by simp) (fun ψ n => ?_) (fun x y hx hy => by
    rw [map_add, TensorProduct.map_add_right, map_add, map_add, mul_add, hx, hy])
  rw [map_dualTensorHom, endCoeff_dualTensorHom _ T hT, endCoeff_dualTensorHom ρ t ht,
    endCoeff_dualTensorHom ρ' t' ht', coeff_tmul, coeff_tmul, coeff_tmul]
  simp only [prodCoaction, LinearMap.comp_apply, TensorProduct.map_tmul, LinearEquiv.coe_coe]
  generalize ρ m = u
  generalize ρ' n = v
  refine TensorProduct.induction_on u (by simp) (fun x c => ?_) (fun x y hx hy => by
    simp only [add_tmul, map_add, add_mul, hx, hy])
  refine TensorProduct.induction_on v (by simp) (fun y d => ?_) (fun x y hx hy => by
    simp only [tmul_add, map_add, mul_add, hx, hy])
  simp [smul_smul, mul_comm]

end Product

end Coalgebra

#print axioms Coalgebra.endCoeff_comm
#print axioms Coalgebra.endCoeff_spread
#print axioms Coalgebra.spread_commute
#print axioms Coalgebra.endCoeff_two_channels
#print axioms Coalgebra.endCoeff_actR_comp
#print axioms Coalgebra.endCoeff_comp_actR
#print axioms Coalgebra.endCoeff_map

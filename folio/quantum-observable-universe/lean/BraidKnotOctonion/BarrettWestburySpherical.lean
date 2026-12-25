import MathlibExt.HopfAntipodeAntimul
import Mathlib.LinearAlgebra.Dual.Basis
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Contraction


/-!
# QOU.BraidsAndKnots.BarrettWestburySpherical — modules over a spherical Hopf algebra

-- Ref: [barrett-westbury1993] Def. 3.1 and Prop. 3.6, §3, p. 13 (arXiv hep-th/9310164v2).

A **spherical Hopf algebra** (Def. 3.1) is a Hopf algebra `A` over a commutative ring `F` with an
invertible `w` such that

1. `γ²(a) = w a w⁻¹` (`γ` the antipode),
2. `Δ(w) = w ⊗ w`,
3. (with 4.) `γ(w) = w⁻¹`, `ε(w) = 1` — consequences of 2;
5. `tr(θ w) = tr(θ w⁻¹)` for every left `A`-module `V` finitely generated projective over `F` and
   every `θ ∈ End_A(V)`.

**Prop. 3.6.** The category of left `A`-modules that are finitely generated and free over `F`
(the paper's standing convention) is a spherical category, with pivotal structure `τ` built from
`w`, `tr_L(θ) = tr(θ w)` and `tr_R(θ) = tr(θ w⁻¹)`.

## What is formalised

An `A`-module structure on an `F`-module `V` is an algebra map `ρ : A →ₐ[F] End_F V`; a morphism
is an `F`-linear map intertwining two of them. Mathlib has no monoidal or rigid category of
modules over a Hopf algebra (only categories *of* bialgebras), so we do not assemble a
`CategoryTheory.MonoidalCategory` instance. Instead we prove each structural ingredient of the
proposition at the level of modules and maps, which is what the paper's proof consists of:

* `contra ρ`: the contragredient `ρ*(a) = (ρ(γa))ᵀ` is again an algebra map — this needs
  `γ(ab) = γ(b)γ(a)`, proved in `MathlibExt.HopfAntipodeAntimul.antipode_mul`.
* `tensorRep ρ σ`: the tensor product module via `Δ` (multiplicative because `Δ` is), and
  `tensorRep_w`: `w` acts on `V ⊗ W` as `ρ(w) ⊗ σ(w)` (from `Δ(w) = w ⊗ w`) — the monoidality of
  the pivotal structure.
* `pivot ρ = ev ∘ ρ(w) : V → V**` intertwines `ρ` with the double contragredient
  (`pivot_intertwines`, from `γ² = Ad w`), is natural in intertwiners (`pivot_natural`), and is
  bijective for `V` free of finite rank (`pivot_bijective`).
* `leftTrace`, `rightTrace`: the categorical traces, written out with the coevaluation
  `1 ↦ Σ bᵢ ⊗ bᵢ*` of a basis and the pivotal map. `leftTrace_eq`: `tr_L(θ) = tr(w θ)`;
  `rightTrace_eq`: `tr_R(θ) = tr(θ w⁻¹)`. Both are therefore independent of the basis.
* `barrettWestbury_prop36`: the bundle, with `tr_L = tr_R` on `End_A(V)` from condition 5.

## A convention in the proof text

The paper's proof says `τ` is "the natural identification `a → a**` followed by multiplication by
`w⁻¹`". With the contragredient `(a·f)(v) = f(γ(a)v)` and `γ²(a) = w a w⁻¹`, the map that is a
module map is `v ↦ ev(w v)` (`pivot_intertwines`); `v ↦ ev(w⁻¹ v)` is one only if
`γ²(a) = w⁻¹ a w`. With `pivot = ev ∘ w` the traces come out exactly as the proposition states,
`tr(θ w)` and `tr(θ w⁻¹)`; with `ev ∘ w⁻¹` they would be swapped. So the statement is right and the
`w⁻¹` in the proof text is a convention slip. (Our `tr(w θ)` equals `tr(θ w)` by cyclicity.)

§7c: the base ring is an arbitrary commutative ring `F`, as in the source.
-/

namespace QOU.BraidsAndKnots.BarrettWestburySpherical

open TensorProduct Module HopfAlgebra MathlibExt.HopfAntipodeAntimul

variable {F : Type*} [CommRing F] {A : Type*} [Ring A] [HopfAlgebra F A]
variable {V : Type*} [AddCommGroup V] [Module F V]
variable {W : Type*} [AddCommGroup W] [Module F W]

/-! ## The contragredient module -/

/-- The contragredient representation `ρ*(a) = (ρ(γ a))ᵀ` on `V* = Dual F V`, i.e.
`(a·f)(v) = f(γ(a) v)`. It is multiplicative because `γ` reverses products. -/
noncomputable def contra (ρ : A →ₐ[F] Module.End F V) : A →ₐ[F] Module.End F (Dual F V) :=
  AlgHom.ofLinearMap (Dual.transpose ∘ₗ ρ.toLinearMap ∘ₗ antipode F)
    (by ext f v; simp [antipode_one, Dual.transpose_apply])
    (fun a b => by
      ext f v
      simp [antipode_mul, Dual.transpose_apply])

theorem contra_apply (ρ : A →ₐ[F] Module.End F V) (a : A) (f : Dual F V) (v : V) :
    contra ρ a f v = f (ρ (antipode F a) v) := rfl

/-! ## The tensor product module -/

/-- The action of `A` on `V ⊗ W` through the coproduct, `a ↦ Σ ρ(a₁) ⊗ σ(a₂)`. -/
noncomputable def tensorAct (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) :
    A →ₗ[F] Module.End F (V ⊗[F] W) :=
  homTensorHomMap (RingHom.id F) V W V W ∘ₗ TensorProduct.map ρ.toLinearMap σ.toLinearMap ∘ₗ
    Coalgebra.comul

theorem tensorAct_mul (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) (a b : A) :
    tensorAct ρ σ (a * b) = tensorAct ρ σ a * tensorAct ρ σ b := by
  simp only [tensorAct, LinearMap.coe_comp, Function.comp_apply, Bialgebra.comul_mul]
  generalize Coalgebra.comul (R := F) a = X
  generalize Coalgebra.comul (R := F) b = Y
  induction X using TensorProduct.induction_on with
  | zero => simp
  | add X X' hX hX' => simp only [add_mul, map_add, hX, hX']
  | tmul a₁ a₂ =>
    induction Y using TensorProduct.induction_on with
    | zero => simp
    | add Y Y' hY hY' => simp only [mul_add, map_add, hY, hY']
    | tmul b₁ b₂ =>
      ext v u
      simp

theorem tensorAct_one (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) :
    tensorAct ρ σ 1 = 1 := by
  ext v u
  simp [tensorAct, Bialgebra.comul_one, Algebra.TensorProduct.one_def]

/-- `V ⊗ W` as an `A`-module. -/
noncomputable def tensorRep (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) :
    A →ₐ[F] Module.End F (V ⊗[F] W) :=
  AlgHom.ofLinearMap (tensorAct ρ σ) (tensorAct_one ρ σ) (tensorAct_mul ρ σ)

/-- **Monoidality of the pivotal element**: a group-like `w` acts on `V ⊗ W` as `ρ(w) ⊗ σ(w)`. -/
theorem tensorRep_grouplike (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) {w : A}
    (hw : Coalgebra.comul (R := F) w = w ⊗ₜ w) :
    tensorRep ρ σ w = TensorProduct.map (ρ w) (σ w) := by
  ext v u
  simp [tensorRep, tensorAct, hw]

/-! ## The pivotal map -/

/-- The pivotal map `τ = ev ∘ ρ(w) : V → V**`. -/
noncomputable def pivot (ρ : A →ₐ[F] Module.End F V) (w : A) : V →ₗ[F] Dual F (Dual F V) :=
  Dual.eval F V ∘ₗ ρ w

theorem pivot_apply (ρ : A →ₐ[F] Module.End F V) (w : A) (v : V) (f : Dual F V) :
    pivot ρ w v f = f (ρ w v) := rfl

/-- **`τ` is a module map** `V → V**` when `γ²(a) = w a w⁻¹`. -/
theorem pivot_intertwines (ρ : A →ₐ[F] Module.End F V) (w : Aˣ)
    (hS2 : ∀ a : A, antipode F (antipode F a) = (w : A) * a * ((w⁻¹ : Aˣ) : A)) (a : A) :
    pivot ρ w ∘ₗ ρ a = contra (contra ρ) a ∘ₗ pivot ρ w := by
  ext v f
  simp only [LinearMap.coe_comp, Function.comp_apply, pivot_apply, contra_apply, hS2]
  rw [← Module.End.mul_apply, ← map_mul, ← Module.End.mul_apply, ← map_mul, mul_assoc,
    mul_assoc, Units.inv_mul, mul_one]

/-- `τ` is natural: for a module map `g : V → W`, `τ_W ∘ g = g** ∘ τ_V`. -/
theorem pivot_natural (ρ : A →ₐ[F] Module.End F V) (σ : A →ₐ[F] Module.End F W) (w : A)
    (g : V →ₗ[F] W) (hg : ∀ a, g ∘ₗ ρ a = σ a ∘ₗ g) :
    pivot σ w ∘ₗ g = g.dualMap.dualMap ∘ₗ pivot ρ w := by
  ext v f
  have := LinearMap.congr_fun (hg w) v
  simp only [LinearMap.coe_comp, Function.comp_apply] at this
  simp [pivot_apply, LinearMap.dualMap_apply, this]

/-- `τ` inverts to `ρ(w⁻¹) ∘ ev⁻¹`: `τ(w⁻¹ v) = ev v`. -/
theorem pivot_inv (ρ : A →ₐ[F] Module.End F V) (w : Aˣ) (v : V) :
    pivot ρ w (ρ ↑w⁻¹ v) = Dual.eval F V v := by
  ext f
  rw [pivot_apply, ← Module.End.mul_apply, ← map_mul, Units.mul_inv, map_one,
    Module.End.one_apply, Dual.eval_apply]

theorem pivot_bijective [Module.Free F V] [Module.Finite F V] (ρ : A →ₐ[F] Module.End F V)
    (w : Aˣ) : Function.Bijective (pivot ρ w) := by
  have hρ : Function.Bijective (ρ w) := by
    refine Function.bijective_iff_has_inverse.mpr ⟨ρ ↑w⁻¹, fun v => ?_, fun v => ?_⟩
    · rw [← Module.End.mul_apply, ← map_mul, Units.inv_mul, map_one, Module.End.one_apply]
    · rw [← Module.End.mul_apply, ← map_mul, Units.mul_inv, map_one, Module.End.one_apply]
  exact (Module.evalEquiv F V).bijective.comp hρ

/-! ## The two traces -/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The categorical **left trace** `ev_{V*} ∘ (τθ ⊗ 1) ∘ coev_V`, with `coev_V(1) = Σ bᵢ ⊗ bᵢ*`. -/
noncomputable def leftTrace (b : Basis ι F V) (ρ : A →ₐ[F] Module.End F V) (w : Aˣ)
    (θ : Module.End F V) : F :=
  ∑ i, pivot ρ w (θ (b i)) (b.dualBasis i)

/-- The categorical **right trace** `ev_V ∘ (1 ⊗ θ) ∘ (1 ⊗ τ⁻¹) ∘ coev_{V*}`, with
`coev_{V*}(1) = Σ bᵢ* ⊗ ev(bᵢ)` and `τ⁻¹(ev bᵢ) = w⁻¹ bᵢ` (`pivot_inv`). -/
noncomputable def rightTrace (b : Basis ι F V) (ρ : A →ₐ[F] Module.End F V) (w : Aˣ)
    (θ : Module.End F V) : F :=
  ∑ i, b.dualBasis i (θ (ρ ↑w⁻¹ (b i)))

theorem trace_eq_sum (b : Basis ι F V) (f : Module.End F V) :
    LinearMap.trace F V f = ∑ i, b.repr (f (b i)) i := by
  rw [LinearMap.trace_eq_matrix_trace F b, Matrix.trace]
  simp [LinearMap.toMatrix_apply]

/-- `tr_L(θ) = tr(w θ)` (`= tr(θ w)` by cyclicity), whatever the basis. -/
theorem leftTrace_eq (b : Basis ι F V) (ρ : A →ₐ[F] Module.End F V) (w : Aˣ)
    (θ : Module.End F V) : leftTrace b ρ w θ = LinearMap.trace F V (θ * ρ w) := by
  rw [LinearMap.trace_mul_comm, trace_eq_sum b]
  simp [leftTrace, pivot_apply]

/-- `tr_R(θ) = tr(θ w⁻¹)`, whatever the basis. -/
theorem rightTrace_eq (b : Basis ι F V) (ρ : A →ₐ[F] Module.End F V) (w : Aˣ)
    (θ : Module.End F V) : rightTrace b ρ w θ = LinearMap.trace F V (θ * ρ ↑w⁻¹) := by
  rw [trace_eq_sum b]
  simp [rightTrace]

/-! ## Spherical Hopf algebras and Prop. 3.6 -/

/-- `θ` is an endomorphism of the `A`-module `(V, ρ)`. -/
def IsModuleEnd (ρ : A →ₐ[F] Module.End F V) (θ : Module.End F V) : Prop := ∀ a, θ * ρ a = ρ a * θ

/-- **Barrett–Westbury Def. 3.1**: `(A, w)` is a spherical Hopf algebra. Condition 5 is stated for
every `F`-module that is finitely generated and projective (in `Type`). Conditions 3–4 follow
from 2 and are not repeated. -/
structure SphericalHopf (F A : Type*) [CommRing F] [Ring A] [HopfAlgebra F A] where
  /-- the pivotal element -/
  w : Aˣ
  /-- (1) `γ²(a) = w a w⁻¹` -/
  sq : ∀ a : A, antipode F (antipode F a) = (w : A) * a * ((w⁻¹ : Aˣ) : A)
  /-- (2) `w` is group-like -/
  grouplike : Coalgebra.comul (R := F) (w : A) = (w : A) ⊗ₜ (w : A)
  /-- (5) the trace condition -/
  trace_cond : ∀ (V : Type) [AddCommGroup V] [Module F V] [Module.Finite F V]
    [Module.Projective F V] (ρ : A →ₐ[F] Module.End F V) (θ : Module.End F V),
    IsModuleEnd ρ θ → LinearMap.trace F V (θ * ρ w) = LinearMap.trace F V (θ * ρ ↑w⁻¹)

/-- **Example 3.2(1)**: an involutory Hopf algebra (`γ² = id`) is spherical with `w = 1`. This also
shows the structure is inhabited (e.g. by `F` itself, or by a group algebra). -/
def SphericalHopf.ofInvolutory (hS : ∀ a : A, antipode F (antipode F a) = a) :
    SphericalHopf F A where
  w := 1
  sq a := by simp [hS]
  grouplike := by simp [Bialgebra.comul_one, Algebra.TensorProduct.one_def]
  trace_cond _ _ _ _ _ ρ θ _ := by simp

/-- **Barrett–Westbury Prop. 3.6**, as its ingredients: for every `A`-module `V` free of finite
rank over `F`, (i) the pivotal map is a bijective module map `V → V**`, natural in module maps;
(ii) `w` acts on tensor products as `ρ(w) ⊗ σ(w)`; (iii) for every basis, the categorical traces
are `tr_L(θ) = tr(θ w)` and `tr_R(θ) = tr(θ w⁻¹)`; and (iv) they agree on `End_A(V)`.

Cited result: arxiv-hep-th-9310164v2#proposition:3.6 -/
def BarrettWestburyProp36 (H : SphericalHopf F A) : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module F V] [Module.Free F V] [Module.Finite F V]
    (ρ : A →ₐ[F] Module.End F V),
    (∀ a, pivot ρ H.w ∘ₗ ρ a = contra (contra ρ) a ∘ₗ pivot ρ H.w) ∧
    Function.Bijective (pivot ρ H.w) ∧
    (∀ (W : Type) [AddCommGroup W] [Module F W] (σ : A →ₐ[F] Module.End F W)
      (g : V →ₗ[F] W), (∀ a, g ∘ₗ ρ a = σ a ∘ₗ g) →
        pivot σ H.w ∘ₗ g = g.dualMap.dualMap ∘ₗ pivot ρ H.w) ∧
    (∀ (W : Type) [AddCommGroup W] [Module F W] (σ : A →ₐ[F] Module.End F W),
      tensorRep ρ σ H.w = TensorProduct.map (ρ H.w) (σ H.w)) ∧
    (∀ (b : Basis (Module.Free.ChooseBasisIndex F V) F V) (θ : Module.End F V),
      leftTrace b ρ H.w θ = LinearMap.trace F V (θ * ρ H.w) ∧
      rightTrace b ρ H.w θ = LinearMap.trace F V (θ * ρ ↑H.w⁻¹) ∧
      (IsModuleEnd ρ θ → leftTrace b ρ H.w θ = rightTrace b ρ H.w θ))

/-- **Prop. 3.6 holds.**

Cited result: arxiv-hep-th-9310164v2#proposition:3.6 -/
theorem barrettWestbury_prop36 (H : SphericalHopf F A) : BarrettWestburyProp36 H := by
  intro V _ _ _ _ ρ
  refine ⟨pivot_intertwines ρ H.w H.sq, pivot_bijective ρ H.w,
    fun W _ _ σ g hg => pivot_natural ρ σ H.w g hg,
    fun W _ _ σ => tensorRep_grouplike ρ σ H.grouplike, fun b θ => ?_⟩
  classical
  refine ⟨leftTrace_eq b ρ H.w θ, rightTrace_eq b ρ H.w θ, fun hθ => ?_⟩
  rw [leftTrace_eq, rightTrace_eq]
  exact H.trace_cond V ρ θ hθ

end QOU.BraidsAndKnots.BarrettWestburySpherical

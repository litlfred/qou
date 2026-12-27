import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Smooth functions on a quotient, as invariant functions

Let `𝔸` be a normed `ℝ`-algebra, `U ⊆ 𝔸` open and `Γ ⊆ 𝔸` a set of elements with `Γ U ⊆ U`.
`smoothInv` is the algebra of smooth functions `f` on `U` with `f (γ m) = f m`. For `𝔸 = M₂(ℝ)`,
`U = {det > 0}` and `Γ` the product of the inverse image in `SL₂(ℝ)` of a discrete group
`Γ₀ ⊆ PSL₂(ℝ)` with the positive scalars, these are the smooth functions on `Γ₀\PSL₂(ℝ)`: the map from
`U` to that quotient is a surjective submersion with these orbits as fibres.

Archimedean step: T3 ext0_eventuallyEq   a function on an open set has a germ at each point
-/

namespace QOU.FluidDynamics.RightFields
open Set Topology
open scoped ContDiff
noncomputable section
variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]

/-- The function on `𝔸` that is `f` on `U` and `0` elsewhere. -/
def ext0 {U : Set 𝔸} (f : U → ℝ) : 𝔸 → ℝ := Function.extend Subtype.val f 0

/-- `U` is open and every `γ ∈ Γ` maps `U` into itself by left multiplication. -/
structure IsActionDomain (U Γ : Set 𝔸) : Prop where
  isOpen : IsOpen U
  mul_mem : ∀ γ ∈ Γ, ∀ m ∈ U, γ * m ∈ U

variable {U Γ : Set 𝔸}

/-- The smooth functions `f` on `U` with `f (γ m) = f m` for `γ ∈ Γ`. -/
def smoothInv (h : IsActionDomain U Γ) : Subalgebra ℝ (U → ℝ) where
  carrier := {f | ContDiffOn ℝ ∞ (ext0 f) U ∧
    ∀ γ (hγ : γ ∈ Γ) (m : U), f ⟨γ * m, h.mul_mem γ hγ m m.2⟩ = f m}
  mul_mem' {f g} hf hg := ⟨(hf.1.mul hg.1).congr fun m hm => by
      have e := fun k : U → ℝ => Subtype.val_injective.extend_apply k 0 ⟨m, hm⟩
      exact (e _).trans (congrArg₂ (· * ·) (e f).symm (e g).symm),
    fun γ hγ m => by simp only [Pi.mul_apply, hf.2 γ hγ m, hg.2 γ hγ m]⟩
  add_mem' {f g} hf hg := ⟨(hf.1.add hg.1).congr fun m hm => by
      have e := fun k : U → ℝ => Subtype.val_injective.extend_apply k 0 ⟨m, hm⟩
      exact (e _).trans (congrArg₂ (· + ·) (e f).symm (e g).symm),
    fun γ hγ m => by simp only [Pi.add_apply, hf.2 γ hγ m, hg.2 γ hγ m]⟩
  algebraMap_mem' r := ⟨(contDiffOn_const (c := r)).congr fun m hm =>
      Subtype.val_injective.extend_apply (fun _ : U => r) (0 : 𝔸 → ℝ) ⟨m, hm⟩,
    fun _ _ _ => rfl⟩

/-- Near a point of `U`, a function `F` that agrees with `f` on `U` agrees with `ext0 f`. -/
theorem ext0_eventuallyEq (h : IsActionDomain U Γ) {f : U → ℝ} {F : 𝔸 → ℝ}
    (hF : ∀ m : U, f m = F m) (m : U) : ext0 f =ᶠ[𝓝 (m : 𝔸)] F :=
  Filter.eventually_of_mem (h.isOpen.mem_nhds m.2) fun a ha =>
    (Subtype.val_injective.extend_apply f 0 ⟨a, ha⟩).trans (hF ⟨a, ha⟩)

end
end QOU.FluidDynamics.RightFields

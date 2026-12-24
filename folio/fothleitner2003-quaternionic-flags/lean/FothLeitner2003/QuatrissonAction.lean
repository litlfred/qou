import FothLeitner2003.SchoutenLie
import Mathlib.LinearAlgebra.Dual.Defs

/-!
# Theorem 6.1 of [fothleitner2003]: the Lie derivative of `ξ` along a multiplicative action

A quatrisson group `(H, μ)` acts on `(P, ξ)` from the right, and the action is multiplicative
[fothleitner2003, Def. 5.2]:

`ξ(ph) = (σ_h)_* ξ(p) + (σ_p)_* μ(h)`, with `σ_h(p) = σ_p(h) = ph`.

The theorem says that the Lie derivative of `ξ` along the vector field `γ(X)` of `X ∈ 𝔥` is
`⋀⁴γ (d_e μ)(X)`. This file proves it from the formal properties of the maps involved, over any
commutative ring.

* The tangent spaces of `P` and `H` are modules `TP p`, `TH h`; `𝔥` is the Lie algebra.
* Pushing forward by `h⁻¹` gives `back p h : TP (ph) → TP p`, and by right translation
  `rt h : TH h → 𝔥`. The chain rule for `(p h) h⁻¹ = p` and for `(p h') h⁻¹ = p (h' h⁻¹)` gives
  `back ∘ (σ_h)_* = id` and `back ∘ (σ_p)_* = γ_p ∘ rt`.
* The Lie derivative at `p` is the derivative at `h = e` in the direction `X` of
  `h ↦ back_* ξ(ph)`, and `(d_e μ)(X)` is that of `h ↦ rt_* μ(h)`.
* A derivative at `e` in one direction is a linear functional `D` on functions on `H` that
  vanishes on constants. `IsDer D f m` says that `f` has the derivative `m`, tested on all linear
  functionals. For smooth `f` with values in a finite-dimensional real space this is the usual
  derivative.

`theorem_6_1` is the first formula and `theorem_6_1_bracket` the second. For a
differentiable action of a Lie group `QuatrissonActionSmooth` proves the chain rules and both
formulas for the derivative along the flow.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §6, Theorem 6.1;
-- its proof is said there to be analogous to that of [luweinstein1990, Theorem 2.6].
-/

namespace FothLeitner2003.QuatrissonAction

open ExteriorAlgebra

variable {K : Type*} [CommRing K] {H : Type*}

/-- `f` has the derivative `m` under the directional derivative `D`. -/
def IsDer (D : (H → K) →ₗ[K] K) {M : Type*} [AddCommGroup M] [Module K M] (f : H → M) (m : M) :
    Prop :=
  ∀ φ : Module.Dual K M, D (fun h => φ (f h)) = φ m

section IsDer

variable {D : (H → K) →ₗ[K] K} {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N]
  [Module K N]

/-- Linear maps commute with the derivative. -/
lemma IsDer.map {f : H → M} {m : M} (hf : IsDer D f m) (T : M →ₗ[K] N) :
    IsDer D (fun h => T (f h)) (T m) := fun φ => hf (φ ∘ₗ T)

/-- A constant does not change the derivative. -/
lemma IsDer.const_add (hD : D 1 = 0) {f : H → M} {m : M} (hf : IsDer D f m) (c : M) :
    IsDer D (fun h => c + f h) m := fun φ => by
  have h1 : (fun h => φ (c + f h)) = φ c • (1 : H → K) + fun h => φ (f h) := by
    funext h; simp
  rw [h1, map_add, map_smul, hD, smul_zero, zero_add, hf φ]

/-- Derivatives are unique when functionals separate points, for example in a free module. -/
lemma IsDer.unique (hM : ∀ x : M, (∀ φ : Module.Dual K M, φ x = 0) → x = 0) {f : H → M}
    {m m' : M} (hf : IsDer D f m) (hf' : IsDer D f m') : m = m' := by
  refine sub_eq_zero.1 (hM _ fun φ => ?_)
  rw [map_sub, ← hf φ, ← hf' φ, sub_self]

end IsDer

variable {P : Type*} (act : P → H → P)
variable {TP : P → Type*} [∀ p, AddCommGroup (TP p)] [∀ p, Module K (TP p)]
variable {TH : H → Type*} [∀ h, AddCommGroup (TH h)] [∀ h, Module K (TH h)]
variable {𝔥 : Type*} [AddCommGroup 𝔥] [Module K 𝔥]

/-- The maps between tangent spaces that a right action induces, with their chain rules. -/
structure Pushforwards (act : P → H → P) (TP : P → Type*) [∀ p, AddCommGroup (TP p)]
    [∀ p, Module K (TP p)] (TH : H → Type*) [∀ h, AddCommGroup (TH h)] [∀ h, Module K (TH h)]
    (𝔥 : Type*) [AddCommGroup 𝔥] [Module K 𝔥] where
  /-- Pushforward along `σ_h : p ↦ ph`. -/
  dσ : ∀ p h, TP p →ₗ[K] TP (act p h)
  /-- Pushforward along the orbit map `σ_p : h ↦ ph`. -/
  dO : ∀ p h, TH h →ₗ[K] TP (act p h)
  /-- Pushforward along `σ_{h⁻¹}`, from `ph` to `p`. -/
  back : ∀ p h, TP (act p h) →ₗ[K] TP p
  /-- Pushforward along right translation by `h⁻¹`, from `h` to `e`. -/
  rt : ∀ h, TH h →ₗ[K] 𝔥
  /-- `X ↦ γ(X)(p)`, the derivative of the orbit map at `e`. -/
  γ : ∀ p, 𝔥 →ₗ[K] TP p
  back_dσ : ∀ p h, back p h ∘ₗ dσ p h = LinearMap.id
  back_dO : ∀ p h, back p h ∘ₗ dO p h = γ p ∘ₗ rt h

variable {act}
variable (F : Pushforwards (K := K) act TP TH 𝔥)

/-- The action is multiplicative [fothleitner2003, Def. 5.2]. -/
def IsMultiplicative (ξ : ∀ p, ExteriorAlgebra K (TP p)) (μ : ∀ h, ExteriorAlgebra K (TH h)) :
    Prop :=
  ∀ p h, ξ (act p h) = map (F.dσ p h) (ξ p) + map (F.dO p h) (μ h)

/-- For a multiplicative action, `ξ(ph)` moved back to `p` differs from `ξ(p)` by the image of
`μ(h)` under `γ`. -/
lemma back_ξ {ξ : ∀ p, ExteriorAlgebra K (TP p)} {μ : ∀ h, ExteriorAlgebra K (TH h)}
    (hm : IsMultiplicative F ξ μ) (p : P) (h : H) :
    map (F.back p h) (ξ (act p h)) = ξ p + map (F.γ p) (map (F.rt h) (μ h)) := by
  rw [hm p h, map_add]
  have h1 : map (F.back p h) (map (F.dσ p h) (ξ p)) = ξ p := by
    rw [← AlgHom.comp_apply, map_comp_map, F.back_dσ, map_id, AlgHom.id_apply]
  have h2 : map (F.back p h) (map (F.dO p h) (μ h)) = map (F.γ p) (map (F.rt h) (μ h)) := by
    rw [← AlgHom.comp_apply, map_comp_map, F.back_dO, ← map_comp_map, AlgHom.comp_apply]
  rw [h1, h2]

/-- **Theorem 6.1 of [fothleitner2003], first formula**: `L_{γ(X)} ξ = ⋀⁴γ (d_e μ)(X)`. Here `D`
is the derivative at `e` in the direction `X`, and `δ = (d_e μ)(X)`. The degree plays no role. -/
theorem theorem_6_1 {D : (H → K) →ₗ[K] K} (hD : D 1 = 0) {ξ : ∀ p, ExteriorAlgebra K (TP p)}
    {μ : ∀ h, ExteriorAlgebra K (TH h)} (hm : IsMultiplicative F ξ μ)
    {δ : ExteriorAlgebra K 𝔥} (hδ : IsDer D (fun h => map (F.rt h) (μ h)) δ) (p : P) :
    IsDer D (fun h => map (F.back p h) (ξ (act p h))) (map (F.γ p) δ) := by
  simp only [back_ξ F hm]
  exact (hδ.map (map (F.γ p)).toLinearMap).const_add hD (ξ p)

/-- The value of `x` on `ω₁ ∧ ω₂ ∧ ω₃ ∧ ω₄`. -/
noncomputable def pair {V : Type*} [AddCommGroup V] [Module K V] (ω : Fin 4 → Module.Dual K V) :
    ExteriorAlgebra K V →ₗ[K] K :=
  algebraMapInv.toLinearMap ∘ₗ SchoutenLie.cl (ω 3) ∘ₗ SchoutenLie.cl (ω 2) ∘ₗ
    SchoutenLie.cl (ω 1) ∘ₗ SchoutenLie.cl (ω 0)

/-- The `4`-bracket on `𝔥*`: the dual of `d_e μ : 𝔥 → ⋀⁴𝔥`. -/
noncomputable def bracket4 (dμ : 𝔥 →ₗ[K] ExteriorAlgebra K 𝔥) (ζ : Fin 4 → Module.Dual K 𝔥) :
    Module.Dual K 𝔥 := pair ζ ∘ₗ dμ

/-- Contraction is natural. -/
lemma cl_map' {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (φ : V →ₗ[K] W) (d : Module.Dual K W) (x : ExteriorAlgebra K V) :
    SchoutenLie.cl d (map φ x) = map φ (SchoutenLie.cl (d ∘ₗ φ) x) := by
  have h : SchoutenLie.cl d ∘ₗ (map φ).toLinearMap =
      (map φ).toLinearMap ∘ₗ SchoutenLie.cl (d ∘ₗ φ) := by
    refine SchoutenLie.ext_ιMulti fun p v => ?_
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_apply_ιMulti]
    rcases p with _ | p
    · simp [SchoutenLie.cl_one]
    · rw [SchoutenLie.cl_ιMulti, SchoutenLie.cl_ιMulti, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, map_apply_ιMulti]
      rfl
  exact LinearMap.congr_fun h x

/-- Pairing is natural: `⟨ω₁ ∧ … ∧ ω₄, φ_* x⟩ = ⟨φ^*ω₁ ∧ … ∧ φ^*ω₄, x⟩`. -/
lemma pair_map {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (φ : V →ₗ[K] W) (ω : Fin 4 → Module.Dual K W) (x : ExteriorAlgebra K V) :
    pair ω (map φ x) = pair (fun i => ω i ∘ₗ φ) x := by
  simp only [pair, LinearMap.comp_apply, cl_map']
  have h : algebraMapInv.comp (map φ) = (algebraMapInv : ExteriorAlgebra K V →ₐ[K] K) := by
    ext v; simp [algebraMapInv]
  exact AlgHom.congr_fun h _

/-- **Theorem 6.1 of [fothleitner2003], second formula**:
`(L_{γ(X)} ξ)(ω₁ ∧ ω₂ ∧ ω₃ ∧ ω₄) = ⟨[ζ₁, ζ₂, ζ₃, ζ₄], X⟩` with `⟨ζ_i, X⟩ = ⟨ω_i, γ(X)⟩`. Here
`D X` is the derivative at `e` in the direction `X`, and `dμ = d_e μ`. -/
theorem theorem_6_1_bracket {D : 𝔥 → (H → K) →ₗ[K] K} (hD : ∀ X, D X 1 = 0)
    {ξ : ∀ p, ExteriorAlgebra K (TP p)} {μ : ∀ h, ExteriorAlgebra K (TH h)}
    (hm : IsMultiplicative F ξ μ) {dμ : 𝔥 →ₗ[K] ExteriorAlgebra K 𝔥}
    (hdμ : ∀ X, IsDer (D X) (fun h => map (F.rt h) (μ h)) (dμ X)) (p : P)
    (ω : Fin 4 → Module.Dual K (TP p)) (X : 𝔥) :
    D X (fun h => pair ω (map (F.back p h) (ξ (act p h)))) =
      bracket4 dμ (fun i => ω i ∘ₗ F.γ p) X := by
  rw [theorem_6_1 F (hD X) hm (hdμ X) p (pair ω), pair_map]
  rfl

end FothLeitner2003.QuatrissonAction

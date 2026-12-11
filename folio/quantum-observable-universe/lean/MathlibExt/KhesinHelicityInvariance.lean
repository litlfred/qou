import Mathlib.Geometry.Manifold.MFDeriv.Defs
import Mathlib.Geometry.Manifold.ContMDiff.Defs
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# MathlibExt.KhesinHelicityInvariance — helicity is invariant under volume-preserving diffeomorphisms

-- Ref: [helicity03mmj] Khesin, *Geometry of higher helicities*, Moscow Math. J. 3 (2003),
-- §2, Definition 2.1 and Theorem 2.2, p. 991 (attributed there to Arnold 1974).

**Source statement.** `M` is a 3-manifold (possibly with boundary) with volume form `μ`; `ξ` is a
divergence-free vector field (`ω_ξ := i_ξ μ` closed), tangent to `∂M`, and null-homologous
(`ω_ξ = dα`). Def. 2.1: `H(ξ) = ∫_M ω_ξ ∧ d⁻¹ω_ξ`. Thm 2.2: if `φ : M → M` is a diffeomorphism
with `φ*μ = μ`, then `H(φ_*ξ) = H(ξ)`.

**What comes from Mathlib.** The manifold `M` (any model with corners on `ℝ³`, so boundary is
allowed), vector fields `Π x, TangentSpace I x`, smoothness `ContMDiff` and the manifold
derivative `mfderiv`. The push-forward is `(φ_*ξ)(x) = Dφ_{φ⁻¹x} ξ(φ⁻¹x)`. Mathlib's
`Diffeomorph` and `VectorField.mpullback` exist in source, but their `.olean`s are not in this
checkout's restored cache, so `Diffeo` below is the same notion (an equivalence, smooth with
smooth inverse) restated from `ContMDiff`, and `pushforward` is written out from `mfderiv`.

**Foundation structure.** Mathlib (this revision) has no differential forms on manifolds: no `d`,
no wedge product, no integration, no interior product, no pull-back of forms
(`Mathlib/Analysis/Calculus/DifferentialForm/` does not exist). `FormsCalculus I M Ω` stands for
the de Rham calculus of `M` in degrees `0..3`, as far as Thm 2.2 uses it: `d` with `d² = 0`; the
products `Ω⁰ × Ω² → Ω²`, `Ω¹ × Ω¹ → Ω²`, `Ω² × Ω¹ → Ω³` with the Leibniz rules (stated for a
closed second factor, which is all that is needed); the integral `∫_M : Ω³ → ℝ`, the boundary
integral `∫_{∂M} : Ω² → ℝ`, Stokes `∫_M dβ = ∫_{∂M} β`; the interior product `i_ξ : Ω³ → Ω²`;
pull-back by diffeomorphisms, natural for `d`, the wedge, and `i` (`φ*(i_{φ_*ξ}η) = i_ξ φ*η`),
with `(φ⁻¹)*φ* = id`; the change of variables `∫ φ*η = ∫ η` for `φ` preserving `μ` (such `φ` is
orientation-preserving); and a volume form `μ` with `i_ξ μ = 0 ⇒ ξ = 0`. The statement is
relative to any instance. A degenerate instance with all `Ωᵏ = 0` is ruled out by
`interior_injective` as soon as `M` carries a nonzero vector field.

**Readings.** Tangency of `ξ` to `∂M` is used only through its consequence that `i_ξμ` restricts
to zero on `∂M`, encoded as `∫_{∂M} g·i_ξμ = 0` for every function `g`. The source asserts that
`H` does not depend on the primitive. That holds when `M` is closed (`∫_{∂M} = 0`) or when every
closed 1-form is exact (`H¹_dR(M) = 0`, the source's "`M` simply connected"). It is false in
general for manifolds with boundary and `H¹ ≠ 0`: on a solid torus with `ξ` along the core,
changing `α` by `dθ` changes `∫ω∧α` by `2π · flux`. So the standing hypothesis `WellPosed` is the
disjunction of those two cases, and it states the source's implicit assumption. With it the theorem
follows from the definitions, as the source says ("an immediate consequence of the coordinate-free
definition"). It is **proved** here (`khesinTheorem22_holds`), relative to the structure.

**Named hypothesis.** `KhesinTheorem22`. Cited result: helicity03mmj#theorem:2.2

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Def. 2.1, independence of the primitive.* Printed: `H(ξ)` does not depend on the
primitive `α` with `ω_ξ = dα`. That is false for a manifold with boundary and `H¹ ≠ 0` (solid
torus, core field: changing `α` by `dθ` changes `H` by `2π · flux`). Used: the standing
hypothesis `WellPosed` (`M` closed, or `H¹_dR(M) = 0`). Used in `WellPosed`, hence
`integral_primitive_indep`, `KhesinTheorem22` and `khesinTheorem22_holds`.

## Provenance

Source: Khesin, *Geometry of higher helicities*, Moscow Math. J. 3 (2003), from the extracted
text held at `library/helicity03mmj/sections/`. The statement follows Def. 2.1 and Thm 2.2
there. Every change from them is listed above. Added 2026-11-29.

§7c: helicity is a real number and forms are real-valued, as in the source (`ℝ`).
-/

namespace MathlibExt.KhesinHelicityInvariance

open scoped Manifold ContDiff

noncomputable section

variable {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Vector fields on `M`. -/
abbrev VF (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] := Π x : M, TangentSpace I x

/-- A diffeomorphism `M → M`: an equivalence, smooth with smooth inverse (Mathlib's
`Diffeomorph I I M M ∞`, restated). -/
structure Diffeo (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H) (M : Type*)
    [TopologicalSpace M] [ChartedSpace H M] extends M ≃ M where
  smooth_toFun : ContMDiff I I ∞ toFun
  smooth_invFun : ContMDiff I I ∞ invFun

/-- The inverse diffeomorphism. -/
def Diffeo.symm (φ : Diffeo I M) : Diffeo I M where
  toEquiv := φ.toEquiv.symm
  smooth_toFun := φ.smooth_invFun
  smooth_invFun := φ.smooth_toFun

/-- The push-forward `(φ_*ξ)(x) = Dφ_{φ⁻¹x} ξ(φ⁻¹x)`. -/
def pushforward (φ : Diffeo I M) (ξ : VF I M) : VF I M := fun x =>
  (mfderiv I I φ.toEquiv (φ.toEquiv.symm x) (ξ (φ.toEquiv.symm x)) : EuclideanSpace ℝ (Fin 3))

/-- The de Rham calculus of a 3-manifold with a volume form, in degrees `0..3`
(foundation structure: Mathlib has no differential forms on manifolds). -/
structure FormsCalculus (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H) (M : Type*)
    [TopologicalSpace M] [ChartedSpace H M] (Ω : ℕ → Type*) [∀ k, AddCommGroup (Ω k)]
    [∀ k, Module ℝ (Ω k)] where
  d : ∀ k, Ω k →ₗ[ℝ] Ω (k + 1)
  d_d : ∀ k (w : Ω k), d (k + 1) (d k w) = 0
  /-- function times 2-form -/
  mul02 : Ω 0 →ₗ[ℝ] Ω 2 →ₗ[ℝ] Ω 2
  wedge11 : Ω 1 →ₗ[ℝ] Ω 1 →ₗ[ℝ] Ω 2
  wedge21 : Ω 2 →ₗ[ℝ] Ω 1 →ₗ[ℝ] Ω 3
  /-- `d(gw) = dg ∧ w = w ∧ dg` for closed `w ∈ Ω²` -/
  leibniz02 : ∀ g w, d 2 w = 0 → d 2 (mul02 g w) = wedge21 w (d 0 g)
  /-- `d(α ∧ β) = dα ∧ β` for closed `β ∈ Ω¹` -/
  leibniz11 : ∀ α β, d 1 β = 0 → d 2 (wedge11 α β) = wedge21 (d 1 α) β
  integral : Ω 3 →ₗ[ℝ] ℝ
  bdryIntegral : Ω 2 →ₗ[ℝ] ℝ
  stokes : ∀ β, integral (d 2 β) = bdryIntegral β
  interior : VF I M → Ω 3 →ₗ[ℝ] Ω 2
  pullback : (Diffeo I M) → ∀ k, Ω k →ₗ[ℝ] Ω k
  pullback_d : ∀ φ k (w : Ω k), pullback φ (k + 1) (d k w) = d k (pullback φ k w)
  pullback_wedge21 : ∀ φ w α,
    pullback φ 3 (wedge21 w α) = wedge21 (pullback φ 2 w) (pullback φ 1 α)
  pullback_interior : ∀ φ ξ η,
    pullback φ 2 (interior (pushforward φ ξ) η) = interior ξ (pullback φ 3 η)
  pullback_symm : ∀ φ k (w : Ω k), pullback φ.symm k (pullback φ k w) = w
  /-- the volume form -/
  μ : Ω 3
  interior_injective : ∀ ξ, interior ξ μ = 0 → ξ = 0
  /-- change of variables for a `μ`-preserving (hence orientation-preserving) diffeomorphism -/
  integral_pullback : ∀ φ, pullback φ 3 μ = μ → ∀ η, integral (pullback φ 3 η) = integral η

variable {Ω : ℕ → Type*} [∀ k, AddCommGroup (Ω k)] [∀ k, Module ℝ (Ω k)]
  (C : FormsCalculus I M Ω)

namespace FormsCalculus

/-- `w_ξ = i_ξ μ`. -/
def flux (ξ : VF I M) : Ω 2 := C.interior ξ C.μ

/-- `ξ` is divergence-free: `d(i_ξ μ) = 0` (equivalently `L_ξ μ = 0`). -/
def DivFree (ξ : VF I M) : Prop := C.d 2 (C.flux ξ) = 0

/-- `ξ` is null-homologous: `i_ξ μ` is exact. -/
def NullHomologous (ξ : VF I M) : Prop := ∃ α : Ω 1, C.d 1 α = C.flux ξ

/-- `ξ` is tangent to `∂M`, through its consequence that `i_ξμ|_{∂M} = 0`. -/
def Tangent (ξ : VF I M) : Prop := ∀ g : Ω 0, C.bdryIntegral (C.mul02 g (C.flux ξ)) = 0

-- Erratum (a): the source assumes this implicitly; it is a hypothesis here.
/-- The standing hypothesis under which `H` is independent of the primitive: `M` closed, or
every closed 1-form exact. -/
def WellPosed : Prop :=
  (∀ β : Ω 2, C.bdryIntegral β = 0) ∨ ∀ β : Ω 1, C.d 1 β = 0 → ∃ g, β = C.d 0 g

open Classical in
/-- **Definition 2.1**: `H(ξ) = ∫_M w_ξ ∧ d⁻¹w_ξ` (a chosen primitive; `0` if none exists). -/
def helicity (ξ : VF I M) : ℝ :=
  if h : C.NullHomologous ξ then C.integral (C.wedge21 (C.flux ξ) h.choose) else 0

/-- **Theorem 2.2** (Khesin, after Arnold): helicity is invariant under volume-preserving
diffeomorphisms. Cited result: helicity03mmj#theorem:2.2 -/
def KhesinTheorem22 : Prop :=
  C.WellPosed → ∀ ξ, C.NullHomologous ξ → C.Tangent ξ →
    ∀ φ : Diffeo I M, C.pullback φ 3 C.μ = C.μ →
      C.helicity (pushforward φ ξ) = C.helicity ξ

/-- Independence of the primitive. -/
theorem integral_primitive_indep (hW : C.WellPosed) {ξ : VF I M} (hT : C.Tangent ξ)
    {α₁ α₂ : Ω 1} (h₁ : C.d 1 α₁ = C.flux ξ) (h₂ : C.d 1 α₂ = C.flux ξ) :
    C.integral (C.wedge21 (C.flux ξ) α₁) = C.integral (C.wedge21 (C.flux ξ) α₂) := by
  have hβ : C.d 1 (α₁ - α₂) = 0 := by rw [map_sub, h₁, h₂, sub_self]
  have hw : C.d 2 (C.flux ξ) = 0 := by rw [← h₁]; exact C.d_d 1 α₁
  suffices h0 : C.integral (C.wedge21 (C.flux ξ) (α₁ - α₂)) = 0 by
    rwa [map_sub, map_sub, sub_eq_zero] at h0
  rcases hW with hc | hex
  · rw [← h₁, ← C.leibniz11 α₁ _ hβ, C.stokes, hc]
  · obtain ⟨g, hg⟩ := hex _ hβ
    rw [hg, ← C.leibniz02 g _ hw, C.stokes]
    exact hT g

/-- The pulled-back flux: `φ*(i_{φ_*ξ} μ) = i_ξ μ` when `φ*μ = μ`. -/
theorem pullback_flux {φ : Diffeo I M} (hφ : C.pullback φ 3 C.μ = C.μ) (ξ : VF I M) :
    C.pullback φ 2 (C.flux (pushforward φ ξ)) = C.flux ξ := by
  rw [flux, C.pullback_interior, hφ, flux]

/-- **Theorem 2.2 holds**, relative to the forms calculus. -/
theorem khesinTheorem22_holds : C.KhesinTheorem22 := by
  intro hW ξ hN hT φ hφ
  obtain ⟨α, hα⟩ := hN
  -- `φ_*ξ` is null-homologous, with primitive `(φ⁻¹)*α`.
  have hflux' : C.flux (pushforward φ ξ) = C.pullback φ.symm 2 (C.flux ξ) := by
    rw [← C.pullback_flux hφ ξ, C.pullback_symm]
  have hN' : C.NullHomologous (pushforward φ ξ) :=
    ⟨C.pullback φ.symm 1 α, by rw [← C.pullback_d, hα, hflux']⟩
  have hN : C.NullHomologous ξ := ⟨α, hα⟩
  unfold helicity
  rw [dif_pos hN', dif_pos hN]
  set α' := hN'.choose with hα'def
  have hα' : C.d 1 α' = C.flux (pushforward φ ξ) := hN'.choose_spec
  -- pull everything back by `φ`
  rw [← C.integral_pullback φ hφ, C.pullback_wedge21, C.pullback_flux hφ ξ]
  have hprim : C.d 1 (C.pullback φ 1 α') = C.flux ξ := by
    rw [← C.pullback_d, hα', C.pullback_flux hφ ξ]
  exact C.integral_primitive_indep hW hT hprim hN.choose_spec

end FormsCalculus

end

end MathlibExt.KhesinHelicityInvariance

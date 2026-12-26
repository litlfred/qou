import MathlibExt.StraightDegree.Cover
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# Volume in a geometry: definitions

Archimedean step: T3 Geom.Quot.cover

For a geometry on `Y` with a measure `ν`: hyperplanes are null (`Geom.NullPlanes`), simplices have
finite volume (`Geom.FinHull`), the signed volume of a simplex over a set (`Geom.svol`), symmetries
(`Geom.Sym`), quotients `p : Y → M` by symmetries (`Geom.Quot`), and the measure on `M` that `p`
induces (`Descends`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y]

/-- Hyperplanes have measure zero. -/
def Geom.NullPlanes (g : Geom d V Y) (ν : Measure Y) : Prop :=
  ∀ ψ : V →ₗ[ℝ] ℝ, ψ ≠ 0 → ν {y | ψ (g.L y) = 0} = 0

/-- Simplices have finite volume. -/
def Geom.FinHull (g : Geom d V Y) (ν : Measure Y) : Prop := ∀ v : Fin (d + 1) → Y, ν (g.hull v) ≠ ⊤

/-- The signed volume of the part in `B` of the geodesic simplex with vertices `v`. -/
def Geom.svol (g : Geom d V Y) (ν : Measure Y) (B : Set Y) (v : Fin (d + 1) → Y) : ℝ :=
  ∫ y in B, (g.dg v y : ℝ) ∂ν

/-- A symmetry of the geometry: a homeomorphism that preserves the volume and the degree. -/
def Geom.Sym (g : Geom d V Y) (ν : Measure Y) (f : Y ≃ₜ Y) : Prop :=
  MeasurePreserving f ν ν ∧ g.DegSym f

variable {M : Type*} [TopologicalSpace M]

/-- `p` is a surjective covering whose fibres are orbits of symmetries over `M`. -/
structure Geom.Quot (g : Geom d V Y) (ν : Measure Y) (p : C(Y, M)) : Prop where
  cov : IsCoveringMap p
  surj : Function.Surjective p
  deck : ∀ y y', p y = p y' → ∃ f : Y ≃ₜ Y, g.Sym ν f ∧ (∀ z, p (f z) = p z) ∧ f y = y'

/-- `μ` is the measure on `M` for which `p` is locally measure preserving. -/
def Descends [MeasurableSpace M] (p : C(Y, M)) (ν : Measure Y) (μ : Measure M) : Prop :=
  ∀ U : Set Y, IsOpen U → InjOn p U → ∀ A : Set M, MeasurableSet A → A ⊆ p '' U →
    μ A = ν (p ⁻¹' A ∩ U)

/-- The small measurable neighbourhoods of `y`. -/
abbrev smalls [MeasurableSpace M] (y : M) : Filter (Set M) :=
  (𝓝 y).smallSets ⊓ 𝓟 {A | MeasurableSet A}

/-- The cochains `I A` for `A` small around `y`, as one functional with values in germs. -/
def germI [MeasurableSpace M] (I : Set M → SC (singular M) ℝ d →ₗ[ℝ] ℝ) (y : M) :
    SC (singular M) ℝ d →ₗ[ℝ] Germ (smalls y) ℝ where
  toFun c := ((fun A => I A c : Set M → ℝ) : Germ (smalls y) ℝ)
  map_add' a b := congrArg _ (funext fun A => map_add (I A) a b)
  map_smul' r a := congrArg _ (funext fun A => map_smul (I A) r a)

/-- Forgetting the volume, a quotient is a quotient of the geometry. -/
theorem Geom.Quot.cover {g : Geom d V Y} {ν : Measure Y} {p : C(Y, M)} (h : g.Quot ν p) :
    g.Cover p :=
  ⟨h.cov, h.surj, fun y y' hy => (h.deck y y' hy).imp fun _ hf => ⟨hf.1.2, hf.2⟩⟩

end MathlibExt.StraightDegree

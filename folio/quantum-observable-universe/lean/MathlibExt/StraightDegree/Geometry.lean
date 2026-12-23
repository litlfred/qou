import MathlibExt.OrderedConeFaces
import MathlibExt.CycleClass

/-!
# Geometries with straight simplices, and the degree of a straight simplex

A geometry of dimension `d` on a space `Y` (`Geom`) is a map `L` of `Y` onto a subset of an affine
hyperplane `φ = 1` of `ℝᵈ⁺¹` that carries the topology. Euclidean space at height `1` and the hyperboloid
model of hyperbolic space, seen from the origin, are examples. Geodesic simplices are the traces of
the cones on linear simplices, so the hull of points `vᵢ` is `{y | L y ∈ cone (L ∘ v)}`.

The degree at `y` of the geodesic simplex with vertices `v` (`Geom.dg`) is the sign of
`det (L v₀, …, L v_d)` when `y` is in the hull and `0` when it is not. A singular simplex is *face-straight*
(`Geom.FaceStraight`) when its faces lie in the hulls of their vertices; if `x` is off those hulls, such
a simplex is a relative cycle of `(Y, Y ∖ x)` (`Geom.FaceStraight.cyc`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Finsupp MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.CycleClass

/-- A geometry of dimension `d` on a space `Y`: a map to the affine hyperplane `φ = 1` of `ℝᵈ⁺¹` that
induces the topology of `Y`. Its geodesic simplices are the traces of the linear simplices. -/
structure Geom (d : ℕ) (Y : Type*) [TopologicalSpace Y] where
  /-- The map to `ℝᵈ⁺¹`. -/
  L : Y → Fin (d + 1) → ℝ
  /-- The functional that is `1` on the image. -/
  φ : (Fin (d + 1) → ℝ) →ₗ[ℝ] ℝ
  φ_L : ∀ y, φ (L y) = 1
  ind : Topology.IsInducing L

section basic

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] (g : Geom d Y)

/-- The geodesic convex hull of finitely many points. -/
def Geom.hull {ι : Type*} [Fintype ι] (v : ι → Y) : Set Y := {y | g.L y ∈ cone (K := ℝ) (g.L ∘ v)}

/-- The degree at `y` of the geodesic simplex with vertices `v`. -/
def Geom.dg (v : Fin (d + 1) → Y) (y : Y) : ℤ := deg (g.L ∘ v) (g.L y)

/-- A set that contains the hull of each finite family of its points. -/
def Geom.Conv (C : Set Y) : Prop :=
  ∀ (ι : Type) [Fintype ι] (v : ι → Y), (∀ i, v i ∈ C) → g.hull v ⊆ C

/-- The geometry fills a neighbourhood of each of its points in the hyperplane `φ = 1`. -/
def Geom.Full : Prop :=
  ∀ y, ∃ W : Set (Fin (d + 1) → ℝ), IsOpen W ∧ g.L y ∈ W ∧ ∀ w ∈ W, g.φ w = 1 → w ∈ range g.L

/-- The geometry of a subspace. -/
def Geom.on (U : Set Y) : Geom d U :=
  ⟨g.L ∘ Subtype.val, g.φ, fun y => g.φ_L y, g.ind.comp Topology.IsInducing.subtypeVal⟩

/-- The vertices of a singular simplex. -/
def vts {n : ℕ} (σ : C(Δ n, Y)) : Fin (n + 1) → Y := fun i => σ (vert n i)

theorem vts_act {m n : ℕ} (σ : (singular Y).S n) (w : Fin (m + 1) → Δ n) (i : Fin (m + 1)) :
    vts ((singular Y).act w σ) i = (show C(Δ n, Y) from σ) (w i) :=
  congrArg (show C(Δ n, Y) from σ) (lin_vert_apply w i)

/-- The singular simplices whose image lies in the cone on `d` vectors. -/
def Geom.flat : Sieve (singular Y) where
  P {n} (σ : C(Δ n, Y)) := ∃ W : Fin d → Fin (d + 1) → ℝ, ∀ t, g.L (σ t) ∈ cone (K := ℝ) W
  act_mem w _ h := h.imp fun _ hW t => hW (lin w t)

theorem Geom.dg_flat {σ : (singular Y).S d} (h : g.flat.P σ) : g.dg (vts σ) = 0 := by
  obtain ⟨W, hW⟩ := h
  funext y
  have : (Matrix.of (g.L ∘ vts σ)).det = 0 := det_eq_zero_of_mem_cone fun i => hW (vert d i)
  simp [Geom.dg, deg_of_det_eq_zero this]

/-- The faces of `σ` lie in the hulls of their vertices. (True for a geodesic simplex.) -/
def Geom.FaceStraight {n : ℕ} (σ : C(Δ (n + 1), Y)) : Prop :=
  ∀ (j : Fin (n + 2)) t, σ (lin (fv n j) t) ∈ g.hull (vts σ ∘ j.succAbove)

/-- The simplices in convex sets that stay away from `x`. -/
def Geom.away (x : Y) : Sieve (singular Y) :=
  inSets fun C : {C : Set Y // g.Conv C ∧ x ∉ closure C} => C.1

variable {g}

theorem Geom.dg_eq_zero {v : Fin (d + 1) → Y} {y : Y} (h : y ∉ g.hull v) : g.dg v y = 0 :=
  deg_of_notMem h

/-- The real degree is the sign of the determinant on the hull, and zero off it. -/
theorem Geom.dg_eq_indicator (v : Fin (d + 1) → Y) :
    (fun y => (g.dg v y : ℝ)) = (g.hull v).indicator
      fun _ => (((SignType.sign (Matrix.of (g.L ∘ v)).det : SignType) : ℤ) : ℝ) := by
  funext y
  by_cases h : y ∈ g.hull v
  · rw [Set.indicator_of_mem h, Geom.dg, deg_of_mem h]
  · rw [Set.indicator_of_notMem h, Geom.dg_eq_zero h, Int.cast_zero]

end basic

theorem Geom.hull_face {m : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom (m + 1) Y}
    (v : Fin (m + 2) → Y) (j : Fin (m + 2)) : g.hull (v ∘ j.succAbove) ⊆ g.hull v :=
  fun _ h => cone_face_subset (g.L ∘ v) j h

/-- A singular simplex, as a chain. -/
abbrev sg (k : Type*) [CommRing k] {Y : Type*} [TopologicalSpace Y] {n : ℕ} (τ : C(Δ n, Y)) :
    SC (singular Y) k n :=
  Finsupp.single (α := (singular Y).S n) τ 1

variable {k : Type} [CommRing k] {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y}
  {x : Y}

/-- The chains of `Y ∖ x`. -/
abbrev off (k : Type) [CommRing k] (x : Y) : SubCpx k (singular Y) := onSetCpx k (inS {x}ᶜ)

/-- A simplex with straight faces, off whose faces `x` lies, is a relative cycle. -/
def Geom.FaceStraight.cyc {τ : C(Δ (m + 1), Y)} (hτ : g.FaceStraight τ)
    (hx : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) : relCyc (off k x) m :=
  ⟨sg k τ, by
    show sbd m (sg k τ) ∈ (off k x).N m
    rw [sbd_single]
    refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
    rintro _ ⟨t, rfl⟩ h
    exact hx j (h ▸ hτ j t)⟩

/-- The boundary of a simplex with straight faces is flat. -/
theorem Geom.FaceStraight.sbd_mem {τ : C(Δ (m + 1), Y)} (hτ : g.FaceStraight τ) :
    sbd m (sg k τ) ∈ Csm g.flat k m := by
  rw [sbd_single]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨_, hτ j⟩)

end MathlibExt.StraightDegree

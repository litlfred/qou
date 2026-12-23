import MathlibExt.StraightDegree.Marks
import MathlibExt.SimplexLift
import MathlibExt.SubdivisionDetection
import QOU.Transcendental.MathlibExt.SingularLebesgueLocal
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsConv

/-!
# Quotients of a geometry

A *quotient* of a geometry on `Y` (`Geom.Cover`) is a surjective covering `p : Y → M` such that two
points with the same image are related by a symmetry of the degree over `M`. An example is `M =
Γ\Y` for a group `Γ` of symmetries that acts freely and properly discontinuously.

Simplices of `M` that avoid a point `y` become, after subdivision, images of simplices in convex
sets of `Y` whose images stay away from `y` (`Geom.Cover.exists_leb`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {M : Type*} [TopologicalSpace M]

/-- `p` is a surjective covering whose fibres are orbits of symmetries of the degree over `M`. -/
structure Geom.Cover (g : Geom d V Y) (p : C(Y, M)) : Prop where
  cov : IsCoveringMap p
  surj : Function.Surjective p
  deck : ∀ y y', p y = p y' → ∃ f : Y ≃ₜ Y, g.DegSym f ∧ (∀ z, p (f z) = p z) ∧ f y = y'

/-- The simplices of `M` that lift to a simplex on the sieve `V`. -/
def push (p : C(Y, M)) (V : Sieve (singular Y)) : Sieve (singular M) where
  P {n} (σ : C(Δ n, M)) := ∃ τ : C(Δ n, Y), V.P (A := singular Y) τ ∧ p.comp τ = σ
  act_mem w σ := by
    rintro ⟨τ, hτ, rfl⟩
    exact ⟨τ.comp (linC w), V.act_mem w hτ, rfl⟩

/-- The simplices of `Y` in a convex set whose image stays away from `y`. -/
def Geom.awayM (g : Geom d V Y) (p : C(Y, M)) (y : M) : Sieve (singular Y) :=
  inSets fun C : {C : Set Y // g.Conv C ∧ y ∉ closure (p '' C)} => C.1

variable {g : Geom d V Y} {p : C(Y, M)}

/-- A simplex that avoids `y` becomes small and away from `y` after subdivision. -/
theorem Geom.Cover.exists_leb [T2Space M] (h : g.Cover p) {y : M} {n : ℕ} (σ : (singular M).S n)
    (hσ : (inS ({y}ᶜ : Set M)).P σ) : ∃ r, Leb (push p (g.awayM p y)) σ r := by
  obtain ⟨τ, rfl⟩ := exists_lift h.cov h.surj σ
  obtain ⟨r, hr⟩ := SingularLebesgueLocal.exists_leb_of_range (X := Y)
    (U := fun C : {C : Set Y // g.Conv C ∧ y ∉ closure (p '' C)} => C.1) τ fun t => by
      obtain ⟨_, hσ⟩ := hσ
      have hne : p (τ t) ≠ y := hσ ⟨t, rfl⟩
      obtain ⟨U, V, hU, hV, htU, hyV, hd⟩ := t2_separation hne
      obtain ⟨C, hCo, htC, hCU, hC⟩ := g.exists_conv (hU.preimage p.continuous) htU
      exact ⟨⟨C, hC, fun hy => (hd.closure_left hV).le_bot
        ⟨closure_mono (image_subset_iff.2 hCU) hy, hyV⟩⟩, hCo.mem_nhds htC⟩
  exact ⟨r, fun a v hv => ⟨τ.comp (linC v), hr a v hv, rfl⟩⟩

end MathlibExt.StraightDegree

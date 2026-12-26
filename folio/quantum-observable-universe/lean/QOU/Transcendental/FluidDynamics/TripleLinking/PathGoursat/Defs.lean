import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom

/-!
# Goursat's argument for additive functions of paths: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

/-- The path along a segment. -/
noncomputable def segP {a b : U} (h : segment ℝ (a : V) b ⊆ U) : Path a b where
  toFun t := ⟨AffineMap.lineMap (a : V) (b : V) (t : ℝ), h (by rw [segment_eq_image_lineMap]; exact ⟨t, t.2, rfl⟩)⟩
  continuous_toFun := (AffineMap.lineMap_continuous.comp continuous_subtype_val).subtype_mk _
  source' := Subtype.ext (by simp)
  target' := Subtype.ext (by simp)

/-- The value on a segment, and `0` if the segment does not lie in `U`. -/
noncomputable def sg (a b : U) : A := ∑ᶠ h : segment ℝ (a : V) b ⊆ U, F.val (segP h)

end PathHom

end QOU.TripleLinking

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- The boundary of a triangle. -/
noncomputable def tri (F : PathHom U A) (a b c : U) : A := F.sg a b + F.sg b c + F.sg c a

/-- The sides of a triangle lie in `U`. -/
def SidesIn (a b c : U) : Prop := segment ℝ (a : V) b ⊆ U ∧ segment ℝ (b : V) c ⊆ U ∧ segment ℝ (c : V) a ⊆ U

/-- The points that see the points of `s` along segments in `U`. -/
def SeesFrom (U s : Set V) : Set V := {m | ∀ a ∈ s, segment ℝ a m ⊆ U}

/-- `U` is in general position: finite subsets are seen by a dense set of points. -/
def Generic (U : Set V) : Prop := ∀ s : Set V, s.Finite → s ⊆ U → Dense (SeesFrom U s)

/-- `d` bounds the sides. -/
def SidesLe (d : ℝ) (a b c : U) : Prop := ‖(a : V) - b‖ ≤ d ∧ ‖(b : V) - c‖ ≤ d ∧ ‖(c : V) - a‖ ≤ d

/-- The function vanishes on the loops in small balls. -/
def LocallyZero (F : PathHom U A) : Prop := ∀ x : V, ∃ ε > 0, ∀ (a : U) (γ : Path a a), (∀ t, (γ t : V) ∈ Metric.ball x ε) → F.val γ = 0

end PathHom

end QOU.TripleLinking

import QOU.Core.GluingFlags
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SumIdealFlags
import MathlibExt.FlagLinkSum

/-!
# The sum over the flags of an ideal triangulation: `val_smul`

Archimedean step: T3 IdealPoint.val_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags

open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.FlagCycle

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **The vertices, edges and faces** of the tetrahedra of a gluing, developed with a group. The vertices form a set `V` with an action, with
representatives `b j` of the orbits. The elements `g` and `g'` belong to the edges and to the faces. -/
structure VertexSystem (h : G.WellFormed) (Γ : Subgroup SL2C) (V J : Type) [MulAction Γ V] where
  /-- The representatives. -/
  b : J → V
  /-- The orbit of a vertex. -/
  o : V → J
  /-- The element that moves the representative to a vertex. -/
  t : V → Γ
  o_smul : ∀ (g : Γ) c, o (g • c) = o c
  t_smul : ∀ c, t c • b (o c) = c
  /-- The vertices of the tetrahedra. -/
  v : Fin n → Fin 4 → V
  /-- The elements at the faces. -/
  γ : Fin n → Fin 4 → Γ
  v_cross : ∀ i k a, a ≠ k → v (G.partner i k).1 (G.perm i k a) = γ i k • v i a
  /-- The elements of the edges. -/
  g : TetFlag n → Γ
  g_zero : ∀ x, g (step h 0 x) = g x
  g_two : ∀ x, g (step h 2 x) = g x
  g_three : ∀ x, g (step h 3 x) = γ x.1 (x.2 3) * g x
  /-- The elements of the faces. -/
  g' : TetFlag n → Γ
  g'_zero : ∀ x, g' (step h 0 x) = g' x
  g'_one : ∀ x, g' (step h 1 x) = g' x
  g'_three : ∀ x, g' (step h 3 x) = γ x.1 (x.2 3) * g' x

/-- **The logarithm of the linear form at a point** changes by `m γ` under the stabilizer. -/
theorem IdealPoint.val_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume) {Q : Labelling F X} (P : IdealPoint Q) {γ : Γ} (hγ : smulB (Q.ψ γ) (some P.T.z) = some P.T.z) {a : X}
    (ha : coordPt (Q.e a) ∉ S.link) : P.val (γ • a) = P.val a - P.m γ := by
  have hpos : coordPt (Q.e a) = Q.L'.pos a := by rw [Q.pair.pos_eq, Q.pos]
  have hq := (Q.point a).2 (by rw [← Q.pos]; exact ha)
  have hN : Q.L'.pos a ∈ Q.L'.N a := by
    rw [hq.nbhd]
    refine (pointLog_props (exists_sheet_of_lift (S.isOpen_compl_link hD) S.lift) hq.mem fun h0 => ?_).2.1
    have := hq.good
    unfold GoodForm at this
    rw [show Q.L'.x a 0 * S.s (Q.L'.pos a) 0 1 + Q.L'.x a 1 * S.s (Q.L'.pos a) 1 1 = 0 from h0, norm_zero] at this
    exact absurd this (not_lt.2 (norm_nonneg _))
  have hl := (Q.pair.smul_l' γ a _ hN).2
  have e : coordPt (Q.e (γ • a)) = toSL2C (Q.ψ γ) • Q.L'.pos a := by
    rw [← hpos, Q.smul]
    exact ((mobiusSMul_of_mem (coordPt_mem _)).trans (poincareExt_smulH (Q.ψ γ) _)).symm
  unfold IdealPoint.val
  rw [(P.stab γ hγ).2.2 a, e, hl, hpos]
  ring

end QOU.HyperbolicVolume.Neumann

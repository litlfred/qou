import QOU.Transcendental.MassTheory.FiveTwoFourTetrahedra.AngleSums
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoVertices

/-!
# The four tetrahedra satisfy the hypotheses of Poincaré's theorem

The placed gluing `D54` has the shapes `θ, ε, ε, θ`, the vertices of `QOU.Core.FiveTwoFourTetrahedra`
and the face pairings that are its words in Riley's matrices `X`, `Y(u₀)`.

Archimedean step: T3 D54_conditions   the placed chimneys have these ideal vertices
-/

namespace QOU.Archimedean.FiveTwoFourTetrahedra

open MeasureTheory Set
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyKnotGroups QOU.Core.RileyPoincareWords QOU.Core.FiveTwoFourTetrahedra
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky
open QOU.Knot.FiveTwoVolume

attribute [local instance] mobiusAction

/-- The placed ideal gluing of the four tetrahedra. -/
noncomputable def D54 : PlacedIdealGluing 4 where
  toGluing := ffGluing
  g := fun i => affinePlacement (ffShape_im_pos i) (ffP1 u₀ i) (ffP2 u₀ i) (ffP_isUnit hu₀ i).ne_zero
  t := fun _ => 0
  α := fun i => tetAngle₁ (ffShape u₀ i)
  β := fun i => tetAngle₂ (ffShape u₀ i)
  γ := fun i => tetAngle₃ (ffShape u₀ i)
  pair := fun i k => wordVal rX (rY u₀) (ffWord i k)
  V := fun i m => ![(ffV u₀ i m).1, (ffV u₀ i m).2]

/-- **All hypotheses of Poincaré's theorem hold for the four tetrahedra.** -/
theorem D54_conditions : D54.Conditions := by
  -- a word in Riley's matrices acts on vectors by `wordAct`, entry by entry
  have act : ∀ (w : List Letter) (v : ℂ × ℂ),
      wordVal rX (rY u₀) w 0 0 * v.1 + wordVal rX (rY u₀) w 0 1 * v.2 = (wordAct u₀ w v).1 ∧
        wordVal rX (rY u₀) w 1 0 * v.1 + wordVal rX (rY u₀) w 1 1 * v.2 = (wordAct u₀ w v).2 := by
    intro w v
    induction w with
    | nil => simp [wordVal, wordAct]
    | cons l w ih =>
      have e : ∀ i j, wordVal rX (rY u₀) (l :: w) i j =
          letterVal rX (rY u₀) l i 0 * wordVal rX (rY u₀) w 0 j + letterVal rX (rY u₀) l i 1 * wordVal rX (rY u₀) w 1 j :=
        fun i j => by
          rw [show wordVal rX (rY u₀) (l :: w) = letterVal rX (rY u₀) l * wordVal rX (rY u₀) w by simp [wordVal]]
          exact Fin.sum_univ_two fun x => letterVal rX (rY u₀) l i x * wordVal rX (rY u₀) w x j
      have h : ∀ i, letterVal rX (rY u₀) l i 0 * (wordAct u₀ w v).1 + letterVal rX (rY u₀) l i 1 * (wordAct u₀ w v).2 =
          wordVal rX (rY u₀) (l :: w) i 0 * v.1 + wordVal rX (rY u₀) (l :: w) i 1 * v.2 := fun i => by
        rw [e, e, ← ih.1, ← ih.2]; ring
      rw [← h, ← h]
      change _ = (letterAct u₀ l (wordAct u₀ w v)).1 ∧ _ = (letterAct u₀ l (wordAct u₀ w v)).2
      cases l <;>
        simp only [letterVal, letterAct, coe_rX_inv, coe_rY_inv] <;>
        simp [rX, rY, rileyX, rileyY, rileyXinv, rileyYinv] <;> ring
  have face : ∀ i k m, m ≠ k → (D54.pair i k).1.mulVec (D54.V i m) =
      ffScal u₀ i k m • D54.V (D54.partner i k).1 (D54.perm i k m) := fun i k m hm => by
    have h := act (ffWord i k) (ffV u₀ i m)
    rw [ffFace hu₀ i k m hm] at h
    ext j
    fin_cases j
    · exact (sl_mulVec_zero (D54.pair i k) (D54.V i m)).trans h.1
    · exact (sl_mulVec_one (D54.pair i k) (D54.V i m)).trans h.2
  have rel : (rX * rY u₀ * rX⁻¹ * (rY u₀)⁻¹ * rX * rY u₀) * rX *
      (rX * rY u₀ * rX⁻¹ * (rY u₀)⁻¹ * rX * rY u₀)⁻¹ * (rY u₀)⁻¹ = 1 :=
    relator_eq_one (fiveTwo_relation_SL hu₀)
  have ang : D54.angleOf = ffAngle := rfl
  exact
  { wellFormed := ffGluing_wellFormed
    α_pos := fun i => (arg_mem_Ioo_of_im_pos _ (ffShape_im_pos i)).1
    β_pos := fun i => (arg_mem_Ioo_of_im_pos _ (tet_im_pos _ (ffShape_im_pos i)).1).1
    γ_pos := fun i => (arg_mem_Ioo_of_im_pos _ (tet_im_pos _ (ffShape_im_pos i)).2).1
    angle_sum := fun i => tetAngles_sum_eq_pi _ (ffShape_im_pos i)
    vertex_spec := fun i m => by
      obtain ⟨κ, hκ, h⟩ := exists_affine_placement (ffShape_im_pos i) (ffP1 u₀ i) (ffP2 u₀ i)
        (ffP_isUnit hu₀ i).ne_zero m
      refine ⟨κ, hκ, Eq.trans ?_ h⟩
      change ![(ffV u₀ i m).1, (ffV u₀ i m).2] = _
      rw [ffV_eq hu₀ i m]
      fin_cases m <;> rfl
    pair_partner := ffWord_partner _ _
    pair_vertex := fun i k m hm => ⟨ffScal u₀ i k m, face i k m hm⟩
    edge := cycleCond_of_reps ffGluing_wellFormed ffReps ffPeriod 8 ffGluing_cover fun r => by
      have hle : ∀ r, 0 < ffPeriod r ∧ ffPeriod r ≤ 8 := by decide
      exact ⟨(hle r).1, ffGluing_period r,
        fun m h0 hN => ffGluing_minimal r ⟨m, hN.trans_le (hle r).2⟩ h0 hN, ff_angle_sums r, ffWord_hol rel r⟩
    cusp := ⟨ffPsi u₀, fun i m => (ffPsi_isUnit hu₀ i m).ne_zero, fun i k m c hm hc => by
      have h1 := hc.symm.trans (face i k m hm)
      have : c = ffScal u₀ i k m := by
        have h0 := congrFun h1 0
        have h2 := congrFun h1 1
        change c * (ffV u₀ (ffGluing.partner i k).1 (ffGluing.perm i k m)).1 =
          _ * (ffV u₀ (ffGluing.partner i k).1 (ffGluing.perm i k m)).1 at h0
        change c * (ffV u₀ (ffGluing.partner i k).1 (ffGluing.perm i k m)).2 =
          _ * (ffV u₀ (ffGluing.partner i k).1 (ffGluing.perm i k m)).2 at h2
        rcases ffV_form u₀ (ffGluing.partner i k).1 (ffGluing.perm i k m) with h | ⟨z, h⟩
        · rw [h] at h0; simpa using h0
        · rw [h] at h2; simpa using h2
      subst this
      exact ffCusp hu₀ i k m hm⟩
    connected := fun i => ⟨1, ffReach_from_zero _ _ i⟩
    consistent := fun i k => by
      have hr := ffReach_to_zero _ _ _ _ (Reach.step k (ffReach_from_zero rX (rY u₀) i))
      have := Subgroup.inv_mem _ (Subgroup.subset_closure hr)
      simp only [one_mul, inv_inv] at this
      exact this }

end QOU.Archimedean.FiveTwoFourTetrahedra

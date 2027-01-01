import QOU.Transcendental.HyperbolicVolume.Angled.CuspWeightsSolve
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.AngleFrames
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CrossFace
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CuspUnit
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.DeckFace
import QOU.Core.SimplexGluingInterior
import QOU.Core.FigureEightTable

/-!
# A complete metric with the given angles solves the completeness equations

Let the glued tetrahedra without their vertices have a complete hyperbolic structure in which each
simplex is an ideal tetrahedron with the angles of `p`. Then the shape parameters of `p` solve the
completeness equations.

Crossing a face in the structure is the face pairing of the two tetrahedra (`cross_face`). So the
covering does not change under the matrix of a closed walk round a vertex, and its eigenvalue at the
vertex is `1` or `-1` (`sq_eq_one_of_invariant`). So the vertices have weights that the face pairings
preserve, and `completenessEquations_of_cuspWeights` applies.

Archimedean step: T3 completenessEquations_of_cover

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core
open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.QuaternionPoincare QOU.Core.PlacedTetSides QOU.Core.HermitianCone
open QOU.Core.SimplexGluing QOU.Core.CuspWalk QOU.Core.CuspScaling QOU.FluidDynamics
open QOU.Core.MobiusDivisionRing QOU.Core.CuspLinkTriangle
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The shapes of a complete metric solve the completeness equations.** -/
theorem completenessEquations_of_cover {n : ℕ} {G : Gluing n} (h : G.WellFormed)
    {p : Fin n × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi)
    {q : H3 → Glue.Space (Glue.ofGluing G) ℝ 2} (hq : IsHyperbolicCover q)
    {φ : Fin n → Point (Fin 4) ℝ 2 → H3} (hφ : ∀ i, IsIdealTet (fun j => p (i, j)) (φ i))
    (hqφ : ∀ i x, q (φ i x) = Glue.pt _ i x) : CompletenessEquations G (shape p) := by
  obtain ⟨act_i, act_mul, act_one, -⟩ := act_props
  obtain ⟨D, rfl, rfl, hC, T, hTv, hT, hTs⟩ := exists_angleFrames h hp ht
  choose F e he using hφ
  have hin : ∀ i (y : H3), (∀ k, 0 ≤ tetFace (fun j => D.angleOf (i, j)) k y) ↔
      ∀ k, 0 ≤ (T i).l k (HermitianCone.lift (vecHomeo y).1) := fun i y => forall_congr' fun k => by
    obtain ⟨c, hc, h⟩ := hT i k y
    rw [h, mul_nonneg_iff_of_pos_left hc]
  let E : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ (T i).Closed := fun i =>
    (e i).trans (vecHomeo.subtype (hin i))
  have hE : ∀ i x, vecHomeo.symm (E i x).1 = (e i x).1 := fun i x =>
    vecHomeo.symm_apply_apply _
  have hφE : ∀ i x, φ i x = F i (vecHomeo.symm (E i x).1) := fun i x => by
    rw [hE]; exact (he i x).1
  have hE0 : ∀ i x k, x.coord k = 0 ↔ (T i).l k (HermitianCone.lift (E i x).1.1) = 0 := fun i x k => by
    obtain ⟨c, hc, h⟩ := hT i k (e i x).1
    have h1 := (he i x).2 k
    rw [h] at h1
    refine h1.trans ⟨fun h2 => (mul_eq_zero.1 h2).resolve_left hc.ne', fun h2 => ?_⟩
    exact mul_eq_zero_of_right _ h2
  have hφc : ∀ i, Continuous (φ i) := fun i => by
    rw [show φ i = fun x => F i (e i x).1 from funext fun x => (he i x).1]
    exact (F i).continuous.comp (continuous_subtype_val.comp (e i).continuous)
  -- crossing a face
  have hcross : ∀ i k y, q (F (D.partner i k).1 (act (D.pair i k) y)) = q (F i y) := by
    intro i k y
    let τ : Equiv.Perm (Fin 4) := Equiv.ofBijective (D.perm i k)
      (Finite.injective_iff_bijective.1 (Function.LeftInverse.injective (h.2.2.2.1 i k)))
    obtain ⟨f, hf, hfq, hf'⟩ := exists_deck_face hq (hφc i) (hφc (D.partner i k).1) (k := k) (σ := τ)
      fun x hx => by
        rw [hqφ, hqφ]
        exact (Quot.sound (.rel _ _ (.mk ⟨rfl, fun _ => rfl⟩ hx))).symm
    have key := cross_face (T := T i) (T' := T (D.partner i k).1) (M := D.pair i k) (k := k) (τ := τ)
      (fun m hm => by
        obtain ⟨c, hc, h1, -⟩ := (D.vertex_data hC).1 i k m hm
        exact ⟨c, hc, by rw [(hTv _ _).1, (hTv _ _).1]; exact h1⟩)
      (fun y hy hlt => by
        have h1 := hTs i k y hy hlt
        rwa [← h.2.2.1 i k] at h1)
      (E i) (E _) (hE0 i) (hE0 _) (u := fun y => (F i).symm (f (F (D.partner i k).1 y)))
      ((F i).symm.isometry.comp (hf.comp (F _).isometry))
      (fun x hx => by
        change (F i).symm (f (F _ (vecHomeo.symm (E _ (x.map τ)).1))) = _
        rw [← hφE, hf' x hx, hφE, IsometryEquiv.symm_apply_apply])
      (fun x x' hx hxx => by
        have h1 : f (φ (D.partner i k).1 x') = φ i x := by
          rw [hφE, hφE, ← hxx]
          exact ((F i).apply_symm_apply _).symm
        have h2 := congrArg q h1
        rw [hfq, hqφ, hqφ] at h2
        have h3 := Glue.Rel.eq_of_interior (Glue.Rel.symm ((Glue.isOpen_nbhdSet.1 _ _ _ _).1 h2)) hx
        obtain ⟨h4, rfl⟩ := Prod.mk.inj h3
        refine ⟨by rw [← h4], by rw [← h4], fun h5 => h.1 i k (Prod.ext h4.symm ?_)⟩
        rw [← h.2.2.1 i k]
        exact h5)
      (vecHomeo y)
    have h1 : (F i).symm (f (F (D.partner i k).1 (act (D.pair i k) y))) = y :=
      key.trans (vecHomeo.symm_apply_apply y)
    rw [← hfq, (F i).symm_apply_eq.1 h1]
  -- walks round a vertex
  have hwalk : ∀ {c₀ c : Fin n × Fin 4} {g : SL2C}, CuspReach D.toGluing D.pair c₀ c g →
      ∀ y, q (F c₀.1 (act g y)) = q (F c.1 y) := by
    intro c₀ c g hr
    induction hr with
    | base => intro y; rw [act_one]
    | step k hk _ ih =>
      intro y
      rw [act_mul, ih, ← hcross, ← act_mul, mul_inv_cancel, act_one]
  have hW : ∀ c : Fin n × Fin 4, D.vtx c ≠ 0 := fun c h0 => by
    obtain ⟨l, hl⟩ : ∃ l, l ≠ c.2 := exists_ne c.2
    refine (D.vertex_data hC).2.2 c.1 c.2 l hl.symm ?_
    rw [show D.vtx (c.1, c.2) = 0 from h0]
    simp [vdet]
  obtain ⟨ψ, ψ0, hψ⟩ := exists_cuspWeights h hC.pair_partner D.vtx hW
    (fun i k m hm => by
      obtain ⟨d, hd, h1, -⟩ := (D.vertex_data hC).1 i k m hm
      exact ⟨d, hd, h1⟩)
    fun c₀ t κ ht hκ => sq_eq_one_of_invariant hq.cov (F c₀.1).continuous (F c₀.1).injective
      (T := T c₀.1) (E c₀.1) (fun x => by rw [← hφE, hqφ]) (m := c₀.2)
      (by rw [(hTv _ _).1]; exact hκ) (hwalk ht)
  refine completenessEquations_of_cuspWeights D hC
    ⟨fun i m => ψ (i, m), fun i m => ψ0 _, fun i k m c hm hc => hψ i k m c hm ?_⟩
  have e0 := congrFun hc 0
  have e1 := congrFun hc 1
  rw [sl_mulVec_zero] at e0
  rw [sl_mulVec_one] at e1
  exact Prod.ext e0 e1

end QOU.HyperbolicVolume.Angled

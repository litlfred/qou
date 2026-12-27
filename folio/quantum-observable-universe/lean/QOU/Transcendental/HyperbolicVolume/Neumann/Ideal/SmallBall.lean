import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.Labelling
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt

/-!
# Small balls on which the local formulas hold

Archimedean step: T1 Labelling.exists_small_ball
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- The integral over a simplex of labelled points, corrected by the dilogarithm of the labels. -/
noncomputable def Labelling.cochain (Q : Labelling F X) (κ : (Fin 3 → ℝ) → ℂ) (w : Fin 4 → X) : CModPiSq :=
  cls (-wint κ (liftH ∘ Q.e ∘ w)) + rogQuad (labelP Q.L.x) Q.L.c (w 0) (w 1) (w 2) (w 3)

/-- The local formulas hold for the labelled points in the ball: the cochain is the alternating sum of the terms `Λ` of the faces, and if the ball meets
the set `R`, all triangles are good for the section. -/
def Labelling.IsSmall (Q : Labelling F X) (κ : (Fin 3 → ℝ) → ℂ) (Λ : (Fin 3 → X) → CModPiSq) (R : Set H3) (y : H3) (r : ℝ) : Prop :=
  (∀ w : Fin 4 → X, Function.Injective w → (∀ j, dist (Q.e (w j)) y < r) → Q.cochain κ w = ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • Λ (w ∘ j.succAbove)) ∧
    ((Metric.ball y r ∩ R).Nonempty → ∀ w : Fin 3 → X, (∀ j, dist (Q.e (w j)) y < r) → ∃ U β, Q.L'.Good (upperHalfSpace \ S.link) U β w)

/-- **Every point has a small ball**, if the local formula holds and `R` does not meet the tube around the singular curves. -/
theorem Labelling.exists_small_ball [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (Q : Labelling F X) {κ : (Fin 3 → ℝ) → ℂ}
    {Λ : (Fin 3 → X) → CModPiSq} (hΛ : ∀ y ∈ upperHalfSpace, ∃ B : Set (Fin 3 → ℝ), IsOpen B ∧ y ∈ B ∧ B ⊆ upperHalfSpace ∧
      ∀ a : Fin 4 → X, (∀ i, Q.L.pos (a i) ∈ B ∧ (Q.L.pos (a i) ∈ F.T → Q.L.IsPoint F.T (a i)) ∧
        (Q.L.pos (a i) ∉ S.link → Q.L'.IsPoint (upperHalfSpace \ S.link) (a i))) → Function.Injective (Q.L.pos ∘ a) →
      cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ Q.L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) +
          rogQuad (labelP Q.L.x) Q.L.c (a 0) (a 1) (a 2) (a 3) =
        Λ (a ∘ Fin.succAbove 0) - Λ (a ∘ Fin.succAbove 1) + Λ (a ∘ Fin.succAbove 2) - Λ (a ∘ Fin.succAbove 3))
    {R : Set H3} (hR : ∀ y ∈ R, coordPt y ∉ F.T) (y : H3) : ∃ r, 0 < r ∧ Q.IsSmall κ Λ R y r := by
  have hci : Function.Injective coordPt := map_coordPt_vol.1.injective
  have hy := coordPt_mem y
  obtain ⟨B, hB, hyB, -, hf⟩ := hΛ _ hy
  -- the neighbourhood for the triangles
  obtain ⟨M, hM, hM'⟩ : ∃ M ∈ 𝓝 y, (M ∩ R).Nonempty → ∀ w : Fin 3 → X, (∀ j, Q.e (w j) ∈ M) → ∃ U β, Q.L'.Good (upperHalfSpace \ S.link) U β w := by
    by_cases hl : coordPt y ∈ S.link
    · refine ⟨coordPt ⁻¹' F.T, continuous_coordPt.continuousAt.preimage_mem_nhds (F.isOpen.mem_nhds (F.link_subset hl)), fun ⟨z, h1, h2⟩ => absurd h1 (hR z h2)⟩
    · obtain ⟨B₁, β, hyB₁, hB₁, hs, hg⟩ := exists_common_nbhd (exists_sheet_of_lift (S.isOpen_compl_link h) S.lift) (y := coordPt y) ⟨hy, hl⟩
      obtain ⟨B₂, o2, y2, hB₂, h2⟩ := straightPt_near 2 hy (hs.isOpen.mem_nhds hyB₁)
      refine ⟨coordPt ⁻¹' B₂, continuous_coordPt.continuousAt.preimage_mem_nhds (o2.mem_nhds y2), fun _ w hw => ⟨B₁, β, ?_⟩⟩
      have hp : ∀ j, Q.L'.pos (w j) ∈ B₂ := fun j => by rw [Q.pair.pos_eq, ← Q.pos]; exact hw j
      have hn := h2 (Q.L'.pos ∘ w) hp
      refine ⟨hs, hB₁, fun r hr => (hn r hr).1, fun r hr => (hn r hr).2, fun i r hr => ?_⟩
      have hpt := (Q.point (w i)).2 (by rw [← Q.pair.pos_eq]; exact (hB₁ (hB₂ (hp i))).2)
      rw [hpt.nbhd]
      exact (hg _ (hB₂ (hp i)) _ hpt.good).2 (hn r hr).2
  obtain ⟨r, hr, hrM⟩ := Metric.mem_nhds_iff.1 (inter_mem hM (continuous_coordPt.continuousAt.preimage_mem_nhds (hB.mem_nhds hyB)))
  refine ⟨r, hr, fun w hw hd => ?_, fun ⟨z, h1, h2⟩ w hw => hM' ⟨z, (hrM h1).1, h2⟩ w fun j => (hrM (hw j)).1⟩
  have e : hermVec ∘ Q.L.pos ∘ w = liftH ∘ Q.e ∘ w := funext fun i => by
    show hermVec (Q.L.pos (w i)) = _
    rw [← Q.pos]; exact vol_integral_straightPt.1 _
  have h1 := hf w (fun i => ⟨by rw [← Q.pos]; exact (hrM (hd i)).2, Q.point (w i)⟩) fun i j hij => hw (Q.inj (hci (by rw [Q.pos, Q.pos]; exact hij)))
  rw [e] at h1
  refine Eq.trans h1 ?_
  rw [Fin.sum_univ_four]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow,
    show ((3 : Fin 4) : ℕ) = 3 from rfl, show ((-1 : ℤ) ^ 3) = -1 from rfl]
  abel

/-- **The small balls are invariant.** -/
theorem Labelling.IsSmall.smul {Q : Labelling F X} {κ : (Fin 3 → ℝ) → ℂ} {Λ : (Fin 3 → X) → CModPiSq} {R : Set H3} (hI : ∀ (γ : Γ) w, Q.cochain κ (γ • w) = Q.cochain κ w)
    (hΛ : ∀ (γ : Γ) w, Λ (γ • w) = Λ w) (hR : ∀ (γ : Γ), ∀ y ∈ R, smulH (Q.ψ γ) y ∈ R) {y : H3} {r : ℝ} (h : Q.IsSmall κ Λ R y r) (γ : Γ) :
    Q.IsSmall κ Λ R (smulH (Q.ψ γ) y) r := by
  have hd : ∀ {n : ℕ} (w : Fin n → X), (∀ j, dist (Q.e (w j)) (smulH (Q.ψ γ) y) < r) → ∀ j, dist (Q.e ((γ⁻¹ • w) j)) y < r := fun w hw j => by
    have e : Q.e (w j) = smulH (Q.ψ γ) (Q.e (γ⁻¹ • w j)) := by rw [← Q.smul, smul_inv_smul]
    have := hw j
    rw [e, dist_smulH] at this
    exact this
  refine ⟨fun w hw hj => ?_, fun ⟨z, h1, h2⟩ w hw => ?_⟩
  · have h3 := h.1 (γ⁻¹ • w) (fun i j hij => hw (smul_left_cancel _ hij)) (hd w hj)
    rw [hI] at h3
    rw [h3]
    exact Finset.sum_congr rfl fun j _ => congrArg _ (hΛ γ⁻¹ (w ∘ j.succAbove))
  · have hz : smulH (Q.ψ γ⁻¹) z ∈ Metric.ball y r := by
      have e : z = smulH (Q.ψ γ) (smulH (Q.ψ γ⁻¹) z) := by rw [← smulH_mul, ← map_mul, mul_inv_cancel, map_one, smulH_one]
      have h3 : dist z (smulH (Q.ψ γ) y) < r := h1
      rw [e, dist_smulH] at h3
      exact h3
    obtain ⟨U, β, hg⟩ := h.2 ⟨_, hz, hR γ⁻¹ z h2⟩ (γ⁻¹ • w) (hd w hw)
    obtain ⟨U', β', hg'⟩ := hg.exists_smul Q.ψ (fun g p hp => by
      rw [Q.hψ]
      exact ⟨⟨(mobiusSMul_mem_iff (g : SL2C) p).2 hp.1, fun hl => hp.2 ((S.smul_mem_link g p).1 hl)⟩, S.equivariant g g.2 p hp⟩)
      (by rw [Q.pair.pos_eq]; exact Q.pair.smul_pos) (fun g a p hp => (Q.pair.smul_l' g a p hp).1) γ
    rw [smul_inv_smul] at hg'
    exact ⟨U', β', hg'⟩

end QOU.HyperbolicVolume.Neumann

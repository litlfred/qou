import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealPoint
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgePt

/-!
# The change of the terms at an ideal point under its stabilizer

Archimedean step: T1 IdealPoint.term_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- The value of the logarithm of the linear form of a labelled point at the point, minus its logarithm with the ideal point. -/
noncomputable def IdealPoint.val {Q : Labelling F X} (P : IdealPoint Q) (a : X) : ℂ := Q.L'.l a (coordPt (Q.e a)) - P.T.c a

/-- **The change of the term** of a triangle with the ideal vertex under an element of the stabilizer. -/
theorem IdealPoint.term_smul {Q : Labelling F X} (P : IdealPoint Q) {γ : Γ} (hγ : smulB (Q.ψ γ) (some P.T.z) = some P.T.z) {b : Fin 2 → X}
    (hb : ∀ j, coordPt (Q.e (b j)) ∈ idealNbhd P.H (horoTube P.k P.s)) {U : Set (Fin 3 → ℝ)} {β : (Fin 3 → ℝ) → SL2C}
    (hg : Q.L'.Good (upperHalfSpace \ S.link) U β ![b 0, b 1, b 1]) :
    P.term (γ • b) - P.term b = cls (P.m γ / 2 * (P.val (b 0) - P.val (b 1))) := by
  obtain ⟨hC, -⟩ := isIdealCone_horoTube P.hk P.hs
  obtain ⟨⟨e, he, -, hx⟩, hl, hc⟩ := P.stab γ hγ
  have hpos : ∀ a, coordPt (Q.e a) = Q.L'.pos a := fun a => by rw [Q.pair.pos_eq, Q.pos]
  have hb' : ∀ j, Q.L'.pos (b j) ∈ idealNbhd P.H (horoTube P.k P.s) := fun j => by rw [← hpos]; exact hb j
  have hsm : ∀ a, Q.L'.pos (γ • a) = γ • Q.L'.pos a := fun a => by
    rw [← hpos, ← hpos, Q.smul]
    refine ((mobiusSMul_of_mem (coordPt_mem _)).trans (poincareExt_smulH (Q.ψ γ) _)).symm.trans ?_
    rw [Q.hψ]; rfl
  have hW : ∀ g : Γ, ∀ p ∈ upperHalfSpace \ S.link, toSL2C (Q.ψ g) • p ∈ upperHalfSpace \ S.link ∧ SameFrame (S.s (toSL2C (Q.ψ g) • p)) (toSL2C (Q.ψ g) * S.s p) := fun g p hp => by
    rw [Q.hψ]
    exact ⟨⟨(mobiusSMul_mem_iff (g : SL2C) p).2 hp.1, fun hl => hp.2 ((S.smul_mem_link g p).1 hl)⟩, S.equivariant g g.2 p hp⟩
  obtain ⟨U', β', hg'⟩ := hg.exists_smul Q.ψ hW (by rw [Q.pair.pos_eq]; exact Q.pair.smul_pos) (fun g a p hp => (Q.pair.smul_l' g a p hp).1) γ
  -- an edge as a degenerate triangle
  have hedge : ∀ (a a' : X), (∀ i, ∀ r ∈ corner ℝ 2, straightPt (Q.L'.pos ∘ ![a, a', a']) r ∈ Q.L'.N (![a, a', a'] i)) →
      ∀ i : Fin 2, ∀ t ∈ Icc (0 : ℝ) 1, straightPt (Q.L'.pos ∘ ![a, a']) ![t] ∈ Q.L'.N (![a, a'] i) := fun a a' h i t ht => by
    have e1 : straightPt (Q.L'.pos ∘ ![a, a']) ![t] = straightPt (Q.L'.pos ∘ ![a, a', a']) ![t, 0] := by
      have m1 : ∀ k, meanCoord (Q.L'.pos ∘ ![a, a']) ![t] k = meanCoord (Q.L'.pos ∘ ![a, a', a']) ![t, 0] k := fun k => by
        simp [meanCoord, baryCoord, Fin.sum_univ_succ]
      have m2 : rad (Q.L'.pos ∘ ![a, a']) ![t] = rad (Q.L'.pos ∘ ![a, a', a']) ![t, 0] := by
        unfold rad; rw [m1, m1]; simp [baryCoord, Fin.sum_univ_succ]
      unfold straightPt; rw [m1, m1, m2]
    have hr : (![t, 0] : Fin 2 → ℝ) ∈ corner ℝ 2 := ⟨fun j => by fin_cases j; exacts [ht.1, le_rfl], by rw [Fin.sum_univ_two]; show t + 0 ≤ 1; linarith [ht.2]⟩
    rw [e1]
    fin_cases i
    exacts [h 0 _ hr, h 1 _ hr]
  have eb : ∀ b : Fin 2 → X, b = ![b 0, b 1] := fun b => funext fun j => by fin_cases j <;> rfl
  have eb' : γ • (![b 0, b 1, b 1] : Fin 3 → X) = ![γ • b 0, γ • b 1, γ • b 1] := funext fun j => by fin_cases j <;> rfl
  rw [eb'] at hg'
  have hz : hermVec ![P.T.z.re, P.T.z.im, 0] = liftB (some P.T.z) := by
    show ((P.T.z.re ^ 2 + P.T.z.im ^ 2 + 0 ^ 2, ⟨P.T.z.re, P.T.z.im⟩, 1) : ℝ × ℂ × ℝ) = (‖P.T.z‖ ^ 2, P.T.z, 1)
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    refine Prod.ext ?_ rfl
    show _ = P.T.z.re * P.T.z.re + P.T.z.im * P.T.z.im; ring
  obtain ⟨w₀, hw₀, hw⟩ := liftB_smulB (Q.ψ γ) (some P.T.z)
  have hps := Q.pair.smul_pos γ
  have hbx := Q.pair.smul_x γ
  rw [← Q.pair.pos_eq] at hps
  rw [← Q.pair.x_eq] at hbx
  have key := P.T.triTerm_smul hC P.hr P.hz (g := Q.ψ γ) (inv_pos.2 hw₀) (by
      rw [hz]; rw [hγ] at hw
      nth_rewrite 2 [hw]
      rw [smul_smul, inv_mul_cancel₀ hw₀.ne', one_smul]) he (by rw [Q.hψ]; exact hx) (fun p hp => by rw [Q.hψ]; exact (hl p hp).2)
    (fun p hp hp' => by
      refine (hW γ p ⟨hp, fun hlk => P.avoid _ hp' ?_⟩).2
      rw [Q.hψ]
      exact F.smul_mem γ p (F.link_subset hlk))
    (b := b) (b' := γ • b) hb' (fun i => by
      show Q.L'.pos (γ • b i) ∈ _
      rw [hsm]; exact (hl _ (hb' i)).1) (fun i => hps (b i)) (fun i j => hbx (b i) j) (by
      rw [Q.pair.c_eq]; exact Q.pair.smul_c γ _ _) (fun i => hc (b i)) (fun i p hp => (Q.pair.smul_l' γ (b i) p hp).2)
    (fun i t ht => by
      have := hedge (b 0) (b 1) hg.memN i t ht
      rwa [← eb b] at this)
    (fun i t ht => by
      have := hedge (γ • b 0) (γ • b 1) hg'.memN i t ht
      rwa [show (![γ • b 0, γ • b 1] : Fin 2 → X) = γ • b from (eb (γ • b)).symm] at this)
  unfold IdealPoint.term IdealPoint.val
  rw [key, add_sub_cancel_left, hpos, hpos]

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.ConeCochain
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.ConeLabelSmul

/-!
# The local formula of a labelled ideal point

Archimedean step: T1 IdealPoint.local_formula
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **A labelled ideal point** with a neighbourhood that does not meet the tube around the singular curves. The logarithm of its linear form and its
logarithms with the other labelled points change by `m γ` under an element `γ` of its stabilizer. -/
structure IdealPoint (Q : Labelling F X) where
  H : SL2
  k : ℝ
  s : ℝ
  hk : 0 ≤ k
  hs : 0 ≤ s
  T : ConeLabel Q.L' (idealNbhd H (horoTube k s))
  avoid : ∀ p ∈ idealNbhd H (horoTube k s), p ∉ F.T
  r : ℝ
  hr : 0 ≤ r
  hz : hermAct (ent H) (hermVec ![T.z.re, T.z.im, 0]) = r • (1, 0, 0)
  hx : T.x 0 * T.z + T.x 1 = 0
  m : Γ → ℂ
  add : ∀ γ γ', smulB (Q.ψ γ) (some T.z) = some T.z → smulB (Q.ψ γ') (some T.z) = some T.z → m (γ * γ') = m γ + m γ'
  stab : ∀ γ, smulB (Q.ψ γ) (some T.z) = some T.z →
    (∃ e : ℂ, e ≠ 0 ∧ Complex.exp (2 * m γ) = e ^ 2 ∧ ∀ j, T.x 0 * (γ : SL2C) 0 j + T.x 1 * (γ : SL2C) 1 j = e * T.x j) ∧
      (∀ p ∈ idealNbhd H (horoTube k s), γ • p ∈ idealNbhd H (horoTube k s) ∧ T.l (γ • p) = T.l p + m γ) ∧ ∀ a, T.c (γ • a) = T.c a + m γ
  /-- The stabilizer also preserves a smaller neighbourhood. -/
  small : ∀ γ, smulB (Q.ψ γ) (some T.z) = some T.z → ∀ p ∈ idealNbhd H (horoTube (4 * k) (4 * s)), γ • p ∈ idealNbhd H (horoTube (4 * k) (4 * s))

/-- The term of a triangle with the ideal vertex. -/
noncomputable def IdealPoint.term {Q : Labelling F X} (P : IdealPoint Q) (b : Fin 2 → X) : CModPiSq :=
  P.T.sys.triTerm P.T.β (Fin.cons none (some ∘ b))

/-- **The local formula.** For a good triangle in the neighbourhood of the ideal point, the cochain of the simplex with the ideal vertex is the
alternating sum of the terms of the faces. -/
theorem IdealPoint.local_formula {Q : Labelling F X} (P : IdealPoint Q) (E : F.Form) {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p) {Λ : (Fin 3 → X) → CModPiSq}
    (hΛ : ∀ a U β, Q.L'.Good (upperHalfSpace \ S.link) U β a → (∃ r ∈ corner ℝ 2, straightPt (Q.L.pos ∘ a) r ∉ F.T) → Λ a = Q.L'.triTerm β a)
    (hc : ∀ a b, a ≠ b → IsLogPair (labelP Q.L.x) Q.L.c a b) {w : Fin 3 → X} (hi : Function.Injective w)
    (hw : ∀ j, coordPt (Q.e (w j)) ∈ idealNbhd P.H (horoTube P.k P.s)) {U : Set (Fin 3 → ℝ)} {β : (Fin 3 → ℝ) → SL2C} (hg : Q.L'.Good (upperHalfSpace \ S.link) U β w) :
    P.T.cochain κ w = Λ w - ∑ j : Fin 3, ((-1 : ℤ) ^ (j : ℕ)) • P.term (w ∘ j.succAbove) := by
  obtain ⟨hC, -⟩ := isIdealCone_horoTube P.hk P.hs
  have hpos : ∀ a, coordPt (Q.e a) = Q.L'.pos a := fun a => by rw [Q.pair.pos_eq, Q.pos]
  have hw' : ∀ j, Q.L'.pos (w j) ∈ idealNbhd P.H (horoTube P.k P.s) := fun j => by rw [← hpos]; exact hw j
  have hdens : ∀ p ∈ idealNbhd P.H (horoTube P.k P.s), κ p = density P.T.β p := fun p hp => by
    have hZ : p ∈ E.Z := (E.cover p hp.1).resolve_left (P.avoid p hp)
    have hd : div E.W p = 0 := Finset.sum_eq_zero fun i _ => by
      have : (fun q => E.W q i) =ᶠ[𝓝 p] fun _ => 0 := (E.isOpen.eventually_mem hZ).mono fun q hq => by simp only [E.W_zero q hq]; rfl
      rw [this.fderiv_eq, fderiv_const_apply]; rfl
    rw [hκ p ⟨hp.1, E.notMem p hZ⟩ _ (P.T.chart.sheet.isLift hp), hd, sub_zero]
  obtain ⟨-, h1⟩ := P.T.local_formula hC P.hr P.hz hdens hw' hg.memN fun i j hij => by
    rw [Q.pair.x_eq, Q.pair.c_eq]; exact hc _ _ (hi.ne hij.ne)
  -- the triangle is in the neighbourhood
  have hin : ∀ r ∈ corner ℝ 2, straightPt (Q.L'.pos ∘ w) r ∈ idealNbhd P.H (horoTube P.k P.s) := fun r hr => by
    have e := (contDiffOn_straightPt (Fin.cons ![P.T.z.re, P.T.z.im, 0] (Q.L'.pos ∘ w) : Fin 4 → Fin 3 → ℝ)).2.2 (Fin.cons ![P.T.z.re, P.T.z.im, 0] (Q.L'.pos ∘ w)) 0 r
    refine (show straightPt (Q.L'.pos ∘ w) r = _ from e.symm) ▸ straightPt_mem_idealNbhd hC P.H (n := 3)
      (v := Fin.cons ![P.T.z.re, P.T.z.im, 0] (Q.L'.pos ∘ w)) P.hr P.hz (fun j => hw' j) _ ⟨⟨fun j => ?_, ?_⟩, fun h0 => ?_⟩
    · fin_cases j
      · show 0 ≤ 1 - r 0 - r 1
        have := hr.2; rw [Fin.sum_univ_two] at this; linarith
      · exact hr.1 0
      · exact hr.1 1
    · rw [Fin.sum_univ_three]
      show 1 - r 0 - r 1 + r 0 + r 1 ≤ 1
      linarith
    · have e0 : 1 - r 0 - r 1 = 0 := congrFun h0 0
      have e1 : r 0 = 0 := congrFun h0 1
      have e2 : r 1 = 0 := congrFun h0 2
      rw [e1, e2] at e0; norm_num at e0
  have h0 : (0 : Fin 2 → ℝ) ∈ corner ℝ 2 := ⟨fun _ => le_rfl, by simp⟩
  have h2 : Λ w = Q.L'.triTerm P.T.β w := by
    rw [hΛ w U β hg ⟨0, h0, by rw [← Q.pair.pos_eq]; exact P.avoid _ (hin 0 h0)⟩]
    exact Q.L'.triTerm_congr P.T.chart.sheet hg.sheet (fun r hr => hg.rad_pos r hr.1) fun r hr => ⟨hin r hr.1, hg.mem r hr.1⟩
  rw [h2]
  refine Eq.trans ?_ h1
  have e : hermVec ∘ P.T.sys.pos ∘ (Fin.cons none (some ∘ w) : Fin 4 → Option X) =
      lift ∘ (Fin.cons (.inr (some P.T.z)) (fun i => .inl (Q.e (w i))) : Fin 4 → H3 ⊕ Option ℂ) := funext fun i => by
    refine Fin.cases ?_ (fun i => ?_) i
    · show ((P.T.z.re ^ 2 + P.T.z.im ^ 2 + 0 ^ 2, ⟨P.T.z.re, P.T.z.im⟩, 1) : ℝ × ℂ × ℝ) = (‖P.T.z‖ ^ 2, P.T.z, 1)
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
      refine Prod.ext ?_ rfl
      show _ = P.T.z.re * P.T.z.re + P.T.z.im * P.T.z.im; ring
    · show hermVec (Q.L'.pos (w i)) = liftH (Q.e (w i))
      rw [← hpos]; exact vol_integral_straightPt.1 _
  rw [e]; rfl

end QOU.HyperbolicVolume.Neumann

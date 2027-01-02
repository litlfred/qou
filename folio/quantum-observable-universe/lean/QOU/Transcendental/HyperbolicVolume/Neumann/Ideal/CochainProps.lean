import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmallBall

/-!
# The corrected integral of labelled points is an invariant cocycle

Archimedean step: T1 Labelling.cochain_props
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open ExtendedBloch
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The cochain is an invariant cocycle** on distinct labelled points. -/
theorem Labelling.cochain_props (Q : Labelling F X) {κ : (Fin 3 → ℝ) → ℂ} (hc : Continuous (relDensity κ)) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    (hi : ∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) :
    (∀ a b, a ≠ b → IsLogPair (labelP Q.L.x) Q.L.c a b) ∧ (∀ (γ : Γ) w, Q.cochain κ (γ • w) = Q.cochain κ w) ∧
      ∀ u : Fin 5 → X, Function.Injective u → ∑ j : Fin 5, ((-1 : ℤ) ^ (j : ℕ)) • Q.cochain κ (u ∘ j.succAbove) = 0 := by
  obtain ⟨-, -, -, w4, w5⟩ := wint_props hc.aestronglyMeasurable hB
  have hci : Function.Injective coordPt := map_coordPt_vol.1.injective
  have hp : ∀ a b, a ≠ b → IsLogPair (labelP Q.L.x) Q.L.c a b := fun a b hab => by
    obtain ⟨h1, h2⟩ := Q.pair.det a b fun e => hab (Q.inj (hci (by rw [Q.pos, Q.pos]; exact e)))
    exact ⟨h1, by rw [two_mul, Complex.exp_add, h2, sq]⟩
  refine ⟨hp, fun γ w => ?_, fun u hu => ?_⟩
  · have hD : ∀ a b, labelP Q.L.x (γ • a) (γ • b) = labelP Q.L.x a b := fun a b => by
      have hd := sl_det (toSL2C (Q.ψ γ))
      have e0 := Q.pair.smul_x γ a
      have e1 := Q.pair.smul_x γ b
      unfold labelP
      rw [← e0 0, ← e0 1, ← e1 0, ← e1 1]
      linear_combination (-(Q.L.x (γ • a) 0 * Q.L.x (γ • b) 1 - Q.L.x (γ • a) 1 * Q.L.x (γ • b) 0)) * hd
    have e1 : wint κ (liftH ∘ Q.e ∘ (γ • w)) = wint κ (liftH ∘ Q.e ∘ w) := by
      refine Eq.trans ?_ (w5 Q.ψ hi γ fun i => .inl (Q.e (w i)))
      congr 1; funext i
      exact congrArg liftH (Q.smul γ (w i))
    unfold Labelling.cochain
    rw [e1]
    congr 1
    show rog (quadLift _ _ (γ • w 0) (γ • w 1) (γ • w 2) (γ • w 3)) = rog _
    unfold quadLift
    simp only [hD, Q.pair.smul_c]
  · have h1 := w4 fun i => .inl (Q.e (u i))
    have h2 := rogQuad_five_term (hp _ _ (hu.ne (show (0 : Fin 5) ≠ 1 by decide))) (hp _ _ (hu.ne (show (0 : Fin 5) ≠ 2 by decide)))
      (hp _ _ (hu.ne (show (0 : Fin 5) ≠ 3 by decide))) (hp _ _ (hu.ne (show (0 : Fin 5) ≠ 4 by decide))) (hp _ _ (hu.ne (show (1 : Fin 5) ≠ 2 by decide)))
      (hp _ _ (hu.ne (show (1 : Fin 5) ≠ 3 by decide))) (hp _ _ (hu.ne (show (1 : Fin 5) ≠ 4 by decide))) (hp _ _ (hu.ne (show (2 : Fin 5) ≠ 3 by decide)))
      (hp _ _ (hu.ne (show (2 : Fin 5) ≠ 4 by decide))) (hp _ _ (hu.ne (show (3 : Fin 5) ≠ 4 by decide)))
      (by unfold Plucker labelP; ring) (by unfold Plucker labelP; ring) (by unfold Plucker labelP; ring)
    have h3 : ∑ j : Fin 5, ((-1 : ℤ) ^ (j : ℕ)) • cls (-wint κ (liftH ∘ Q.e ∘ u ∘ j.succAbove)) = 0 := by
      rw [← map_zero cls, ← neg_zero, ← h1, ← Finset.sum_neg_distrib, map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← map_zsmul]; congr 1
      show _ = -(_ * wint κ (liftH ∘ Q.e ∘ u ∘ j.succAbove))
      rw [zsmul_eq_mul]; push_cast; ring
    refine (Finset.sum_congr rfl fun (j : Fin 5) _ => smul_add ((-1 : ℤ) ^ (j : ℕ)) (cls (-wint κ (liftH ∘ Q.e ∘ u ∘ j.succAbove)))
      (rogQuad (labelP Q.L.x) Q.L.c (u (j.succAbove 0)) (u (j.succAbove 1)) (u (j.succAbove 2)) (u (j.succAbove 3)))).trans ?_
    rw [Finset.sum_add_distrib, h3, zero_add]
    refine Eq.trans ?_ h2
    rw [Fin.sum_univ_five]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow,
      show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((-1 : ℤ) ^ 3) = -1 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl, show ((-1 : ℤ) ^ 4) = 1 from rfl, ← sub_eq_add_neg]
    rfl

end QOU.HyperbolicVolume.Neumann

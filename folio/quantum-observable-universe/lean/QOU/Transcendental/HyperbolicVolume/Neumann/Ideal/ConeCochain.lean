import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.CochainProps
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.ConeLabel

/-!
# The corrected integral with one ideal vertex

Archimedean step: T1 ConeLabel.cochain_props
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open ExtendedBloch
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X] {Q : Labelling F X} {M : Set (Fin 3 → ℝ)}

/-- The integral over a simplex with the ideal vertex and three labelled points, corrected by the dilogarithm of the labels. -/
noncomputable def ConeLabel.cochain (T : ConeLabel Q.L' M) (κ : (Fin 3 → ℝ) → ℂ) (w : Fin 3 → X) : CModPiSq :=
  cls (-wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (w i))) : Fin 4 → H3 ⊕ Option ℂ))) +
    rogQuad (labelP T.sys.x) T.sys.c none (some (w 0)) (some (w 1)) (some (w 2))

/-- **The boundary of the cochain with an ideal vertex** is the cochain of the labelled points, and it is invariant under the stabilizer. -/
theorem ConeLabel.cochain_props (T : ConeLabel Q.L' M) {κ : (Fin 3 → ℝ) → ℂ} (hc : Continuous (relDensity κ)) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    (hi : ∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) :
    (∀ u : Fin 4 → X, Function.Injective u → ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • T.cochain κ (u ∘ j.succAbove) = Q.cochain κ u) ∧
      ∀ γ : Γ, smulB (Q.ψ γ) (some T.z) = some T.z → ∀ {e m : ℂ}, e ≠ 0 → (∀ j, T.x 0 * (γ : SL2C) 0 j + T.x 1 * (γ : SL2C) 1 j = e * T.x j) →
        (∀ a, T.c (γ • a) = T.c a + m) → ∀ w, T.cochain κ (γ • w) = T.cochain κ w := by
  obtain ⟨-, -, -, w4, w5⟩ := wint_props hc.aestronglyMeasurable hB
  obtain ⟨hp, -, -⟩ := Q.cochain_props hc hB hi
  refine ⟨fun u hu => ?_, fun γ hγ e m he hx hm w => ?_⟩
  · have hp' : ∀ a b : X, a ≠ b → IsLogPair (labelP T.sys.x) T.sys.c (some a) (some b) := fun a b hab => by
      have := hp a b hab
      rw [← Q.pair.x_eq, ← Q.pair.c_eq] at this
      exact this
    have hp0 : ∀ a : X, IsLogPair (labelP T.sys.x) T.sys.c none (some a) := fun a => T.det a
    have h1 := w4 (Fin.cons (.inr (some T.z)) fun i => .inl (Q.e (u i)))
    have h2 := rogQuad_five_term (hp0 (u 0)) (hp0 (u 1)) (hp0 (u 2)) (hp0 (u 3)) (hp' _ _ (hu.ne (show (0 : Fin 4) ≠ 1 by decide)))
      (hp' _ _ (hu.ne (show (0 : Fin 4) ≠ 2 by decide))) (hp' _ _ (hu.ne (show (0 : Fin 4) ≠ 3 by decide))) (hp' _ _ (hu.ne (show (1 : Fin 4) ≠ 2 by decide)))
      (hp' _ _ (hu.ne (show (1 : Fin 4) ≠ 3 by decide))) (hp' _ _ (hu.ne (show (2 : Fin 4) ≠ 3 by decide)))
      (by unfold Plucker labelP; ring) (by unfold Plucker labelP; ring) (by unfold Plucker labelP; ring)
    have hR : rogQuad (labelP T.sys.x) T.sys.c (some (u 0)) (some (u 1)) (some (u 2)) (some (u 3)) = rogQuad (labelP Q.L.x) Q.L.c (u 0) (u 1) (u 2) (u 3) := by
      rw [← Q.pair.x_eq, ← Q.pair.c_eq]; rfl
    have h3 : ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • cls (-wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (u (j.succAbove i)))) : Fin 4 → H3 ⊕ Option ℂ))) =
        cls (-wint κ (liftH ∘ Q.e ∘ u)) := by
      rw [Fin.sum_univ_succ] at h1
      have e0 : (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (u i))) : Fin 5 → H3 ⊕ Option ℂ) ∘ Fin.succAbove 0) = liftH ∘ Q.e ∘ u := rfl
      have ej : ∀ j : Fin 4, ((Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (u i))) : Fin 5 → H3 ⊕ Option ℂ) ∘ j.succ.succAbove) =
          Fin.cons (.inr (some T.z)) fun i => .inl (Q.e (u (j.succAbove i))) := fun j => funext fun k => by
        refine Fin.cases ?_ (fun k => ?_) k
        · show (Fin.cons _ _ : Fin 5 → H3 ⊕ Option ℂ) (j.succ.succAbove 0) = _
          rw [Fin.succ_succAbove_zero]; rfl
        · show (Fin.cons _ _ : Fin 5 → H3 ⊕ Option ℂ) (j.succ.succAbove k.succ) = _
          rw [Fin.succ_succAbove_succ]; rfl
      rw [e0] at h1
      simp only [ej] at h1
      have h4 : wint κ (liftH ∘ Q.e ∘ u) = ∑ j : Fin 4, (-1 : ℂ) ^ (j : ℕ) *
          wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (u (j.succAbove i)))) : Fin 4 → H3 ⊕ Option ℂ)) := by
        simp only [Fin.val_succ, pow_succ, mul_neg, mul_one, neg_mul, Finset.sum_neg_distrib, Fin.val_zero, pow_zero, one_mul] at h1
        exact sub_eq_zero.1 (by rw [sub_eq_add_neg]; exact h1)
      rw [h4, ← Finset.sum_neg_distrib, map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← map_zsmul]; congr 1
      rw [zsmul_eq_mul]; push_cast; ring
    unfold ConeLabel.cochain Labelling.cochain
    refine (Finset.sum_congr rfl fun (j : Fin 4) _ => smul_add ((-1 : ℤ) ^ (j : ℕ))
      (cls (-wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (u (j.succAbove i)))) : Fin 4 → H3 ⊕ Option ℂ))))
      (rogQuad (labelP T.sys.x) T.sys.c none (some (u (j.succAbove 0))) (some (u (j.succAbove 1))) (some (u (j.succAbove 2))))).trans ?_
    rw [Finset.sum_add_distrib]
    refine congrArg₂ (· + ·) h3 ?_
    rw [← hR, Fin.sum_univ_four]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow,
      show ((3 : Fin 4) : ℕ) = 3 from rfl, show ((-1 : ℤ) ^ 3) = -1 from rfl]
    refine sub_eq_zero.1 (Eq.trans ?_ (neg_eq_zero.2 h2))
    show (rogQuad _ _ none (some (u 1)) (some (u 2)) (some (u 3)) + -rogQuad _ _ none (some (u 0)) (some (u 2)) (some (u 3)) +
      rogQuad _ _ none (some (u 0)) (some (u 1)) (some (u 3)) + -rogQuad _ _ none (some (u 0)) (some (u 1)) (some (u 2))) - _ = _
    abel
  · have hD : ∀ a b : X, labelP T.sys.x (some (γ • a)) (some (γ • b)) = labelP T.sys.x (some a) (some b) := fun a b => by
      have hd := sl_det (toSL2C (Q.ψ γ))
      have e0 := Q.pair.smul_x γ a
      have e1 := Q.pair.smul_x γ b
      show Q.L'.x (γ • a) 0 * Q.L'.x (γ • b) 1 - Q.L'.x (γ • a) 1 * Q.L'.x (γ • b) 0 = Q.L'.x a 0 * Q.L'.x b 1 - Q.L'.x a 1 * Q.L'.x b 0
      rw [Q.pair.x_eq, ← e0 0, ← e0 1, ← e1 0, ← e1 1]
      linear_combination (-(Q.L.x (γ • a) 0 * Q.L.x (γ • b) 1 - Q.L.x (γ • a) 1 * Q.L.x (γ • b) 0)) * hd
    have hD0 : ∀ a : X, labelP T.sys.x none (some (γ • a)) = e * labelP T.sys.x none (some a) := fun a => by
      have hd := sl_det (toSL2C (Q.ψ γ))
      have e0 := Q.pair.smul_x γ a
      rw [← Q.hψ] at hx
      show T.x 0 * Q.L'.x (γ • a) 1 - T.x 1 * Q.L'.x (γ • a) 0 = e * (T.x 0 * Q.L'.x a 1 - T.x 1 * Q.L'.x a 0)
      rw [Q.pair.x_eq, ← e0 0, ← e0 1]
      linear_combination (-(T.x 0 * Q.L.x (γ • a) 1 - T.x 1 * Q.L.x (γ • a) 0)) * hd +
        (Q.L.x (γ • a) 0 * toSL2C (Q.ψ γ) 0 1 + Q.L.x (γ • a) 1 * toSL2C (Q.ψ γ) 1 1) * hx 0 -
        (Q.L.x (γ • a) 0 * toSL2C (Q.ψ γ) 0 0 + Q.L.x (γ • a) 1 * toSL2C (Q.ψ γ) 1 0) * hx 1
    have hC : ∀ a b : X, T.sys.c (some (γ • a)) (some (γ • b)) = T.sys.c (some a) (some b) := fun a b => by
      show Q.L'.c (γ • a) (γ • b) = Q.L'.c a b
      rw [Q.pair.c_eq]; exact Q.pair.smul_c γ a b
    have hC0 : ∀ a : X, T.sys.c none (some (γ • a)) = T.sys.c none (some a) + m := fun a => hm a
    have e1 : wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e ((γ • w) i))) : Fin 4 → H3 ⊕ Option ℂ)) =
        wint κ (lift ∘ (Fin.cons (.inr (some T.z)) (fun i => .inl (Q.e (w i))) : Fin 4 → H3 ⊕ Option ℂ)) := by
      refine Eq.trans ?_ (w5 Q.ψ hi γ _)
      congr 1; funext i
      refine Fin.cases ?_ (fun i => ?_) i
      · exact congrArg (fun b => lift (.inr b)) hγ.symm
      · exact congrArg liftH (Q.smul γ (w i))
    unfold ConeLabel.cochain
    rw [e1]
    congr 1
    show rog (quadLift _ _ none (some (γ • w 0)) (some (γ • w 1)) (some (γ • w 2))) = rog _
    unfold quadLift
    simp only [hD, hC, hD0, hC0]
    congr 1
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · show e * _ * _ / (e * _ * _) = _
      rw [mul_assoc, mul_assoc, mul_div_mul_left _ _ he]
    · show _ + m + _ - (_ + m) - _ = _; ring
    · show -(_ + m + _ - (_ + m) - _) = _; ring

end QOU.HyperbolicVolume.Neumann

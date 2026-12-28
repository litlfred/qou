import QOU.Core.GluingDirections
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SignExp
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns.SqLabel

/-!
# The signs of the logarithms of a surgery: `exists_signs`

Archimedean step: T1 LabelData.exists_signs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.GluingSignParity QOU.Core.SignOf Equiv TilePt ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The signs of a surgery** form a system of signs on the gluing. -/
theorem LabelData.exists_signs (E : LabelData h Γ z) : ∃ S : Signs h, S.s = E.L.sign ∧ ∀ i k a, a ≠ k → S.χ i k a = (E.L.χ i k a : ZMod 2) := by
  have h2 : (2 : ℂ) ≠ 0 := two_ne_zero
  let q : Γ → E.V → ZMod 2 := fun δ c => signOf (exp (E.m δ c)) (E.w δ c)
  have hsq : ∀ δ c, exp (E.m δ c) ^ 2 = E.w δ c ^ 2 := fun δ c => by rw [← (E.exp_m δ c).2, pow_two, ← exp_add]; congr 1; ring
  have hq : ∀ δ δ' c, q (δ * δ') c = q δ (δ' • c) + q δ' c := fun δ δ' c =>
    signOf_eq_of_mul h2 (E.exp_m _ _).1 (E.exp_m _ _).1 (hsq _ _) (hsq _ _) (by rw [E.m_mul, exp_add]) (E.w_mul _ _ _)
  have s2 : ∀ x : TetFlag n, (step h 2 x).2 0 = x.2 0 := fun x => congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 0 = 0 by decide)
  refine ⟨{
    s := E.L.sign
    χ := fun i k a => q (E.γ i k) (E.v i a)
    K := fun x => q (E.g x) ((E.g x)⁻¹ • E.v x.1 (x.2 0))
    swap := fun i a b hab => ?_
    cross := fun i k a b ha hb hab => ?_
    K_two := fun x => ?_
    flat := fun x => ?_ }, rfl, fun i k a ha => ?_⟩
  · obtain ⟨p1, p2⟩ := E.L.sq_label i hab
    have : labelP (E.L.x i) (TilePt.v b) (TilePt.v a) = -labelP (E.L.x i) (TilePt.v a) (TilePt.v b) := by unfold labelP; ring
    unfold TileLabels.sign
    rw [E.L.symm i (TilePt.v a) (TilePt.v b), this, signOf_neg h2 p1 p2]
  · obtain ⟨p1, p2⟩ := E.L.sq_label i hab
    have e1 := E.L.cross i k (TilePt.v a) (TilePt.v b) ha hb hab
    have e2 := E.L.det i k (TilePt.v a) (TilePt.v b) ha hb hab
    simp only [TilePt.map, TilePt.ext, E.L_w, E.L_m] at e1 e2
    show signOf _ _ = _ + signOf _ _ + signOf _ _
    rw [e1, e2, add_assoc, exp_add, exp_add, mul_comm (E.w _ _ * E.w _ _),
      signOf_mul h2 p1 (mul_ne_zero (E.exp_m _ _).1 (E.exp_m _ _).1) p2 (by rw [mul_pow, mul_pow, hsq, hsq]),
      signOf_mul h2 (E.exp_m _ _).1 (E.exp_m _ _).1 (hsq _ _) (hsq _ _), add_assoc]
    rfl
  · show q (E.g (step h 2 x)) ((E.g (step h 2 x))⁻¹ • E.v x.1 ((step h 2 x).2 0)) = _
    rw [E.g_two, s2]
  · have e1 : E.v (step h 3 x).1 ((step h 3 x).2 0) = E.γ x.1 (x.2 3) • E.v x.1 (x.2 0) :=
      E.v_cross _ _ _ fun e => absurd (x.2.injective e) (by decide)
    have e2 : (E.g (step h 3 x))⁻¹ • E.v (step h 3 x).1 ((step h 3 x).2 0) = (E.g x)⁻¹ • E.v x.1 (x.2 0) := by
      rw [e1, E.g_three, mul_inv_rev, mul_smul, inv_smul_smul]
    rw [e2, E.g_three, hq, smul_inv_smul, add_assoc, two_mul_zmod, add_zero]
  · have := E.L.exp_m i k a ha
    rw [E.L_w, E.L_m] at this
    exact signOf_exp this

end QOU.HyperbolicVolume.Neumann

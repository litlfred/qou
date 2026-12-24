import QOU.Transcendental.HyperbolicVolume.Angled.ExpHolonomy
import QOU.Transcendental.HyperbolicVolume.Angled.SideRatio

/-!
# Horospheres from the completeness equations

If the shape parameters of a placed gluing solve the completeness equations, then horospheres can be
chosen at the ideal vertices so that the face pairings match them.

Archimedean step: T3 exists_horospheres
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare

/-- **The completeness equations give matching horospheres.** -/
theorem exists_horospheres {n : ℕ} (D : PlacedIdealGluing n) (h : D.toGluing.WellFormed)
    (ha : ∀ i c, 0 < D.angleOf (i, c)) (hs : ∀ i, D.α i + D.β i + D.γ i = Real.pi)
    (hV : ∀ i m, ∃ κ : ℂ, κ ≠ 0 ∧ D.V i m = κ • D.stdVertex i m)
    (hP : ∀ i k m, m ≠ k → ∃ c : ℂ, (D.pair i k).1.mulVec (D.V i m) =
      c • D.V (D.partner i k).1 (D.perm i k m))
    (hH : CompletenessEquations D.toGluing (shape D.angleOf)) :
    ∃ ψ : Fin n → Fin 4 → ℂ, (∀ i m, ψ i m ≠ 0) ∧ ∀ i k m (c : ℂ), m ≠ k →
      (D.pair i k).1.mulVec (D.V i m) = c • D.V (D.partner i k).1 (D.perm i k m) →
        c ^ 2 * ψ (D.partner i k).1 (D.perm i k m) = ψ i m := by
  obtain ⟨ω, z, hz, h2, hc⟩ := exists_sideRatio D h ha hs hV hP
  let S := linkSides h
  have hw : ∀ (d : ProperSide n) b j, (walk S.move d b j).1 = walk (step D.toGluing) d.1 b j := by
    intro d b j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [walk, walk, ← ih]
      cases b j <;> rfl
  obtain ⟨u, hu⟩ := exists_potential (a := S.move)
    (f := fun b d => Additive.ofMul (z (S.exit (!b) d) ^ sgn b)) S.move_injective
    fun d b N hcl => by
      rw [← ofMul_prod, ofMul_eq_zero]
      rcases Nat.eq_zero_or_pos N with rfl | hN
      · rfl
      obtain ⟨s, hs, hj⟩ := exists_curve h d.2 hN ((hw d b N).symm.trans (congrArg Subtype.val hcl))
      have := hH s N hs
      rw [exp_holonomy h (fun e he => by rw [← hz ⟨e, he⟩]; exact Units.ne_zero _) d.2 hj] at this
      ext
      rw [Units.coe_prod, Units.val_one, ← this]
      refine Finset.prod_congr rfl fun j _ => ?_
      rw [Units.val_zpow_eq_zpow_val, hz, ← hw]
      cases b j <;> rfl
  let v : ProperSide n → ℂˣ := fun d => (u d).toMul
  have hv : ∀ b d, v (S.move b d) = v d * z (S.exit (!b) d) ^ sgn b := fun b d =>
    congrArg Additive.toMul (hu b d)
  let θ : ProperSide n → ℂˣ := fun d => v d * (ω d)⁻¹
  have hvt : ∀ d, v (S.cross (S.rot d)) = v d * z (S.rot (S.rot d)) := fun d => by
    have := hv true d
    rwa [sgn, if_pos rfl, zpow_one] at this
  have r2 : ∀ d, θ (S.rot (S.rot d)) = θ d := fun d => by
    have e1 := hv false (S.rot (S.rot d))
    have e2 := h2 (S.rot d)
    simp only [Sides.move, Sides.exit, sgn, Bool.not_false, if_true, Bool.false_eq_true, if_false,
      S.rot_rot_rot, zpow_neg_one] at e1
    rw [hvt, ← mul_inv_eq_iff_eq_mul, inv_inv] at e1
    change z (S.rot (S.rot (S.rot d))) * ω (S.rot d) = -ω (S.rot (S.rot d)) at e2
    have e3 : z (S.rot (S.rot d)) * ω d = -ω (S.rot d) := h2 d
    rw [S.rot_rot_rot, ← neg_neg (ω (S.rot d)), ← e3, mul_neg, neg_inj] at e2
    simp only [θ]
    rw [← e1, ← e2]
    ext
    simp only [Units.val_mul, Units.val_inv_eq_inv_val]
    have := (z d).ne_zero
    have := (ω d).ne_zero
    have := (z (S.rot (S.rot d))).ne_zero
    field_simp
  have r1 : ∀ d, θ (S.rot d) = θ d := fun d => by
    have := r2 (S.rot (S.rot d))
    rw [S.rot_rot_rot, r2] at this
    exact this
  have hθ : ∀ e, θ (S.cross e) * ω (S.cross e) = -(θ e * ω e) := fun e => by
    have key : ∀ d, θ (S.cross (S.rot d)) * ω (S.cross (S.rot d)) =
        -(θ (S.rot d) * ω (S.rot d)) := fun d => by
      have e3 : z (S.rot (S.rot d)) * ω d = -ω (S.rot d) := h2 d
      rw [r1, ← mul_neg, ← e3]
      simp only [θ, inv_mul_cancel_right]
      rw [hvt, mul_comm (z _), ← mul_assoc, inv_mul_cancel_right]
    have := key (S.rot (S.rot e))
    rwa [S.rot_rot_rot] at this
  clear_value θ
  have q : ∀ m : Fin 4, m ≠ if m = 0 then 1 else 0 := by decide
  have q3 : ∀ v k k' : Fin 4, v ≠ k → v ≠ k' →
      k' = k ∨ k' = rotFace v k ∨ k' = rotFace v (rotFace v k) := by decide
  let ψ : Fin n → Fin 4 → ℂ := fun i m => θ ⟨(i, m, if m = 0 then 1 else 0), q m⟩
  have hψ : ∀ d : ProperSide n, (θ d : ℂ) = ψ d.1.1 d.1.2.1 := fun ⟨⟨i, m, k⟩, hk⟩ => by
    refine congrArg Units.val ?_
    have e : ∀ k' (hk' : m ≠ k'), θ ⟨(i, m, k'), hk'⟩ = θ ⟨(i, m, k), hk⟩ := fun k' hk' => by
      rcases q3 m k k' hk hk' with rfl | rfl | rfl
      · rfl
      · exact r1 ⟨(i, m, k), hk⟩
      · exact r2 ⟨(i, m, k), hk⟩
    exact (e _ (q m)).symm
  refine ⟨ψ, fun i m => Units.ne_zero _, fun i k m c hm hcm => ?_⟩
  have e1 := hc ⟨(i, m, k), hm⟩ c hcm
  have e2 := congrArg Units.val (hθ ⟨(i, m, k), hm⟩)
  rw [Units.val_neg, Units.val_mul, Units.val_mul, hψ, hψ] at e2
  change ψ (D.partner i k).1 (D.perm i k m) * _ = -(ψ i m * _) at e2
  refine mul_right_cancel₀ (Units.ne_zero (ω ⟨(i, m, k), hm⟩)) ?_
  change _ * (ω ⟨(i, m, k), hm⟩ : ℂ) = -(ω (S.cross ⟨(i, m, k), hm⟩) : ℂ) at e1
  linear_combination ψ (D.partner i k).1 (D.perm i k m) * e1 - e2

end QOU.HyperbolicVolume.Angled

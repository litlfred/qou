/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Band
import BraidKnotOctonion.Topology.PL.Braided
import Mathlib.Analysis.Normed.Group.Constructions

set_option autoImplicit false

/-!
# After the shear the curve turns in one direction

* `corner` : the corners of a triangle around the vertical axis,
* `PlaneBand.steps` : if the shear is strong and the radii are small, each edge of the curve at the end of the shear is almost parallel to
  its side,
* `PlaneBand.Along.turn_pos` : **such an edge turns positively about the axis.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- A triangle around the vertical axis. -/
def corner : Fin 3 → Fin 3 → ℝ := ![![1, 0, 0], ![0, 1, 0], ![-1, -1, 0]]

lemma turn_corner : ∀ i, turn (corner i) (corner (i + 1) - corner i) = 1 ∧ turn (corner (i + 1)) (corner (i + 1) - corner i) = 1 := by
  intro i
  have h : ∀ j : Fin 3, corner j 0 = ![1, 0, -1] j ∧ corner j 1 = ![0, 1, -1] j := by intro j; fin_cases j <;> simp [corner]
  simp only [turn, Pi.sub_apply, h]
  fin_cases i
  · change (1 : ℝ) * (1 - 0) - 0 * (0 - 1) = 1 ∧ (0 : ℝ) * (1 - 0) - 1 * (0 - 1) = 1; norm_num
  · change (0 : ℝ) * (-1 - 1) - 1 * (-1 - 0) = 1 ∧ (-1 : ℝ) * (-1 - 1) - -1 * (-1 - 0) = 1; norm_num
  · change (-1 : ℝ) * (0 - -1) - -1 * (1 - -1) = 1 ∧ (1 : ℝ) * (0 - -1) - 0 * (1 - -1) = 1; norm_num

lemma norm_corner (i : Fin 3) : ‖corner i‖ ≤ 1 := by
  refine (pi_norm_le_iff_of_nonneg zero_le_one).2 fun j => ?_
  fin_cases i <;> fin_cases j <;> norm_num [corner]

lemma norm_side (i : Fin 3) : ‖corner (i + 1) - corner i‖ ≤ 2 :=
  (norm_sub_le _ _).trans (by linarith [norm_corner i, norm_corner (i + 1)])

lemma turn_add_left (a b c : Fin 3 → ℝ) : turn (a + b) c = turn a c + turn b c := by simp only [turn, Pi.add_apply]; ring

lemma turn_add_right (a b c : Fin 3 → ℝ) : turn a (b + c) = turn a b + turn a c := by simp only [turn, Pi.add_apply]; ring

lemma turn_smul_right (s : ℝ) (a b : Fin 3 → ℝ) : turn a (s • b) = s * turn a b := by simp only [turn, Pi.smul_apply, smul_eq_mul]; ring

lemma turn_with_self (a : Fin 3 → ℝ) : turn a a = 0 := by simp only [turn]; ring

lemma abs_turn_le (a b : Fin 3 → ℝ) : |turn a b| ≤ 2 * (‖a‖ * ‖b‖) := by
  have h : ∀ i j, |a i * b j| ≤ ‖a‖ * ‖b‖ := fun i j => by
    rw [abs_mul]; exact mul_le_mul (norm_le_pi_norm a i) (norm_le_pi_norm b j) (abs_nonneg _) (norm_nonneg _)
  calc |turn a b| ≤ |a 0 * b 1| + |a 1 * b 0| := abs_sub _ _
    _ ≤ _ := by linarith [h 0 1, h 1 0]

/-- A step mostly along the side turns positively. -/
lemma turn_step {p e w w' β : Fin 3 → ℝ} {α : ℝ} (h1 : turn p e = 1) (hp : ‖p‖ ≤ 1) (he : ‖e‖ ≤ 2) (hw : ‖w‖ ≤ 1 / 8)
    (hβ : ‖β‖ < α / 8) (h : w' = p + w + (α • e + β)) : 0 < turn (p + w) w' := by
  have hα : 0 < α := by linarith [norm_nonneg β]
  rw [h, turn_add_right, turn_with_self, zero_add, turn_add_right, turn_smul_right, turn_add_left, h1]
  have h2 := (abs_le.1 (abs_turn_le w e)).1
  have h3 := (abs_le.1 (abs_turn_le (p + w) β)).1
  have h4 : ‖p + w‖ ≤ 9 / 8 := (norm_add_le _ _).trans (by linarith)
  have h5 := mul_le_mul hw he (norm_nonneg _) (by norm_num)
  have h6 := mul_le_mul h4 hβ.le (norm_nonneg _) (by norm_num)
  nlinarith

namespace PlaneBand

variable {I : Type*}

variable {nx : I → I} {c : Fin 3 → Fin 3 → ℝ} {g : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {sd : I → Fin 3} {u : I → Bool} {E : I → ℕ}
  {base q : I → Fin 3 → ℝ} {lam : I → ℝ} {f : I → (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

variable (c g sd u q) in
/-- The tip of a vertex in the plane at its corner. -/
noncomputable def tip (r : I) : Fin 3 → ℝ := q r - slope c g sd u q r • (c (sd r + 1) - c (sd r))

variable (h : PlaneBand nx c g sd u E base q lam f) (R κ δ : ℝ)
include h

lemma pos_one_up {r : I} (hr : u r = true) : pos c g sd u E base q lam R κ δ 1 r =
    c (sd r) + ((δ * R ^ E r) • tip c g sd u q r + (κ * (δ * R ^ E r - δ)) • (c (sd r + 1) - c (sd r))) := by
  rw [pos, (h.up hr).1, shear, hr, cond_true, tip]; module

lemma pos_one_down {r : I} (hr : u r = false) : pos c g sd u E base q lam R κ δ 1 r =
    c (sd r + 1) + ((δ * R ^ E r) • tip c g sd u q r - (κ * (δ * R ^ E r - δ)) • (c (sd r + 1) - c (sd r))) := by
  rw [pos, (h.down hr).1, shear, hr, cond_false, tip]; module

lemma pos_one_wall {r : I} (hr : u r = true) (hE : E r = 0) : pos c g sd u E base q lam R κ δ 1 r = c (sd r) + δ • tip c g sd u q r := by
  rw [h.pos_one_up R κ δ hr, hE]; simp

omit h in
/-- The edge from `z` to `z'` is almost parallel to the side `i`, and `z` is near one of its ends. -/
def Along (i : Fin 3) (z z' : Fin 3 → ℝ) : Prop :=
  ∃ (p w : Fin 3 → ℝ) (α : ℝ) (β : Fin 3 → ℝ), (p = corner i ∨ p = corner (i + 1)) ∧ ‖w‖ ≤ 1 / 8 ∧ ‖β‖ < α / 8 ∧ α ≤ 1 ∧ z = p + w ∧
    z' = p + w + (α • (corner (i + 1) - corner i) + β)

omit h in
/-- **After a strong shear each edge is almost parallel to its side.** -/
theorem steps [Finite I] (h : PlaneBand nx corner g sd u E base q lam f) {R : ℝ} (hR : 1 < R) :
    ∃ κ > 0, ∃ δ₀ > 0, ∀ δ, 0 < δ → δ < δ₀ → ∀ r,
      Along (sd r) (pos corner g sd u E base q lam R κ δ 1 r) (pos corner g sd u E base q lam R κ δ 1 (nx r)) := by
  obtain ⟨M₀, hM₀⟩ := (Set.finite_range fun r => ‖tip corner g sd u q r‖).bddAbove
  obtain ⟨N, hN⟩ := (Set.finite_range E).bddAbove
  set M := max M₀ 1 with hM
  have M1 : 1 ≤ M := le_max_right _ _
  have tM : ∀ r, ‖tip corner g sd u q r‖ ≤ M := fun r => (hM₀ ⟨r, rfl⟩).trans (le_max_left _ _)
  have hR0 := sub_pos.2 hR
  set κ := 17 * M * R / (R - 1) with hκ
  have κ0 : 0 < κ := by positivity
  have κe : κ * (R - 1) = 17 * M * R := div_mul_cancel₀ _ hR0.ne'
  have B0 : 0 < 16 * R ^ N * (2 * M + 4 * κ) := by positivity
  refine ⟨κ, κ0, (16 * R ^ N * (2 * M + 4 * κ))⁻¹, by positivity, fun δ d0 d1 r => ?_⟩
  have dB : δ * R ^ N * (2 * M + 4 * κ) < 1 / 16 := by
    rw [lt_inv_comm₀ d0 B0, ← one_div, lt_div_iff₀ d0] at d1
    linarith
  have rad : ∀ r, δ ≤ δ * R ^ E r ∧ δ * R ^ E r ≤ δ * R ^ N := fun r =>
    ⟨le_mul_of_one_le_right d0.le (one_le_pow₀ hR.le), mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR.le (hN ⟨r, rfl⟩)) d0.le⟩
  have sm : ∀ r, δ * R ^ E r * (2 * M + 4 * κ) < 1 / 16 := fun r =>
    (mul_le_mul_of_nonneg_right (rad r).2 (by positivity)).trans_lt dB
  have tn : ∀ r, ‖(δ * R ^ E r) • tip corner g sd u q r‖ ≤ δ * R ^ E r * M := fun r => by
    rw [norm_smul, Real.norm_of_nonneg (d0.le.trans (rad r).1)]
    exact mul_le_mul_of_nonneg_left (tM r) (d0.le.trans (rad r).1)
  have sn : ∀ r i, ‖(κ * (δ * R ^ E r - δ)) • (corner (i + 1) - corner i)‖ ≤ δ * R ^ E r * (2 * κ) := fun r i => by
    have k0 := mul_nonneg κ0.le (sub_nonneg.2 (rad r).1)
    rw [norm_smul, Real.norm_of_nonneg k0]
    have := mul_le_mul_of_nonneg_left (norm_side i) k0
    nlinarith [mul_pos κ0 d0]
  -- a step with a growing radius
  have step : ∀ {ρ ρ'}, 0 < ρ → R * ρ ≤ ρ' → ρ' * M + ρ * M < κ * (ρ' - ρ) / 8 := by
    intro ρ ρ' h0 h1
    have h2 : 17 * M * ρ' ≤ κ * (ρ' - ρ) := by
      have h3 : R * (17 * M * ρ') ≤ R * (κ * (ρ' - ρ)) := by
        have k : κ * (R - 1) * ρ' = 17 * M * R * ρ' := by rw [κe]
        nlinarith [mul_le_mul_of_nonneg_left h1 κ0.le]
      exact le_of_mul_le_mul_left h3 (by linarith)
    have h4 : ρ ≤ ρ' := by nlinarith
    have h5 : 0 < M * ρ' := mul_pos (one_pos.trans_le M1) (h0.trans_le h4)
    nlinarith [mul_le_mul_of_nonneg_left h4 (zero_le_one.trans M1)]
  have pw : ∀ {i j : ℕ}, i < j → R * (δ * R ^ i) ≤ δ * R ^ j := fun {i j} hij => by
    calc R * (δ * R ^ i) = δ * R ^ (i + 1) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR.le hij) d0.le
  have small := sm r
  have small' := sm (nx r)
  have r0 := d0.trans_le (rad r).1
  have r0' := d0.trans_le (rad (nx r)).1
  cases hr : u r
  · rw [h.pos_one_down R κ δ hr]
    have E1 := ((h.strip (sd r)).dn ⟨hr, rfl⟩)
    have h1 := step r0' (pw E1)
    refine ⟨_, _, κ * (δ * R ^ E r - δ * R ^ E (nx r)),
      (δ * R ^ E (nx r)) • tip corner g sd u q (nx r) - (δ * R ^ E r) • tip corner g sd u q r, .inr rfl, ?_, ?_, ?_, rfl, ?_⟩
    · refine (norm_sub_le _ _).trans ?_
      linarith [tn r, sn r (sd r), mul_pos r0 κ0, mul_pos r0 (one_pos.trans_le M1)]
    · refine (norm_sub_le _ _).trans_lt ?_
      linarith [tn r, tn (nx r)]
    · linarith [mul_pos r0 κ0, mul_pos r0' κ0, mul_pos r0 (one_pos.trans_le M1)]
    · rcases h.next_down hr with ⟨n1, n2⟩ | ⟨n1, n2, n3⟩
      · rw [h.pos_one_down R κ δ n1, n2]; module
      · rw [h.pos_one_wall R κ δ n1 n3, n2, n3]; module
  · rw [h.pos_one_up R κ δ hr]
    have n2 := h.next_up hr
    have hw : ‖(δ * R ^ E r) • tip corner g sd u q r + (κ * (δ * R ^ E r - δ)) • (corner (sd r + 1) - corner (sd r))‖ ≤ 1 / 8 := by
      refine (norm_add_le _ _).trans ?_
      linarith [tn r, sn r (sd r), mul_pos r0 κ0, mul_pos r0 (one_pos.trans_le M1)]
    rcases (h.strip (sd r)).up ⟨hr, rfl⟩ with ⟨⟨n1, -⟩, E1⟩ | ⟨⟨n1, -⟩, E1, -⟩
    · have h1 := step r0 (pw E1)
      refine ⟨_, _, κ * (δ * R ^ E (nx r) - δ * R ^ E r),
        (δ * R ^ E (nx r)) • tip corner g sd u q (nx r) - (δ * R ^ E r) • tip corner g sd u q r, .inl rfl, hw, ?_, ?_, rfl, ?_⟩
      · refine (norm_sub_le _ _).trans_lt ?_
        linarith [tn r, tn (nx r)]
      · linarith [mul_pos r0' κ0, mul_pos r0 κ0, mul_pos r0' (one_pos.trans_le M1)]
      · rw [h.pos_one_up R κ δ n1, n2]; module
    · refine ⟨_, _, 1, (δ * R ^ E (nx r)) • tip corner g sd u q (nx r) - (δ * R ^ E r) • tip corner g sd u q r -
          ((κ * (δ * R ^ E r - δ)) • (corner (sd r + 1) - corner (sd r)) + (κ * (δ * R ^ E (nx r) - δ)) • (corner (sd r + 1) - corner (sd r))),
        .inl rfl, hw, ?_, ?_, rfl, ?_⟩
      · refine (norm_sub_le _ _).trans_lt ?_
        have a1 := norm_sub_le ((δ * R ^ E (nx r)) • tip corner g sd u q (nx r)) ((δ * R ^ E r) • tip corner g sd u q r)
        have a2 := norm_add_le ((κ * (δ * R ^ E r - δ)) • (corner (sd r + 1) - corner (sd r)))
          ((κ * (δ * R ^ E (nx r) - δ)) • (corner (sd r + 1) - corner (sd r)))
        have a3 := tn (nx r)
        have a4 := sn (nx r) (sd r)
        rw [E1] at a1 a2 a3 a4 ⊢
        linarith [tn r, sn r (sd r)]
      · exact le_rfl
      · rw [h.pos_one_down R κ δ n1, n2]; module

omit h in
/-- **Such an edge turns positively about the axis.** -/
theorem Along.turn_pos {i : Fin 3} {z z' : Fin 3 → ℝ} (h : Along i z z') : 0 < turn z z' := by
  obtain ⟨p, w, α, β, hp, hw, hβ, -, rfl, rfl⟩ := h
  obtain ⟨t1, t2⟩ := turn_corner i
  refine turn_step (e := corner (i + 1) - corner i) ?_ ?_ (norm_side _) hw hβ rfl <;> rcases hp with rfl | rfl
  exacts [t1, t2, norm_corner _, norm_corner _]

end PlaneBand

end QOU.MathlibExt.PL

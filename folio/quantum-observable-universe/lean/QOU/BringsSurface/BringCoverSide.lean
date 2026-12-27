import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Module.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Group.End
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group

/-!
# The cover side of Bring's surface: the free `S₅` action and the lift of `Δ(2,4,5)`

Two facts about the unit tangent bundle `PSL₂(ℝ)/Γ` of Bring's surface, where `Γ` is normal in
`Δ = Δ(2,4,5)` with quotient `S₅`.

* `quotient_action_free`: whenever `Γ` is normal in `Δ ≤ G`, the group `Δ/Γ` acts freely on `G/Γ`
  by `gΓ · δ = gδΓ`. With `G = PSL₂(ℝ)` this is the free action of `S₅` on the unit tangent
  bundle. On the surface itself the action has fixed points. The action commutes with the fibre
  rotation and with the geodesic and horocycle flows (`rightMul_smul`).
* `TriangleLift p q r` is the group `⟨x, y, w | x^p = y^q = w^r = xyw⟩`. Its element `h = xyw` is
  central (`h_central`).
* `Data` holds three rotations `X`, `Y`, `W` of the plane over an ordered commutative ring with
  `X² = Y⁴ = W⁵ = XYW = −1`. Each turns every ray by less than a half-turn. Counting how often a ray
  crosses the horizontal axis lifts them to permutations of `ℤ × (upper rays)` that satisfy the
  relations of `TriangleLift 2 4 5`, and there `h` adds one to the count. So `h` has infinite order
  (`Data.h_pow_ne_one`).

The data exist over `ℝ` (`QOU.Transcendental.BringsSurface.BringCoverSideReal`).
For `(2,3,5)` the same presentation gives the binary icosahedral group, where `h² = 1`; that case is
classical and is not proved here.
-/

namespace QOU.BringsSurface.BringCoverSide

/-! ## The free action -/

section Free

variable {G : Type*} [Group G]

/-- If `Γ` is normalised by `δ`, right multiplication by `δ` is defined on `G/Γ`. -/
def rightMul (Γ : Subgroup G) (δ : G) (hδ : ∀ γ ∈ Γ, δ⁻¹ * γ * δ ∈ Γ) : G ⧸ Γ → G ⧸ Γ :=
  Quotient.map' (fun g => g * δ) fun a b hab => by
    rw [QuotientGroup.leftRel_apply] at hab ⊢
    have e : (a * δ)⁻¹ * (b * δ) = δ⁻¹ * (a⁻¹ * b) * δ := by group
    rw [e]; exact hδ _ hab

/-- Right multiplication by `δ` fixes a point of `G/Γ` only when `δ` lies in `Γ`. -/
theorem quotient_action_free (Γ : Subgroup G) (δ : G) (hδ : ∀ γ ∈ Γ, δ⁻¹ * γ * δ ∈ Γ)
    (v : G ⧸ Γ) (hv : rightMul Γ δ hδ v = v) : δ ∈ Γ := by
  induction v using QuotientGroup.induction_on with
  | H g =>
    have h : ((g * δ : G) : G ⧸ Γ) = (g : G ⧸ Γ) := hv
    have h' := QuotientGroup.eq.1 h.symm
    rwa [inv_mul_cancel_left] at h'

/-- Elements of `Γ` act trivially, so the action factors through `Δ/Γ`. -/
theorem rightMul_of_mem (Γ : Subgroup G) (δ : G) (hδ : ∀ γ ∈ Γ, δ⁻¹ * γ * δ ∈ Γ) (hm : δ ∈ Γ)
    (v : G ⧸ Γ) : rightMul Γ δ hδ v = v := by
  induction v using QuotientGroup.induction_on with
  | H g =>
    show ((g * δ : G) : G ⧸ Γ) = (g : G ⧸ Γ)
    exact (QuotientGroup.eq.2 (by rwa [inv_mul_cancel_left])).symm

/-- The action commutes with the left action of `G`. With `G = PSL₂(ℝ)` the one-parameter subgroups
acting on the left are the fibre rotation, the geodesic flow and the two horocycle flows, so `Δ/Γ`
commutes with all of them. -/
theorem rightMul_smul (Γ : Subgroup G) (δ : G) (hδ : ∀ γ ∈ Γ, δ⁻¹ * γ * δ ∈ Γ) (g : G)
    (v : G ⧸ Γ) : rightMul Γ δ hδ (g • v) = g • rightMul Γ δ hδ v := by
  induction v using QuotientGroup.induction_on with
  | H a =>
    show ((g * a * δ : G) : G ⧸ Γ) = ((g * (a * δ) : G) : G ⧸ Γ)
    rw [mul_assoc]

end Free

/-! ## The lifted triangle group -/

section Lift

open FreeGroup

/-- The relations `x^p = y^q = w^r = xyw`. -/
def liftRels (p q r : ℕ) : Set (FreeGroup (Fin 3)) :=
  {of 0 ^ p * (of 0 * of 1 * of 2)⁻¹, of 1 ^ q * (of 0 * of 1 * of 2)⁻¹,
    of 2 ^ r * (of 0 * of 1 * of 2)⁻¹}

/-- The group `⟨x, y, w | x^p = y^q = w^r = xyw⟩`. -/
abbrev TriangleLift (p q r : ℕ) : Type := PresentedGroup (liftRels p q r)

variable {p q r : ℕ}

/-- The generators `x, y, w`. -/
def gen (i : Fin 3) : TriangleLift p q r := PresentedGroup.of i

/-- The element `h = xyw`. -/
def h : TriangleLift p q r := gen 0 * gen 1 * gen 2

theorem rel_of_mem {u : FreeGroup (Fin 3)} (hu : u ∈ liftRels p q r) :
    PresentedGroup.mk (liftRels p q r) u = 1 :=
  PresentedGroup.one_of_mem hu

theorem gen_zero_pow : (gen 0 : TriangleLift p q r) ^ p = h :=
  mul_inv_eq_one.1 (rel_of_mem (p := p) (q := q) (r := r) (Or.inl rfl))

theorem gen_one_pow : (gen 1 : TriangleLift p q r) ^ q = h :=
  mul_inv_eq_one.1 (rel_of_mem (p := p) (q := q) (r := r) (Or.inr (Or.inl rfl)))

theorem gen_two_pow : (gen 2 : TriangleLift p q r) ^ r = h :=
  mul_inv_eq_one.1 (rel_of_mem (p := p) (q := q) (r := r) (Or.inr (Or.inr rfl)))

/-- `h` is central: it is a power of each generator. -/
theorem h_central (g : TriangleLift p q r) : Commute h g := by
  have hg : g ∈ Subgroup.closure (Set.range (gen : Fin 3 → TriangleLift p q r)) := by
    have := PresentedGroup.closure_range_of (liftRels p q r)
    exact this ▸ Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    fin_cases i
    · exact gen_zero_pow (p := p) (q := q) (r := r) ▸ Commute.pow_self _ _
    · exact gen_one_pow (p := p) (q := q) (r := r) ▸ Commute.pow_self _ _
    · exact gen_two_pow (p := p) (q := q) (r := r) ▸ Commute.pow_self _ _
  | one => exact Commute.one_right _
  | mul a b _ _ ha hb => exact ha.mul_right hb
  | inv a _ ha => exact ha.inv_right

/-- If a group has `X^p = Y^q = W^r = XYW = z` with `z` of infinite order, so has `h`. -/
theorem h_pow_ne_one_of {K : Type*} [Group K] {X Y W z : K} (hX : X ^ p = z) (hY : Y ^ q = z)
    (hW : W ^ r = z) (hP : X * Y * W = z) (hz : ∀ n : ℕ, 0 < n → z ^ n ≠ 1) (n : ℕ) (hn : 0 < n) :
    (h : TriangleLift p q r) ^ n ≠ 1 := by
  have hr : ∀ u ∈ liftRels p q r, FreeGroup.lift ![X, Y, W] u = 1 := by
    rintro u (rfl | rfl | rfl) <;> rw [_root_.map_mul, _root_.map_inv, mul_inv_eq_one] <;>
      simp [hX, hY, hW, hP]
  let f : TriangleLift p q r →* K := PresentedGroup.toGroup hr
  have hf : f h = z := by
    simp [f, h, gen, hP]
  intro e
  apply hz n hn
  rw [← hf, ← map_pow, e, _root_.map_one]

end Lift

/-! ## Counting crossings of the axis -/

section Crossings

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The rays above the axis, with the positive half of the axis. -/
def Up (v : R × R) : Prop := 0 < v.2 ∨ v.2 = 0 ∧ 0 < v.1

instance (v : R × R) : Decidable (Up v) := inferInstanceAs (Decidable (_ ∨ _ ∧ _))

theorem Up.add {v w : R × R} (hv : Up v) (hw : Up w) : Up (v + w) := by
  rcases hv with hv | ⟨hv, hv'⟩ <;> rcases hw with hw | ⟨hw, hw'⟩
  · exact Or.inl (add_pos hv hw)
  · left; show 0 < v.2 + w.2; rw [hw, add_zero]; exact hv
  · left; show 0 < v.2 + w.2; rw [hv, zero_add]; exact hw
  · right; exact ⟨by show v.2 + w.2 = 0; rw [hv, hw, add_zero], add_pos hv' hw'⟩

theorem up_smul_iff {c : R} (hc : 0 < c) {v : R × R} : Up (c • v) ↔ Up v := by
  simp only [Up, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_pos_iff_of_pos_left hc,
    mul_eq_zero, hc.ne', false_or]

theorem not_up_iff {v : R × R} (hv : v ≠ 0) : ¬ Up v ↔ Up (-v) := by
  simp only [Up, Prod.fst_neg, Prod.snd_neg, neg_pos, neg_eq_zero]
  constructor
  · intro hn
    rcases lt_trichotomy v.2 0 with h2 | h2 | h2
    · exact Or.inl h2
    · rcases lt_trichotomy v.1 0 with h1 | h1 | h1
      · exact Or.inr ⟨h2, h1⟩
      · exact absurd (Prod.ext h1 h2) hv
      · exact absurd (Or.inr ⟨h2, h1⟩) hn
    · exact absurd (Or.inl h2) hn
  · rintro (h2 | ⟨h2, h1⟩) (h3 | ⟨h3, h4⟩)
    · exact absurd h2 h3.not_gt
    · exact absurd h3 h2.ne
    · exact absurd h2 h3.ne'
    · exact absurd h1 h4.not_gt

omit [IsStrictOrderedRing R] in
theorem up_ne_zero {v : R × R} (hv : Up v) : v ≠ 0 := by
  rintro rfl; rcases hv with h | ⟨_, h⟩ <;> exact lt_irrefl _ h

variable (R) in
/-- A ray, recorded as the number of crossings so far and a ray above the axis. -/
abbrev Ray : Type _ := ℤ × {v : R × R // Up v}

/-- Apply `f` and add one to the count when the image is below the axis. -/
def turn (f : R × R → R × R) (hf : ∀ v, v ≠ 0 → f v ≠ 0) (s : Ray R) : Ray R :=
  if hu : Up (f s.2.1) then (s.1, ⟨f s.2.1, hu⟩)
  else (s.1 + 1, ⟨-f s.2.1, (not_up_iff (hf _ (up_ne_zero s.2.2))).1 hu⟩)

variable {f : R × R → R × R} {hf : ∀ v, v ≠ 0 → f v ≠ 0}

theorem turn_up {n : ℤ} {v : R × R} (hv : Up v) (hu : Up (f v)) :
    turn f hf (n, ⟨v, hv⟩) = (n, ⟨f v, hu⟩) := dif_pos hu

theorem turn_down {n : ℤ} {v : R × R} (hv : Up v) (hu : Up (-f v)) :
    turn f hf (n, ⟨v, hv⟩) = (n + 1, ⟨-f v, hu⟩) :=
  dif_neg ((not_up_iff (hf _ (up_ne_zero hv))).2 hu)

theorem up_or {v : R × R} (hv : Up v) (hf : ∀ v, v ≠ 0 → f v ≠ 0) : Up (f v) ∨ Up (-f v) := by
  by_cases h : Up (f v)
  · exact Or.inl h
  · exact Or.inr ((not_up_iff (hf _ (up_ne_zero hv))).1 h)

/-- If `f^k = −1` and a ray that has crossed stays across for the rest of the first `k` steps, then
`k` turns cross exactly once. -/
theorem turn_iterate (hneg : ∀ v, f (-v) = -f v) (k : ℕ) (hk : ∀ v, f^[k] v = -v)
    (stay : ∀ v, Up v → Up (-f v) → ∀ j, 1 ≤ j → j ≤ k → Up (-f^[j] v))
    (n : ℤ) (v : R × R) (hv : Up v) :
    (turn f hf)^[k] (n, ⟨v, hv⟩) = (n + 1, ⟨v, hv⟩) := by
  have hk0 : 0 < k := by
    rcases Nat.eq_zero_or_pos k with rfl | h
    · have h1 : v = -v := hk v
      have h2 : Up (-v) := h1 ▸ hv
      exact absurd hv ((not_up_iff (up_ne_zero hv)).2 h2)
    · exact h
  have hneg' : ∀ j v, f^[j] (-v) = -f^[j] v := by
    intro j; induction j with
    | zero => intro v; rfl
    | succ j ih => intro v; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, hneg]
  have hex : ∃ j, Up (-f^[j] v) := ⟨k, by rw [hk, neg_neg]; exact hv⟩
  -- the step of the first crossing
  let i := Nat.find hex
  have hi : Up (-f^[i] v) := Nat.find_spec hex
  have hik : i ≤ k := Nat.find_min' hex (by rw [hk, neg_neg]; exact hv)
  have hi0 : i ≠ 0 := by
    intro h0
    rw [h0] at hi
    exact absurd hv ((not_up_iff (up_ne_zero hv)).2 hi)
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hi0
  have hne : ∀ j, f^[j] v ≠ 0 := by
    intro j; induction j with
    | zero => exact up_ne_zero hv
    | succ j ih => rw [Function.iterate_succ_apply']; exact hf _ ih
  have before : ∀ j, j ≤ m → ∃ hu : Up (f^[j] v), (turn f hf)^[j] (n, ⟨v, hv⟩) = (n, ⟨_, hu⟩) := by
    intro j; induction j with
    | zero => intro _; exact ⟨hv, rfl⟩
    | succ j ih =>
      intro hj
      obtain ⟨hu, e⟩ := ih (by omega)
      have hu' : Up (f^[j + 1] v) := by
        by_contra hc
        exact Nat.find_min hex (show j + 1 < i by omega) ((not_up_iff (hne _)).1 hc)
      refine ⟨hu', ?_⟩
      rw [Function.iterate_succ_apply', e]
      have hu'' : Up (f (f^[j] v)) := by rwa [← Function.iterate_succ_apply' f]
      rw [turn_up hu hu'']
      simp only [Function.iterate_succ_apply']
  have after : ∀ j, m + 1 ≤ j → j ≤ k →
      ∃ hu : Up (-f^[j] v), (turn f hf)^[j] (n, ⟨v, hv⟩) = (n + 1, ⟨_, hu⟩) := by
    obtain ⟨hum, em⟩ := before m le_rfl
    have hcross : Up (-f (f^[m] v)) := by
      rw [← Function.iterate_succ_apply' f]; rw [hm] at hi; exact hi
    intro j hj
    induction j, hj using Nat.le_induction with
    | base =>
      intro _
      refine ⟨by rw [Function.iterate_succ_apply']; exact hcross, ?_⟩
      rw [Function.iterate_succ_apply', em, turn_down hum hcross]
      simp only [Function.iterate_succ_apply']
    | succ j hj ih =>
      intro hjk
      obtain ⟨hu, e⟩ := ih (by omega)
      have hs := stay _ hum hcross (j + 1 - m) (by omega) (by omega)
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel (by omega)] at hs
      refine ⟨hs, ?_⟩
      have hs' : Up (f (-f^[j] v)) := by
        rw [hneg, ← Function.iterate_succ_apply' f]; exact hs
      rw [Function.iterate_succ_apply', e, turn_up hu hs']
      simp only [hneg, Function.iterate_succ_apply']
  obtain ⟨hu, e⟩ := after k (by omega) le_rfl
  rw [e]
  simp only [hk, neg_neg]

end Crossings

/-! ## The three rotations -/

/-- Three rotations with angles a quarter, an eighth and a tenth of a turn, whose product is `−1`:
`A` is half of `√2`, `φ` the golden ratio, and `B` a root of `B² + φB + 1/2`. -/
structure Data (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  A : R
  B : R
  φ : R
  A_pos : 0 < A
  A_sq : 2 * A ^ 2 = 1
  φ_pos : 0 < φ
  φ_sq : φ ^ 2 = φ + 1
  B_neg : B < 0
  C_pos : 0 < B + φ
  det : A ^ 2 - B * (B + φ) = 1

namespace Data

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (D : Data R)

/-- The quarter turn. -/
def X (v : R × R) : R × R := (-v.2, v.1)

/-- The rotation of order four modulo `−1`. -/
def Y (v : R × R) : R × R := (D.A * v.1 + D.B * v.2, (D.B + D.φ) * v.1 + D.A * v.2)

/-- The rotation of order five modulo `−1`. -/
def W (v : R × R) : R × R := (-D.B * v.1 - D.A * v.2, D.A * v.1 + (D.B + D.φ) * v.2)

theorem X_X (v : R × R) : X (X v) = -v := rfl

theorem Y_Y (v : R × R) : D.Y (D.Y v) = (2 * D.A) • D.Y v - v := by
  ext <;> simp only [Y, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination (-v.1) * D.det
  · linear_combination (-v.2) * D.det

theorem W_W (v : R × R) : D.W (D.W v) = D.φ • D.W v - v := by
  ext <;> simp only [W, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination (-v.1) * D.det
  · linear_combination (-v.2) * D.det

theorem X_Y_W (v : R × R) : X (D.Y (D.W v)) = -v := by
  ext <;> simp only [X, Y, W, Prod.fst_neg, Prod.snd_neg]
  · linear_combination (-v.1) * D.det
  · linear_combination (-v.2) * D.det

theorem W_eq (v : R × R) : D.Y (D.W v) = X v := by
  have e := congrArg X (D.X_Y_W v)
  rw [X_X] at e
  have : X (-v) = -X v := by ext <;> simp [X]
  rw [this] at e
  exact neg_injective e

theorem two_A_pos : 0 < 2 * D.A := by linarith [D.A_pos]

theorem X_ne (v : R × R) (hv : v ≠ 0) : X v ≠ 0 := by
  intro e
  have h1 : -v.2 = 0 := congrArg Prod.fst e
  have h2 : v.1 = 0 := congrArg Prod.snd e
  exact hv (Prod.ext h2 (neg_eq_zero.1 h1))

theorem Y_ne (v : R × R) (hv : v ≠ 0) : D.Y v ≠ 0 := by
  intro e
  have h := D.Y_Y v
  have h0 : D.Y 0 = 0 := by ext <;> simp [Y]
  rw [e, h0, smul_zero, zero_sub] at h
  exact hv (neg_eq_zero.1 h.symm)

theorem W_ne (v : R × R) (hv : v ≠ 0) : D.W v ≠ 0 := by
  intro e
  have h := D.W_W v
  have h0 : D.W 0 = 0 := by ext <;> simp [W]
  rw [e, h0, smul_zero, zero_sub] at h
  exact hv (neg_eq_zero.1 h.symm)

theorem X_neg (v : R × R) : X (-v) = -X v := by ext <;> simp [X]
theorem Y_neg (v : R × R) : D.Y (-v) = -D.Y v := by ext <;> simp [Y] <;> ring
theorem W_neg (v : R × R) : D.W (-v) = -D.W v := by ext <;> simp [W] <;> ring

theorem Y_three (v : R × R) : D.Y (D.Y (D.Y v)) = D.Y v - (2 * D.A) • v := by
  rw [D.Y_Y (D.Y v), D.Y_Y v]
  ext <;> simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination (2 * (D.Y v).1) * D.A_sq
  · linear_combination (2 * (D.Y v).2) * D.A_sq

theorem Y_four (v : R × R) : D.Y (D.Y (D.Y (D.Y v))) = -v := by
  rw [D.Y_three (D.Y v), D.Y_Y v]; abel

theorem W_three (v : R × R) : D.W (D.W (D.W v)) = D.φ • D.W v - D.φ • v := by
  rw [D.W_W (D.W v), D.W_W v]
  ext <;> simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination ((D.W v).1) * D.φ_sq
  · linear_combination ((D.W v).2) * D.φ_sq

theorem W_four (v : R × R) : D.W (D.W (D.W (D.W v))) = D.W v - D.φ • v := by
  rw [D.W_three (D.W v), D.W_W v]
  ext <;> simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · linear_combination ((D.W v).1) * D.φ_sq
  · linear_combination ((D.W v).2) * D.φ_sq

theorem W_five (v : R × R) : D.W (D.W (D.W (D.W (D.W v)))) = -v := by
  rw [D.W_four (D.W v), D.W_W v]; abel

theorem turn_X (s : Ray R) : (turn X X_ne)^[2] s = (s.1 + 1, s.2) := by
  refine turn_iterate X_neg 2 (fun v => rfl) ?_ s.1 s.2.1 s.2.2
  intro v hv h j h1 h2
  interval_cases j
  · exact h
  · show Up (-X (X v)); rw [X_X, neg_neg]; exact hv

theorem turn_Y (s : Ray R) : (turn D.Y D.Y_ne)^[4] s = (s.1 + 1, s.2) := by
  refine turn_iterate D.Y_neg 4 D.Y_four ?_ s.1 s.2.1 s.2.2
  intro v hv h j h1 h2
  interval_cases j
  · exact h
  · show Up (-D.Y (D.Y v))
    have e : -D.Y (D.Y v) = (2 * D.A) • (-D.Y v) + v := by rw [D.Y_Y, smul_neg]; abel
    rw [e]; exact ((up_smul_iff D.two_A_pos).2 h).add hv
  · show Up (-D.Y (D.Y (D.Y v)))
    have e : -D.Y (D.Y (D.Y v)) = -D.Y v + (2 * D.A) • v := by rw [D.Y_three]; abel
    rw [e]; exact h.add ((up_smul_iff D.two_A_pos).2 hv)
  · show Up (-D.Y (D.Y (D.Y (D.Y v)))); rw [D.Y_four, neg_neg]; exact hv

theorem turn_W (s : Ray R) : (turn D.W D.W_ne)^[5] s = (s.1 + 1, s.2) := by
  refine turn_iterate D.W_neg 5 D.W_five ?_ s.1 s.2.1 s.2.2
  intro v hv h j h1 h2
  interval_cases j
  · exact h
  · show Up (-D.W (D.W v))
    have e : -D.W (D.W v) = D.φ • (-D.W v) + v := by rw [D.W_W, smul_neg]; abel
    rw [e]; exact ((up_smul_iff D.φ_pos).2 h).add hv
  · show Up (-D.W (D.W (D.W v)))
    have e : -D.W (D.W (D.W v)) = D.φ • (-D.W v) + D.φ • v := by rw [D.W_three, smul_neg]; abel
    rw [e]; exact ((up_smul_iff D.φ_pos).2 h).add ((up_smul_iff D.φ_pos).2 hv)
  · show Up (-D.W (D.W (D.W (D.W v))))
    have e : -D.W (D.W (D.W (D.W v))) = -D.W v + D.φ • v := by rw [D.W_four]; abel
    rw [e]; exact h.add ((up_smul_iff D.φ_pos).2 hv)
  · show Up (-D.W (D.W (D.W (D.W (D.W v))))); rw [D.W_five, neg_neg]; exact hv

/-- A ray that `X` keeps above the axis is not taken below it by `W`. -/
theorem not_three {v : R × R} (hv : Up v) (hX : Up (X v)) (hW : Up (-D.W v)) : False := by
  have h2 : 0 ≤ v.2 := by rcases hv with h | ⟨h, _⟩ <;> [exact h.le; exact h.ge]
  have h1 : 0 < v.1 := by
    rcases hX with h | ⟨_, h⟩
    · exact h
    · exact absurd (neg_pos.1 h) h2.not_gt
  have h3 : 0 < (D.W v).2 :=
    add_pos_of_pos_of_nonneg (mul_pos D.A_pos h1) (mul_nonneg D.C_pos.le h2)
  rcases hW with h | ⟨h, _⟩
  · exact absurd h (by show ¬ 0 < -(D.W v).2; linarith)
  · exact absurd h (by show ¬ -(D.W v).2 = 0; linarith)

/-- One application each of `W`, `Y` and `X` crosses the axis exactly once in total. -/
theorem turn_XYW (s : Ray R) :
    turn X X_ne (turn D.Y D.Y_ne (turn D.W D.W_ne s)) = (s.1 + 1, s.2) := by
  obtain ⟨n, v, hv⟩ := s
  have eYW := D.W_eq v
  have hXX : Up (-X (X v)) := by rw [X_X, neg_neg]; exact hv
  rcases up_or hv D.W_ne with hw | hw
  · rw [turn_up hv hw]
    rcases up_or hw D.Y_ne with hy | hy
    · have hx : Up (-X (D.Y (D.W v))) := by rw [eYW]; exact hXX
      rw [turn_up hw hy, turn_down hy hx]
      simp only [eYW, X_X, neg_neg]
    · have hx : Up (X (-D.Y (D.W v))) := by rw [eYW, X_neg]; exact hXX
      rw [turn_down hw hy, turn_up hy hx]
      simp only [eYW, X_neg, X_X, neg_neg]
  · rw [turn_down hv hw]
    rcases up_or hw D.Y_ne with hy | hy
    · have hx : Up (X (D.Y (-D.W v))) := by rw [D.Y_neg, eYW, X_neg]; exact hXX
      rw [turn_up hw hy, turn_up hy hx]
      simp only [D.Y_neg, eYW, X_neg, X_X, neg_neg]
    · rw [D.Y_neg, neg_neg, eYW] at hy
      exact (D.not_three hv hy hw).elim

/-- The shift of the count. -/
def shift : Equiv.Perm (Ray R) where
  toFun s := (s.1 + 1, s.2)
  invFun s := (s.1 - 1, s.2)
  left_inv s := by simp
  right_inv s := by simp

theorem shift_pow (n : ℕ) (s : Ray R) : ((shift : Equiv.Perm (Ray R)) ^ n) s = (s.1 + n, s.2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, ih]
    show (s.1 + n + 1, s.2) = _
    rw [Nat.cast_succ, add_assoc]

/-- A map with an iterate equal to the shift is a permutation. -/
noncomputable def permOf (t : Ray R → Ray R) (k : ℕ) (h : ∀ s, t^[k + 1] s = shift s) :
    Equiv.Perm (Ray R) :=
  Equiv.ofBijective t <| by
    have hb : Function.Bijective t^[k + 1] := by
      rw [show t^[k + 1] = shift from funext h]; exact shift.bijective
    constructor
    · rw [Function.iterate_succ] at hb; exact hb.1.of_comp
    · rw [Function.iterate_succ'] at hb; exact hb.2.of_comp

theorem permOf_pow (t : Ray R → Ray R) (k : ℕ) (h : ∀ s, t^[k + 1] s = shift s) :
    permOf t k h ^ (k + 1) = shift := by
  ext1 s
  rw [Equiv.Perm.coe_pow]
  exact h s

include D in
/-- **The central element `h` of `⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩` has infinite order.** -/
theorem h_pow_ne_one (n : ℕ) (hn : 0 < n) : (h : TriangleLift 2 4 5) ^ n ≠ 1 := by
  refine h_pow_ne_one_of (K := Equiv.Perm (Ray R)) (z := shift)
    (permOf_pow _ 1 turn_X) (permOf_pow _ 3 D.turn_Y) (permOf_pow _ 4 D.turn_W)
    (Equiv.ext D.turn_XYW) ?_ n hn
  intro m hm e
  have := congrArg (fun g : Equiv.Perm (Ray R) => (g (0, ⟨(0, 1), Or.inl one_pos⟩)).1) e
  simp only [shift_pow, Equiv.Perm.one_apply, zero_add] at this
  exact hm.ne' (Int.natCast_eq_zero.1 this)

end Data

end QOU.BringsSurface.BringCoverSide

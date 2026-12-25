import MathlibExt.Cluster.QuantumYSystemPeriodic

/-!
# A Y-system of finite type is determined by one period

Mutations of a seed give units with the exchange relations for `h + 2` consecutive indices only.
`window_wrap` proves the two relations across the ends of such a window, so that it extends to a
Y-system on `ℤ` (`exists_ySystem`). `window_periodic` is the resulting statement about products of
mutation factors for a window.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumYSystem

open QuantumMutation QuantumRankTwo

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ### Lemma 3.9 for one window: the first and the last term need not be units -/

section Window

variable {q p : R}

theorem window_one (hqp : q * p = 1) {y₀ y₅ : A} {y₁ y₂ y₃ y₄ : Aˣ}
    (L : LaurentPair (q ^ 2) (p ^ 2) (y₂ : A) (y₂⁻¹ : Aˣ) (y₃ : A) (y₃⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q • (y₁ : A)) (h₂ : (y₁ : A) * y₃ = 1 + q • (y₂ : A))
    (h₃ : (y₂ : A) * y₄ = 1 + q • (y₃ : A)) (h₄ : (y₃ : A) * y₅ = 1 + q • (y₄ : A)) : y₅ = y₀ := by
  have e₅ : y₅ = (y₃⁻¹ : Aˣ) * (1 + q • (y₄ : A)) := by rw [← h₄, Units.inv_mul_cancel_left]
  have e₀ : y₀ = (1 + q • (y₁ : A)) * (y₂⁻¹ : Aˣ) := by rw [← h₁, Units.mul_inv_cancel_right]
  rw [e₅, e₀, next_eq h₃, prev_eq h₂]
  exact core_one hqp L

theorem window_two (hqp : q * p = 1) {y₀ y₆ : A} {y₁ y₂ y₃ y₄ y₅ : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y₂ : A) (y₂⁻¹ : Aˣ) (y₃ : A) (y₃⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q ^ 2 • (y₁ : A))
    (h₂ : (y₁ : A) * y₃ = (1 + q • (y₂ : A)) * (1 + q ^ 3 • (y₂ : A)))
    (h₃ : (y₂ : A) * y₄ = 1 + q ^ 2 • (y₃ : A))
    (h₄ : (y₃ : A) * y₅ = (1 + q • (y₄ : A)) * (1 + q ^ 3 • (y₄ : A)))
    (h₅ : (y₄ : A) * y₆ = 1 + q ^ 2 • (y₅ : A)) : y₆ = y₀ := by
  have e₀ : y₀ = (1 + q ^ 2 • (y₁ : A)) * (y₂⁻¹ : Aˣ) := by
    rw [← h₁, Units.mul_inv_cancel_right]
  have hx := core_two hqp L (next_eq h₃)
  rw [← prev_eq h₂, ← e₀, ← next_eq h₄, ← h₅] at hx
  exact y₄.isUnit.mul_left_cancel hx.symm

theorem window_three (hqp : q * p = 1) {y₀ y₈ : A} {y₁ y₂ y₃ y₄ y₅ y₆ y₇ : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y₄ : A) (y₄⁻¹ : Aˣ) (y₅ : A) (y₅⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q ^ 3 • (y₁ : A))
    (h₂ : (y₁ : A) * y₃ = (1 + q • (y₂ : A)) * (1 + q ^ 3 • (y₂ : A)) * (1 + q ^ 5 • (y₂ : A)))
    (h₃ : (y₂ : A) * y₄ = 1 + q ^ 3 • (y₃ : A))
    (h₄ : (y₃ : A) * y₅ = (1 + q • (y₄ : A)) * (1 + q ^ 3 • (y₄ : A)) * (1 + q ^ 5 • (y₄ : A)))
    (h₅ : (y₄ : A) * y₆ = 1 + q ^ 3 • (y₅ : A))
    (h₆ : (y₅ : A) * y₇ = (1 + q • (y₆ : A)) * (1 + q ^ 3 • (y₆ : A)) * (1 + q ^ 5 • (y₆ : A)))
    (h₇ : (y₆ : A) * y₈ = 1 + q ^ 3 • (y₇ : A)) : y₈ = y₀ := by
  have hf := core_three_forward hqp L (next_eq h₅)
  rw [← next_eq h₆, ← h₇] at hf
  have hz := y₆.isUnit.mul_left_cancel hf
  have hb := core_three_backward hqp L (prev_eq h₄) (prev_eq h₃)
  rw [hz, ← h₂] at hb
  have h1 : y₈ * (y₂ : A) = 1 + q ^ 3 • (y₁ : A) := by
    apply y₃.isUnit.mul_right_cancel
    rw [hb, add_mul, one_mul, smul_mul_assoc]
  rw [← h₁] at h1
  exact y₂.isUnit.mul_right_cancel h1

/-! ### Closing the window -/

theorem cancel (hqp : q * p = 1) (n : ℕ) {a b : A} (h : 1 + q ^ n • a = 1 + q ^ n • b) : a = b := by
  have h1 := congrArg (p ^ n • ·) (add_left_cancel h)
  simpa only [smul_smul, ← mul_pow, mul_comm p, hqp, one_pow, one_smul] using h1

theorem wrap_one (hqp : q * p = 1) {y0 y1 y2 y3 y4 f g : Aˣ}
    (L : LaurentPair (q ^ 2) (p ^ 2) (y1 : A) (y1⁻¹ : Aˣ) (y2 : A) (y2⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 2) (p ^ 2) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q • (y0 : A)) (hg : (g : A) = 1 + q • (y4 : A))
    (h1 : (y0 : A) * y2 = 1 + q • (y1 : A)) (h2 : (y1 : A) * y3 = 1 + q • (y2 : A))
    (h3 : (y2 : A) * y4 = 1 + q • (y3 : A)) :
    (y4 : A) * y1 = f ∧ (y3 : A) * y0 = g := by
  have hA : (y4 : A) = f * (y1⁻¹ : Aˣ) :=
    window_one hqp L (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3
  have hB : ((y3⁻¹ : Aˣ) : A) * g = y0 :=
    window_one hqp L' h1 h2 h3 (by rw [Units.mul_inv_cancel_left, hg])
  exact ⟨by rw [hA, Units.inv_mul_cancel_right], by rw [← hB, Units.mul_inv_cancel_left]⟩

theorem wrap_two_even (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 f g : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y1 : A) (y1⁻¹ : Aˣ) (y2 : A) (y2⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 4) (p ^ 4) (y3 : A) (y3⁻¹ : Aˣ) (y4 : A) (y4⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q ^ 2 • (y0 : A))
    (hg : (g : A) = (1 + q • (y5 : A)) * (1 + q ^ 3 • (y5 : A)))
    (h1 : (y0 : A) * y2 = (1 + q • (y1 : A)) * (1 + q ^ 3 • (y1 : A)))
    (h2 : (y1 : A) * y3 = 1 + q ^ 2 • (y2 : A))
    (h3 : (y2 : A) * y4 = (1 + q • (y3 : A)) * (1 + q ^ 3 • (y3 : A)))
    (h4 : (y3 : A) * y5 = 1 + q ^ 2 • (y4 : A)) :
    (y5 : A) * y1 = f ∧ (y4 : A) * y0 = g := by
  have hA : (y5 : A) = f * (y1⁻¹ : Aˣ) := window_two hqp L
    (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3 h4
  have hA' : (y5 : A) * y1 = f := by rw [hA, Units.inv_mul_cancel_right]
  refine ⟨hA', ?_⟩
  let e : Aˣ := y4⁻¹ * g
  have he : (y4 : A) * e = g := by
    rw [← Units.val_mul]; exact congrArg _ (mul_inv_cancel_left _ _)
  have hw := window_two hqp (y₀ := (y1 : A)) (y₆ := (y5⁻¹ : Aˣ) * (1 + q ^ 2 • (e : A))) L'
    h2 h3 h4 (he.trans hg) (Units.mul_inv_cancel_left _ _)
  have h1 : (y5 : A) * y1 = 1 + q ^ 2 • (e : A) := by rw [← hw, Units.mul_inv_cancel_left]
  rw [hA', hf] at h1
  rw [cancel hqp 2 h1, he]

theorem wrap_two_odd (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 f g : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 4) (p ^ 4) (y0 : A) (y0⁻¹ : Aˣ) (y1 : A) (y1⁻¹ : Aˣ))
    (hf : (f : A) = (1 + q • (y0 : A)) * (1 + q ^ 3 • (y0 : A)))
    (hg : (g : A) = 1 + q ^ 2 • (y5 : A))
    (h1 : (y0 : A) * y2 = 1 + q ^ 2 • (y1 : A))
    (h2 : (y1 : A) * y3 = (1 + q • (y2 : A)) * (1 + q ^ 3 • (y2 : A)))
    (h3 : (y2 : A) * y4 = 1 + q ^ 2 • (y3 : A))
    (h4 : (y3 : A) * y5 = (1 + q • (y4 : A)) * (1 + q ^ 3 • (y4 : A))) :
    (y5 : A) * y1 = f ∧ (y4 : A) * y0 = g := by
  have hB : ((y4⁻¹ : Aˣ) : A) * g = y0 := window_two hqp L
    h1 h2 h3 h4 (by rw [Units.mul_inv_cancel_left, hg])
  have hB' : (y4 : A) * y0 = g := by rw [← hB, Units.mul_inv_cancel_left]
  refine ⟨?_, hB'⟩
  let e : Aˣ := f * y1⁻¹
  have he : (e : A) * y1 = f := by
    rw [← Units.val_mul]; exact congrArg _ (inv_mul_cancel_right _ _)
  have hw := window_two hqp (y₀ := (1 + q ^ 2 • (e : A)) * (y0⁻¹ : Aˣ)) L'
    (Units.inv_mul_cancel_right _ _) (he.trans hf) h1 h2 h3
  have h1 : (y4 : A) * y0 = 1 + q ^ 2 • (e : A) := by rw [hw, Units.inv_mul_cancel_right]
  rw [hB', hg] at h1
  rw [cancel hqp 2 h1, he]

theorem wrap_three_even (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 y6 y7 f g : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y3 : A) (y3⁻¹ : Aˣ) (y4 : A) (y4⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 6) (p ^ 6) (y5 : A) (y5⁻¹ : Aˣ) (y6 : A) (y6⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q ^ 3 • (y0 : A))
    (hg : (g : A) = (1 + q • (y7 : A)) * (1 + q ^ 3 • (y7 : A)) * (1 + q ^ 5 • (y7 : A)))
    (h1 : (y0 : A) * y2 = (1 + q • (y1 : A)) * (1 + q ^ 3 • (y1 : A)) * (1 + q ^ 5 • (y1 : A)))
    (h2 : (y1 : A) * y3 = 1 + q ^ 3 • (y2 : A))
    (h3 : (y2 : A) * y4 = (1 + q • (y3 : A)) * (1 + q ^ 3 • (y3 : A)) * (1 + q ^ 5 • (y3 : A)))
    (h4 : (y3 : A) * y5 = 1 + q ^ 3 • (y4 : A))
    (h5 : (y4 : A) * y6 = (1 + q • (y5 : A)) * (1 + q ^ 3 • (y5 : A)) * (1 + q ^ 5 • (y5 : A)))
    (h6 : (y5 : A) * y7 = 1 + q ^ 3 • (y6 : A)) :
    (y7 : A) * y1 = f ∧ (y6 : A) * y0 = g := by
  have hA : (y7 : A) = f * (y1⁻¹ : Aˣ) := window_three hqp L
    (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3 h4 h5 h6
  have hA' : (y7 : A) * y1 = f := by rw [hA, Units.inv_mul_cancel_right]
  refine ⟨hA', ?_⟩
  let e : Aˣ := y6⁻¹ * g
  have he : (y6 : A) * e = g := by
    rw [← Units.val_mul]; exact congrArg _ (mul_inv_cancel_left _ _)
  have hw := window_three hqp (y₀ := (y1 : A)) (y₈ := (y7⁻¹ : Aˣ) * (1 + q ^ 3 • (e : A))) L'
    h2 h3 h4 h5 h6 (he.trans hg) (Units.mul_inv_cancel_left _ _)
  have h1 : (y7 : A) * y1 = 1 + q ^ 3 • (e : A) := by rw [← hw, Units.mul_inv_cancel_left]
  rw [hA', hf] at h1
  rw [cancel hqp 3 h1, he]

theorem wrap_three_odd (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 y6 y7 f g : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y4 : A) (y4⁻¹ : Aˣ) (y5 : A) (y5⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 6) (p ^ 6) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (hf : (f : A) = (1 + q • (y0 : A)) * (1 + q ^ 3 • (y0 : A)) * (1 + q ^ 5 • (y0 : A)))
    (hg : (g : A) = 1 + q ^ 3 • (y7 : A))
    (h1 : (y0 : A) * y2 = 1 + q ^ 3 • (y1 : A))
    (h2 : (y1 : A) * y3 = (1 + q • (y2 : A)) * (1 + q ^ 3 • (y2 : A)) * (1 + q ^ 5 • (y2 : A)))
    (h3 : (y2 : A) * y4 = 1 + q ^ 3 • (y3 : A))
    (h4 : (y3 : A) * y5 = (1 + q • (y4 : A)) * (1 + q ^ 3 • (y4 : A)) * (1 + q ^ 5 • (y4 : A)))
    (h5 : (y4 : A) * y6 = 1 + q ^ 3 • (y5 : A))
    (h6 : (y5 : A) * y7 = (1 + q • (y6 : A)) * (1 + q ^ 3 • (y6 : A)) * (1 + q ^ 5 • (y6 : A))) :
    (y7 : A) * y1 = f ∧ (y6 : A) * y0 = g := by
  have hB : ((y6⁻¹ : Aˣ) : A) * g = y0 := window_three hqp L
    h1 h2 h3 h4 h5 h6 (by rw [Units.mul_inv_cancel_left, hg])
  have hB' : (y6 : A) * y0 = g := by rw [← hB, Units.mul_inv_cancel_left]
  refine ⟨?_, hB'⟩
  let e : Aˣ := f * y1⁻¹
  have he : (e : A) * y1 = f := by
    rw [← Units.val_mul]; exact congrArg _ (inv_mul_cancel_right _ _)
  have hw := window_three hqp (y₀ := (1 + q ^ 3 • (e : A)) * (y0⁻¹ : Aˣ)) L'
    (Units.inv_mul_cancel_right _ _) (he.trans hf) h1 h2 h3 h4 h5
  have h1 : (y6 : A) * y0 = 1 + q ^ 3 • (e : A) := by rw [hw, Units.inv_mul_cancel_right]
  rw [hB', hg] at h1
  rw [cancel hqp 3 h1, he]

end Window

variable {Q : ℤ → Rˣ} {r : ℤ → ℤ} {κ : Rˣ}

theorem comm_step {k a b y : Aˣ} (hk : ∀ g : Aˣ, Commute k g) (h : a * b = k * (b * a))
    (hc : Commute b (a * y)) : b * y = k * (y * b) := by
  have h1 : a * (b * y) = a * (k * (y * b)) := by
    calc a * (b * y) = k * (b * (a * y)) := by rw [← mul_assoc, h]; group
      _ = k * a * (y * b) := by rw [hc.eq]; group
      _ = a * (k * (y * b)) := by rw [(hk a).eq]; group
  exact mul_left_cancel h1

theorem OfType.periodic {c : ℕ} (hc : OfType c r) : Function.Periodic r (period c) := by
  intro s
  have h2 := hc.add_two
  have hc3 := hc.le
  have h4 : ∀ t, r (t + 4) = r t := fun t => by
    rw [show t + 4 = t + 2 + 2 by ring, h2, h2]
  interval_cases c
  · exact h4 s
  · have hr : ∀ t, r t = 1 := fun t => by
      rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
      · rw [hc.even]; rfl
      · rw [hc.odd]; rfl
    rw [hr, hr]
  · change r (s + 6) = r s
    rw [show s + 6 = s + 4 + 2 by ring, h2, h4]
  · change r (s + 8) = r s
    rw [show s + 8 = s + 4 + 4 by ring, h4, h4]

/-- The commutation relation passes along the window. -/
theorem window_comm {T s : ℤ} {z : ℤ → Aˣ} {u : ℤ → ℤ → Aˣ}
    (hu : ∀ t, s ≤ t → t < s + T → Factors (Q t) (z t : A) (u t))
    (hrel : ∀ t, s < t → t + 1 < s + T → z (t - 1) * z (t + 1) = shift (u t) (r t))
    (hcomm : z s * z (s + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + 1) * z s)) (n : ℕ)
    (hn : (n : ℤ) + 1 < T) :
    z (s + n) * z (s + n + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + n + 1) * z (s + n)) := by
  induction n with
  | zero => simpa using hcomm
  | succ n ih =>
    push_cast at hn ⊢
    have h1 := ih (by omega)
    have h2 := hrel (s + n + 1) (by omega) (by omega)
    rw [add_sub_cancel_right] at h2
    rw [← add_assoc]
    refine comm_step (sc_commute _) h1 ?_
    rw [h2]
    exact commute_shift (fun i => (hu (s + n + 1) (by omega) (by omega)).self_commute i) _

section Values

variable {z : Aˣ} {u : ℤ → Aˣ} {q : Rˣ}

theorem val_r_one (hu : Factors κ (z : A) u) : ((shift u 1 : Aˣ) : A) = 1 + (κ : R) • (z : A) := by
  rw [shift_one, hu]; norm_num

theorem val_r_two (hu : Factors q (z : A) u) : ((shift u 2 : Aˣ) : A)
    = (1 + (q : R) • (z : A)) * (1 + (q : R) ^ 3 • (z : A)) := by
  change ((1 * u 0 * u 1 : Aˣ) : A) = _
  rw [one_mul, Units.val_mul, hu, hu]
  norm_num
  rfl

theorem val_r_three (hu : Factors q (z : A) u) : ((shift u 3 : Aˣ) : A)
    = (1 + (q : R) • (z : A)) * (1 + (q : R) ^ 3 • (z : A)) * (1 + (q : R) ^ 5 • (z : A)) := by
  change ((1 * u 0 * u 1 * u 2 : Aˣ) : A) = _
  rw [one_mul, Units.val_mul, Units.val_mul, hu, hu, hu]
  norm_num
  rfl

theorem pair_of_comm {c : ℕ} (hκ : κ = q ^ c) {a b : Aˣ}
    (h : a * b = sc A (κ ^ (2 : ℤ)) * (b * a)) :
    LaurentPair ((q : R) ^ (2 * c)) (((q⁻¹ : Rˣ) : R) ^ (2 * c)) (a : A) (a⁻¹ : Aˣ) (b : A)
      (b⁻¹ : Aˣ) where
  st := by rw [← mul_pow, Units.mul_inv, one_pow]
  aa' := Units.mul_inv _
  a'a := Units.inv_mul _
  bb' := Units.mul_inv _
  b'b := Units.inv_mul _
  ab := by
    have := congrArg Units.val h
    rw [Units.val_mul, Units.val_mul (sc A _), sc_val, Units.val_mul] at this
    rw [this, hκ, mul_comm 2 c, pow_mul]; rfl

end Values

theorem one_comm_of {G : Type*} [Group G] {a b : G} (h : a * b = 1) : b * a = 1 := by
  rw [eq_inv_of_mul_eq_one_left h, mul_inv_cancel]

/-- The two relations that close the window. -/
theorem window_wrap {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) {s : ℤ} {z : ℤ → Aˣ}
    {u : ℤ → ℤ → Aˣ}
    (hu : ∀ t, s ≤ t → t < s + period c → Factors (Q t) (z t : A) (u t))
    (hrel : ∀ t, s < t → t + 1 < s + period c → z (t - 1) * z (t + 1) = shift (u t) (r t))
    (hcomm : z s * z (s + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + 1) * z s)) :
    z (s + (period c - 1)) * z (s + 1) = shift (u s) (r s) ∧
    z (s + (period c - 2)) * z s
      = shift (u (s + (period c - 1))) (r (s + (period c - 1))) := by
  have hrr := hc.add_two
  have hQ : ∀ t, Q (t + 2) = Q t := fun t => by simpa using hp.Q_add t 1
  -- the relation, the units and the commutation at `s + k`
  have Rel : ∀ k m n : ℤ, 0 < k → k + 1 < period c → k - 1 = m → k + 1 = n →
      (z (s + m) : A) * z (s + n) = (shift (u (s + k)) (r (s + k)) : Aˣ) := by
    rintro k m n h1 h2 rfl rfl
    rw [← hrel (s + k) (by omega) (by omega), Units.val_mul]
    congr 3 <;> ring
  have C : ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < period c → (k : ℤ) + 1 = n →
      z (s + k) * z (s + n) = sc A (κ ^ (2 : ℤ)) * (z (s + n) * z (s + k)) := by
    rintro k n h1 rfl
    rw [← add_assoc]; exact window_comm hu hrel hcomm k h1
  have U : ∀ k : ℤ, 0 ≤ k → k < period c → Factors (Q (s + k)) (z (s + k) : A) (u (s + k)) :=
    fun k h0 h1 => hu _ (by omega) (by omega)
  rw [show z s = z (s + 0) by rw [add_zero], show u s = u (s + 0) by rw [add_zero],
    show r s = r (s + 0) by rw [add_zero]]
  have hc3 := hc.le
  rcases hc.pair s with ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> interval_cases c
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 4 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 4 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 4 → _ at U
    have R0 : r (s + 0) = 0 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 0 := h1
    have R2 : r (s + 2) = 0 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 0 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    change z (s + 3) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 2) * z (s + 0) = shift (u (s + 3)) (r (s + 3))
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1, shift_zero, ← Units.val_mul] at H1
    rw [R2, shift_zero, ← Units.val_mul] at H2
    rw [R0, R3, shift_zero, shift_zero]
    exact ⟨one_comm_of (Units.ext H2), one_comm_of (Units.ext H1)⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 5 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 5 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 5 → _ at U
    have R0 : r (s + 0) = 1 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 1 := h1
    have R2 : r (s + 2) = 1 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 1 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 1 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    change z (s + 4) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 3) * z (s + 0) = shift (u (s + 4)) (r (s + 4))
    have hκ : κ = Q (s + 0) ^ 1 := by rw [← hp.pow (s + 0), R0]; rfl
    have hK : (Q (s + 0) : R) * (((Q (s + 0))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 0) : R) ^ 1 := by rw [hκ]; rfl
    have F0 := val_r_one (κ := κ) (by
      have := U 0 (by norm_num) (by norm_num)
      rwa [show Q (s + 0) = κ by rw [← hp.pow (s + 0), R0, zpow_one]] at this)
    rw [hκ'] at F0
    rw [pow_one] at F0
    have F1 := val_r_one (κ := κ) (by
      have := U 1 (by norm_num) (by norm_num)
      rwa [show Q (s + 1) = κ by rw [← hp.pow (s + 1), R1, zpow_one]] at this)
    rw [hκ'] at F1
    rw [pow_one] at F1
    have F2 := val_r_one (κ := κ) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = κ by rw [← hp.pow (s + 2), R2, zpow_one]] at this)
    rw [hκ'] at F2
    rw [pow_one] at F2
    have F3 := val_r_one (κ := κ) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = κ by rw [← hp.pow (s + 3), R3, zpow_one]] at this)
    rw [hκ'] at F3
    rw [pow_one] at F3
    have F4 := val_r_one (κ := κ) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = κ by rw [← hp.pow (s + 4), R4, zpow_one]] at this)
    rw [hκ'] at F4
    rw [pow_one] at F4
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have W := wrap_one hK (pair_of_comm hκ (C 1 2 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 2 3 (by norm_num) (by norm_num)))
      F0 F4 (H1.trans F1) (H2.trans F2) (H3.trans F3)
    rw [R0, R4]
    exact ⟨Units.ext W.1, Units.ext W.2⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 6 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 6 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 6 → _ at U
    have R0 : r (s + 0) = 1 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 2 := h1
    have R2 : r (s + 2) = 1 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 2 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 1 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    have R5 : r (s + 5) = 2 := by rw [show s + 5 = s + 3 + 2 by ring, hrr, R3]
    change z (s + 5) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 4) * z (s + 0) = shift (u (s + 5)) (r (s + 5))
    have hκ : κ = Q (s + 1) ^ 2 := by rw [← hp.pow (s + 1), R1]; rfl
    have hK : (Q (s + 1) : R) * (((Q (s + 1))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 1) : R) ^ 2 := by rw [hκ]; rfl
    have F0 := val_r_one (κ := κ) (by
      have := U 0 (by norm_num) (by norm_num)
      rwa [show Q (s + 0) = κ by rw [← hp.pow (s + 0), R0, zpow_one]] at this)
    rw [hκ'] at F0
    have F1 := val_r_two (U 1 (by norm_num) (by norm_num))
    have F2 := val_r_one (κ := κ) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = κ by rw [← hp.pow (s + 2), R2, zpow_one]] at this)
    rw [hκ'] at F2
    have F3 := val_r_two (q := Q (s + 1)) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = Q (s + 1) by rw [← hp.Q_add (s + 1) 1]; congr 1; ring] at this)
    have F4 := val_r_one (κ := κ) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = κ by rw [← hp.pow (s + 4), R4, zpow_one]] at this)
    rw [hκ'] at F4
    have F5 := val_r_two (q := Q (s + 1)) (by
      have := U 5 (by norm_num) (by norm_num)
      rwa [show Q (s + 5) = Q (s + 1) by rw [← hp.Q_add (s + 1) 2]; congr 1; ring] at this)
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have H4 := Rel 4 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R4] at H4
    have W := wrap_two_even hK (pair_of_comm hκ (C 1 2 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 3 4 (by norm_num) (by norm_num)))
      F0 F5 (H1.trans F1) (H2.trans F2) (H3.trans F3) (H4.trans F4)
    rw [R0, R5]
    exact ⟨Units.ext W.1, Units.ext W.2⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 8 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 8 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 8 → _ at U
    have R0 : r (s + 0) = 1 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 3 := h1
    have R2 : r (s + 2) = 1 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 3 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 1 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    have R5 : r (s + 5) = 3 := by rw [show s + 5 = s + 3 + 2 by ring, hrr, R3]
    have R6 : r (s + 6) = 1 := by rw [show s + 6 = s + 4 + 2 by ring, hrr, R4]
    have R7 : r (s + 7) = 3 := by rw [show s + 7 = s + 5 + 2 by ring, hrr, R5]
    change z (s + 7) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 6) * z (s + 0) = shift (u (s + 7)) (r (s + 7))
    have hκ : κ = Q (s + 1) ^ 3 := by rw [← hp.pow (s + 1), R1]; rfl
    have hK : (Q (s + 1) : R) * (((Q (s + 1))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 1) : R) ^ 3 := by rw [hκ]; rfl
    have F0 := val_r_one (κ := κ) (by
      have := U 0 (by norm_num) (by norm_num)
      rwa [show Q (s + 0) = κ by rw [← hp.pow (s + 0), R0, zpow_one]] at this)
    rw [hκ'] at F0
    have F1 := val_r_three (U 1 (by norm_num) (by norm_num))
    have F2 := val_r_one (κ := κ) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = κ by rw [← hp.pow (s + 2), R2, zpow_one]] at this)
    rw [hκ'] at F2
    have F3 := val_r_three (q := Q (s + 1)) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = Q (s + 1) by rw [← hp.Q_add (s + 1) 1]; congr 1; ring] at this)
    have F4 := val_r_one (κ := κ) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = κ by rw [← hp.pow (s + 4), R4, zpow_one]] at this)
    rw [hκ'] at F4
    have F5 := val_r_three (q := Q (s + 1)) (by
      have := U 5 (by norm_num) (by norm_num)
      rwa [show Q (s + 5) = Q (s + 1) by rw [← hp.Q_add (s + 1) 2]; congr 1; ring] at this)
    have F6 := val_r_one (κ := κ) (by
      have := U 6 (by norm_num) (by norm_num)
      rwa [show Q (s + 6) = κ by rw [← hp.pow (s + 6), R6, zpow_one]] at this)
    rw [hκ'] at F6
    have F7 := val_r_three (q := Q (s + 1)) (by
      have := U 7 (by norm_num) (by norm_num)
      rwa [show Q (s + 7) = Q (s + 1) by rw [← hp.Q_add (s + 1) 3]; congr 1; ring] at this)
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have H4 := Rel 4 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R4] at H4
    have H5 := Rel 5 4 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R5] at H5
    have H6 := Rel 6 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R6] at H6
    have W := wrap_three_even hK (pair_of_comm hκ (C 3 4 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 5 6 (by norm_num) (by norm_num)))
      F0 F7 (H1.trans F1) (H2.trans F2) (H3.trans F3) (H4.trans F4) (H5.trans F5) (H6.trans F6)
    rw [R0, R7]
    exact ⟨Units.ext W.1, Units.ext W.2⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 4 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 4 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 4 → _ at U
    have R0 : r (s + 0) = 0 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 0 := h1
    have R2 : r (s + 2) = 0 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 0 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    change z (s + 3) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 2) * z (s + 0) = shift (u (s + 3)) (r (s + 3))
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1, shift_zero, ← Units.val_mul] at H1
    rw [R2, shift_zero, ← Units.val_mul] at H2
    rw [R0, R3, shift_zero, shift_zero]
    exact ⟨one_comm_of (Units.ext H2), one_comm_of (Units.ext H1)⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 5 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 5 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 5 → _ at U
    have R0 : r (s + 0) = 1 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 1 := h1
    have R2 : r (s + 2) = 1 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 1 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 1 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    change z (s + 4) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 3) * z (s + 0) = shift (u (s + 4)) (r (s + 4))
    have hκ : κ = Q (s + 0) ^ 1 := by rw [← hp.pow (s + 0), R0]; rfl
    have hK : (Q (s + 0) : R) * (((Q (s + 0))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 0) : R) ^ 1 := by rw [hκ]; rfl
    have F0 := val_r_one (κ := κ) (by
      have := U 0 (by norm_num) (by norm_num)
      rwa [show Q (s + 0) = κ by rw [← hp.pow (s + 0), R0, zpow_one]] at this)
    rw [hκ'] at F0
    rw [pow_one] at F0
    have F1 := val_r_one (κ := κ) (by
      have := U 1 (by norm_num) (by norm_num)
      rwa [show Q (s + 1) = κ by rw [← hp.pow (s + 1), R1, zpow_one]] at this)
    rw [hκ'] at F1
    rw [pow_one] at F1
    have F2 := val_r_one (κ := κ) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = κ by rw [← hp.pow (s + 2), R2, zpow_one]] at this)
    rw [hκ'] at F2
    rw [pow_one] at F2
    have F3 := val_r_one (κ := κ) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = κ by rw [← hp.pow (s + 3), R3, zpow_one]] at this)
    rw [hκ'] at F3
    rw [pow_one] at F3
    have F4 := val_r_one (κ := κ) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = κ by rw [← hp.pow (s + 4), R4, zpow_one]] at this)
    rw [hκ'] at F4
    rw [pow_one] at F4
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have W := wrap_one hK (pair_of_comm hκ (C 1 2 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 2 3 (by norm_num) (by norm_num)))
      F0 F4 (H1.trans F1) (H2.trans F2) (H3.trans F3)
    rw [R0, R4]
    exact ⟨Units.ext W.1, Units.ext W.2⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 6 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 6 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 6 → _ at U
    have R0 : r (s + 0) = 2 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 1 := h1
    have R2 : r (s + 2) = 2 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 1 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 2 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    have R5 : r (s + 5) = 1 := by rw [show s + 5 = s + 3 + 2 by ring, hrr, R3]
    change z (s + 5) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 4) * z (s + 0) = shift (u (s + 5)) (r (s + 5))
    have hκ : κ = Q (s + 0) ^ 2 := by rw [← hp.pow (s + 0), R0]; rfl
    have hK : (Q (s + 0) : R) * (((Q (s + 0))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 0) : R) ^ 2 := by rw [hκ]; rfl
    have F0 := val_r_two (U 0 (by norm_num) (by norm_num))
    have F1 := val_r_one (κ := κ) (by
      have := U 1 (by norm_num) (by norm_num)
      rwa [show Q (s + 1) = κ by rw [← hp.pow (s + 1), R1, zpow_one]] at this)
    rw [hκ'] at F1
    have F2 := val_r_two (q := Q (s + 0)) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = Q (s + 0) by rw [← hp.Q_add (s + 0) 1]; congr 1; ring] at this)
    have F3 := val_r_one (κ := κ) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = κ by rw [← hp.pow (s + 3), R3, zpow_one]] at this)
    rw [hκ'] at F3
    have F4 := val_r_two (q := Q (s + 0)) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = Q (s + 0) by rw [← hp.Q_add (s + 0) 2]; congr 1; ring] at this)
    have F5 := val_r_one (κ := κ) (by
      have := U 5 (by norm_num) (by norm_num)
      rwa [show Q (s + 5) = κ by rw [← hp.pow (s + 5), R5, zpow_one]] at this)
    rw [hκ'] at F5
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have H4 := Rel 4 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R4] at H4
    have W := wrap_two_odd hK (pair_of_comm hκ (C 2 3 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 0 1 (by norm_num) (by norm_num)))
      F0 F5 (H1.trans F1) (H2.trans F2) (H3.trans F3) (H4.trans F4)
    rw [R0, R5]
    exact ⟨Units.ext W.1, Units.ext W.2⟩
  · change ∀ k m n : ℤ, 0 < k → k + 1 < 8 → k - 1 = m → k + 1 = n → _ at Rel
    change ∀ (k : ℕ) (n : ℤ), (k : ℤ) + 1 < 8 → (k : ℤ) + 1 = n → _ at C
    change ∀ k : ℤ, 0 ≤ k → k < 8 → _ at U
    have R0 : r (s + 0) = 3 := by rw [add_zero]; exact h0
    have R1 : r (s + 1) = 1 := h1
    have R2 : r (s + 2) = 3 := by rw [show s + 2 = s + 0 + 2 by ring, hrr, R0]
    have R3 : r (s + 3) = 1 := by rw [show s + 3 = s + 1 + 2 by ring, hrr, R1]
    have R4 : r (s + 4) = 3 := by rw [show s + 4 = s + 2 + 2 by ring, hrr, R2]
    have R5 : r (s + 5) = 1 := by rw [show s + 5 = s + 3 + 2 by ring, hrr, R3]
    have R6 : r (s + 6) = 3 := by rw [show s + 6 = s + 4 + 2 by ring, hrr, R4]
    have R7 : r (s + 7) = 1 := by rw [show s + 7 = s + 5 + 2 by ring, hrr, R5]
    change z (s + 7) * z (s + 1) = shift (u (s + 0)) (r (s + 0)) ∧
      z (s + 6) * z (s + 0) = shift (u (s + 7)) (r (s + 7))
    have hκ : κ = Q (s + 0) ^ 3 := by rw [← hp.pow (s + 0), R0]; rfl
    have hK : (Q (s + 0) : R) * (((Q (s + 0))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
    have hκ' : (κ : R) = (Q (s + 0) : R) ^ 3 := by rw [hκ]; rfl
    have F0 := val_r_three (U 0 (by norm_num) (by norm_num))
    have F1 := val_r_one (κ := κ) (by
      have := U 1 (by norm_num) (by norm_num)
      rwa [show Q (s + 1) = κ by rw [← hp.pow (s + 1), R1, zpow_one]] at this)
    rw [hκ'] at F1
    have F2 := val_r_three (q := Q (s + 0)) (by
      have := U 2 (by norm_num) (by norm_num)
      rwa [show Q (s + 2) = Q (s + 0) by rw [← hp.Q_add (s + 0) 1]; congr 1; ring] at this)
    have F3 := val_r_one (κ := κ) (by
      have := U 3 (by norm_num) (by norm_num)
      rwa [show Q (s + 3) = κ by rw [← hp.pow (s + 3), R3, zpow_one]] at this)
    rw [hκ'] at F3
    have F4 := val_r_three (q := Q (s + 0)) (by
      have := U 4 (by norm_num) (by norm_num)
      rwa [show Q (s + 4) = Q (s + 0) by rw [← hp.Q_add (s + 0) 2]; congr 1; ring] at this)
    have F5 := val_r_one (κ := κ) (by
      have := U 5 (by norm_num) (by norm_num)
      rwa [show Q (s + 5) = κ by rw [← hp.pow (s + 5), R5, zpow_one]] at this)
    rw [hκ'] at F5
    have F6 := val_r_three (q := Q (s + 0)) (by
      have := U 6 (by norm_num) (by norm_num)
      rwa [show Q (s + 6) = Q (s + 0) by rw [← hp.Q_add (s + 0) 3]; congr 1; ring] at this)
    have F7 := val_r_one (κ := κ) (by
      have := U 7 (by norm_num) (by norm_num)
      rwa [show Q (s + 7) = κ by rw [← hp.pow (s + 7), R7, zpow_one]] at this)
    rw [hκ'] at F7
    have H1 := Rel 1 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R1] at H1
    have H2 := Rel 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R2] at H2
    have H3 := Rel 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R3] at H3
    have H4 := Rel 4 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R4] at H4
    have H5 := Rel 5 4 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R5] at H5
    have H6 := Rel 6 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [R6] at H6
    have W := wrap_three_odd hK (pair_of_comm hκ (C 4 5 (by norm_num) (by norm_num)))
      (pair_of_comm hκ (C 2 3 (by norm_num) (by norm_num)))
      F0 F7 (H1.trans F1) (H2.trans F2) (H3.trans F3) (H4.trans F4) (H5.trans F5) (H6.trans F6)
    rw [R0, R7]
    exact ⟨Units.ext W.1, Units.ext W.2⟩

/-- **One period determines a Y-system**: units with the exchange relations inside a window of
length `h + 2` are the terms of a Y-system on all of `ℤ`. -/
theorem exists_ySystem {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) {s : ℤ} {z : ℤ → Aˣ}
    {u : ℤ → ℤ → Aˣ}
    (hu : ∀ t, s ≤ t → t < s + period c → Factors (Q t) (z t : A) (u t))
    (hrel : ∀ t, s < t → t + 1 < s + period c → z (t - 1) * z (t + 1) = shift (u t) (r t))
    (hcomm : z s * z (s + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + 1) * z s)) :
    ∃ (x : ℤ → Aˣ) (v : ℤ → ℤ → Aˣ), YSystem Q r κ x v ∧
      ∀ t, s ≤ t → t < s + period c → x t = z t ∧ v t = u t := by
  obtain ⟨w1, w2⟩ := window_wrap hc hp hu hrel hcomm
  have hT : 3 ≤ period c := by
    have := hc.le; interval_cases c <;> simp [period, coxeterNumber]
  have hT0 : period c ≠ 0 := by omega
  have hQ := hp.periodic hc
  have hr := hc.periodic
  generalize period c = T at *
  -- the periodic continuation
  let e : ℤ → ℤ := fun t => s + (t - s) % T
  have he : ∀ k n : ℤ, 0 ≤ k → k < T → e (s + k + n * T) = s + k := fun k n h0 h1 => by
    simp only [e]
    rw [show s + k + n * T - s = k + n * T by ring, Int.add_mul_emod_self_right,
      Int.emod_eq_of_lt h0 h1]
  have hrep : ∀ t, ∃ k n : ℤ, 0 ≤ k ∧ k < T ∧ t = s + k + n * T := fun t =>
    ⟨(t - s) % T, (t - s) / T, Int.emod_nonneg _ hT0, Int.emod_lt_of_pos _ (by omega), by
      have := Int.emod_add_mul_ediv (t - s) T; linarith⟩
  have Qe : ∀ k n : ℤ, Q (s + k + n * T) = Q (s + k) := fun k n => by
    have := hQ.int_mul n (s + k); rwa [Int.cast_id] at this
  have re : ∀ k n : ℤ, r (s + k + n * T) = r (s + k) := fun k n => by
    have := hr.int_mul n (s + k); rwa [Int.cast_id] at this
  have hcl : z (s + (T - 1)) * z s = sc A (κ ^ (2 : ℤ)) * (z s * z (s + (T - 1))) := by
    have h1 := window_comm hu hrel hcomm (T - 2).toNat (by omega)
    rw [Int.toNat_of_nonneg (by omega), show s + (T - 2) + 1 = s + (T - 1) by ring] at h1
    refine comm_step (sc_commute _) h1 ?_
    rw [w2]
    exact commute_shift (fun i => (hu _ (by omega) (by omega)).self_commute i) _
  refine ⟨fun t => z (e t), fun t => u (e t), ⟨fun t => ?_, fun t => ?_, fun t => ?_⟩,
    fun t h0 h1 => ?_⟩
  · obtain ⟨k, n, h0, h1, rfl⟩ := hrep t
    simp only [he k n h0 h1, Qe]
    exact hu _ (by omega) (by omega)
  · obtain ⟨k, n, h0, h1, rfl⟩ := hrep t
    simp only [he k n h0 h1, re]
    rcases eq_or_lt_of_le h0 with rfl | h0'
    · rw [show s + 0 + n * T - 1 = s + (T - 1) + (n - 1) * T by ring,
        show s + 0 + n * T + 1 = s + 1 + n * T by ring, he _ _ (by omega) (by omega),
        he _ _ (by omega) (by omega), add_zero]
      exact w1
    · rcases eq_or_lt_of_le (Int.add_one_le_of_lt h1) with h2 | h2
      · obtain rfl : k = T - 1 := by omega
        rw [show s + (T - 1) + n * T - 1 = s + (T - 2) + n * T by ring,
          show s + (T - 1) + n * T + 1 = s + 0 + (n + 1) * T by ring, he _ _ (by omega) (by omega),
          he _ _ (by omega) (by omega), add_zero]
        exact w2
      · rw [show s + k + n * T - 1 = s + (k - 1) + n * T by ring,
          show s + k + n * T + 1 = s + (k + 1) + n * T by ring, he _ _ (by omega) (by omega),
          he _ _ (by omega) (by omega), ← add_sub_assoc, ← add_assoc]
        exact hrel _ (by omega) (by omega)
  · obtain ⟨k, n, h0, h1, rfl⟩ := hrep t
    simp only [he k n h0 h1]
    rcases eq_or_lt_of_le (Int.add_one_le_of_lt h1) with h2 | h2
    · obtain rfl : k = T - 1 := by omega
      rw [show s + (T - 1) + n * T + 1 = s + 0 + (n + 1) * T by ring, he _ _ (by omega) (by omega),
        add_zero]
      exact hcl
    · rw [show s + k + n * T + 1 = s + (k + 1) + n * T by ring, he _ _ (by omega) (by omega)]
      have := window_comm hu hrel hcomm k.toNat (by omega)
      rwa [Int.toNat_of_nonneg h0, add_assoc] at this
  · have : e t = t := by
      have := he (t - s) 0 (by omega) (by omega)
      rwa [show s + (t - s) + 0 * T = t by ring, show s + (t - s) = t by ring] at this
    simp only [this, and_self]

/-- **The composite of the factors over one period is `1`**, for the units and the exponents of a
window of length `h + 2`; and the sequence of units closes up. -/
theorem window_periodic {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) {s : ℤ} {z : ℤ → Aˣ}
    {u : ℤ → ℤ → Aˣ}
    (hu : ∀ t, s ≤ t → t < s + period c → Factors (Q t) (z t : A) (u t))
    (hrel : ∀ t, s < t → t + 1 < s + period c → z (t - 1) * z (t + 1) = shift (u t) (r t))
    (hcomm : z s * z (s + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + 1) * z s))
    {a : ℤ → ℤ} (ha : Tropical r a) {W : ℕ → Aˣ}
    (hW : ∀ n : ℕ, (n : ℤ) < period c →
      W (n + 1) = W n * factor (Q (s + n)) (z (s + n)) (u (s + n)) (a (s + n))) :
    W (coxeterNumber c + 2) = W 0 := by
  obtain ⟨x, v, h, hx⟩ := exists_ySystem hc hp hu hrel hcomm
  obtain ⟨V, hV⟩ := exists_isProd Q x v a
  have key := closed_of_tropical hc hp ha x v h V hV s
  have e : ∀ n : ℕ, (n : ℤ) ≤ period c → W n = W 0 * (V s)⁻¹ * V (s + n) := by
    intro n
    induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      have hn : (n : ℤ) + 1 ≤ period c := by exact_mod_cast hn
      push_cast
      obtain ⟨h1, h2⟩ := hx (s + n) (by omega) (by omega)
      rw [hW n (by omega), ih (by omega), ← add_assoc, hV, h1, h2]
      group
  rw [e _ le_rfl]
  change _ * V (s + period c) = _
  rw [key, inv_mul_cancel_right]

end MathlibExt.Cluster.QuantumYSystem

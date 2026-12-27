import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Group
import Mathlib.Tactic.Abel

/-!
# The trace of a nested group commutator

Let `R` be a commutative ring, `B` an `R`-algebra, `h ∈ R`, and `τ : B → R` an `R`-linear trace
(`τ (x * y) = τ (y * x)`). If `u₀, u₁, …` are units of `B` with `uᵢ = 1 + h • aᵢ`, the nested group
commutator `Wₙ = [ … [[u₀, u₁], u₂] …, uₙ]` satisfies

* `Wₙ = 1 + h ^ (n + 1) • Xₙ`, with `Xₙ ≡ Yₙ (mod h)` where `Yₙ` is the nested ring commutator
  `[ … [[a₀, a₁], a₂] …, aₙ]`;
* `τ Wₙ₊₁ - τ 1 = h ^ (2 (n + 2)) * Lₙ`, with
  `Lₙ ≡ τ (Yₙ aₙ₊₁ Yₙ aₙ₊₁) - τ (Yₙ Yₙ aₙ₊₁ aₙ₊₁) (mod h)`.

So the trace deficit of a nested commutator of `A - 1` units has order at least `2 (A - 1)` in `h`,
twice the order of `Wₙ - 1` itself, and its leading coefficient is an explicit integral expression
in the first-order parts `aᵢ`. No division and no logarithm is used.
-/

set_option autoImplicit false

namespace MathlibExt.NestedCommutatorTrace

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

/-- An `R`-linear map that is a trace: `τ (x * y) = τ (y * x)`. -/
def IsTrace (τ : B →ₗ[R] R) : Prop := ∀ x y : B, τ (x * y) = τ (y * x)

/-- `p ≡ q (mod h)`: `p - q ∈ h • B`. -/
def ModH (h : R) (p q : B) : Prop := ∃ r : B, p = q + h • r

namespace ModH

variable {h : R}

theorem refl (p : B) : ModH h p p := ⟨0, by simp⟩

theorem add {p q p' q' : B} (h₁ : ModH h p q) (h₂ : ModH h p' q') : ModH h (p + p') (q + q') := by
  obtain ⟨r, rfl⟩ := h₁; obtain ⟨r', rfl⟩ := h₂
  exact ⟨r + r', by rw [smul_add]; abel⟩

theorem sub {p q p' q' : B} (h₁ : ModH h p q) (h₂ : ModH h p' q') : ModH h (p - p') (q - q') := by
  obtain ⟨r, rfl⟩ := h₁; obtain ⟨r', rfl⟩ := h₂
  exact ⟨r - r', by rw [smul_sub]; abel⟩

theorem mul {p q p' q' : B} (h₁ : ModH h p q) (h₂ : ModH h p' q') : ModH h (p * p') (q * q') := by
  obtain ⟨r, rfl⟩ := h₁; obtain ⟨r', rfl⟩ := h₂
  refine ⟨r * q' + q * r' + h • (r * r'), ?_⟩
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
  abel

theorem smul_left (r : B) : ModH h (r + h • r) r := ⟨r, rfl⟩

theorem trace (τ : B →ₗ[R] R) {p q : B} (hpq : ModH h p q) : ∃ s : R, τ p = τ q + h * s := by
  obtain ⟨r, rfl⟩ := hpq
  exact ⟨τ r, by rw [map_add, map_smul, smul_eq_mul]⟩

end ModH

variable (τ : B →ₗ[R] R)

/-- Cyclic invariance, in the form used below: `τ (p * q) = τ (q * p)` after reassociating. -/
theorem trace_comm_mul_self (hτ : IsTrace τ) (x a : B) : τ ((x * a - a * x) * x) = 0 := by
  have e1 : τ (x * a * x) = τ (x * x * a) := by
    rw [mul_assoc, hτ x, mul_assoc, hτ a]
  have e2 : τ (a * x * x) = τ (x * x * a) := by rw [mul_assoc, hτ a]
  rw [sub_mul, map_sub, e1, e2, sub_self]

theorem trace_comm_mul_self_mul_self (hτ : IsTrace τ) (x a : B) :
    τ ((x * a - a * x) * x * x) = 0 := by
  have e1 : τ (x * a * x * x) = τ (x * x * x * a) := by
    rw [mul_assoc (x * a) x x, hτ (x * a) (x * x), ← mul_assoc]
  have e2 : τ (a * x * x * x) = τ (x * x * x * a) := by
    rw [mul_assoc (a * x) x x, mul_assoc a x (x * x), hτ a (x * (x * x)), ← mul_assoc]
  rw [sub_mul, sub_mul, map_sub, e1, e2, sub_self]

/-- The elements of one commutator step. -/
structure StepData (h : R) (k : ℕ) (w u : Bˣ) (x a : B) : Prop where
  hw : (w : B) = 1 + h ^ (k + 1) • x
  hu : (u : B) = 1 + h • a

namespace StepData

variable {h : R} {k : ℕ} {w u : Bˣ} {x a : B}

/-- `m` with `u * w = 1 + h • m`. -/
def m (h : R) (k : ℕ) (x a : B) : B := a + h ^ k • x + h ^ (k + 1) • (a * x)

theorem uw (d : StepData h k w u x a) : ((u * w : Bˣ) : B) = 1 + h • m h k x a := by
  rw [Units.val_mul, d.hw, d.hu, m]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_smul]
  rw [show h ^ (k + 1) * h = h ^ (k + 2) by ring, show h * h ^ (k + 1) = h ^ (k + 2) by ring,
    show h * h ^ k = h ^ (k + 1) by ring]
  abel

theorem wu_sub_uw (d : StepData h k w u x a) :
    ((w * u : Bˣ) : B) - ((u * w : Bˣ) : B) = h ^ (k + 2) • (x * a - a * x) := by
  rw [Units.val_mul, Units.val_mul, d.hw, d.hu]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add,
    smul_smul, smul_sub]
  rw [show h ^ (k + 1) * h = h ^ (k + 2) by ring, show h * h ^ (k + 1) = h ^ (k + 2) by ring]
  abel

/-- The commutator `[w, u] = w u w⁻¹ u⁻¹` is `1 + h^(k+2) • (x a - a x) v`, `v = (u w)⁻¹`. -/
theorem comm_eq (d : StepData h k w u x a) :
    ((w * u * w⁻¹ * u⁻¹ : Bˣ) : B) =
      1 + h ^ (k + 2) • ((x * a - a * x) * (((u * w)⁻¹ : Bˣ) : B)) := by
  have e : w * u * w⁻¹ * u⁻¹ = (w * u) * (u * w)⁻¹ := by group
  have e1 : ((u * w : Bˣ) : B) * (((u * w)⁻¹ : Bˣ) : B) = 1 := Units.mul_inv _
  rw [e, Units.val_mul, ← smul_mul_assoc, ← d.wu_sub_uw, sub_mul, e1]
  abel

theorem a_mul_inv (d : StepData h k w u x a) : a * ((u⁻¹ : Bˣ) : B) = ((u⁻¹ : Bˣ) : B) * a := by
  have hc : (u : B) * a = a * u := by
    rw [d.hu, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm]
  calc a * ((u⁻¹ : Bˣ) : B) = ((u⁻¹ : Bˣ) : B) * ((u : B) * a) * ((u⁻¹ : Bˣ) : B) := by
        rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = ((u⁻¹ : Bˣ) : B) * a := by rw [hc, mul_assoc, mul_assoc, Units.mul_inv, mul_one]

/-- The trace of `(x a - a x) (u w)⁻¹` has order `k + 2`. -/
theorem trace_c_v (hτ : IsTrace τ) (d : StepData h k w u x a) :
    τ ((x * a - a * x) * (((u * w)⁻¹ : Bˣ) : B)) =
      h ^ (k + 2) * τ ((x * a - a * x) * x * m h k x a * (((u * w)⁻¹ : Bˣ) : B)) := by
  set c := x * a - a * x
  set v : B := (((u * w)⁻¹ : Bˣ) : B)
  set ui : B := ((u⁻¹ : Bˣ) : B)
  set wi : B := ((w⁻¹ : Bˣ) : B)
  have hv : v = wi * ui := by simp only [v, wi, ui, mul_inv_rev, Units.val_mul]
  have hwi : wi = 1 - h ^ (k + 1) • (x * wi) := by
    have : (w : B) * wi = 1 := Units.mul_inv w
    rw [d.hw, add_mul, one_mul, smul_mul_assoc] at this
    rw [← this]; abel
  have hvv : v = 1 - h • (m h k x a * v) := by
    have : ((u * w : Bˣ) : B) * v = 1 := Units.mul_inv _
    rw [d.uw, add_mul, one_mul, smul_mul_assoc] at this
    rw [← this]; abel
  have t1 : τ (ui * c) = 0 := by
    simp only [c, mul_sub, map_sub]
    rw [← mul_assoc, hτ (ui * x) a, ← mul_assoc, d.a_mul_inv, mul_assoc, sub_self]
  have t2 : τ (c * x) = 0 := trace_comm_mul_self τ hτ x a
  calc τ (c * v) = τ (ui * c * wi) := by rw [hv, ← mul_assoc, hτ (c * wi) ui, mul_assoc]
    _ = - h ^ (k + 1) * τ (ui * c * x * wi) := by
        conv_lhs => rw [hwi]
        rw [mul_sub, mul_one, map_sub, t1, mul_smul_comm, map_smul, smul_eq_mul, ← mul_assoc]
        ring
    _ = - h ^ (k + 1) * τ (c * x * v) := by
        rw [hv]; congr 1; rw [mul_assoc, mul_assoc, hτ ui]; simp only [mul_assoc]
    _ = h ^ (k + 2) * τ (c * x * m h k x a * v) := by
        conv_lhs => rw [hvv]
        rw [mul_sub, mul_one, map_sub, t2, mul_smul_comm, map_smul, smul_eq_mul, ← mul_assoc]
        ring

/-- **One commutator step.** The trace deficit of `[w, u]` has order `2 (k + 2)`. -/
theorem trace_comm (hτ : IsTrace τ) (d : StepData h k w u x a) :
    τ ((w * u * w⁻¹ * u⁻¹ : Bˣ) : B) - τ 1 =
      h ^ (2 * (k + 2)) * τ ((x * a - a * x) * x * m h k x a * (((u * w)⁻¹ : Bˣ) : B)) := by
  rw [d.comm_eq, map_add, add_sub_cancel_left, map_smul, smul_eq_mul, d.trace_c_v τ hτ,
    ← mul_assoc, ← pow_add, two_mul]

/-- The leading coefficient modulo `h`: `τ (x a x a) - τ (x x a a)`. -/
theorem lead_modH (hτ : IsTrace τ) (d : StepData h k w u x a) :
    ∃ s : R, τ ((x * a - a * x) * x * m h k x a * (((u * w)⁻¹ : Bˣ) : B)) =
      (τ (x * a * x * a) - τ (x * x * a * a)) + h * s := by
  set c := x * a - a * x
  set v : B := (((u * w)⁻¹ : Bˣ) : B)
  have hvv : v = 1 - h • (m h k x a * v) := by
    have : ((u * w : Bˣ) : B) * v = 1 := Units.mul_inv _
    rw [d.uw, add_mul, one_mul, smul_mul_assoc] at this
    rw [← this]; abel
  have t3 : τ (c * x * x) = 0 := trace_comm_mul_self_mul_self τ hτ x a
  have t4 : τ (c * x * a) = τ (x * a * x * a) - τ (x * x * a * a) := by
    have : τ (a * x * x * a) = τ (x * x * a * a) := by
      rw [mul_assoc (a * x) x a, mul_assoc a x (x * a), hτ a, mul_assoc, mul_assoc, mul_assoc,
        mul_assoc]
    simp only [c, sub_mul, map_sub, this]
  refine ⟨h ^ k * τ (c * x * (a * x)) - τ (c * x * m h k x a * (m h k x a * v)), ?_⟩
  conv_lhs => rw [hvv]
  simp only [m, mul_sub, mul_add, mul_one, map_sub, map_add, mul_smul_comm, map_smul,
    smul_eq_mul, t3, t4]
  ring

end StepData

/-! ## Nested commutators -/

section Nested

variable (u : ℕ → Bˣ)

/-- The nested group commutator `W n = [ … [[u₀, u₁], u₂] …, uₙ]`. -/
def W : ℕ → Bˣ
  | 0 => u 0
  | n + 1 => W n * u (n + 1) * (W n)⁻¹ * (u (n + 1))⁻¹

variable (a : ℕ → B)

/-- The cofactor of `W n - 1`: `W n = 1 + h ^ (n + 1) • X n`. -/
def X : ℕ → B
  | 0 => a 0
  | n + 1 => (X n * a (n + 1) - a (n + 1) * X n) * (((u (n + 1) * W u n)⁻¹ : Bˣ) : B)

/-- The nested ring commutator `Y n = [ … [[a₀, a₁], a₂] …, aₙ]`. -/
def Y : ℕ → B
  | 0 => a 0
  | n + 1 => Y n * a (n + 1) - a (n + 1) * Y n

variable {u a} {h : R}

theorem stepData (hu : ∀ i, (u i : B) = 1 + h • a i) (n : ℕ) :
    StepData h n (W u n) (u (n + 1)) (X u a n) (a (n + 1)) := by
  refine ⟨?_, hu (n + 1)⟩
  induction n with
  | zero => simp only [W, X, zero_add, pow_one]; exact hu 0
  | succ n ih =>
    have d : StepData h n (W u n) (u (n + 1)) (X u a n) (a (n + 1)) := ⟨ih, hu (n + 1)⟩
    simp only [W, X]
    exact d.comm_eq

/-- `W n = 1 + h ^ (n + 1) • X n`. -/
theorem W_eq (hu : ∀ i, (u i : B) = 1 + h • a i) (n : ℕ) :
    (W u n : B) = 1 + h ^ (n + 1) • X u a n :=
  (stepData hu n).hw

/-- `X n ≡ Y n (mod h)`. -/
theorem X_modH (hu : ∀ i, (u i : B) = 1 + h • a i) (n : ℕ) : ModH h (X u a n) (Y a n) := by
  induction n with
  | zero => exact ModH.refl _
  | succ n ih =>
    have d := stepData hu n
    set v : B := (((u (n + 1) * W u n)⁻¹ : Bˣ) : B)
    have hv : ModH h v 1 := by
      have : ((u (n + 1) * W u n : Bˣ) : B) * v = 1 := Units.mul_inv _
      rw [d.uw, add_mul, one_mul, smul_mul_assoc] at this
      refine ⟨-(StepData.m h n (X u a n) (a (n + 1)) * v), ?_⟩
      rw [smul_neg, ← sub_eq_add_neg, ← this]; abel
    have hc := (ih.mul (ModH.refl (a (n + 1)))).sub ((ModH.refl (a (n + 1))).mul ih)
    simpa only [X, Y, mul_one] using hc.mul hv

/-- **The trace deficit of a nested commutator.** For units `uᵢ = 1 + h • aᵢ` of an algebra over
any commutative ring and any trace `τ`, the commutator `W (n + 1)` of `n + 2` of them has trace
deficit of order `2 (n + 2)` in `h`, with leading coefficient `τ (Y a Y a) - τ (Y Y a a)`,
`Y = Y n`, `a = a (n + 1)`, modulo `h`. -/
theorem trace_deficit (τ : B →ₗ[R] R) (hτ : IsTrace τ) (hu : ∀ i, (u i : B) = 1 + h • a i)
    (n : ℕ) : ∃ L s : R, τ (W u (n + 1) : B) - τ 1 = h ^ (2 * (n + 2)) * L ∧
      L = τ (Y a n * a (n + 1) * Y a n * a (n + 1)) - τ (Y a n * Y a n * a (n + 1) * a (n + 1)) +
        h * s := by
  have d := stepData hu n
  obtain ⟨s₁, hs₁⟩ := d.lead_modH τ hτ
  have hX := X_modH hu n
  have e1 : ModH h (X u a n * a (n + 1) * X u a n * a (n + 1))
      (Y a n * a (n + 1) * Y a n * a (n + 1)) :=
    ((hX.mul (ModH.refl _)).mul hX).mul (ModH.refl _)
  have e2 : ModH h (X u a n * X u a n * a (n + 1) * a (n + 1))
      (Y a n * Y a n * a (n + 1) * a (n + 1)) :=
    ((hX.mul hX).mul (ModH.refl _)).mul (ModH.refl _)
  obtain ⟨s₂, hs₂⟩ := e1.trace τ
  obtain ⟨s₃, hs₃⟩ := e2.trace τ
  refine ⟨τ ((X u a n * a (n + 1) - a (n + 1) * X u a n) * X u a n *
    StepData.m h n (X u a n) (a (n + 1)) * (((u (n + 1) * W u n)⁻¹ : Bˣ) : B)), s₁ + s₂ - s₃, ?_, ?_⟩
  · simp only [W]; exact d.trace_comm τ hτ
  · rw [hs₁, hs₂, hs₃]; ring

end Nested

end MathlibExt.NestedCommutatorTrace

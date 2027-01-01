import Mathlib

/-! # What the full turn of one particle round another reads

* `line_turn_adds`: round a line the turn is a power of one unit, and charges add. So it reads a number operator.
* `doublet_one_value`: a scalar on a doublet gives both members the same value. So no central
  operator separates the neutrino from the electron, and the turn reads hypercharge, not electric charge.
* `turn_natural_left`: the turn commutes with every map of the moving particle, in particular with a
  map from one generation to another. So it treats muon and electron alike.
* `power_two_iff`, `power_defect`: the strand-by-strand law fails for powers other than 0 and 1.
* `no_log_strength`: a strength that vanishes at `q = 1` is not `1/(q [9][10])`. -/

namespace QOU.Observations.FullTurnReadsCharge

open CategoryTheory MonoidalCategory

/-- A body of charge `∑ m i` turned round a line of charge `n`: the product of the turns of its parts. -/
theorem line_turn_adds {R ι : Type*} [CommRing R] (lam : Rˣ) (n : ℤ) (s : Finset ι) (m : ι → ℤ) :
    lam ^ (2 * n * ∑ i ∈ s, m i) = ∏ i ∈ s, lam ^ (2 * n * m i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s h ih => rw [Finset.sum_insert h, Finset.prod_insert h, mul_add, zpow_add, ih]

/-- One number on a doublet: both members get the same value. -/
theorem doublet_one_value {R : Type*} [CommRing R] (c : R) (a : Fin 2 → R)
    (h : ∀ v : Fin 2 → R, ∀ i, c * v i = a i * v i) : a 0 = a 1 := by
  have h0 := h (fun _ => 1) 0
  have h1 := h (fun _ => 1) 1
  simp only [mul_one] at h0 h1
  exact h0.symm.trans h1

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- One full turn of `X` round `P`. -/
def turn (X P : C) : X ⊗ P ⟶ X ⊗ P := (β_ X P).hom ≫ (β_ P X).hom

/-- The turn commutes with every map of the particle that moves. -/
theorem turn_natural_left {X Y : C} (f : X ⟶ Y) (P : C) :
    f ▷ P ≫ turn Y P = turn X P ≫ f ▷ P := by
  simp [turn]

/-- The turn commutes with every map of the particle it goes round. -/
theorem turn_natural_right (X : C) {P Q : C} (f : P ⟶ Q) :
    X ◁ f ≫ turn X Q = turn X P ≫ X ◁ f := by
  simp [turn]

/-- Two full turns obey the strand-by-strand law only if the single turns commute. -/
theorem power_two_iff {G : Type*} [Group G] (a b : G) :
    (a * b) ^ 2 = a ^ 2 * b ^ 2 ↔ a * b = b * a := by
  constructor
  · intro h
    have h' : a * (b * a) * b = a * (a * b) * b := by
      simpa [pow_two, mul_assoc] using h
    exact (mul_left_cancel (mul_right_cancel h')).symm
  · intro h
    exact (show Commute a b from h).mul_pow 2

/-- The defect of the `n`-th power when the commutator `z` is central. -/
theorem power_defect {G : Type*} [Group G] (a b z : G) (hz : ∀ g, z * g = g * z)
    (h : b * a = z * (a * b)) (n : ℕ) :
    (a * b) ^ n = z ^ (n.choose 2) * (a ^ n * b ^ n) := by
  have hzn : ∀ (m : ℕ) (g : G), z ^ m * g = g * z ^ m := fun m g =>
    ((show Commute z g from hz g).pow_left m)
  have hb : ∀ m : ℕ, b ^ m * a = z ^ m * (a * b ^ m) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      calc b ^ (m + 1) * a = b ^ m * (b * a) := by rw [pow_succ, mul_assoc]
        _ = b ^ m * z * (a * b) := by rw [h, mul_assoc]
        _ = z * (b ^ m * a) * b := by rw [← hz]; simp only [mul_assoc]
        _ = z ^ (m + 1) * (a * b ^ (m + 1)) := by
          rw [ih, pow_succ' z, pow_succ b]; simp only [mul_assoc]
  induction n with
  | zero => simp
  | succ n ih =>
    calc (a * b) ^ (n + 1) = z ^ (n.choose 2) * (a ^ n * (b ^ n * a) * b) := by
          rw [pow_succ, ih]; simp only [mul_assoc]
      _ = z ^ (n.choose 2) * z ^ n * (a ^ n * a * (b ^ n * b)) := by
          rw [hb, ← mul_assoc (a ^ n), ← hzn n (a ^ n)]; simp only [mul_assoc]
      _ = z ^ ((n + 1).choose 2) * (a ^ (n + 1) * b ^ (n + 1)) := by
          rw [← pow_add, ← pow_succ, ← pow_succ]
          congr 2
          rw [Nat.choose_succ_succ' n 1, Nat.choose_one_right, Nat.add_comm]

/-- At `q = 1` the relation `[9][10] a = 1/q` reads `90 a = 1`; a strength that is zero there
does not satisfy it. -/
theorem no_log_strength {R : Type*} [CommRing R] [Nontrivial R] (a : R) (h : a = 0) :
    90 * a ≠ 1 := by
  subst h; simp

end QOU.Observations.FullTurnReadsCharge

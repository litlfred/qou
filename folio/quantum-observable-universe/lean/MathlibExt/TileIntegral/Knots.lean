import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.Submodule.LinearMap
import MathlibExt.TileIntegral.Basic

/-!
# Tiles and mirror tiles glued along one direction: `4₁` and `5₂`

Take finitely many tiles, the `a`-th with the parameter `q ^ ε a`, where `ε a = 1` for a tile and `ε a = -1` for a
mirror tile, no twist, and gluing phases under which a state is neutral exactly when all its charges are equal.

* `glued_step`: one more charge on every tile divides the integral by `∏ (1 - q ^ (ε a * k))`, exactly in `q`.
* `glued_eq`: with `A` mirror tiles and `D` tiles the integral has the terms `(-1) ^ (A k) q ^ (A k (k+1) / 2)` times
  the `(A + D)`-th power of the tile, the summand of the state integral with the parameters `(A, A + D)`.
* `summation_recursion`: a linear functional on a space of such terms that does not see a shift of `k` turns this into
  the recursion for the lattice of state integrals. That such a functional exists is the assumption of integrability.
* `figureEight_symbol`, `fiveTwo_symbol`: at `q = 1` the symbols are `(1 - X)(1 - X⁻¹) = 1` and `(1 - X)(1 - X⁻¹)² = 1`.
* `figureEight_gluing`: the edge and the cusp equation of `4₁` are Nahm's equation for `A = [[0, -1], [-1, 0]]`.
* `fiveTwo_gluing`: for three tetrahedra of the same shape `X`, the symbol of `5₂` is the system of its three edge
  equations.
* `ones_form`: `1 - z i = - ∏ z j` for all `i` forces all `z i` equal; for two and three tiles this is the same ring
  as for `4₁` and `5₂`, in the edge labels `X⁻¹` and `1 - X⁻¹`.
* `whitehead_form`: `1 - z = -z w`, `1 - w = -z` is the shape `z² = -1`, `w = 1 + z`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

section Glued

variable {ι : Type*} [Fintype ι]

/-- All differences of charges: it vanishes exactly on the states with one charge for all tiles. -/
def differences (ι : Type*) : (ι → ℤ) →+ (ι → ι → ℤ) where
  toFun n a c := n a - n c
  map_zero' := by ext; simp
  map_add' n m := by ext; simp; ring

omit [Fintype ι] in
theorem differences_eq_zero {n : ι → ℤ} : differences ι n = 0 ↔ ∀ a c, n a = n c := by
  simp [differences, funext_iff, sub_eq_zero]

variable {E H : Type*} [AddCommGroup E] [DecidableEq E] [AddCommGroup H] [Module R H] {h : H →ₗ[R] R} {line : E → H}

/-- **One more charge on every tile.** -/
theorem glued_step (hl : ∀ e, h (line e) = if e = 0 then 1 else 0) (ℓ : (ι → ℤ) →+ E) (hℓ : ℓ (fun _ => 1) = 0)
    {q : Rˣ} {ε : ι → ℤ} {f : ι → ℤ → R} (hf : ∀ a, IsTile (q ^ ε a) (f a)) (k : ℤ) :
    (∏ a, (1 - ((q ^ (ε a * k) : Rˣ) : R))) * integral h line ℓ f (fun _ => 1) (fun _ => k) =
      integral h line ℓ f (fun _ => 1) (fun _ => k - 1) := by
  have := integral_step hl ℓ hf isTwist_one hℓ (fun _ => k)
  simpa [turn, zpow_mul, Pi.sub_def] using this

end Glued

/-! ## The summand -/

variable {q : Rˣ} {f : ℤ → R}

/-- `A` mirror tiles and `D` tiles with one charge `k`. -/
def glued (q : Rˣ) (f : ℤ → R) (A D : ℕ) (k : ℤ) : R := ((mirrorUnit q k : R) * f k) ^ A * f k ^ D

theorem glued_eq (q : Rˣ) (f : ℤ → R) (A D : ℕ) (k : ℤ) :
    glued q f A D k = ((mirrorUnit q k ^ A : Rˣ) : R) * f k ^ (A + D) := by
  rw [glued, mul_pow, pow_add]; push_cast; ring

theorem glued_step' (hf : IsTile q f) (A D : ℕ) (k : ℤ) :
    (1 - ((q ^ k : Rˣ) : R)) ^ (A + D) * glued q f A D k =
      (((-q ^ k) ^ A : Rˣ) : R) * glued q f A D (k - 1) := by
  rw [glued_eq, glued_eq, mul_left_comm, ← mul_pow, hf k, mirrorUnit_step, mul_pow]
  push_cast; ring

/-! ## Summation over the charge: the assumption of integrability -/

/-- A summation: a space `V` of functions of the charge, closed under a shift and under multiplication by powers of
`q ^ k`, and a linear functional on it that does not see a shift. -/
structure Summation (q : Rˣ) (M : Type*) [AddCommGroup M] [Module R M] where
  /-- The functions that can be summed. -/
  V : Submodule R (ℤ → R)
  /-- The sum. -/
  sum : V →ₗ[R] M
  /-- Multiplication by `q ^ (m k)`. -/
  mul_mem : ∀ (m : ℤ) {s : ℤ → R}, s ∈ V → (fun k => ((q ^ (m * k) : Rˣ) : R) * s k) ∈ V
  /-- The shift. -/
  shift_mem : ∀ {s : ℤ → R}, s ∈ V → (fun k => s (k - 1)) ∈ V
  /-- The sum does not see a shift. -/
  sum_shift : ∀ {s : ℤ → R} (hs : s ∈ V), sum ⟨_, shift_mem hs⟩ = sum ⟨s, hs⟩

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The sum of the integral with one more line of charge `m`. -/
def Summation.J (T : Summation (R := R) q M) {s : ℤ → R} (hs : s ∈ T.V) (m : ℤ) : M :=
  T.sum ⟨_, T.mul_mem m hs⟩

/-- **The recursion of the state integrals**, for any summation: with `B = A + D`,
`∑ₖ (B choose k) (-1)ᵏ J (m + k) = (-1)ᴬ q ^ (A + m) J (m + A)`. -/
theorem summation_recursion (T : Summation (R := R) q M) (hf : IsTile q f) (A D : ℕ) (hs : glued q f A D ∈ T.V)
    (m : ℤ) : ∑ k ∈ range (A + D + 1), (((A + D).choose k : R) * (-1) ^ k) • T.J hs (m + k) =
      (((-1) ^ A * q ^ ((A : ℤ) + m) : Rˣ) : R) • T.J hs (m + A) := by
  have hr := T.mul_mem (m + A) hs
  rw [Summation.J, ← T.sum_shift hr, ← map_smul]
  simp only [Summation.J, ← map_smul]
  rw [← map_sum]
  congr 1
  apply Subtype.ext
  rw [Submodule.coe_sum]
  funext k
  rw [Finset.sum_apply]
  simp only [Submodule.coe_smul, Pi.smul_apply, smul_eq_mul]
  have e1 : ∀ i : ℕ, ((q ^ ((m + i) * k) : Rˣ) : R) = ((q ^ (m * k) : Rˣ) : R) * ((q ^ k : Rˣ) : R) ^ i := by
    intro i; rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_mul, ← zpow_add]; congr 2; ring
  have e2 : (1 - ((q ^ k : Rˣ) : R)) ^ (A + D) =
      ∑ i ∈ range (A + D + 1), ((A + D).choose i : R) * (-1) ^ i * ((q ^ k : Rˣ) : R) ^ i := by
    rw [sub_eq_neg_add, add_pow]
    exact sum_congr rfl fun i _ => by rw [one_pow, mul_one, neg_pow]; ring
  have e3 : ((-1) ^ A * q ^ ((A : ℤ) + m) * q ^ ((m + A) * (k - 1)) : Rˣ) = q ^ (m * k) * (-q ^ k) ^ A := by
    rw [neg_pow (q ^ k), ← zpow_natCast (q ^ k), ← zpow_mul, mul_assoc, ← zpow_add, mul_left_comm, ← zpow_add]
    congr 2; ring
  calc _ = ((q ^ (m * k) : Rˣ) : R) * ((1 - ((q ^ k : Rˣ) : R)) ^ (A + D) * glued q f A D k) := by
        rw [e2, sum_mul, mul_sum]
        exact sum_congr rfl fun i _ => by rw [e1]; ring
    _ = _ := by
        rw [glued_step' hf, ← mul_assoc, ← Units.val_mul, ← e3]; push_cast; ring

/-! ## The symbols of the two knots -/

theorem figureEight_symbol (X : Rˣ) :
    (1 - (X : R)) * (1 - ((X⁻¹ : Rˣ) : R)) = 1 ↔ (X : R) ^ 2 - X + 1 = 0 := by
  have e : (X : R) * ((X⁻¹ : Rˣ) : R) = 1 := X.mul_inv
  constructor <;> intro h
  · linear_combination (-(X : R)) * h + ((X : R) - 1) * e
  · linear_combination (-((X⁻¹ : Rˣ) : R)) * h + ((X : R)) * e

theorem fiveTwo_symbol (X : Rˣ) :
    (1 - (X : R)) * (1 - ((X⁻¹ : Rˣ) : R)) ^ 2 = 1 ↔ (1 - (X : R)) ^ 3 = X ^ 2 := by
  have e : (X : R) * ((X⁻¹ : Rˣ) : R) = 1 := X.mul_inv
  have k : (X : R) ^ 2 * ((1 - (X : R)) * (1 - ((X⁻¹ : Rˣ) : R)) ^ 2) = (1 - (X : R)) ^ 3 := by
    have : (X : R) * (1 - ((X⁻¹ : Rˣ) : R)) = X - 1 := by linear_combination -e
    linear_combination (1 - (X : R)) * ((X : R) * (1 - ((X⁻¹ : Rˣ) : R)) + (X - 1)) * this
  rw [← k]
  constructor <;> intro h
  · rw [h, mul_one]
  · have : IsUnit ((X : R) ^ 2) := X.isUnit.pow 2
    exact this.mul_left_cancel (by rw [h, mul_one])

/-- **The gluing equations of `4₁` are Nahm's equation** for `A = [[0, -1], [-1, 0]]`. -/
theorem figureEight_gluing (z w : Rˣ) :
    ((w : R) * (1 - z) = 1 ∧ (z : R) * (z - 1) * (w * (w - 1)) = 1) ↔
      (1 - (z : R) = ((w⁻¹ : Rˣ) : R) ∧ 1 - (w : R) = ((z⁻¹ : Rˣ) : R)) := by
  have ez : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := z.mul_inv
  have ew : (w : R) * ((w⁻¹ : Rˣ) : R) = 1 := w.mul_inv
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : (z : R) * (1 - w) = 1 := by linear_combination h2 - (z : R) * (1 - w) * h1
    exact ⟨by linear_combination ((w⁻¹ : Rˣ) : R) * h1 - (1 - (z : R)) * ew,
      by linear_combination ((z⁻¹ : Rˣ) : R) * h3 - (1 - (w : R)) * ez⟩
  · rintro ⟨h1, h2⟩
    have h3 : (w : R) * (1 - z) = 1 := by rw [h1, ew]
    have h4 : (z : R) * (1 - w) = 1 := by rw [h2, ez]
    exact ⟨h3, by linear_combination (z : R) * (1 - w) * h3 + h4⟩

/-- These equations force equal shapes with `z² - z + 1 = 0`. -/
theorem figureEight_gluing_solution {z w : Rˣ} (h1 : 1 - (z : R) = ((w⁻¹ : Rˣ) : R))
    (h2 : 1 - (w : R) = ((z⁻¹ : Rˣ) : R)) : z = w ∧ (z : R) ^ 2 - z + 1 = 0 := by
  have ez : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := z.mul_inv
  have ew : (w : R) * ((w⁻¹ : Rˣ) : R) = 1 := w.mul_inv
  have e : (z : R) = w := by linear_combination (z : R) * h2 - (w : R) * h1 + ez - ew
  refine ⟨Units.ext e, ?_⟩
  rw [← e] at h2
  linear_combination (-(z : R)) * h2 - ez

/-- **The edge equations of `5₂` for three equal shapes** `X`, with the other two edge parameters `X'` and `X''`: they
hold exactly when the symbol does. -/
theorem fiveTwo_gluing {X X' X'' : Rˣ} (h' : (1 - (X : R)) * X' = 1) (h'' : (X : R) * X'' = X - 1) :
    ((X : R) ^ 2 * X' * X'' ^ 4 = 1 ∧ (X : R) ^ 2 * X' ^ 2 * X'' ^ 2 = 1 ∧ (X : R) ^ 2 * X' ^ 3 = 1) ↔
      (1 - (X : R)) ^ 3 = X ^ 2 := by
  have k : (X : R) * X' * X'' = -1 := by linear_combination (X' : R) * h'' - h'
  constructor
  · rintro ⟨-, -, h3⟩
    have e : (1 - (X : R)) ^ 3 * (X' : R) ^ 3 = 1 := by rw [← mul_pow, h', one_pow]
    linear_combination (-(1 - (X : R)) ^ 3) * h3 + (X : R) ^ 2 * e
  · intro h
    have e : (1 - (X : R)) ^ 3 * (X' : R) ^ 3 = 1 := by rw [← mul_pow, h', one_pow]
    have h3 : (X : R) ^ 2 * (X' : R) ^ 3 = 1 := by rw [← h, e]
    have h2 : (X : R) ^ 2 * (X' : R) ^ 2 * (X'' : R) ^ 2 = 1 := by
      linear_combination ((X : R) * X' * X'' - 1) * k
    refine ⟨?_, h2, h3⟩
    have h4 : (X : R) ^ 4 * (X' : R) ^ 4 * (X'' : R) ^ 4 = 1 := by
      linear_combination ((X : R) ^ 2 * (X' : R) ^ 2 * (X'' : R) ^ 2 + 1) * h2
    linear_combination h4 - (X : R) ^ 2 * X' * X'' ^ 4 * h3

/-! ## The matrix of ones -/

/-- **Every line turns once about every line.** The equations `1 - z i = -∏ z j` force one value `z`, with
`1 - z = -z ^ B` for `B` tiles. -/
theorem ones_form {ι : Type*} [Fintype ι] {z : ι → Rˣ} (h : ∀ i, 1 - (z i : R) = -((∏ j, z j : Rˣ) : R)) (i : ι) :
    (∀ j, z j = z i) ∧ 1 - (z i : R) = -(z i : R) ^ Fintype.card ι := by
  have e : ∀ j, z j = z i := fun j => Units.ext (by linear_combination h i - h j)
  refine ⟨e, ?_⟩
  rw [h i, prod_congr rfl fun j _ => e j, prod_const, card_univ]; push_cast; rfl

/-- For two tiles the matrix of ones is the symbol of `4₁`. -/
theorem ones_two (z : Rˣ) : 1 - (z : R) = -(z : R) ^ 2 ↔ (z : R) ^ 2 - z + 1 = 0 := by
  constructor <;> intro h <;> linear_combination h

/-- For three tiles the matrix of ones is the symbol of `5₂`, in the edge label `z = 1 - X⁻¹`. -/
theorem ones_three {X z : Rˣ} (hz : (X : R) * z = X - 1) :
    1 - (z : R) = -(z : R) ^ 3 ↔ (1 - (X : R)) ^ 3 = X ^ 2 := by
  have k : (X : R) ^ 3 * (1 - z + (z : R) ^ 3) = (X : R) ^ 2 - (1 - X) ^ 3 := by
    linear_combination (-(X : R) ^ 2 + ((X : R) * z) ^ 2 + (X : R) * z * (X - 1) + (X - 1) ^ 2) * hz
  constructor <;> intro h
  · linear_combination (-(X : R) ^ 3) * h + k
  · have h0 : (X : R) ^ 3 * (1 - z + (z : R) ^ 3) = (X : R) ^ 3 * 0 := by rw [k, h]; ring
    linear_combination (X.isUnit.pow 3).mul_left_cancel h0

/-- **The shape of the Whitehead link**: `1 - z = -z w`, `1 - w = -z`. -/
theorem whitehead_form (z w : Rˣ) :
    (1 - (z : R) = -(z * w) ∧ 1 - (w : R) = -z) ↔ ((z : R) ^ 2 = -1 ∧ (w : R) = 1 + z) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination h1 + (z : R) * h2, by linear_combination -h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by rw [h2]; linear_combination h1, by rw [h2]; ring⟩

end MathlibExt.TileIntegral

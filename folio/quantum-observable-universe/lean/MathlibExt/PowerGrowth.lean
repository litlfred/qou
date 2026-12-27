import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Cast.Order.Field

/-!
# The growth estimate of the Gelfond–Schneider method

An inequality between `r`-th powers with exponents `r (2 h + 1)` on the left and `2 h r` on the right bounds `r`.
-/

set_option autoImplicit false

namespace MathlibExt.PowerGrowth

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The constant of the estimate. -/
def bound (h m : ℕ) (d E c w : F) : F :=
  d ^ (1 + 2 * m) * (m : F) ^ m * (4 * m) * (c * (4 * m) * E ^ (1 + 2 * m)) * w *
    ((4 * m) * (c * (4 * m) * E ^ (1 + 2 * m)) * E ^ (1 + 2 * m)) ^ h * (2 * m) ^ (2 * (h + 1) + 1)

private theorem combine {r h m : ℕ} {D d₁ R M Q P X Y w A B : F} (hD : 0 ≤ D) (h1 : D ≤ d₁ ^ r) (hR : 0 ≤ R) (hM : 0 ≤ M) (hQ : 0 ≤ Q) (h2 : Q ≤ P ^ r)
    (hX : 0 ≤ X) (h3 : X ≤ Y ^ r) (hw : 0 ≤ w) (hA : 0 ≤ A) (h4 : A ≤ B ^ r) :
    D * (R ^ r * M ^ (r * m) * (Q * (X * w ^ r))) * A ^ h ≤ (d₁ * (R * M ^ m * (P * (Y * w))) * B ^ h) ^ r := by
  have p1 := hD.trans h1
  have p2 := hQ.trans h2
  have p3 := hX.trans h3
  calc _ ≤ d₁ ^ r * (R ^ r * M ^ (r * m) * (P ^ r * (Y ^ r * w ^ r))) * (B ^ r) ^ h :=
        mul_le_mul (mul_le_mul h1 (mul_le_mul_of_nonneg_left (mul_le_mul h2 (mul_le_mul_of_nonneg_right h3 (by positivity)) (by positivity) p2)
          (by positivity)) (by positivity) p1) (pow_le_pow_left₀ hA h4 h) (by positivity) (by positivity)
    _ = _ := by rw [mul_comm r m, pow_mul, ← pow_mul B, mul_comm r h, pow_mul B]; simp only [← mul_pow]

theorem mul_le_bound {h m q n r : ℕ} (hm : m = 2 * (2 * (h + 1) + 1)) {d E c w y : F} (hd : 1 ≤ d) (hE : 1 ≤ E) (hc : 1 ≤ c) (hw : 1 ≤ w) (hy : 0 < y)
    (hq : 0 < q) (hqq : q * q = 2 * (m * n)) (hqn : q ≤ n) (hnr : n ≤ r)
    (H : y ^ r * ((r : F) / q) ^ (r * m) ≤ d ^ (r + 2 * (q * m)) * ((r : F) ^ r * (m : F) ^ (r * m) * ((q * q : F) * (c * ((q * q : F) *
      (E ^ (n + 2 * (q * m)) * (q : F) ^ n)) * w ^ r))) * ((q * q : F) * (c * ((q * q : F) * (E ^ (n + 2 * (q * m)) * (q : F) ^ n)) *
      (E ^ (r + 2 * (q * m)) * (q : F) ^ r))) ^ h) : y * r ≤ bound h m d E c w := by
  have hr : 1 ≤ r := hq.trans_le (hqn.trans hnr)
  have hr0 : r ≠ 0 := by omega
  have r1 : (1 : F) ≤ r := by exact_mod_cast hr
  have m1 : (1 : F) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
  have q0 : (0 : F) < q := by exact_mod_cast hq
  have q1 : (1 : F) ≤ q := by exact_mod_cast hq
  have hqr : (q : F) ≤ r := by exact_mod_cast hqn.trans hnr
  have hqqF : (q : F) * q ≤ 2 * m * r := by
    have h1 : q * q ≤ 2 * m * r := by rw [hqq, mul_assoc]; exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hnr)
    exact_mod_cast h1
  have hN : 2 * (q * m) ≤ r * (2 * m) := by
    calc 2 * (q * m) = q * (2 * m) := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ (hqn.trans hnr)
  -- the factors as `r`-th powers
  have e1 : ∀ {x : F}, 1 ≤ x → ∀ {k : ℕ}, k ≤ r → x ^ (k + 2 * (q * m)) ≤ (x ^ (1 + 2 * m)) ^ r := fun {x} hx {k} hk => by
    rw [← pow_mul]
    refine pow_le_pow_right₀ hx ?_
    calc k + 2 * (q * m) ≤ r + r * (2 * m) := add_le_add hk hN
      _ = _ := by ring
  have e2 : (q : F) * q ≤ (4 * m) ^ r := by
    have h1 : (r : F) ≤ 2 ^ r := by exact_mod_cast Nat.lt_two_pow_self.le
    have h2 : (2 * m : F) ≤ (2 * m) ^ r := le_self_pow₀ (by linarith) hr0
    calc (q : F) * q ≤ 2 * m * r := hqqF
      _ ≤ (2 * m) ^ r * 2 ^ r := mul_le_mul h2 h1 (by linarith) (by positivity)
      _ = _ := by rw [← mul_pow]; ring
  have e3 : (q : F) ^ n ≤ (r : F) ^ r := (pow_le_pow_left₀ q0.le hqr n).trans (pow_le_pow_right₀ r1 hnr)
  have e4 : (q : F) ^ r ≤ (r : F) ^ r := pow_le_pow_left₀ q0.le hqr r
  have E0 : 0 < E := by linarith
  have c0 : 0 < c := by linarith
  have d0 : 0 < d := by linarith
  have w0 : 0 < w := by linarith
  have r0 : (0 : F) < r := by linarith
  have m0 : (0 : F) < m := by linarith
  set e := E ^ (1 + 2 * m) with he
  have he0 : 0 < e := pow_pos E0 _
  have eX : c * ((q * q : F) * (E ^ (n + 2 * (q * m)) * (q : F) ^ n)) ≤ (c * (4 * m) * e * r) ^ r := by
    calc _ ≤ c ^ r * ((4 * m) ^ r * (e ^ r * (r : F) ^ r)) := by
          refine mul_le_mul (le_self_pow₀ hc hr0) (mul_le_mul e2 (mul_le_mul (e1 hE hnr) e3 (by positivity) (by positivity)) (by positivity) (by positivity))
            (by positivity) (by positivity)
      _ = _ := by simp only [mul_pow]; ring
  set X := c * ((q * q : F) * (E ^ (n + 2 * (q * m)) * (q : F) ^ n)) with hX
  have hX0 : 0 < X := by positivity
  have eA : (q * q : F) * (X * (E ^ (r + 2 * (q * m)) * (q : F) ^ r)) ≤ ((4 * m) * (c * (4 * m) * e) * e * r ^ 2) ^ r := by
    calc _ ≤ (4 * m) ^ r * ((c * (4 * m) * e * r) ^ r * (e ^ r * (r : F) ^ r)) := by
          refine mul_le_mul e2 (mul_le_mul eX (mul_le_mul (e1 hE le_rfl) e4 (by positivity) (by positivity)) (by positivity) (by positivity))
            (by positivity) (by positivity)
      _ = _ := by simp only [← mul_pow]; ring
  have hL : (y * ((r : F) / (2 * m)) ^ (2 * (h + 1) + 1)) ^ r ≤ y ^ r * ((r : F) / q) ^ (r * m) := by
    rw [mul_pow]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [← pow_mul, show r * m = 2 * ((2 * (h + 1) + 1) * r) by rw [hm]; ring, pow_mul ((r : F) / q)]
    refine pow_le_pow_left₀ (by positivity) ?_ _
    rw [div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    calc (r : F) * q ^ 2 = r * (q * q) := by ring
      _ ≤ r * (2 * m * r) := mul_le_mul_of_nonneg_left hqqF r0.le
      _ = _ := by ring
  have key := hL.trans (H.trans (combine (h := h) (m := m) (by positivity) (e1 hd le_rfl) r0.le m0.le (by positivity) e2 hX0.le eX w0.le
    (by positivity) eA))
  have k2 := le_of_pow_le_pow_left₀ hr0 (by positivity) key
  have hrp : (0 : F) < r ^ (2 * (h + 1)) := by positivity
  refine le_of_mul_le_mul_right ?_ hrp
  rw [div_pow, ← mul_div_assoc, div_le_iff₀ (by positivity)] at k2
  calc y * r * r ^ (2 * (h + 1)) = y * (r : F) ^ (2 * (h + 1) + 1) := by ring
    _ ≤ _ := k2
    _ = _ := by rw [bound, ← he]; ring

end MathlibExt.PowerGrowth

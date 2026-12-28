/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Exclusion for nucleons, and the isospins it leaves

**From strands to nucleons.** A strand pair in the `-q⁻¹` channel obeys `a b = -p b a`, `q p = 1`.
* `triple_swap`: two triples of strands, all of the first before all of the second, exchange with
  the factor `-p⁹`.
* `sq_add_of_swap`: if `x² = y² = 0` and `x y = s y x`, then `(x + y)² = (1 + s) y x`.
So at `p = 1` a sum of two triples squares to zero (`sq_add_triples_one`): exclusion passes from
strands to such a composite. In general the square is `(1 - p⁹) y x` (`sq_add_triples`).

**Isospins in one level.** A level has `M` states for each kind of nucleon. With `a` of one kind and
`b` of the other there are `C(M,a) C(M,b)` placements. `mult M a b` is that number minus the number
for `(a + 1, b - 1)`; it is the multiplicity of total isospin `(a - b) / 2` (standard weight count,
not proved here).
* `mult_pos`: it is positive for all `b ≤ a ≤ M`. `mult_eq_zero`: it vanishes for `a > M`.
* `range_iff`: so with `n` nucleons, `2 T` runs up to `min n (2 M - n)`.
* `mult_two`: for `M = 2` two isospins occur for `n = 2` only.
* `forced`: when neutrons fill a level that protons fill in part, and `k` more neutrons lie above, the
  total isospin has one value only.
No energy, no value of `q` and no order of levels enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleonExclusionIsospin

section Composite

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

theorem sq_add_of_swap (s : R) {x y : A} (hx : x * x = 0) (hy : y * y = 0)
    (h : x * y = s • (y * x)) : (x + y) * (x + y) = (1 + s) • (y * x) := by
  rw [add_mul, mul_add, mul_add, hx, hy, h, add_smul, one_smul]; abel

/-- One strand passes three. -/
theorem pass_three (r : R) {a u v w : A} (hu : a * u = r • (u * a)) (hv : a * v = r • (v * a))
    (hw : a * w = r • (w * a)) : a * (u * v * w) = r ^ 3 • (u * v * w * a) := by
  calc a * (u * v * w) = (a * u) * v * w := by simp only [mul_assoc]
    _ = r • (u * (a * v) * w) := by rw [hu]; simp only [smul_mul_assoc, mul_assoc]
    _ = r • r • (u * v * (a * w)) := by
        rw [hv]; simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    _ = r ^ 3 • (u * v * w * a) := by
        rw [hw]; simp only [mul_smul_comm, smul_smul, mul_assoc]; congr 1; ring

/-- Three strands pass three. -/
theorem triple_swap (r : R) {a b c u v w : A}
    (au : a * u = r • (u * a)) (av : a * v = r • (v * a)) (aw : a * w = r • (w * a))
    (bu : b * u = r • (u * b)) (bv : b * v = r • (v * b)) (bw : b * w = r • (w * b))
    (cu : c * u = r • (u * c)) (cv : c * v = r • (v * c)) (cw : c * w = r • (w * c)) :
    (a * b * c) * (u * v * w) = r ^ 9 • ((u * v * w) * (a * b * c)) := by
  have ha := pass_three r au av aw
  have hb := pass_three r bu bv bw
  have hc := pass_three r cu cv cw
  generalize u * v * w = t at ha hb hc ⊢
  calc (a * b * c) * t = a * (b * (c * t)) := by simp only [mul_assoc]
    _ = r ^ 3 • (a * ((b * t) * c)) := by rw [hc]; simp only [mul_smul_comm, mul_assoc]
    _ = r ^ 3 • r ^ 3 • ((a * t) * (b * c)) := by
        rw [hb]; simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    _ = r ^ 9 • (t * (a * b * c)) := by
        rw [ha]; simp only [smul_mul_assoc, smul_smul, mul_assoc]; congr 1; ring

/-- In the `-p` channel the square of a sum of two triples is `(1 - p⁹)` times their product. -/
theorem sq_add_triples (p : R) {x y : A} (hx : x * x = 0) (hy : y * y = 0)
    (h : x * y = (-p) ^ 9 • (y * x)) : (x + y) * (x + y) = (1 - p ^ 9) • (y * x) := by
  rw [sq_add_of_swap _ hx hy h]; congr 1; ring

theorem sq_add_triples_one {x y : A} (hx : x * x = 0) (hy : y * y = 0)
    (h : x * y = (-(1 : R)) ^ 9 • (y * x)) : (x + y) * (x + y) = 0 := by
  rw [sq_add_triples (1 : R) hx hy h]; simp

end Composite

section Count

/-- Placements at `(a, b)` minus placements at `(a + 1, b - 1)`. -/
def mult (M a : ℕ) : ℕ → ℤ
  | 0 => M.choose a
  | b + 1 => M.choose a * M.choose (b + 1) - M.choose (a + 1) * M.choose b

theorem mult_pos {M a b : ℕ} (hba : b ≤ a) (haM : a ≤ M) : 0 < mult M a b := by
  cases b with
  | zero => simpa [mult] using Nat.choose_pos haM
  | succ b =>
    have h1 : M.choose (a + 1) * (a + 1) = M.choose a * (M - a) := Nat.choose_succ_right_eq M a
    have h2 : M.choose (b + 1) * (b + 1) = M.choose b * (M - b) := Nat.choose_succ_right_eq M b
    have hpa : 0 < M.choose a := Nat.choose_pos haM
    have hpb : 0 < M.choose b := Nat.choose_pos (by omega)
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le haM
    obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_le hba
    have s1 : b + 1 + e + d - (b + 1 + e) = d := by omega
    have s2 : b + 1 + e + d - b = 1 + e + d := by omega
    rw [s1] at h1; rw [s2] at h2
    simp only [mult]
    generalize (b + 1 + e + d).choose (b + 1 + e + 1) = X at *
    generalize (b + 1 + e + d).choose (b + 1 + e) = Y at *
    generalize (b + 1 + e + d).choose (b + 1) = U at *
    generalize (b + 1 + e + d).choose b = V at *
    zify at h1 h2 hpa hpb
    have hYV : (0 : ℤ) < Y * V := mul_pos hpa hpb
    have key : ((Y : ℤ) * U - X * V) * ((b + 1) * (b + 1 + e + 1)) =
        Y * V * ((1 + e + d) * (b + 1 + e + 1) - d * (b + 1)) := by
      linear_combination ((Y : ℤ) * (b + 1 + e + 1)) * h2 - ((V : ℤ) * (b + 1)) * h1
    have hpos : (0 : ℤ) < (1 + e + d) * (b + 1 + e + 1) - d * (b + 1) := by
      have : ((1 + e + d) * (b + 1 + e + 1) - d * (b + 1) : ℤ) =
        (1 + e) * (b + 1 + e + 1) + d * (e + 1) := by ring
      rw [this]; positivity
    have hr : (0 : ℤ) < Y * V * ((1 + e + d) * (b + 1 + e + 1) - d * (b + 1)) := mul_pos hYV hpos
    rw [← key] at hr
    exact (mul_pos_iff_of_pos_right (by positivity)).mp hr

theorem mult_eq_zero {M a : ℕ} (b : ℕ) (haM : M < a) : mult M a b = 0 := by
  cases b with
  | zero => simp [mult, Nat.choose_eq_zero_of_lt haM]
  | succ b => simp [mult, Nat.choose_eq_zero_of_lt haM,
      Nat.choose_eq_zero_of_lt (Nat.lt_succ_of_lt haM)]

/-- With `n = a + b` nucleons in the level and `t = a - b` twice the isospin. -/
theorem range_iff (M a b : ℕ) (hba : b ≤ a) :
    0 < mult M a b ↔ (a - b) + (a + b) ≤ 2 * M := by
  constructor
  · intro h
    by_contra hc
    exact absurd (mult_eq_zero (M := M) b (by omega : M < a)) (ne_of_gt h)
  · intro h; exact mult_pos hba (by omega)

/-- Two states of each kind: `n = 2` has isospin 1 and 0, every other `n` one value. -/
theorem mult_two : ∀ a ∈ Finset.range 5, ∀ b ∈ Finset.range 5, b ≤ a →
    (mult 2 a b ≠ 0 ↔ (a, b) ∈ ({(0, 0), (1, 0), (2, 0), (1, 1), (2, 1), (2, 2)} : Finset (ℕ × ℕ))) := by
  decide

/-- Lower level: `M` neutrons and `z` protons. Upper level: `k` neutrons. Twice the isospins `t₁`,
`t₂` obey the bound of `range_iff`, and `t` is at most their sum and at least `N - Z`. -/
theorem forced {M z k t₁ t₂ t : ℕ} (h₁ : t₁ + (M + z) ≤ 2 * M) (h₂ : t₂ ≤ k)
    (hle : t ≤ t₁ + t₂) (hge : M + k ≤ t + z) : t + z = M + k := by omega

end Count

end QOU.Nuclear.NucleonExclusionIsospin

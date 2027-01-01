import MathlibContrib.QSeries.KirillovPentagon
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.FinCases

/-!
# A quantum 2–3 move with two parameters forces them to be equal

Let `a b = l · b a`. The quantum form of the 2–3 move of tetrahedra is the pentagon `E(a) E'(b) = E'(b) D(b a) E(a)`: two tetrahedra on the left, three on the right. We
allow three unrelated numbers: the first factor is the quantum exponential with the parameter `p`, the second with the parameter `r`, and the commutator of `a` and `b` is
`l`. The middle factor can be any series in `b a`.

* `exp_of_pentagon`: **only quantum exponentials with the parameter `l` solve the pentagon.** If any series `f(a)`, `g(b)`, `h(b a)` with constant term `1` solve it, and
  the first coefficients of `f` and `g` are units, then `(1 - l ^ (n + 1)) f_(n+1) = (1 - l) f_1 f_n`, and the same for `g`.
* `shared_parameter`: **if the pentagon holds for the quantum exponentials with the parameters `p` and `r`, then `p = l` and `r = l`**, when `1 - l` is not a zero
  divisor. So `p = r`.
* `pentagon_iff`: the pentagon holds for some middle factor exactly when `p = l` and `r = l`, if all `1 - l ^ (i + 1)` are units.
* `pentagon_of_commute`: if `l = 1`, so that `a` and `b` commute, the pentagon holds for all `p` and `r`. A model in which the two parts commute puts no condition on the
  parameters.
* `mixed_pentagon`: the three statements above together.
* `charge_comm`: on functions on the integers, let `T s t` shift by `s` and multiply by the phase `u ^ (t m)`. Two such operators commute up to the number
  `u ^ (t s' - t' s)`. So they can have a commutator that is not `1` only if the two pairs (shift, phase) are not proportional.

**Why.** The coefficient of `b a ^ n` in the pentagon is a relation between two coefficients of `f` that follow each other. It contains only `l`, not `p` or `r`. The second
coefficient of a quantum exponential knows its parameter.

Everything is over a commutative ring, as formal series in normal order (`QCalculus.KirillovPentagon.qmul`). No number is put in.

-- Ref: [kirillov1995] Kirillov, Dilogarithm identities, Prog. Theor. Phys. Suppl. 118 (1995), §2.5, Theorem I.
-- Ref: [faddeev-kashaev1994] Faddeev, Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994) 427-434.
-/

set_option autoImplicit false

namespace QOU.Core.MixedPentagon

open Finset QCalculus.KirillovPentagon

variable {K : Type*} [CommRing K]

/-- The series `∑ f n · a ^ n`. -/
def inA (f : ℕ → K) : ℕ × ℕ → K := fun kn => if kn.1 = 0 then f kn.2 else 0

/-- The series `∑ g k · b ^ k`. -/
def inB (g : ℕ → K) : ℕ × ℕ → K := fun kn => if kn.2 = 0 then g kn.1 else 0

/-- A series in `b a`: in normal order it has the same power of `b` and of `a` in each term. -/
def inBA (h : ℕ → K) : ℕ × ℕ → K := fun kn => if kn.1 = kn.2 then h kn.1 else 0

/-- **The pentagon** for the series `f(a)`, `g(b)` and `h(b a)`, where `a b = l · b a`. -/
def IsPentagon (l : K) (f g h : ℕ → K) : Prop :=
  qmul l (inA f) (inB g) = qmul l (qmul l (inB g) (inBA h)) (inA f)

/-- The coefficients of the quantum exponential with the parameter `p`. -/
noncomputable def expCoeff (p : K) (n : ℕ) : K := Ring.inverse (poch p n)

theorem left_coeff (l : K) (f g : ℕ → K) (k n : ℕ) : qmul l (inA f) (inB g) (k, n) = l ^ (n * k) * f n * g k := by
  unfold qmul
  rw [sum_eq_single (0, k), sum_eq_single (n, 0)]
  · simp [inA, inB]
  · intro y hy hne
    have : y.2 ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hy; ext <;> simp <;> omega)
    simp [inB, this]
  · intro h; simp at h
  · intro x hx hne
    have : x.1 ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hx; ext <;> simp <;> omega)
    exact sum_eq_zero fun y _ => by simp [inA, this]
  · intro h; simp at h

theorem right_coeff (l : K) (f g h : ℕ → K) (k n : ℕ) : qmul l (qmul l (inB g) (inBA h)) (inA f) (k, n) =
    ∑ y ∈ antidiagonal n, (∑ x ∈ antidiagonal k, g x.1 * if x.2 = y.1 then h x.2 else 0) * f y.2 := by
  rw [qmul_right_a l _ _ fun k n hk => by simp [inA, hk]]
  refine sum_congr rfl fun y _ => ?_
  rw [qmul_left_b l _ _ fun k n hn => by simp [inB, hn]]
  simp [inA, inB, inBA]

/-- **Only quantum exponentials with the parameter of the commutator solve the pentagon.** -/
theorem exp_of_pentagon {l : K} {f g h : ℕ → K} (hf : f 0 = 1) (hg : g 0 = 1) (hh : h 0 = 1) (uf : IsUnit (f 1)) (ug : IsUnit (g 1)) (hp : IsPentagon l f g h) (n : ℕ) :
    (1 - l ^ (n + 1)) * f (n + 1) = (1 - l) * f 1 * f n ∧ (1 - l ^ (n + 1)) * g (n + 1) = (1 - l) * g 1 * g n := by
  have e : ∀ k n, l ^ (n * k) * f n * g k = ∑ y ∈ antidiagonal n, (∑ x ∈ antidiagonal k, g x.1 * if x.2 = y.1 then h x.2 else 0) * f y.2 := fun k n => by
    rw [← left_coeff, hp, right_coeff]
  have inner : ∀ c : ℕ, ∑ x ∈ antidiagonal 1, g x.1 * (if x.2 = c then h x.2 else 0) = (if 1 = c then h 1 else 0) + g 1 * if 0 = c then 1 else 0 := fun c => by
    rw [show antidiagonal 1 = {((0 : ℕ), 1), (1, 0)} from rfl, sum_pair (by decide), hg, hh, one_mul]
  have A : ∀ n, l ^ (n + 1) * f (n + 1) * g 1 = g 1 * f (n + 1) + h 1 * f n := fun n => by
    have := e 1 (n + 1)
    rw [mul_one, Nat.sum_antidiagonal_succ] at this
    simp only [inner] at this
    rw [this]
    congr 1
    · simp
    · rw [sum_eq_single (0, n)]
      · simp
      · rintro ⟨i, j⟩ hy hne
        have hi : i ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hy; ext <;> simp <;> omega)
        simp [hi]
      · intro h; simp at h
  have B : ∀ k, l ^ (k + 1) * f 1 * g (k + 1) = g (k + 1) * f 1 + g k * h 1 := fun k => by
    have := e (k + 1) 1
    rw [one_mul] at this
    rw [this, show antidiagonal 1 = {((0 : ℕ), 1), (1, 0)} from rfl, sum_pair (by decide), Nat.sum_antidiagonal_succ', Nat.sum_antidiagonal_succ']
    have z : ∀ c : ℕ, c ≤ 1 → ∑ x ∈ antidiagonal k, g x.1 * (if x.2 + 1 = c then h (x.2 + 1) else 0) = if c = 1 then g k * h 1 else 0 := fun c hc => by
      rw [sum_eq_single (k, 0)]
      · rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hc with rfl | rfl <;> simp
      · rintro ⟨i, j⟩ hy hne
        have hj : j ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hy; ext <;> simp <;> omega)
        rw [ite_eq_right (by omega), mul_zero]
      · intro h; simp at h
    simp only [z 0 (by omega), z 1 le_rfl]
    simp [hf, hh]
  have A0 := A 0
  have B0 := B 0
  rw [zero_add, pow_one] at A0 B0
  rw [hf] at A0
  rw [hg] at B0
  exact ⟨ug.mul_right_cancel (by linear_combination f n * A0 - A n), uf.mul_right_cancel (by linear_combination g n * B0 - B n)⟩

/-- A quantum exponential that satisfies the recursion for `l` has the parameter `l`. -/
theorem eq_of_recursion {l p : K} (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) (hl : ∀ x : K, (1 - l) * x = 0 → x = 0)
    (h : (1 - l ^ 2) * expCoeff p 2 = (1 - l) * expCoeff p 1 * expCoeff p 1) : p = l := by
  have e1 : poch p 1 * expCoeff p 1 = 1 := Ring.mul_inverse_cancel _ (poch_isUnit p hp 1)
  have e2 : poch p 2 * expCoeff p 2 = 1 := Ring.mul_inverse_cancel _ (poch_isUnit p hp 2)
  have p1 : poch p 1 = 1 - p := by simp [poch]
  have p2 : poch p 2 = (1 - p) * (1 - p ^ 2) := by simp [poch, prod_range_succ]
  rw [p1] at e1
  rw [p2] at e2
  have u : IsUnit (1 - p) := by simpa using hp 0
  refine (sub_eq_zero.1 (hl _ (u.mul_right_cancel ?_))).symm
  linear_combination (1 - p) ^ 2 * (1 - p ^ 2) * h - (1 - p) * (1 - l ^ 2) * e2 + (1 - l) * (1 - p ^ 2) * ((1 - p) * expCoeff p 1 + 1) * e1

theorem expCoeff_zero (p : K) : expCoeff p 0 = 1 := by simp [expCoeff, poch]

theorem isUnit_expCoeff {p : K} (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) (n : ℕ) : IsUnit (expCoeff p n) := (poch_isUnit p hp n).ringInverse

/-- **A quantum 2–3 move with two parameters forces them to be equal.** Let the pentagon hold for the quantum exponentials with the parameters `p` and `r`, with any middle
factor. If `1 - l` is not a zero divisor, both parameters are the commutator `l`. -/
theorem shared_parameter {l p r : K} (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) (hr : ∀ i : ℕ, IsUnit (1 - r ^ (i + 1))) (hl : ∀ x : K, (1 - l) * x = 0 → x = 0)
    {h : ℕ → K} (hh : h 0 = 1) (H : IsPentagon l (expCoeff p) (expCoeff r) h) : p = l ∧ r = l := by
  obtain ⟨a, b⟩ := exp_of_pentagon (expCoeff_zero p) (expCoeff_zero r) hh (isUnit_expCoeff hp 1) (isUnit_expCoeff hr 1) H 1
  exact ⟨eq_of_recursion hp hl a, eq_of_recursion hr hl b⟩

/-- **The pentagon for two parameters holds exactly when both are the commutator.** -/
theorem pentagon_iff {l p r : K} (ul : ∀ i : ℕ, IsUnit (1 - l ^ (i + 1))) (hp : ∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) (hr : ∀ i : ℕ, IsUnit (1 - r ^ (i + 1))) :
    (∃ h : ℕ → K, h 0 = 1 ∧ IsPentagon l (expCoeff p) (expCoeff r) h) ↔ p = l ∧ r = l := by
  constructor
  · rintro ⟨h, hh, H⟩
    refine shared_parameter hp hr (fun x hx => ?_) hh H
    have u : IsUnit (1 - l) := by simpa using ul 0
    exact u.mul_right_eq_zero.1 hx
  · rintro ⟨rfl, rfl⟩
    refine ⟨fun j => (-1) ^ j * r ^ (j.choose 2) * Ring.inverse (poch r j), by simp [poch], ?_⟩
    have := (kirillov_theorem_I r ul).1
    rw [eSeries_a, eSeries_b, eSeries_neg_ba] at this
    exact this

/-- **If the two arguments commute, the pentagon puts no condition on the parameters.** -/
theorem pentagon_of_commute (f g : ℕ → K) : IsPentagon 1 f g fun j => if j = 0 then 1 else 0 := by
  funext ⟨k, n⟩
  rw [left_coeff, right_coeff, sum_eq_single (0, n), sum_eq_single (k, 0)]
  · simp [mul_comm]
  · rintro ⟨i, j⟩ hx hne
    have hj : j ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hx; ext <;> simp <;> omega)
    simp [hj]
  · intro h; simp at h
  · rintro ⟨i, j⟩ hy hne
    have hi : i ≠ 0 := fun h0 => hne (by rw [mem_antidiagonal] at hy; ext <;> simp <;> omega)
    rw [sum_eq_zero, zero_mul]
    rintro ⟨c, d⟩ -
    by_cases hd : d = i
    · simp [hd, hi]
    · simp [hd]
  · intro h; simp at h

/-- **The pentagon fixes the parameters of its factors.**

1. If series with constant term `1` and with units as first coefficients solve the pentagon for `a b = l · b a`, then their coefficients satisfy the recursion of the quantum
exponential with the parameter `l`.
2. The pentagon holds for the quantum exponentials with the parameters `p` and `r` and some middle factor exactly when `p = l` and `r = l`.
3. If `l = 1`, the pentagon holds for any two series. -/
theorem mixed_pentagon :
    (∀ (l : K) (f g h : ℕ → K), f 0 = 1 → g 0 = 1 → h 0 = 1 → IsUnit (f 1) → IsUnit (g 1) → IsPentagon l f g h →
      ∀ n, (1 - l ^ (n + 1)) * f (n + 1) = (1 - l) * f 1 * f n ∧ (1 - l ^ (n + 1)) * g (n + 1) = (1 - l) * g 1 * g n) ∧
    (∀ l p r : K, (∀ i : ℕ, IsUnit (1 - l ^ (i + 1))) → (∀ i : ℕ, IsUnit (1 - p ^ (i + 1))) → (∀ i : ℕ, IsUnit (1 - r ^ (i + 1))) →
      ((∃ h : ℕ → K, h 0 = 1 ∧ IsPentagon l (expCoeff p) (expCoeff r) h) ↔ p = l ∧ r = l)) ∧
    ∀ f g : ℕ → K, IsPentagon 1 f g fun j => if j = 0 then 1 else 0 :=
  ⟨fun _ _ _ _ hf hg hh uf ug hp n => exp_of_pentagon hf hg hh uf ug hp n, fun _ _ _ ul hp hr => pentagon_iff ul hp hr, pentagon_of_commute⟩

/-- The operator that raises the charge by `s` and multiplies by the phase `u ^ (t m)` at the charge `m`. -/
def shiftPhase (u : Kˣ) (s t : ℤ) (f : ℤ → K) : ℤ → K := fun m => ((u ^ (t * m) : Kˣ) : K) * f (m - s)

/-- **Two operators of shift and phase commute up to a power of `u`**, and the exponent is the determinant of the two pairs (shift, phase). -/
theorem charge_comm (u : Kˣ) (s t s' t' : ℤ) (f : ℤ → K) :
    shiftPhase u s t (shiftPhase u s' t' f) = fun m => ((u ^ (t * s' - t' * s) : Kˣ) : K) * shiftPhase u s' t' (shiftPhase u s t f) m := by
  funext m
  simp only [shiftPhase]
  rw [show m - s' - s = m - s - s' by ring, ← mul_assoc, ← mul_assoc, ← mul_assoc]
  congr 1
  rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, ← zpow_add]
  congr 2
  ring

end QOU.Core.MixedPentagon

import MathlibExt.LowestTermRecurrence
import Mathlib.Tactic.LinearCombination

/-!
# Lowest terms of the normalised `q`-Racah recurrence coefficients

Step 1 of `docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md`. In the base `b = X`,
depth `n`, `N = n + 1`, row `y < n`, `m = n − y ≥ 1`, the normalised coefficients of the
`q`-Racah recurrence at `α = β = γ = δ = b^(−N)` are

* `c = X^(2m+1) (1 − X^y)² (1 − X^(m+1))² (1 − X^(2m)) / ((1 − X^(2m+2)) (1 − X^m)² (1 − X^(m+N))²)`,
* `P = 1 + c − (1 − X^x − X^(2N−1−x) + X^(2N−1)) W`, with
  `W = (1 − X^(2m+1)) (1 − X^(2m)) / ((1 − X^m)² (1 − X^(m+N))²)`.

The division is by elements `inv k` with `(1 − X^k) · inv k = 1`, which exist in `ℤ⟦X⟧`.
We prove the lowest terms that `LowestTerm.CoeffLeads` asks for. (That these are the
normalised Askey–Wilson coefficients `C/A` and `(A + C + μ)/A` is an identity of rational
functions, checked by computer algebra in independent symbols; see the audit.)
-/

namespace MathlibExt.QRacahLeads

open MathlibExt.LowestTerm

variable {A : Type*} [CommRing A] {X : A} (inv : ℕ → A)

theorem inv_lead (hinv : ∀ k, 1 ≤ k → (1 - X ^ k) * inv k = 1) {k : ℕ} (hk : 1 ≤ k) :
    HasLead X (inv k) 0 1 := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  refine ⟨X ^ j * inv (j + 1), ?_⟩
  have h := hinv (j + 1) hk
  push_cast
  linear_combination h

theorem one_sub_lead {k : ℕ} (hk : 1 ≤ k) : HasLead X (1 - X ^ k) 0 1 := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  exact ⟨-X ^ j, by push_cast; ring⟩

theorem pow_lead (k : ℕ) : HasLead X (X ^ k) k 1 := ⟨0, by push_cast; ring⟩

/-- `W`. -/
def W (m N : ℕ) : A :=
  (1 - X ^ (2 * m + 1)) * (1 - X ^ (2 * m)) * inv m * inv m * inv (m + N) * inv (m + N)

/-- The normalised `c`. -/
def cc (y m N : ℕ) : A :=
  X ^ (2 * m + 1) * (1 - X ^ y) * (1 - X ^ y) * (1 - X ^ (m + 1)) * (1 - X ^ (m + 1)) *
    (1 - X ^ (2 * m)) * inv (2 * m + 2) * inv m * inv m * inv (m + N) * inv (m + N)

/-- The normalised `P`. -/
def PP (x y m N : ℕ) : A :=
  1 + cc (X := X) inv y m N -
    (1 - X ^ x - X ^ (2 * N - 1 - x) + X ^ (2 * N - 1)) * W (X := X) inv m N

variable (hinv : ∀ k, 1 ≤ k → (1 - X ^ k) * inv k = 1)
include hinv

theorem W_lead {m N : ℕ} (hm : 1 ≤ m) : HasLead X (W (X := X) inv m N) 0 1 := by
  unfold W
  have := ((((((one_sub_lead (X := X) (k := 2 * m + 1) (by omega)).mul
    (one_sub_lead (X := X) (k := 2 * m) (by omega))).mul (inv_lead inv hinv hm)).mul
    (inv_lead inv hinv hm)).mul (inv_lead inv hinv (k := m + N) (by omega))).mul
    (inv_lead inv hinv (k := m + N) (by omega)))
  simpa using this

theorem W_sub_one_lead {m N : ℕ} (hm : 1 ≤ m) (hN : m + 1 ≤ N) :
    HasLead X (W (X := X) inv m N - 1) m 2 := by
  obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  obtain ⟨N', rfl⟩ : ∃ N', N = N' + 1 := ⟨N - 1, by omega⟩
  set a := inv (m' + 1) with ha
  set d := inv (m' + 1 + (N' + 1)) with hd
  have h1 : (1 - X ^ (m' + 1)) * a = 1 := hinv _ (by omega)
  have h2 : (1 - X ^ (m' + 1 + (N' + 1))) * d = 1 := hinv _ (by omega)
  -- numerator  (1 − X^(2m+1))(1 − X^(2m)) − (1 − X^m)²(1 − X^(m+N))²  =  X^m (2 + X g)
  set g : A := -2 * X ^ m' - X ^ (m' + 1) + X ^ (3 * m' + 3) + 2 * X ^ N' -
      X ^ (m' + 2 * N' + 2) - 4 * X ^ (m' + N' + 1) + 2 * X ^ (2 * m' + 2 * N' + 3) +
      2 * X ^ (2 * m' + N' + 2) - X ^ (3 * m' + 2 * N' + 4) with hg
  have hnum : (1 - X ^ (2 * (m' + 1) + 1)) * (1 - X ^ (2 * (m' + 1))) -
      (1 - X ^ (m' + 1)) ^ 2 * (1 - X ^ (m' + 1 + (N' + 1))) ^ 2 =
      X ^ (m' + 1) * (2 + X * g) := by
    rw [hg]; ring
  have hfac : W (X := X) inv (m' + 1) (N' + 1) - 1 =
      ((1 - X ^ (2 * (m' + 1) + 1)) * (1 - X ^ (2 * (m' + 1))) -
        (1 - X ^ (m' + 1)) ^ 2 * (1 - X ^ (m' + 1 + (N' + 1))) ^ 2) * (a * a * d * d) := by
    unfold W
    rw [← ha, ← hd]
    linear_combination ((1 - X ^ (m' + 1)) * a + 1) * ((1 - X ^ (m' + 1 + (N' + 1))) * d) ^ 2 * h1 +
      ((1 - X ^ (m' + 1 + (N' + 1))) * d + 1) * h2
  rw [hfac, hnum]
  have hu : HasLead X (a * a * d * d) 0 1 := by
    have := (((inv_lead inv hinv (k := m' + 1) (by omega)).mul
      (inv_lead inv hinv (k := m' + 1) (by omega))).mul
      (inv_lead inv hinv (k := m' + 1 + (N' + 1)) (by omega))).mul
      (inv_lead inv hinv (k := m' + 1 + (N' + 1)) (by omega))
    simpa [← ha, ← hd] using this
  have hx : HasLead X (X ^ (m' + 1) * (2 + X * g)) (m' + 1) 2 := ⟨g, by push_cast; ring⟩
  simpa using hx.mul hu

theorem cc_lead {y m N : ℕ} (hy : 1 ≤ y) (hm : 1 ≤ m) :
    HasLead X (cc (X := X) inv y m N) (2 * m + 1) 1 := by
  unfold cc
  have := (((((((((((pow_lead (X := X) (2 * m + 1)).mul (one_sub_lead (X := X) hy)).mul
    (one_sub_lead (X := X) hy)).mul (one_sub_lead (X := X) (k := m + 1) (by omega))).mul
    (one_sub_lead (X := X) (k := m + 1) (by omega))).mul
    (one_sub_lead (X := X) (k := 2 * m) (by omega))).mul
    (inv_lead inv hinv (k := 2 * m + 2) (by omega))).mul (inv_lead inv hinv hm)).mul
    (inv_lead inv hinv hm)).mul (inv_lead inv hinv (k := m + N) (by omega))).mul
    (inv_lead inv hinv (k := m + N) (by omega)))
  simpa using this

omit hinv in
theorem PP_split (x y m N : ℕ) :
    PP (X := X) inv x y m N =
      (-(W (X := X) inv m N - 1) + X ^ x * W (X := X) inv m N) + cc (X := X) inv y m N +
        X ^ (2 * N - 1 - x) * W (X := X) inv m N + -(X ^ (2 * N - 1) * W (X := X) inv m N) := by
  unfold PP; ring

/-- The three cases for the lowest term of `P`, at depth `n`, row `y < n`. -/
theorem PP_lead {n x y : ℕ} (hx : x ≤ n) (hyn : y < n) :
    (x < n - y → HasLead X (PP (X := X) inv x y (n - y) (n + 1)) x 1) ∧
    (x = n - y → HasLead X (PP (X := X) inv x y (n - y) (n + 1)) (n - y) (-1)) ∧
    (n - y < x → HasLead X (PP (X := X) inv x y (n - y) (n + 1)) (n - y) (-2)) := by
  have hm : 1 ≤ n - y := by omega
  have T1 := (W_sub_one_lead inv hinv (N := n + 1) hm (by omega)).neg
  have T3 := (pow_lead (X := X) x).mul (W_lead inv hinv (m := n - y) (N := n + 1) hm)
  obtain ⟨d, T2⟩ : ∃ d, HasLead X (cc (X := X) inv y (n - y) (n + 1)) (2 * (n - y) + 1) d := by
    rcases Nat.eq_zero_or_pos y with rfl | hy1
    · refine ⟨0, 0, ?_⟩
      unfold cc; simp
    · exact ⟨1, cc_lead inv hinv hy1 hm⟩
  have T4 := (pow_lead (X := X) (2 * (n + 1) - 1 - x)).mul
    (W_lead inv hinv (m := n - y) (N := n + 1) hm)
  have T5 := ((pow_lead (X := X) (2 * (n + 1) - 1)).mul
    (W_lead inv hinv (m := n - y) (N := n + 1) hm)).neg
  simp only [add_zero, mul_one] at T3 T4 T5
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [PP_split, add_comm (-(W inv (n - y) (n + 1) - 1)) _]
    have R := ((T1.add_lt T2 (by omega)).add_lt T4 (by omega)).add_lt T5 (by omega)
    have := T3.add_lt R (by omega)
    convert this using 1; ring
  · subst h
    rw [PP_split]
    have := (((T1.add_eq T3).add_lt T2 (by omega)).add_lt T4 (by omega)).add_lt T5 (by omega)
    exact this.congr_coeff (by norm_num)
  · rw [PP_split]
    exact (((T1.add_lt T3 h).add_lt T2 (by omega)).add_lt T4 (by omega)).add_lt T5 (by omega)

/-- The hypotheses of `LowestTerm.entry_lead` hold for the normalised `q`-Racah coefficients. -/
theorem coeffLeads (n x : ℕ) (hx : x ≤ n) :
    CoeffLeads (X := X) n x (fun y => PP (X := X) inv x y (n - y) (n + 1))
      (fun y => cc (X := X) inv y (n - y) (n + 1)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro y hy h
    exact (PP_lead inv hinv hx hy).1 h
  · intro y hy h
    exact (PP_lead inv hinv hx hy).2.1 h
  · intro y hy h
    exact (PP_lead inv hinv hx hy).2.2 h
  · intro y hy1 hy
    exact cc_lead inv hinv hy1 (by omega)

/-- Steps 1 and 2 together: every `q`-Racah entry `R_y(μ(x))` at depth `n`, defined by the
normalised recurrence, has lowest term `(−1)^t X^(xy − T(t))`, `t = x + y − n`. -/
theorem qRacah_entry_lead (n x : ℕ) (hx : x ≤ n) (R : ℕ → A) (h0 : R 0 = 1)
    (h1 : R 1 = PP (X := X) inv x 0 n (n + 1))
    (hrec : ∀ y, R (y + 2) = PP (X := X) inv x (y + 1) (n - (y + 1)) (n + 1) * R (y + 1) -
      cc (X := X) inv (y + 1) (n - (y + 1)) (n + 1) * R y) :
    ∀ y, y ≤ n → HasLead X (R y) (ex n x y) (sgn n x y) :=
  entry_lead n x hx _ _ R (coeffLeads inv hinv n x hx) h0 h1 hrec

end MathlibExt.QRacahLeads

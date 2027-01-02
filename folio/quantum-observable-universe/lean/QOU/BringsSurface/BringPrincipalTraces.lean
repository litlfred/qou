/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.BringLengthSpectrum

/-!
# The traces of the congruence subgroup of level `√5`

Let `O = ℤ[φ]⟨e, i, j, k⟩` be the order of `BringLengthSpectrum`, with `φ² = φ + 1` and `√5 = 2φ − 1`. An element is given by the integers
`m`, `n`, its coordinates being `m l + n l φ` in the basis `e, i, j, k`.

* `norm_one_iff`: the reduced norm is 1 exactly when `nrdA = 1` and `nrdB = 0`. So the norm is 1 at both real places.
* `conj_trace_le`: for reduced norm 1 the conjugate trace `t′` satisfies `t′² ≤ 4`, and `t′² = 4` only for `±1`. The reason is that the norm
  form is positive definite at the conjugate place.
* `principal_trace_mod`: if `γ = s + √5 μ` with `s = ±1` and `μ ∈ O` has reduced norm 1, then its trace is `M + N φ` with `5 ∣ N` and
  `M ≡ 2 s (mod 5)`.
* `principal_traces`: such a `γ` is `1` or `−1`, or `|tr γ|` is `2 + 5φ` or `3 + 5φ` or larger than 20. In particular `|tr γ| > 2`, so the
  group contains no elliptic and no parabolic element.

Everything holds over an ordered commutative ring with a positive root of `r² = 5`. An order is needed for the statement.

-- Ref: [clark-voight2019] P. L. Clark, J. Voight, Algebraic curves uniformized by congruence subgroups of triangle groups, Trans. AMS 371 (2019).
-- Ref: [takeuchi1977] K. Takeuchi, Arithmetic triangle groups, J. Math. Soc. Japan 29 (1977).
-/

set_option autoImplicit false

namespace QOU.BringLengthSpectrum

/-- `x² = 5 y²` has only the solution 0 in integers. -/
theorem eq_zero_of_sq_eq_five {x y : ℤ} (h : x ^ 2 = 5 * y ^ 2) : y = 0 := by
  by_contra hy
  have h5 : Prime (5 : ℤ) := by norm_num
  have h1 := congrArg (emultiplicity 5) h
  have hx : x ≠ 0 := by rintro rfl; exact hy (by simpa using h.symm)
  rw [emultiplicity_pow h5, emultiplicity_mul h5, emultiplicity_pow h5,
    (Int.finiteMultiplicity_iff.2 ⟨by norm_num, hx⟩).emultiplicity_eq_multiplicity,
    (Int.finiteMultiplicity_iff.2 ⟨by norm_num, hy⟩).emultiplicity_eq_multiplicity,
    (Int.finiteMultiplicity_iff.2 ⟨by norm_num, by norm_num⟩ : FiniteMultiplicity (5 : ℤ) 5).emultiplicity_eq_multiplicity,
    multiplicity_self] at h1
  all_goals first | (norm_cast at h1; omega) | exact Int.finiteMultiplicity_iff.2 ⟨by norm_num, by norm_num⟩

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `1` and `φ` are linearly independent over the integers. -/
theorem coeffs_eq_zero {r φ : K} (hr : r ^ 2 = 5) (hφ : 2 * φ = 1 + r) {a b : ℤ} (h : (a : K) + b * φ = 0) : a = 0 ∧ b = 0 := by
  have h1 : (2 * a + b) ^ 2 = 5 * b ^ 2 := by
    have : ((2 * a + b : ℤ) : K) ^ 2 = 5 * (b : K) ^ 2 := by
      push_cast
      linear_combination (2 * (2 * (a : K) + b - b * r)) * h - (b * (2 * (a : K) + b - b * r)) * hφ + (b : K) ^ 2 * hr
    exact_mod_cast this
  have hb := eq_zero_of_sq_eq_five h1
  subst hb
  exact ⟨by simpa using h, rfl⟩

theorem phi_sq {r φ : K} (hr : r ^ 2 = 5) (hφ : 2 * φ = 1 + r) : φ ^ 2 = φ + 1 := by
  have h : (4 : K) * (φ ^ 2 - φ - 1) = 0 := by linear_combination (2 * φ + r - 1) * hφ + hr
  linarith [(mul_eq_zero.1 h).resolve_left (by norm_num)]

/-- The doubled coordinates of `γ` in the basis `1, i, j, k`, for the integers `m`, `n`, at the place that sends `φ` to `f`. -/
def dbl (f : K) (m n : Fin 4 → ℤ) : Fin 4 → K :=
  let x : Fin 4 → K := fun l => m l + n l * f
  ![x 0, x 0 + 2 * x 1, f * x 0 + 2 * x 2, f * x 0 + 2 * x 3]

/-- `4 nrd γ`. -/
def nrd4 (f : K) (m n : Fin 4 → ℤ) : K := nrd f (dbl f m n 0) (dbl f m n 1) (dbl f m n 2) (dbl f m n 3)

/-- **The reduced norm is 1 exactly when its two integer coefficients are 1 and 0.** -/
theorem norm_one_iff {r φ : K} (hr : r ^ 2 = 5) (hφ : 2 * φ = 1 + r) (m n : Fin 4 → ℤ) :
    nrd4 φ m n = 4 ↔ nrdA (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) = 1 ∧ nrdB (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) = 0 := by
  have h := nrd_eq_coeffs φ (phi_sq hr hφ) (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3)
  have hA : nrdA (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) =
      ((nrdA (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) : ℤ) : K) := by simp [nrdA]
  have hB : nrdB (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) =
      ((nrdB (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) : ℤ) : K) := by simp [nrdB]
  rw [hA, hB] at h
  have h' : nrd4 φ m n = _ := h
  rw [h']
  constructor
  · intro h1
    have h2 := coeffs_eq_zero hr hφ (a := nrdA (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) - 1)
      (b := nrdB (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3)) (by push_cast; linarith)
    exact ⟨by omega, h2.2⟩
  · rintro ⟨h1, h2⟩
    rw [h1, h2]; push_cast; ring

/-- The conjugate root of `r² = 5`. -/
theorem norm_one_conj {r φ : K} (hr : r ^ 2 = 5) (hφ : 2 * φ = 1 + r) {m n : Fin 4 → ℤ} (h : nrd4 φ m n = 4) : nrd4 (1 - φ) m n = 4 :=
  (norm_one_iff (r := -r) (by rw [neg_sq, hr]) (by linear_combination -hφ) m n).2 ((norm_one_iff hr hφ m n).1 h)

/-- **The conjugate trace is small.** At the conjugate place the norm form is positive definite. -/
theorem conj_trace_le {r φ : K} (hr : r ^ 2 = 5) (hr0 : 0 < r) (hφ : 2 * φ = 1 + r) {m n : Fin 4 → ℤ} (h : nrd4 φ m n = 4) :
    ((m 0 : K) + n 0 * (1 - φ)) ^ 2 ≤ 4 ∧
      (((m 0 : K) + n 0 * (1 - φ)) ^ 2 = 4 → dbl (1 - φ) m n 1 = 0 ∧ dbl (1 - φ) m n 2 = 0 ∧ dbl (1 - φ) m n 3 = 0) := by
  have h1 := norm_one_conj hr hφ h
  have hf : 0 < φ - 1 := by nlinarith
  have h2 : ((m 0 : K) + n 0 * (1 - φ)) ^ 2 + dbl (1 - φ) m n 1 ^ 2 + (φ - 1) * dbl (1 - φ) m n 2 ^ 2 + (φ - 1) * dbl (1 - φ) m n 3 ^ 2 = 4 := by
    rw [← h1, nrd4, nrd, show dbl (1 - φ) m n 0 = (m 0 : K) + n 0 * (1 - φ) from rfl]; ring
  have p1 := sq_nonneg (dbl (1 - φ) m n 1)
  have p2 := mul_nonneg hf.le (sq_nonneg (dbl (1 - φ) m n 2))
  have p3 := mul_nonneg hf.le (sq_nonneg (dbl (1 - φ) m n 3))
  refine ⟨by linarith, fun h4 => ⟨?_, ?_, ?_⟩⟩
  · exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
  · exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 (by linarith : (φ - 1) * dbl (1 - φ) m n 2 ^ 2 = 0)).resolve_left hf.ne')
  · exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 (by linarith : (φ - 1) * dbl (1 - φ) m n 3 ^ 2 = 0)).resolve_left hf.ne')

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The doubled coordinates have integer coefficients along `1` and `f`, and these are the same at both places. -/
theorem dbl_coeffs (m n : Fin 4 → ℤ) : ∃ P Q : Fin 4 → ℤ, P 0 = m 0 ∧ Q 0 = n 0 ∧
    ∀ f : K, f ^ 2 = f + 1 → ∀ l, dbl f m n l = P l + Q l * f :=
  ⟨![m 0, m 0 + 2 * m 1, n 0 + 2 * m 2, n 0 + 2 * m 3], ![n 0, n 0 + 2 * n 1, m 0 + n 0 + 2 * n 2, m 0 + n 0 + 2 * n 3], rfl, rfl,
    fun f hf l => by
      fin_cases l <;> simp [dbl]
      · ring
      · linear_combination (n 0 : K) * hf
      · linear_combination (n 0 : K) * hf⟩

/-- An element of reduced norm 1 with conjugate trace `2` or `−2` is `1` or `−1`. -/
theorem eq_sign_of_conj_trace {r φ : K} (hr : r ^ 2 = 5) (hr0 : 0 < r) (hφ : 2 * φ = 1 + r) {m n : Fin 4 → ℤ} (h : nrd4 φ m n = 4)
    (h4 : ((m 0 : K) + n 0 * (1 - φ)) ^ 2 = 4) : ∃ e : ℤ, e ^ 2 = 1 ∧ dbl φ m n = ![2 * (e : K), 0, 0, 0] := by
  have hr' : (-r) ^ 2 = 5 := by rw [neg_sq, hr]
  have hφ' : 2 * (1 - φ) = 1 + -r := by linear_combination -hφ
  obtain ⟨P, Q, hP, hQ, hPQ⟩ := dbl_coeffs (K := K) m n
  obtain ⟨h1, h2, h3⟩ := (conj_trace_le hr hr0 hφ h).2 h4
  have key : ∀ l, dbl (1 - φ) m n l = 0 → dbl φ m n l = 0 := fun l hl => by
    rw [hPQ _ (phi_sq hr' hφ')] at hl
    obtain ⟨a, b⟩ := coeffs_eq_zero hr' hφ' hl
    rw [hPQ _ (phi_sq hr hφ), a, b]; simp
  have h0 : ∃ e : ℤ, e ^ 2 = 1 ∧ m 0 = 2 * e ∧ n 0 = 0 := by
    have : ((m 0 : K) + n 0 * (1 - φ) - 2) * ((m 0 : K) + n 0 * (1 - φ) + 2) = 0 := by linear_combination h4
    rcases mul_eq_zero.1 this with h5 | h5
    · obtain ⟨a, b⟩ := coeffs_eq_zero hr' hφ' (a := m 0 - 2) (b := n 0) (by push_cast; linear_combination h5)
      exact ⟨1, by norm_num, by omega, b⟩
    · obtain ⟨a, b⟩ := coeffs_eq_zero hr' hφ' (a := m 0 + 2) (b := n 0) (by push_cast; linear_combination h5)
      exact ⟨-1, by norm_num, by omega, b⟩
  obtain ⟨e, he, hm, hn⟩ := h0
  refine ⟨e, he, funext fun l => ?_⟩
  fin_cases l
  · show (m 0 : K) + n 0 * φ = 2 * e
    rw [hm, hn]; push_cast; ring
  · exact key 1 h1
  · exact key 2 h2
  · exact key 3 h3

/-- The integer coordinates of `s + √5 μ`, with `√5 = 2φ − 1`: `1 = 2e − i − φ j − φ k`, and `√5 (m + n φ) = (2n − m) + (2m + n) φ`. -/
def congM (s : ℤ) (m n : Fin 4 → ℤ) : Fin 4 → ℤ := ![2 * s + (2 * n 0 - m 0), -s + (2 * n 1 - m 1), 2 * n 2 - m 2, 2 * n 3 - m 3]

/-- The coordinates of `s + √5 μ` along `φ`. -/
def congN (s : ℤ) (m n : Fin 4 → ℤ) : Fin 4 → ℤ := ![2 * m 0 + n 0, 2 * m 1 + n 1, -s + (2 * m 2 + n 2), -s + (2 * m 3 + n 3)]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `congM`, `congN` are the coordinates of `s + √5 μ`. -/
theorem dbl_cong {f : K} (hf : f ^ 2 = f + 1) (s : ℤ) (m n : Fin 4 → ℤ) :
    dbl f (congM s m n) (congN s m n) = fun l => (![2 * s, 0, 0, 0] : Fin 4 → K) l + (2 * f - 1) * dbl f m n l := by
  funext l
  fin_cases l <;> simp [dbl, congM, congN]
  · linear_combination (-2 * (n 0 : K)) * hf
  · linear_combination (-2 * (n 0 : K) - 4 * n 1) * hf
  · linear_combination (-2 * f * n 0 - 4 * n 2) * hf
  · linear_combination (-2 * f * n 0 - 4 * n 3) * hf

/-- **The trace modulo 5.** An element `s + √5 μ` of reduced norm 1, with `s = ±1` and `μ ∈ O`, has the trace `M + N φ` with `5 ∣ N` and
`M ≡ 2 s (mod 5)`. -/
theorem principal_trace_mod {r φ : K} (hr : r ^ 2 = 5) (hφ : 2 * φ = 1 + r) {s : ℤ} (hs : s ^ 2 = 1) {m n : Fin 4 → ℤ}
    (h : nrd4 φ (congM s m n) (congN s m n) = 4) : (5 : ℤ) ∣ congN s m n 0 ∧ (5 : ℤ) ∣ congM s m n 0 - 2 * s := by
  have hf := phi_sq hr hφ
  have h5 : (2 * φ - 1) ^ 2 = 5 := r_sq φ hf
  have hc := nrd_eq_coeffs φ hf (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3)
  set A : ℤ := nrdA (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) with hA
  set B : ℤ := nrdB (m 0) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) with hB
  have hA' : nrdA (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) = (A : K) := by simp [hA, nrdA]
  have hB' : nrdB (m 0 : K) (m 1) (m 2) (m 3) (n 0) (n 1) (n 2) (n 3) = (B : K) := by simp [hB, nrdB]
  rw [hA', hB'] at hc
  have hc' : nrd φ (dbl φ m n 0) (dbl φ m n 1) (dbl φ m n 2) (dbl φ m n 3) = 4 * (A + B * φ) := hc
  have hsK : (s : K) ^ 2 = 1 := by exact_mod_cast hs
  have e0 : dbl φ (congM s m n) (congN s m n) 0 = 2 * s + (2 * φ - 1) * dbl φ m n 0 := congrFun (dbl_cong hf s m n) 0
  have e1 : dbl φ (congM s m n) (congN s m n) 1 = 0 + (2 * φ - 1) * dbl φ m n 1 := congrFun (dbl_cong hf s m n) 1
  have e2 : dbl φ (congM s m n) (congN s m n) 2 = 0 + (2 * φ - 1) * dbl φ m n 2 := congrFun (dbl_cong hf s m n) 2
  have e3 : dbl φ (congM s m n) (congN s m n) 3 = 0 + (2 * φ - 1) * dbl φ m n 3 := congrFun (dbl_cong hf s m n) 3
  rw [nrd4, e0, e1, e2, e3] at h
  -- `4 + 4 s √5 x₀ + 5 · 4 nrd μ = 4`
  have h1 : (4 : K) * (s * ((2 * φ - 1) * dbl φ m n 0) + 5 * (A + B * φ)) = 0 := by
    rw [nrd] at h hc'
    linear_combination h - 4 * hsK - 5 * hc' - (dbl φ m n 0 ^ 2 + dbl φ m n 1 ^ 2 - φ * dbl φ m n 2 ^ 2 - φ * dbl φ m n 3 ^ 2) * h5
  have h2 := (mul_eq_zero.1 h1).resolve_left (by norm_num)
  have h3 : ((congM s m n 0 - 2 * s + 5 * s * A : ℤ) : K) + ((congN s m n 0 + 5 * s * B : ℤ) : K) * φ = 0 := by
    have e : (congM s m n 0 : K) + congN s m n 0 * φ = 2 * s + (2 * φ - 1) * dbl φ m n 0 := congrFun (dbl_cong hf s m n) 0
    push_cast
    linear_combination e + (s : K) * h2 - ((2 * φ - 1) * dbl φ m n 0) * hsK
  obtain ⟨h4, h5'⟩ := coeffs_eq_zero hr hφ h3
  exact ⟨⟨-(s * B), by linarith⟩, ⟨-(s * A), by linarith⟩⟩

/-- **The traces of the congruence subgroup of level `√5`.** An element `s + √5 μ` of reduced norm 1, with `s = ±1` and `μ ∈ O`, is `1` or
`−1`, or its trace `t` satisfies: `t` or `−t` is `2 + 5φ` or `3 + 5φ` or larger than 20. -/
theorem principal_traces {r φ : K} (hr : r ^ 2 = 5) (hr0 : 0 < r) (hφ : 2 * φ = 1 + r) {s : ℤ} (hs : s ^ 2 = 1) {m n : Fin 4 → ℤ}
    (h : nrd4 φ (congM s m n) (congN s m n) = 4) :
    (∃ e : ℤ, e ^ 2 = 1 ∧ dbl φ (congM s m n) (congN s m n) = ![2 * (e : K), 0, 0, 0]) ∨
      ∃ e : ℤ, e ^ 2 = 1 ∧ (e * dbl φ (congM s m n) (congN s m n) 0 = 2 + 5 * φ ∨
        e * dbl φ (congM s m n) (congN s m n) 0 = 3 + 5 * φ ∨ 20 < e * dbl φ (congM s m n) (congN s m n) 0) := by
  obtain ⟨h1, h2⟩ := principal_trace_mod hr hφ hs h
  set M := congM s m n with hM
  set N := congN s m n with hN
  obtain ⟨h3, -⟩ := conj_trace_le hr hr0 hφ h
  rcases h3.eq_or_lt with h4 | h4
  · exact .inl (eq_sign_of_conj_trace hr hr0 hφ h h4)
  right
  have hs' : s = 1 ∨ s = -1 := mul_self_eq_one_iff.1 (by rw [← sq, hs])
  have hlo : -2 < (M 0 : K) + N 0 * (1 - φ) := by nlinarith
  have hhi : (M 0 : K) + N 0 * (1 - φ) < 2 := by nlinarith
  have h0 : dbl φ M N 0 = (M 0 : K) + N 0 * φ := rfl
  rw [h0]
  rcases lt_or_ge 2 ((M 0 : K) + N 0 * φ) with h5 | h5
  · refine ⟨1, by norm_num, ?_⟩
    rcases systole_trace_min r φ hr hr0 hφ (M 0) (N 0) h1 (by omega) h5 hlo hhi with ⟨a, b⟩ | ⟨a, b⟩ | h6
    · left; rw [a, b]; push_cast; ring
    · right; left; rw [a, b]; push_cast; ring
    · right; right; push_cast; linarith
  rcases lt_or_ge ((M 0 : K) + N 0 * φ) (-2) with h6 | h6
  · refine ⟨-1, by norm_num, ?_⟩
    rcases systole_trace_min r φ hr hr0 hφ (-M 0) (-N 0) (by omega) (by omega) (by push_cast; linarith) (by push_cast; linarith)
      (by push_cast; linarith) with ⟨a, b⟩ | ⟨a, b⟩ | h7
    · left; rw [show M 0 = -2 by omega, show N 0 = -5 by omega]; push_cast; ring
    · right; left; rw [show M 0 = -3 by omega, show N 0 = -5 by omega]; push_cast; ring
    · right; right; push_cast at h7 ⊢; linarith
  -- a trace between `−2` and `2` would be a rational integer that is `±2` modulo 5
  exfalso
  have hr2 : 2 < r := by nlinarith
  have h7 : (N 0 : K) * r = (M 0 : K) + N 0 * φ - ((M 0 : K) + N 0 * (1 - φ)) := by linear_combination -(N 0 : K) * hφ
  have h8 : (N 0 : K) * r < 4 := by linarith
  have h9 : -4 < (N 0 : K) * r := by linarith
  have ha : (N 0 : K) < 2 := by nlinarith
  have hb : (-2 : K) < N 0 := by nlinarith
  have ha' : N 0 < 2 := by exact_mod_cast ha
  have hb' : -2 < N 0 := by exact_mod_cast hb
  have hN0 : N 0 = 0 := by omega
  rw [hN0] at hlo hhi
  have hc : (M 0 : K) < 2 := by simpa using hhi
  have hd : (-2 : K) < M 0 := by simpa using hlo
  have hc' : M 0 < 2 := by exact_mod_cast hc
  have hd' : -2 < M 0 := by exact_mod_cast hd
  omega

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Both smallest traces occur: `1 + √5 μ` has reduced norm 1 and trace `2 + 5φ` for one `μ ∈ O`, and trace `−(3 + 5φ)` for another. -/
theorem principal_traces_attained {f : K} (hf : f ^ 2 = f + 1) :
    (∃ m n : Fin 4 → ℤ, nrd4 f (congM 1 m n) (congN 1 m n) = 4 ∧ dbl f (congM 1 m n) (congN 1 m n) 0 = 2 + 5 * f) ∧
      ∃ m n : Fin 4 → ℤ, nrd4 f (congM 1 m n) (congN 1 m n) = 4 ∧ dbl f (congM 1 m n) (congN 1 m n) 0 = -(3 + 5 * f) := by
  refine ⟨⟨![2, -1, -1, 0], ![1, -1, -2, -1], ?_, ?_⟩, ⟨![-1, 0, 1, 2], ![-3, 1, 1, 2], ?_, ?_⟩⟩
  · simp only [nrd4, nrd, dbl, congM, congN]; simp
    linear_combination (-50 * f ^ 3 + 50 * f ^ 2 + 32 * f - 4) * hf
  · simp [dbl, congM, congN]
  · simp [nrd4, nrd, dbl, congM, congN]
    linear_combination (-50 * f ^ 3 + 30 * f ^ 2 - 10 * f - 6) * hf
  · simp [dbl, congM, congN]; ring

/-- **The trace conditions behind the length spectrum of Bring's surface**, over any linearly
ordered commutative ring with a positive root `r` of `r² = 5` and `2 φ = 1 + r`. In the order of the
page: Takeuchi's quantity and its two signs (T), the trace of `s + r μ` (C5), no trace `≡ 1 (mod 2)`
(C2), the short list of traces (S), the two attained traces (W), and the traces of the congruence
subgroup (P). -/
theorem bring_length_spectrum_traces {r φ : K} (hr : r ^ 2 = 5) (hr0 : 0 < r) (hφ : 2 * φ = 1 + r) :
    ((∀ {R : Type*} [CommRing R] (ρ c₄ c₅ : R), 2 * c₄ ^ 2 = 1 → 4 * c₅ = 1 + ρ → ρ ^ 2 = 5 →
        16 * ((0 : R) ^ 2 + c₄ ^ 2 + c₅ ^ 2 + 2 * 0 * c₄ * c₅ - 1) = 2 * (ρ - 1)) ∧
      0 < r - 1 ∧ -r - 1 < 0) ∧
    (∀ s m0 m1 m2 m3 : K, s ^ 2 = 1 → nrd φ (s + r * m0) (r * m1) (r * m2) (r * m3) = 1 →
      2 * (s + r * m0) = 2 * s - 5 * s * nrd φ m0 m1 m2 m3) ∧
    (∀ m n : Fin 4 → ℤ, nrd4 φ m n = 4 → ¬ ((m 0 : ZMod 2) = 1 ∧ (n 0 : ZMod 2) = 0)) ∧
    (∀ m n : ℤ, 5 ∣ n → (m % 5 = 2 ∨ m % 5 = 3) → 2 < (m : K) + n * φ →
      -2 < (m : K) + n * (1 - φ) → (m : K) + n * (1 - φ) < 2 →
        (m = 2 ∧ n = 5) ∨ (m = 3 ∧ n = 5) ∨ 20 < (m : K) + n * φ) ∧
    ((∃ m n : Fin 4 → ℤ, nrd4 φ (congM 1 m n) (congN 1 m n) = 4 ∧
        dbl φ (congM 1 m n) (congN 1 m n) 0 = 2 + 5 * φ) ∧
      ∃ m n : Fin 4 → ℤ, nrd4 φ (congM 1 m n) (congN 1 m n) = 4 ∧
        dbl φ (congM 1 m n) (congN 1 m n) 0 = -(3 + 5 * φ)) ∧
    ∀ s : ℤ, s ^ 2 = 1 → ∀ m n : Fin 4 → ℤ,
      -- `congM`, `congN` are the coordinates of `s + r μ`, for `μ` with coordinates `m`, `n`
      (dbl φ (congM s m n) (congN s m n) =
        fun l => (![2 * s, 0, 0, 0] : Fin 4 → K) l + (2 * φ - 1) * dbl φ m n l) ∧
      (nrd4 φ (congM s m n) (congN s m n) = 4 →
        (∃ e : ℤ, e ^ 2 = 1 ∧ dbl φ (congM s m n) (congN s m n) = ![2 * (e : K), 0, 0, 0]) ∨
          ∃ e : ℤ, e ^ 2 = 1 ∧ (e * dbl φ (congM s m n) (congN s m n) 0 = 2 + 5 * φ ∨
            e * dbl φ (congM s m n) (congN s m n) 0 = 3 + 5 * φ ∨
              20 < e * dbl φ (congM s m n) (congN s m n) 0)) :=
  ⟨⟨fun ρ c₄ c₅ h4 h5 h => takeuchi_lambda_eq ρ c₄ c₅ h4 h5 h, takeuchi_signs r hr hr0⟩,
    fun s m0 m1 m2 m3 hs h => trace_congr_five φ s r m0 m1 m2 m3 hs hr h,
    fun m n h => trace_ne_one_mod_two _ _ _ _ _ _ _ _ ((norm_one_iff hr hφ m n).1 h).1
      ((norm_one_iff hr hφ m n).1 h).2,
    fun m n hn hm h1 h2 h3 => systole_trace_min r φ hr hr0 hφ m n hn hm h1 h2 h3,
    principal_traces_attained (phi_sq hr hφ),
    fun s hs m n => ⟨dbl_cong (phi_sq hr hφ) s m n, principal_traces hr hr0 hφ hs⟩⟩

end QOU.BringLengthSpectrum

import QOU.Observations.CoulombRadialLadder

/-!
# QOU.Observations.DiracCoulombStates — the relativistic levels from the Dirac pair

`QOU.Core.DiracCoulombLevelReduction` reduces the Dirac level formula to the first-order radial
pair and to the ladder `E α = p N` (hypothesis H2). Here H2 is proved. The pair is

  `r y₀′ = −κ y₀ + α y₁ + (E + 1) r y₁`,   `r y₁′ = −α y₀ + κ y₁ − (E − 1) r y₀`

(units `m c² = 1`), and a bound state is `y_i = r^ν e^{−pr} P_i(r)` with `P₀, P₁` polynomials.
`r d/dr` acts as `CoulombRadialLadder.theta ν p` on the polynomial factor.

* `rate_sq`: the top coefficients force `p² = 1 − E²`;
* `indicial`: the lowest coefficients force `ν² = κ² − α²`;
* `dirac_ladder`: the two top orders force `p (n + ν) = E α`;
* `dirac_level`: so `E² (N² + α²) = N²`, `N = n + ν`, the Dirac–Sommerfeld level formula;
* `diracPair_states`: for `n ≥ 1` and either sign of `κ` there is an explicit state, built from
  the Laguerre polynomial `lag ν p n`;
* `ground_kappa`: for `n = 0` the state forces `α p = −(κ + ν)(E + 1)`, so over an ordered ring
  `κ < 0` (`ground_kappa_neg`): the sign `κ > 0` is missing at `n = 0`.

The radial pair itself, that is the Coulomb potential in the Dirac operator, is the only input.
Everything is over a commutative ring; no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.DiracCoulombStates

open Polynomial QOU.Observations.CoulombRadialLadder

variable {R : Type*} [CommRing R]

/-- The radial Dirac–Coulomb pair on `y_i = r^ν e^{−pr} P_i`. -/
structure DiracPair (ν p κ α E : R) (P₀ P₁ : R[X]) : Prop where
  fst : theta ν p P₀ = -C κ * P₀ + C α * P₁ + C (E + 1) * X * P₁
  snd : theta ν p P₁ = -C α * P₀ + C κ * P₁ - C (E - 1) * X * P₀

section Coefficients

variable {ν p κ α E : R} {P₀ P₁ : R[X]}

theorem DiracPair.coeff_zero_fst (h : DiracPair ν p κ α E P₀ P₁) :
    (ν + κ) * P₀.coeff 0 = α * P₁.coeff 0 := by
  have := congrArg (coeff · 0) h.fst
  have e : theta ν p P₀ = X * derivative P₀ + C ν * P₀ - C p * (X * P₀) := by rw [theta]; ring
  have e' : -C κ * P₀ + C α * P₁ + C (E + 1) * X * P₁
      = C (-κ) * P₀ + C α * P₁ + C (E + 1) * (X * P₁) := by rw [C_neg]; ring
  simp only [e, e', coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero] at this
  linear_combination this

theorem DiracPair.coeff_zero_snd (h : DiracPair ν p κ α E P₀ P₁) :
    (ν - κ) * P₁.coeff 0 = -α * P₀.coeff 0 := by
  have := congrArg (coeff · 0) h.snd
  have e : theta ν p P₁ = X * derivative P₁ + C ν * P₁ - C p * (X * P₁) := by rw [theta]; ring
  have e' : -C α * P₀ + C κ * P₁ - C (E - 1) * X * P₀
      = C (-α) * P₀ + C κ * P₁ - C (E - 1) * (X * P₀) := by rw [C_neg]; ring
  simp only [e, e', coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero] at this
  linear_combination this

theorem DiracPair.coeff_succ_fst (h : DiracPair ν p κ α E P₀ P₁) (k : ℕ) :
    (k + 1 + ν + κ) * P₀.coeff (k + 1) - p * P₀.coeff k
      = α * P₁.coeff (k + 1) + (E + 1) * P₁.coeff k := by
  have := congrArg (coeff · (k + 1)) h.fst
  have e : theta ν p P₀ = X * derivative P₀ + C ν * P₀ - C p * (X * P₀) := by rw [theta]; ring
  have e' : -C κ * P₀ + C α * P₁ + C (E + 1) * X * P₁
      = C (-κ) * P₀ + C α * P₁ + C (E + 1) * (X * P₁) := by rw [C_neg]; ring
  simp only [e, e', coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative] at this
  linear_combination this

theorem DiracPair.coeff_succ_snd (h : DiracPair ν p κ α E P₀ P₁) (k : ℕ) :
    (k + 1 + ν - κ) * P₁.coeff (k + 1) - p * P₁.coeff k
      = -α * P₀.coeff (k + 1) - (E - 1) * P₀.coeff k := by
  have := congrArg (coeff · (k + 1)) h.snd
  have e : theta ν p P₁ = X * derivative P₁ + C ν * P₁ - C p * (X * P₁) := by rw [theta]; ring
  have e' : -C α * P₀ + C κ * P₁ - C (E - 1) * X * P₀
      = C (-α) * P₀ + C κ * P₁ - C (E - 1) * (X * P₀) := by rw [C_neg]; ring
  simp only [e, e', coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative] at this
  linear_combination this

/-- **The exponent.** The lowest coefficients force `ν² = κ² − α²`. -/
theorem indicial (h : DiracPair ν p κ α E P₀ P₁) (h0 : P₀.coeff 0 ∈ nonZeroDivisors R) :
    ν ^ 2 = κ ^ 2 - α ^ 2 := by
  have h1 := h.coeff_zero_fst
  have h2 := h.coeff_zero_snd
  have : (ν ^ 2 - (κ ^ 2 - α ^ 2)) * P₀.coeff 0 = 0 := by
    linear_combination (ν - κ) * h1 + α * h2
  exact sub_eq_zero.1 ((mul_right_mem_nonZeroDivisors_eq_zero_iff h0).1 this)

variable {n : ℕ}

/-- The two relations between the top coefficients. -/
theorem top (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ n) (h₁ : P₁.natDegree ≤ n) :
    -(p * P₀.coeff n) = (E + 1) * P₁.coeff n ∧ p * P₁.coeff n = (E - 1) * P₀.coeff n := by
  have a := h.coeff_succ_fst n
  have b := h.coeff_succ_snd n
  rw [coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_of_le h₀),
    coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_of_le h₁)] at a b
  exact ⟨by linear_combination a, by linear_combination -b⟩

/-- **The rate.** The top coefficients force `p² = 1 − E²`. -/
theorem rate_sq (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ n) (h₁ : P₁.natDegree ≤ n)
    (hl : P₀.coeff n ∈ nonZeroDivisors R) : E ^ 2 + p ^ 2 = 1 := by
  obtain ⟨a, b⟩ := top h h₀ h₁
  have : (E ^ 2 + p ^ 2 - 1) * P₀.coeff n = 0 := by
    linear_combination (-p) * a - (E + 1) * b
  exact sub_eq_zero.1 ((mul_right_mem_nonZeroDivisors_eq_zero_iff hl).1 this)

/-- The two orders below the top, combined so that the unknown coefficients drop out. -/
theorem next_order (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ n)
    (h₁ : P₁.natDegree ≤ n) (hE : E ^ 2 + p ^ 2 = 1) :
    (E - 1) * ((n + ν + κ) * P₀.coeff n - α * P₁.coeff n)
      + p * ((n + ν - κ) * P₁.coeff n + α * P₀.coeff n) = 0 := by
  rcases n with _ | k
  · have a := h.coeff_zero_fst
    have b := h.coeff_zero_snd
    push_cast
    linear_combination (E - 1) * a + p * b
  · have a := h.coeff_succ_fst k
    have b := h.coeff_succ_snd k
    push_cast
    linear_combination (E - 1) * a + p * b + P₁.coeff k * hE

/-- **The ladder** `p (n + ν) = E α` (hypothesis H2 of `DiracCoulombLevelReduction`, proved), when
`2`, `p` and the top coefficient of `P₀` are not zero divisors. -/
theorem dirac_ladder (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ n)
    (h₁ : P₁.natDegree ≤ n) (h2 : (2 : R) ∈ nonZeroDivisors R) (hp : p ∈ nonZeroDivisors R)
    (hl : P₀.coeff n ∈ nonZeroDivisors R) : E * α = p * (n + ν) := by
  obtain ⟨a, b⟩ := top h h₀ h₁
  have hE := rate_sq h h₀ h₁ hl
  have c := next_order h h₀ h₁ hE
  have hreg : 2 * (p * p) * P₀.coeff n ∈ nonZeroDivisors R :=
    mul_mem (mul_mem h2 (mul_mem hp hp)) hl
  have : (2 * (p * p) * P₀.coeff n) * (E * α - p * (n + ν)) = 0 := by
    linear_combination (E + 1) * p * c - (E + 1) * (p * (n + ν - κ) - α * (E - 1)) * b
      + (α * (E - 1) - 2 * p * (n + ν)) * P₀.coeff n * hE
  exact sub_eq_zero.1 ((mul_left_mem_nonZeroDivisors_eq_zero_iff hreg).1 this)

/-- **The Dirac–Sommerfeld levels**, from the radial pair alone: `E² (N² + α²) = N²` with
`N = n + ν` and `ν² = κ² − α²`. -/
theorem dirac_level (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ n)
    (h₁ : P₁.natDegree ≤ n) (h2 : (2 : R) ∈ nonZeroDivisors R) (hp : p ∈ nonZeroDivisors R)
    (hl : P₀.coeff n ∈ nonZeroDivisors R) (h0 : P₀.coeff 0 ∈ nonZeroDivisors R) :
    ν ^ 2 = κ ^ 2 - α ^ 2 ∧ E ^ 2 * ((n + ν) ^ 2 + α ^ 2) = (n + ν) ^ 2 := by
  have hE := rate_sq h h₀ h₁ hl
  have hL := dirac_ladder h h₀ h₁ h2 hp hl
  exact ⟨indicial h h0, by
    linear_combination (n + ν) ^ 2 * hE + (E * α + p * (n + ν)) * hL⟩

/-- At `n = 0` the pair forces `α p = −(κ + ν)(E + 1)`. -/
theorem ground_kappa (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ 0)
    (h₁ : P₁.natDegree ≤ 0) (hl : P₀.coeff 0 ∈ nonZeroDivisors R) :
    α * p = -((κ + ν) * (E + 1)) := by
  obtain ⟨a, _⟩ := top h h₀ h₁
  have b := h.coeff_zero_fst
  have : (α * p + (κ + ν) * (E + 1)) * P₀.coeff 0 = 0 := by
    linear_combination (-α) * a + (E + 1) * b
  linear_combination (mul_right_mem_nonZeroDivisors_eq_zero_iff hl).1 this

end Coefficients

/-- At `n = 0` only `κ < 0` occurs (`α, p, E > 0`, `ν ≥ 0`). -/
theorem ground_kappa_neg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {ν p κ α E : K} {P₀ P₁ : K[X]} (h : DiracPair ν p κ α E P₀ P₁) (h₀ : P₀.natDegree ≤ 0)
    (h₁ : P₁.natDegree ≤ 0) (hl : P₀.coeff 0 ≠ 0) (hα : 0 < α) (hp : 0 < p) (hE : 0 < E)
    (hν : 0 ≤ ν) : κ < 0 := by
  have := ground_kappa h h₀ h₁ (mem_nonZeroDivisors_of_ne_zero hl)
  by_contra hk
  have h1 : 0 < α * p := mul_pos hα hp
  have h2 : 0 ≤ (κ + ν) * (E + 1) :=
    mul_nonneg (add_nonneg (not_lt.1 hk) hν) (by linarith)
  linarith

/-- The first component of the explicit state. -/
noncomputable def state₀ (ν p κ α E : R) (n : ℕ) : R[X] :=
  C ((κ - ν) * (ν - E * κ)) * lag ν p n
    + C α * (C ν * derivative (lag ν p n) + C (p * n) * lag ν p n)

/-- The second component of the explicit state. -/
noncomputable def state₁ (ν p κ α E : R) (n : ℕ) : R[X] :=
  C (α * (ν - E * κ)) * lag ν p n
    + C (κ - ν) * (C ν * derivative (lag ν p n) + C (p * n) * lag ν p n)

/-- **Existence.** On the ladder, `state₀`, `state₁` solve the radial Dirac–Coulomb pair. -/
theorem diracPair_states {ν p κ α E : R} (n : ℕ) (hν : ν ^ 2 = κ ^ 2 - α ^ 2)
    (hE : E ^ 2 + p ^ 2 = 1) (hL : E * α = p * (n + ν)) :
    DiracPair ν p κ α E (state₀ ν p κ α E n) (state₁ ν p κ α E n) := by
  have o := lag_ode ν p n
  have hν' := congrArg (C : R → R[X]) hν
  have hE' := congrArg (C : R → R[X]) hE
  have hL' := congrArg (C : R → R[X]) hL
  simp only [C_mul, C_add, C_sub, C_pow, C_1, map_natCast] at o hν' hE' hL'
  constructor
  · simp only [theta, state₀, state₁, derivative_add, derivative_mul, derivative_C, derivative_sub,
      derivative_natCast, C_mul, C_sub, C_add, C_1, map_natCast]
    linear_combination C α * C ν * o
      + (X * lag ν p n * (-(C E * C p)) + X * derivative (lag ν p n) * C E
        + lag ν p n * (C E * C κ - C ν)) * hν'
      + X * lag ν p n * (C α * C ν) * hE'
      + (X * lag ν p n * ((C E + 1) * (C κ - C ν) + C α * C p)
        - X * derivative (lag ν p n) * C α) * hL'
  · simp only [theta, state₀, state₁, derivative_add, derivative_mul, derivative_C, derivative_sub,
      derivative_natCast, C_mul, C_sub, C_1, map_natCast]
    linear_combination (C κ - C ν) * C ν * o
      + (X * lag ν p n * (C E ^ 2 - C E) + lag ν p n * ((n : R[X]) * C p)
        + derivative (lag ν p n) * C ν) * hν'
      + X * lag ν p n * ((C κ - C ν) * C ν) * hE'
      + (X * lag ν p n * (C α - C E * C α + (C κ - C ν) * C p)
        - X * derivative (lag ν p n) * (C κ - C ν)) * hL'

theorem coeff_top_state₀ (ν p κ α E : R) (n : ℕ) :
    (state₀ ν p κ α E n).coeff n
      = ((κ - ν) * (ν - E * κ) + α * (p * n)) * (-(2 * p)) ^ n := by
  simp only [state₀, coeff_add, coeff_C_mul, coeff_derivative, coeff_top_lag, coeff_lag,
    lagCoeff_eq_zero ν p (Nat.lt_succ_self n)]
  ring

theorem coeff_top_state₁ (ν p κ α E : R) (n : ℕ) :
    (state₁ ν p κ α E n).coeff n
      = (α * (ν - E * κ) + (κ - ν) * (p * n)) * (-(2 * p)) ^ n := by
  simp only [state₁, coeff_add, coeff_C_mul, coeff_derivative, coeff_top_lag, coeff_lag,
    lagCoeff_eq_zero ν p (Nat.lt_succ_self n)]
  ring

/-- For `n ≥ 1` the explicit state is not zero, for either sign of `κ`: both signs of `κ` occur at
every `n ≥ 1`. -/
theorem states_ne_zero [IsDomain R] [CharZero R] {ν p κ α E : R} {n : ℕ} (hn : n ≠ 0)
    (hν : ν ^ 2 = κ ^ 2 - α ^ 2) (hν0 : ν ≠ 0) (hp : p ≠ 0) (hα : α ≠ 0) :
    state₀ ν p κ α E n ≠ 0 ∨ state₁ ν p κ α E n ≠ 0 := by
  by_contra hc
  push_neg at hc
  have h2' : (2 : R) ≠ 0 := by exact_mod_cast two_ne_zero (α := ℕ)
  have hpow : (-(2 * p)) ^ n ≠ 0 := pow_ne_zero _ (neg_ne_zero.2 (mul_ne_zero h2' hp))
  have a := coeff_top_state₀ ν p κ α E n
  have b := coeff_top_state₁ ν p κ α E n
  rw [hc.1, coeff_zero] at a
  rw [hc.2, coeff_zero] at b
  have a' := (mul_eq_zero.1 a.symm).resolve_right hpow
  have b' := (mul_eq_zero.1 b.symm).resolve_right hpow
  have hpn : p * n ≠ 0 := mul_ne_zero hp (Nat.cast_ne_zero.2 hn)
  have h1 : (α ^ 2 - (κ - ν) ^ 2) * (p * n) = 0 := by
    linear_combination α * a' - (κ - ν) * b'
  have h2 : 2 * ν * (κ - ν) = 0 := by
    linear_combination (mul_eq_zero.1 h1).resolve_right hpn - hν
  have h3 : κ - ν = 0 := (mul_eq_zero.1 h2).resolve_left (mul_ne_zero h2' hν0)
  have h4 : α ^ 2 = 0 := by linear_combination (κ + ν) * h3 + hν
  exact hα (pow_eq_zero_iff (two_ne_zero (α := ℕ)) |>.1 h4)

end QOU.Observations.DiracCoulombStates

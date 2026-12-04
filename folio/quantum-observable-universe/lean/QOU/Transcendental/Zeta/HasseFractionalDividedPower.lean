import QOU.Transcendental.Zeta.HasseConvergence
import MathlibExt.HasseDividedPower
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# The Hasse terms as moments of a divided power of complex index

Archimedean step: T1 QOU.Transcendental.Zeta.HasseFractionalDividedPower.indexContinuation_unique

The Hasse–Sondow term `Δ_n(s) = Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s}` is the `n`-th moment of a
divided power:
`Δ_n(s) = ∫₀¹ u^n γ_{s−1}(ℓ(u)) du`, with `ℓ(u) = −log(1 − u)` and `γ_a(x) = x^a/Γ(a+1)`
(`delta_eq_integral_dividedPower`). The factor `u^n` is the Newton ideal `(t^n)`.

At natural index everything is algebra (`MathlibExt.HasseDividedPower`):
`γ_m(ℓ) = Σ_N c(N,m) u^N/N!` with `c` the Stirling numbers of the first kind, the integral is
`u^N ↦ 1/(N+1)`, and `Δ_n(1) = 1/(n+1)`. On the coefficient side `Δ_n(−m) = φ_n(m)
= (−1)^n n! S(m+1, n+1)` (`delta_neg_nat`).

**The only analytic step is continuing the index of `γ_a` from `ℕ` to `ℂ`.**
* `dividedPower_natCast`: at `a = m ∈ ℕ`, `γ_m(x) = x^m/m!`.
* `dividedPower_mul`: the divided-power law `γ_a γ_b = C(a+b, a) γ_{a+b}` for complex `a, b`,
  with `C(a+b, a) = Γ(a+b+1)/(Γ(a+1)Γ(b+1))` (`cbinom`), which equals `Nat.choose` at
  natural index (`cbinom_natCast`) and is `1/((a+b+1) B(a+1, b+1))` (`cbinom_mul_beta`).
* `indexContinuation_unique`: the continuation is forced. Bohr–Mollerup (proved in Mathlib,
  `Real.eq_Gamma_of_log_convex`): a positive log-convex `f` on `(0, ∞)` with `f(y+1) = y f(y)`
  and `f(1) = 1` is `Γ`. So the only log-convex interpolation of the factorials, and hence of
  the divided-power denominators, is `Γ`.

**Ramanujan's master theorem, Hasse instance** (`ramanujan_hasse`). With
`F_n(t) = e^{−t}(1 − e^{−t})^n = Σ_N φ_n(N) (−t)^N/N!` (`MathlibExt.HasseDividedPower.coeff_F`),
`∫₀^∞ t^{s−1} F_n(t) dt = Γ(s) φ̃_n(−s)` where `φ̃_n(z) = Σ_k (−1)^k C(n,k)(k+1)^z` is the
finite exponential sum extending `φ_n`. The Γ-integral evaluates the coefficient sequence at the
index `−s`. Proved here directly: `F_n` is a finite sum of exponentials and each
`e^{−(k+1)t}` gives `Γ(s)(k+1)^{−s}`. The general theorem (Hardy, *Ramanujan*, ch. XI) is the
named statement `RamanujanMasterTheorem`, not proved here; the growth hypothesis in it is the
Carlson-type condition of `QOU.Transcendental.Zeta.CarlsonReduction`.

Sorry-free, no new axioms.
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower

open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- The divided power of complex index `γ_a(x) = x^a/Γ(a+1)`. -/
noncomputable def dividedPower (a : ℂ) (x : ℝ) : ℂ := (x : ℂ) ^ a / Gamma (a + 1)

/-- At natural index the divided power is `x^m/m!`. -/
theorem dividedPower_natCast (m : ℕ) (x : ℝ) :
    dividedPower m x = (x : ℂ) ^ m / (m.factorial : ℂ) := by
  rw [dividedPower, cpow_natCast, Gamma_nat_eq_factorial]

/-- The complex binomial coefficient `C(a+b, a) = Γ(a+b+1)/(Γ(a+1)Γ(b+1))`. -/
noncomputable def cbinom (a b : ℂ) : ℂ := Gamma (a + b + 1) / (Gamma (a + 1) * Gamma (b + 1))

theorem cbinom_natCast (a b : ℕ) : cbinom a b = ((a + b).choose a : ℂ) := by
  rw [cbinom, show (a : ℂ) + b + 1 = ((a + b : ℕ) : ℂ) + 1 by push_cast; ring,
    Gamma_nat_eq_factorial, Gamma_nat_eq_factorial, Gamma_nat_eq_factorial]
  have h := Nat.choose_mul_factorial_mul_factorial (Nat.le_add_right a b)
  rw [Nat.add_sub_cancel_left] at h
  have ha : (a.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos a).ne'
  have hb : (b.factorial : ℂ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos b).ne'
  rw [div_eq_iff (mul_ne_zero ha hb)]
  rw [← h]; push_cast; ring

/-- **The divided-power law at complex index**: `γ_a(x) γ_b(x) = C(a+b, a) γ_{a+b}(x)` for
`x > 0` and `Re a, Re b, Re (a+b) > −1`. -/
theorem dividedPower_mul {a b : ℂ} (ha : -1 < a.re) (hb : -1 < b.re) (hab : -1 < (a + b).re)
    {x : ℝ} (hx : 0 < x) :
    dividedPower a x * dividedPower b x = cbinom a b * dividedPower (a + b) x := by
  have hga : Gamma (a + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp; linarith)
  have hgb : Gamma (b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp; linarith)
  have hgab : Gamma (a + b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp at hab ⊢; linarith)
  have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  rw [dividedPower, dividedPower, dividedPower, cbinom, cpow_add _ _ hx0]
  field_simp

/-- **`C(a+b, a) = 1/((a+b+1) B(a+1, b+1))`**, Euler's Beta integral. -/
theorem cbinom_mul_beta {a b : ℂ} (ha : -1 < a.re) (hb : -1 < b.re) (hab : -1 < (a + b).re) :
    cbinom a b * ((a + b + 1) * betaIntegral (a + 1) (b + 1)) = 1 := by
  have h1 : 0 < (a + 1).re := by simp; linarith
  have h2 : 0 < (b + 1).re := by simp; linarith
  have hga : Gamma (a + 1) ≠ 0 := Gamma_ne_zero_of_re_pos h1
  have hgb : Gamma (b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos h2
  have hgab : Gamma (a + b + 1) ≠ 0 := Gamma_ne_zero_of_re_pos (by simp at hab ⊢; linarith)
  have hB := Gamma_mul_Gamma_eq_betaIntegral h1 h2
  have hrec : Gamma (a + 1 + (b + 1)) = (a + b + 1) * Gamma (a + b + 1) := by
    rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring, Gamma_add_one]
    intro h; rw [h] at hgab; simp at hgab
  rw [hrec] at hB
  rw [cbinom, div_mul_eq_mul_div, div_eq_one_iff_eq (mul_ne_zero hga hgb), hB]
  ring

/-- **Index continuation is unique (Bohr–Mollerup).** Any positive, log-convex `f` on `(0, ∞)`
with `f(y+1) = y f(y)` and `f(1) = 1` is `Γ`. So the denominators `a!` of the divided powers
`γ_a` have exactly one log-convex continuation in the index, and `γ_a` is determined. This is
Mathlib's `Real.eq_Gamma_of_log_convex`, restated as the single archimedean input. -/
theorem indexContinuation_unique {f : ℝ → ℝ} (hf_conv : ConvexOn ℝ (Ioi 0) (Real.log ∘ f))
    (hf_feq : ∀ {y : ℝ}, 0 < y → f (y + 1) = y * f y) (hf_pos : ∀ {y : ℝ}, 0 < y → 0 < f y)
    (hf_one : f 1 = 1) : EqOn f Real.Gamma (Ioi 0) :=
  Real.eq_Gamma_of_log_convex hf_conv hf_feq hf_pos hf_one

/-! ## The substitution `u = 1 − e^{−t}` -/

/-- The substitution map `t ↦ 1 − e^{−t}`. -/
noncomputable def sub (t : ℝ) : ℝ := 1 - Real.exp (-t)

theorem image_sub : sub '' Ioi 0 = Ioo 0 1 := by
  ext u
  constructor
  · rintro ⟨t, ht, rfl⟩
    have h1 : Real.exp (-t) < 1 := Real.exp_lt_one_iff.2 (by simp only [mem_Ioi] at ht; linarith)
    have h2 := Real.exp_pos (-t)
    exact ⟨show 0 < 1 - Real.exp (-t) by linarith, show 1 - Real.exp (-t) < 1 by linarith⟩
  · rintro ⟨h0, h1⟩
    refine ⟨-Real.log (1 - u), ?_, ?_⟩
    · simp only [mem_Ioi, Left.neg_pos_iff]; exact Real.log_neg (by linarith) (by linarith)
    · simp [sub, Real.exp_log (show 0 < 1 - u by linarith)]

theorem hasDerivAt_sub (t : ℝ) : HasDerivAt sub (Real.exp (-t)) t := by
  have h := ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)).const_sub 1
  convert h using 1; simp

theorem injOn_sub : InjOn sub (Ioi 0) := by
  intro x _ y _ h
  simp only [sub, sub_right_inj] at h
  simpa using Real.exp_injective h

theorem neg_log_one_sub_sub (t : ℝ) : -Real.log (1 - sub t) = t := by
  simp [sub]

/-- **`Γ(s) Δ_n(s) = ∫₀¹ u^n ℓ(u)^{s−1} du`**, by `u = 1 − e^{−t}` in `mellin_kernel`. -/
theorem gamma_mul_delta_eq_integral (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    Gamma s * delta n s =
      ∫ u in Ioo (0 : ℝ) 1, (u : ℂ) ^ n * ((-Real.log (1 - u) : ℝ) : ℂ) ^ (s - 1) := by
  rw [← mellin_kernel n hs, ← image_sub,
    integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi
      (fun t _ => (hasDerivAt_sub t).hasDerivWithinAt) injOn_sub, mellin]
  refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
  rw [neg_log_one_sub_sub, abs_of_pos (Real.exp_pos _), kernel]
  simp only [sub, smul_eq_mul, Complex.real_smul]
  push_cast
  ring

/-- **The Hasse term is the `n`-th moment of a divided power**:
`Δ_n(s) = ∫₀¹ u^n γ_{s−1}(ℓ(u)) du` for `Re s > 0`. -/
theorem delta_eq_integral_dividedPower (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    delta n s = ∫ u in Ioo (0 : ℝ) 1, (u : ℂ) ^ n * dividedPower (s - 1) (-Real.log (1 - u)) := by
  have hg : Gamma s ≠ 0 := Gamma_ne_zero_of_re_pos hs
  have h := gamma_mul_delta_eq_integral n hs
  simp only [dividedPower, sub_add_cancel, ← mul_div_assoc]
  rw [integral_div, ← h]
  field_simp

/-- At `s = 1`: `Δ_n(1) = ∫₀¹ u^n du = 1/(n+1)`. -/
theorem delta_one (n : ℕ) : delta n 1 = 1 / ((n : ℂ) + 1) := by
  have h := QOU.Infra.HasseDividedPower.hasseTerm_one n
  have h1 := congrArg (fun q : ℚ => (q : ℂ)) h.1
  simp only [QOU.Infra.HasseDividedPower.hasseTermOne] at h1
  push_cast at h1
  rw [delta, ← h1]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hk : ((k : ℂ) + 1) ≠ 0 := by norm_cast
  rw [cpow_neg_one]; field_simp

/-! ## The coefficient side and Ramanujan's master theorem -/

/-- **`Δ_n(−m) = φ_n(m) = (−1)^n n! S(m+1, n+1)`**: at negative integers the Hasse term is the
coefficient sequence of `F_n`. -/
theorem delta_neg_nat (n m : ℕ) :
    delta n (-(m : ℂ)) = (QOU.Infra.HasseNewton.d n m : ℂ) ∧
      (QOU.Infra.HasseNewton.d n m : ℂ) =
        (-1 : ℂ) ^ n * (n.factorial : ℂ) * (Nat.stirlingSecond (m + 1) (n + 1) : ℂ) := by
  constructor
  · rw [delta, QOU.Infra.HasseNewton.d]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [neg_neg, cpow_natCast]
  · have := congrArg (fun q : ℚ => (q : ℂ)) (QOU.Infra.HasseDividedPower.d_eq_stirlingSecond n m)
    simpa using this

/-- The finite exponential sum `φ̃_n(z) = Σ_k (−1)^k C(n,k)(k+1)^z` extending `φ_n` from `ℕ`
to `ℂ`. -/
noncomputable def phiExt (n : ℕ) (z : ℂ) : ℂ :=
  ∑ k ∈ Finset.range (n + 1), (-1 : ℂ) ^ k * (n.choose k : ℂ) * ((k : ℂ) + 1) ^ z

theorem phiExt_natCast (n m : ℕ) : phiExt n m = (QOU.Infra.HasseNewton.d n m : ℂ) := by
  rw [← neg_neg (m : ℂ), phiExt]
  exact (delta_neg_nat n m).1

/-- **Ramanujan's master theorem, Hasse instance.** `F_n(t) = e^{−t}(1 − e^{−t})^n` has Taylor
coefficients `φ_n(N)(−1)^N/N!` (formal side, `MathlibExt.HasseDividedPower.coeff_F`), and its
Mellin transform is `Γ(s) φ̃_n(−s)` for `Re s > 0`. Proved directly: `F_n` is a finite sum of
exponentials (`kernel_expand`) and `∫ t^{s−1} e^{−(k+1)t} dt = Γ(s)(k+1)^{−s}`. -/
theorem ramanujan_hasse (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    mellin (fun t => (kernel n t : ℂ)) s = Gamma s * phiExt n (-s) ∧
      ∀ N : ℕ, PowerSeries.coeff N (QOU.Infra.HasseDividedPower.F n) =
        QOU.Infra.HasseNewton.d n N * (-1 : ℚ) ^ N / (N.factorial : ℚ) ∧
        phiExt n N = (QOU.Infra.HasseNewton.d n N : ℂ) :=
  ⟨by rw [mellin_kernel n hs]; rfl,
    fun N => ⟨QOU.Infra.HasseDividedPower.coeff_F n N, phiExt_natCast n N⟩⟩

/-- **Ramanujan's master theorem** (Hardy, *Ramanujan*, Cambridge 1940, ch. XI), as a named
statement. If `φ` is holomorphic on `Re z > −δ` with Hardy's growth bound
`‖φ(z)‖ ≤ C e^{P Re z + A |Im z|}`, `A < π`, and `F(x) = Σ_k φ(k)(−x)^k/k!` for every `x > 0`,
then `∫₀^∞ x^{s−1} F(x) dx = Γ(s) φ(−s)` for `0 < Re s < δ`. Not proved here; the growth
condition is the Carlson-type hypothesis of `QOU.Transcendental.Zeta.CarlsonReduction`.
`ramanujan_hasse` is the instance used for `ζ`, proved directly. -/
def RamanujanMasterTheorem : Prop :=
  ∀ (φ : ℂ → ℂ) (F : ℝ → ℂ) (A P C δ : ℝ), A < Real.pi → 0 < δ →
    DifferentiableOn ℂ φ {z | -δ < z.re} →
    (∀ z : ℂ, -δ < z.re → ‖φ z‖ ≤ C * Real.exp (P * z.re + A * |z.im|)) →
    (∀ x : ℝ, 0 < x → HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) (F x)) →
    ∀ s : ℂ, 0 < s.re → s.re < δ → mellin F s = Gamma s * φ (-s)

end QOU.Transcendental.Zeta.HasseFractionalDividedPower

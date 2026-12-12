import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub

/-!
# The Hasse terms as moments of a divided power of complex index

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
`F_n(t) = e^{−t}(1 − e^{−t})^n = Σ_N φ_n(N) (−t)^N/N!` (`MathlibExt.HasseDividedPower.factorial_mul_coeff_F`),
`∫₀^∞ t^{s−1} F_n(t) dt = Γ(s) φ̃_n(−s)` where `φ̃_n(z) = Σ_k (−1)^k C(n,k)(k+1)^z` is the
finite exponential sum extending `φ_n`. The Γ-integral evaluates the coefficient sequence at the
index `−s`. Proved here directly: `F_n` is a finite sum of exponentials and each
`e^{−(k+1)t}` gives `Γ(s)(k+1)^{−s}`. The general theorem (Hardy, *Ramanujan*, ch. XI) is the
named statement `RamanujanMasterTheorem`, not proved here; the growth hypothesis in it is the
Carlson-type condition of `QOU.Transcendental.Zeta.CarlsonReduction`.

Sorry-free, no new axioms.

The earlier steps of this file are a chain of modules under `HasseFractionalDividedPower/`, one
archimedean step each (issue #12834).

Archimedean step: T3 neg_log_one_sub_sub (the marker formerly named `ramanujan_hasse`, now in the chain)

The other archimedean statements of this file are one per module in the `HasseFractionalDividedPower/` chain; import `QOU.Transcendental.Zeta.HasseFractionalDividedPower.RamanujanHasse` for all of them.
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

theorem injOn_sub : InjOn sub (Ioi 0) := by
  intro x _ y _ h
  simp only [sub, sub_right_inj] at h
  simpa using Real.exp_injective h

theorem neg_log_one_sub_sub (t : ℝ) : -Real.log (1 - sub t) = t := by
  simp [sub]

/-! ## The coefficient side and Ramanujan's master theorem -/

/-- **`Δ_n(−m) = φ_n(m) = (−1)^n n! S(m+1, n+1)`**: at negative integers the Hasse term is the
coefficient sequence of `F_n`. -/
theorem delta_neg_nat (n m : ℕ) :
    delta n (-(m : ℂ)) = (HasseNewton.d n m : ℂ) ∧
      (HasseNewton.d n m : ℂ) =
        (-1 : ℂ) ^ n * (n.factorial : ℂ) * (Nat.stirlingSecond (m + 1) (n + 1) : ℂ) := by
  constructor
  · rw [delta_def, HasseNewton.d]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [neg_neg, cpow_natCast]
  · have := congrArg (fun q : ℚ => (q : ℂ)) (HasseDividedPower.d_eq_stirlingSecond n m)
    simpa using this

/-- The finite exponential sum `φ̃_n(z) = Σ_k (−1)^k C(n,k)(k+1)^z` extending `φ_n` from `ℕ`
to `ℂ`. -/
noncomputable def phiExt (n : ℕ) (z : ℂ) : ℂ :=
  ∑ k ∈ Finset.range (n + 1), (-1 : ℂ) ^ k * (n.choose k : ℂ) * ((k : ℂ) + 1) ^ z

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

/-- At `s = 1`: `Δ_n(1) = ∫₀¹ u^n du = 1/(n+1)`. -/
theorem delta_one (n : ℕ) : delta n 1 = 1 / ((n : ℂ) + 1) := by
  have h := HasseDividedPower.hasseTerm_one n
  have h1 := congrArg (fun q : ℚ => (q : ℂ)) h.1
  simp only [HasseDividedPower.hasseTermOne] at h1
  push_cast at h1
  rw [delta_def, ← h1]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hk : ((k : ℂ) + 1) ≠ 0 := by norm_cast
  beta_reduce
  rw [cpow_neg_one]; field_simp

end QOU.Transcendental.Zeta.HasseFractionalDividedPower

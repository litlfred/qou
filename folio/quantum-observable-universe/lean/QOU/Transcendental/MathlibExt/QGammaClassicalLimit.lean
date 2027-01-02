import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoQGammaRealOfLtOne

/-!
# MathlibExt.QGammaClassicalLimit — `Γ_q(x) → Γ(x)` as `q → 1⁻`

For real `x > 0` (place 4c of the `q`-Gamma plan, issue #11976); complex arguments
are in `QGammaClassicalLimitComplex`.

* `qGammaReal_logConvex`: `Γ_q` is log-convex, by Hölder's inequality on the Jackson sum, whose
  weights `(q^{n+1};q)_∞` are positive.
* `stage_bounds`: log-convexity and `Γ_q(x+1) = [x]_q Γ_q(x)` put `Γ_q(x)`, `0 < x < 1`, between
  two finite expressions in `q`-brackets, for each `n`.
* `tendsto_qGammaReal`: the brackets tend to the classical ones as `q → 1⁻`, and the two classical
  bounds tend to `Γ(x)` as `n → ∞`.

The infinite product does not converge uniformly in `q` near 1; the two-sided bound avoids it.

Archimedean step: T1 tendsto_qGammaReal

-- Ref: [askey1978] R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2)
--   (1978), 125–141; [gasper-rahman-2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*,
--   2nd ed., CUP 2004, §1.10.
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- **The classical limit**: `Γ_q(x) → Γ(x)` as `q → 1⁻`, for every real `x > 0`. -/
theorem tendsto_qGammaReal {x : ℝ} (hx : 0 < x) :
    Tendsto (fun q => qGammaReal q x) (𝓝[<] 1) (𝓝 (Real.Gamma x)) := by
  have hunit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
    (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin
  have step : ∀ (n : ℕ) (y : ℝ), 0 < y → y ≤ 1 →
      Tendsto (fun q => qGammaReal q (y + n)) (𝓝[<] 1) (𝓝 (Real.Gamma (y + n))) := by
    intro n y hy hy1
    induction n with
    | zero =>
      rcases hy1.lt_or_eq with h | rfl
      · simpa using tendsto_qGammaReal_of_lt_one hy h
      · simp only [Nat.cast_zero, add_zero, Real.Gamma_one]
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [hunit] with q h using (qGammaReal_one h.1 h.2).symm
    | succ n ih =>
      have hp : 0 < y + n := by positivity
      rw [Nat.cast_succ, ← add_assoc, Real.Gamma_add_one hp.ne']
      refine ((tendsto_qBracket (y + n)).mul ih).congr' ?_
      filter_upwards [hunit] with q h using (qGammaReal_add_one h.1 h.2 hp).symm
  have hc : 0 < ⌈x⌉₊ := Nat.ceil_pos.mpr hx
  have h1 := Nat.le_ceil x
  have h2 := Nat.ceil_lt_add_one hx.le
  have hcast : ((⌈x⌉₊ - 1 : ℕ) : ℝ) = ⌈x⌉₊ - 1 := by rw [Nat.cast_sub hc]; simp
  have := step (⌈x⌉₊ - 1) (x - (⌈x⌉₊ - 1 : ℕ)) (by rw [hcast]; linarith)
    (by rw [hcast]; linarith)
  simpa using this

end MathlibExt.QGammaClassicalLimit

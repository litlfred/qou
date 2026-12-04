import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# The horn split of a `q`-binomial at a root of unity: the area is an integer

Owner question (2026-12-04): "is there a horn algebra?", next to Masbaum's `5₂` inner sum
`Σ q^{k²+k}[n,k]`, a plain polynomial with a division-free recursion.

At `q = ζ_N` the modulus of the Gaussian binomial is the sine ratio
`|[n,k]| = ∏_{j<k} sin((n−j)π/N) / sin((j+1)π/N)` (`qBinomSin`). Apply the horn split
`log sin x = log x + logSinc x` (`KashaevEndpointSplit.logSinc`) to numerator and denominator:
the circle constants `log(π/N)` cancel pairwise, and the area parts collapse to the ordinary
binomial coefficient (`log_qBinomSin_horn`):

  `log |[n,k]|_{ζ_N} = log C(n,k) + Σ_{j<k} (logSinc((n−j)π/N) − logSinc((j+1)π/N))`.

So in a `q`-binomial the horn's divergent area is **cancelled to an integer**: no `log(2π/N)`
and no factorial growth survive, only `C(n,k) ∈ ℕ` and a bounded bulk difference. This is the
analytic shadow of the algebraic fact that `[n,k]_q ∈ ℤ[q]` while `(q;q)_k = (1−q)^k [k]_q!`
is not a unit at `q = 1`. Sums built from `q`-binomials (Masbaum's twist-knot sums, the
Habiro-ring expansions) therefore live in the horn's **area-free** part; the area (cusp) growth
enters only through explicit `(q;q)_k` factors.

Archimedean step: T2 log_qBinomSin_horn
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- `∏_{j<k} (n − j)/(j + 1) = C(n, k)`. -/
theorem prod_range_div_eq_choose (n : ℕ) : ∀ k, k ≤ n →
    ∏ j ∈ range k, (((n - j : ℕ) : ℝ) / ((j + 1 : ℕ) : ℝ)) = (n.choose k : ℝ)
  | 0, _ => by simp
  | k + 1, hk => by
    rw [prod_range_succ, prod_range_div_eq_choose n k (by omega)]
    have h := Nat.choose_succ_right_eq n k
    have hk1 : ((k + 1 : ℕ) : ℝ) ≠ 0 := by positivity
    rw [mul_div_assoc', div_eq_iff hk1]
    exact_mod_cast h.symm

/-- The modulus of the Gaussian binomial `[n,k]` at `q = e^{2πi/N}`, as a sine ratio. -/
noncomputable def qBinomSin (N n k : ℕ) : ℝ :=
  ∏ j ∈ range k, Real.sin (((n - j : ℕ) : ℝ) * π / N) / Real.sin (((j + 1 : ℕ) : ℝ) * π / N)

theorem log_sin_split {x : ℝ} (hx : 0 < x) (hxπ : x < π) :
    Real.log (Real.sin x) = Real.log x + logSinc x := by
  have := Real.sin_pos_of_pos_of_lt_pi hx hxπ
  unfold logSinc; ring

/-- **Horn split of a `q`-binomial: the area is `log C(n,k)`.** For `k ≤ n < N`. -/
theorem log_qBinomSin_horn {N n k : ℕ} (hkn : k ≤ n) (hnN : n < N) :
    Real.log (qBinomSin N n k)
      = Real.log (n.choose k : ℝ)
        + ∑ j ∈ range k, (logSinc (((n - j : ℕ) : ℝ) * π / N)
            - logSinc (((j + 1 : ℕ) : ℝ) * π / N)) := by
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hpi := Real.pi_pos
  -- positivity and range of the angles
  have hang : ∀ m : ℕ, 0 < m → m < N →
      0 < (m : ℝ) * π / N ∧ (m : ℝ) * π / N < π := by
    intro m hm hmN
    have hm' : (0 : ℝ) < m := by exact_mod_cast hm
    have hmN' : (m : ℝ) < N := by exact_mod_cast hmN
    refine ⟨by positivity, ?_⟩
    rw [div_lt_iff₀ hN]; nlinarith
  have hnum : ∀ j ∈ range k, 0 < n - j ∧ n - j < N := by
    intro j hj; have := mem_range.mp hj; omega
  have hden : ∀ j ∈ range k, 0 < j + 1 ∧ j + 1 < N := by
    intro j hj; have := mem_range.mp hj; omega
  have hpos : ∀ j ∈ range k,
      0 < Real.sin (((n - j : ℕ) : ℝ) * π / N) / Real.sin (((j + 1 : ℕ) : ℝ) * π / N) := by
    intro j hj
    obtain ⟨a1, a2⟩ := hang _ (hnum j hj).1 (hnum j hj).2
    obtain ⟨b1, b2⟩ := hang _ (hden j hj).1 (hden j hj).2
    exact div_pos (Real.sin_pos_of_pos_of_lt_pi a1 a2) (Real.sin_pos_of_pos_of_lt_pi b1 b2)
  unfold qBinomSin
  rw [Real.log_prod _ _ (fun j hj => (hpos j hj).ne')]
  have hterm : ∀ j ∈ range k,
      Real.log (Real.sin (((n - j : ℕ) : ℝ) * π / N) / Real.sin (((j + 1 : ℕ) : ℝ) * π / N))
        = Real.log (((n - j : ℕ) : ℝ) / ((j + 1 : ℕ) : ℝ))
          + (logSinc (((n - j : ℕ) : ℝ) * π / N) - logSinc (((j + 1 : ℕ) : ℝ) * π / N)) := by
    intro j hj
    obtain ⟨a1, a2⟩ := hang _ (hnum j hj).1 (hnum j hj).2
    obtain ⟨b1, b2⟩ := hang _ (hden j hj).1 (hden j hj).2
    have ha : (0 : ℝ) < ((n - j : ℕ) : ℝ) := by exact_mod_cast (hnum j hj).1
    have hb : (0 : ℝ) < ((j + 1 : ℕ) : ℝ) := by exact_mod_cast (hden j hj).1
    rw [Real.log_div (Real.sin_pos_of_pos_of_lt_pi a1 a2).ne'
        (Real.sin_pos_of_pos_of_lt_pi b1 b2).ne', log_sin_split a1 a2, log_sin_split b1 b2,
      Real.log_div ha.ne' hb.ne',
      show ((n - j : ℕ) : ℝ) * π / N = ((n - j : ℕ) : ℝ) * (π / N) by ring,
      show ((j + 1 : ℕ) : ℝ) * π / N = ((j + 1 : ℕ) : ℝ) * (π / N) by ring,
      Real.log_mul ha.ne' (by positivity), Real.log_mul hb.ne' (by positivity)]
    ring
  have hne : ∀ j ∈ range k, ((n - j : ℕ) : ℝ) / ((j + 1 : ℕ) : ℝ) ≠ 0 := by
    intro j hj
    have ha : (0 : ℝ) < ((n - j : ℕ) : ℝ) := by exact_mod_cast (hnum j hj).1
    have hb : (0 : ℝ) < ((j + 1 : ℕ) : ℝ) := by exact_mod_cast (hden j hj).1
    exact (div_pos ha hb).ne'
  rw [sum_congr rfl hterm, sum_add_distrib, ← Real.log_prod _ _ hne,
    prod_range_div_eq_choose n k hkn]

end QOU.Knot.FigureEightVolume

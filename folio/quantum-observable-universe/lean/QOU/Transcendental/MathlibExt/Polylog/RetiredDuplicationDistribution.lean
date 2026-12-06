import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-! Retired from `Basic.lean` (archimedean rewrite, #12311): the duplication and distribution relations as tsum identities. Exact coefficient forms: `QOU.Core.PolylogCoefficientIdentities`. -/

namespace Polylog

open Complex

/-! ### Duplication -/

/-- **Duplication, series form.** Whenever the series for `Li_s` converge at
`z`, `-z` and `z²`: `2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg_of_summable (s : ℕ) {z : ℂ}
    (h1 : Summable (term s z)) (h2 : Summable (term s (-z)))
    (h3 : Summable (term s (z ^ 2))) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  set b : ℕ → ℂ := fun n => term s z n + term s (-z) n with hb
  have hA : HasSum b (polylog s z + polylog s (-z)) := h1.hasSum.add h2.hasSum
  have h2s : (2 : ℂ) ^ s ≠ 0 := pow_ne_zero _ two_ne_zero
  have he : HasSum (fun k => b (2 * k)) 0 := by
    convert (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℂ)) 0) using 1
    funext k
    simp only [hb, term]
    rw [Odd.neg_pow ⟨k, rfl⟩]
    ring
  have ho : HasSum (fun k => b (2 * k + 1)) (2 * ((2 : ℂ) ^ s)⁻¹ * polylog s (z ^ 2)) := by
    convert h3.hasSum.mul_left (2 * ((2 : ℂ) ^ s)⁻¹) using 1
    funext k
    simp only [hb, term]
    have hev : Even (2 * k + 1 + 1) := ⟨k + 1, by ring⟩
    have hpow : z ^ (2 * k + 1 + 1) = (z ^ 2) ^ (k + 1) := by
      rw [← pow_mul, show 2 * (k + 1) = 2 * k + 1 + 1 by ring]
    have hcast : ((2 * k + 1 + 1 : ℕ) : ℂ) = 2 * ((k + 1 : ℕ) : ℂ) := by push_cast; ring
    have hc : ((k + 1 : ℕ) : ℂ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast Nat.succ_ne_zero k)
    rw [hev.neg_pow, hpow, hcast, mul_pow]
    field_simp
    ring
  have hB := he.even_add_odd ho
  rw [zero_add] at hB
  rw [hA.unique hB]
  field_simp

/-- **Duplication on the open disc.** For `‖z‖ < 1`:
`2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  have hz2 : ‖z ^ 2‖ < 1 := by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz two_ne_zero
  exact two_pow_mul_polylog_add_polylog_neg_of_summable s (summable_term_of_norm_lt hz s)
    (summable_term_of_norm_lt (by rwa [norm_neg]) s) (summable_term_of_norm_lt hz2 s)

/-- **Duplication on the closed disc** for `s ≥ 2`. For `‖z‖ ≤ 1`:
`2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg_of_norm_le {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ}
    (hs : 2 ≤ s) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  have hz2 : ‖z ^ 2‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg z) hz
  exact two_pow_mul_polylog_add_polylog_neg_of_summable s (summable_term_of_norm_le hz hs)
    (summable_term_of_norm_le (by rwa [norm_neg]) hs) (summable_term_of_norm_le hz2 hs)

/-- **Duplication, `2^{1-s}` form.** For `‖z‖ < 1`:
`Li_s z + Li_s (-z) = 2^{1-s} · Li_s (z²)`. -/
theorem polylog_add_polylog_neg {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    polylog s z + polylog s (-z) = (2 : ℂ) ^ ((1 : ℤ) - s) * polylog s (z ^ 2) := by
  have h := two_pow_mul_polylog_add_polylog_neg hz s
  have h2s : (2 : ℂ) ^ s ≠ 0 := pow_ne_zero _ two_ne_zero
  rw [zpow_sub₀ two_ne_zero, zpow_one, zpow_natCast]
  field_simp
  rw [mul_comm, h]

/-! ### Distribution over roots of unity -/


/-- **Distribution relation, series form.** For a primitive `N`-th root of unity `ζ`
(`N ≥ 1`), whenever the series for `Li_s` converge at `z` and at `z^N`:
`N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog_of_summable (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : Summable (term s z)) (hzN : Summable (term s (z ^ N))) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hζn : ‖ζ‖ = 1 := hζ.norm'_eq_one hN.ne'
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hsj : ∀ j, Summable (term s (ζ ^ j * z)) := fun j => by
    rw [summable_term_iff, norm_mul, norm_pow, hζn, one_pow, one_mul]
    exact (summable_term_iff s z).mp hz
  set b : ℕ → ℂ := fun n => ∑ j ∈ Finset.range N, term s (ζ ^ j * z) n with hb
  have hA : HasSum b (∑ j ∈ Finset.range N, polylog s (ζ ^ j * z)) :=
    hasSum_sum fun j _ => (hsj j).hasSum
  have hbn : ∀ n, b n = (if N ∣ n + 1 then (N : ℂ) else 0) * term s z n := by
    intro n
    rw [← sum_range_pow_pow_eq hζ (n + 1), Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [term]
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm j (n + 1)]
    ring
  set g : ℕ → ℕ := fun k => N * k + (N - 1) with hg
  have e : ∀ k, g k + 1 = N * (k + 1) := fun k => by
    simp only [hg]
    rw [Nat.mul_succ]
    generalize N * k = t
    omega
  have hginj : Function.Injective g := fun a c h => by
    have h' : N * (a + 1) = N * (c + 1) := by rw [← e, ← e, h]
    have := Nat.eq_of_mul_eq_mul_left hN h'
    omega
  have hoff : ∀ x ∉ Set.range g, b x = 0 := by
    intro x hx
    rw [hbn, if_neg, zero_mul]
    rintro ⟨m, hm⟩
    apply hx
    rcases m with _ | m'
    · omega
    · refine ⟨m', ?_⟩
      have := e m'
      omega
  have hB : HasSum b ((N : ℂ) * ((N : ℂ) ^ s)⁻¹ * polylog s (z ^ N)) := by
    rw [← hginj.hasSum_iff hoff]
    convert hzN.hasSum.mul_left ((N : ℂ) * ((N : ℂ) ^ s)⁻¹) using 1
    funext k
    have hdvd : N ∣ g k + 1 := ⟨k + 1, e k⟩
    have hc : ((k + 1 : ℕ) : ℂ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast Nat.succ_ne_zero k)
    simp only [Function.comp, hbn, if_pos hdvd, term]
    rw [e k, pow_mul, Nat.cast_mul, mul_pow]
    field_simp
  rw [hA.unique hB]
  field_simp

/-- **Distribution relation on the open disc.** For a primitive `N`-th root of unity
`ζ` (`N ≥ 1`) and `‖z‖ < 1`: `N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ < 1) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hzN : ‖z ^ N‖ < 1 := by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz hN.ne'
  exact natCast_pow_mul_sum_polylog_of_summable s hN hζ (summable_term_of_norm_lt hz s)
    (summable_term_of_norm_lt hzN s)

/-- **Distribution relation on the closed disc** for `s ≥ 2`. For a primitive `N`-th
root of unity `ζ` (`N ≥ 1`) and `‖z‖ ≤ 1`:
`N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog_of_norm_le {s : ℕ} (hs : 2 ≤ s) {N : ℕ} (hN : 0 < N)
    {ζ z : ℂ} (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ ≤ 1) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hzN : ‖z ^ N‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg z) hz
  exact natCast_pow_mul_sum_polylog_of_summable s hN hζ (summable_term_of_norm_le hz hs)
    (summable_term_of_norm_le hzN hs)

/-- **Distribution relation, `N^{1-s}` form.** For a primitive `N`-th root of unity `ζ`
(`N ≥ 1`) and `‖z‖ < 1`: `∑_{j<N} Li_s(ζ^j z) = N^{1-s} · Li_s(z^N)`. -/
theorem sum_polylog_rootsOfUnity (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ < 1) :
    ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z)
      = (N : ℂ) ^ ((1 : ℤ) - s) * polylog s (z ^ N) := by
  have h := natCast_pow_mul_sum_polylog s hN hζ hz
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hNs : (N : ℂ) ^ s ≠ 0 := pow_ne_zero _ hNc
  rw [zpow_sub₀ hNc, zpow_one, zpow_natCast]
  field_simp
  rw [mul_comm, h]


end Polylog

import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops

`MathlibExt.JonesTLPositivity` defines the Temperley–Lieb block weights
`d₀ = 1`, `d₁ = δ`, `d_{k+2} = δ d_{k+1} - d_k` over an ordered field. At the root of unity
`q = e^{iπ/m}` the loop value is `δ = q + q⁻¹ = 2 cos(π/m)`, and this file evaluates the
weights there:

* `tlWeight_two_cos_mul_sin`: `d_k(2 cos θ) · sin θ = sin((k+1)θ)`, the quantum integer
  `[k+1]_q = sin((k+1)θ)/sin θ`;
* `tlWeight_rootOfUnity_pos`: `d_k > 0` for `k ≤ m - 2`;
* `tlWeight_rootOfUnity_vanish`: `d_{m-1} = 0`, the first negligible block;
* `tlWeight_rootOfUnity_last`: `d_m = -1`;
* `tlWeight_neg_between`: for `π/(m+1) < θ < π/m`, `d_m(2 cos θ) < 0`. So between two
  consecutive Jones values some weight is negative and the trace on `TL_m` is not positive:
  the finite-level shadow of Jones's index theorem, `δ² ∈ {4 cos²(π/m)} ∪ [4, ∞)`
  (Jones 1983);
* `tl2_trace_pos_rootOfUnity`: for `m ≥ 3` the Markov trace on `TL₂(2 cos(π/m))` is positive.

Archimedean step: T2 `Real.cos`, `Real.sin` (evaluation of the loop value at a root of
unity). The weights themselves are polynomials in `δ`.

This is the finite-level positivity that `rem:rh-fibre-functor-polarisation` compares with
Weil positivity: at each level of the tower positivity is a statement about finitely many
weights, and it holds exactly at the Jones values.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights

open TemperleyLieb.JonesPositivity Real

/-- **`d_k(2 cos θ) sin θ = sin((k + 1) θ)`.** -/
theorem tlWeight_two_cos_mul_sin (θ : ℝ) (k : ℕ) :
    tlWeight (2 * cos θ) k * sin θ = sin ((k + 1) * θ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp
    | 1, _ => simp; rw [show (1 + 1) * θ = 2 * θ by ring, sin_two_mul]; ring
    | k + 2, ih =>
      rw [tlWeight_succ_succ, sub_mul, mul_assoc, ih (k + 1) (by omega), ih k (by omega)]
      push_cast
      have e1 : ((k : ℝ) + 2 + 1) * θ = ((k : ℝ) + 1 + 1) * θ + θ := by ring
      have e2 : ((k : ℝ) + 1) * θ = ((k : ℝ) + 1 + 1) * θ - θ := by ring
      rw [e1, e2, sin_add, sin_sub]
      ring

lemma sin_pi_div_pos {m : ℕ} (hm : 2 ≤ m) : 0 < sin (π / m) := by
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  rw [div_lt_iff₀ hm0]
  have : (2 : ℝ) ≤ m := by exact_mod_cast hm
  nlinarith [pi_pos]

/-- The weight at `q = e^{iπ/m}` is the quantum integer `sin((k+1)π/m) / sin(π/m)`. -/
theorem tlWeight_rootOfUnity {m : ℕ} (hm : 2 ≤ m) (k : ℕ) :
    tlWeight (2 * cos (π / m)) k = sin ((k + 1) * (π / m)) / sin (π / m) := by
  rw [eq_div_iff (sin_pi_div_pos hm).ne', tlWeight_two_cos_mul_sin]

/-- **Positivity below the level:** `d_k(2 cos(π/m)) > 0` for `k + 1 < m`. -/
theorem tlWeight_rootOfUnity_pos {m : ℕ} (hm : 2 ≤ m) {k : ℕ} (hk : k + 1 < m) :
    0 < tlWeight (2 * cos (π / m)) k := by
  rw [tlWeight_rootOfUnity hm]
  apply div_pos _ (sin_pi_div_pos hm)
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  have : ((k : ℝ) + 1) < m := by exact_mod_cast hk
  rw [mul_div_assoc', div_lt_iff₀ hm0]
  nlinarith [pi_pos]

/-- **The first negligible weight:** `d_{m-1}(2 cos(π/m)) = 0`. -/
theorem tlWeight_rootOfUnity_vanish {m : ℕ} (hm : 2 ≤ m) :
    tlWeight (2 * cos (π / m)) (m - 1) = 0 := by
  rw [tlWeight_rootOfUnity hm]
  have : ((m - 1 : ℕ) : ℝ) + 1 = m := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [this, mul_div_cancel₀ _ (by positivity : (m : ℝ) ≠ 0), sin_pi, zero_div]

/-- **One step past the level:** `d_m(2 cos(π/m)) = -1`. -/
theorem tlWeight_rootOfUnity_last {m : ℕ} (hm : 2 ≤ m) :
    tlWeight (2 * cos (π / m)) m = -1 := by
  rw [tlWeight_rootOfUnity hm]
  have : ((m : ℝ) + 1) * (π / m) = π / m + π := by
    field_simp; ring
  rw [this, sin_add_pi, neg_div, div_self (sin_pi_div_pos hm).ne']

/-- **No positivity between Jones values:** for `π/(m+1) < θ < π/m` (`m ≥ 1`), the weight
`d_m(2 cos θ)` is negative. -/
theorem tlWeight_neg_between {m : ℕ} (hm : 1 ≤ m) {θ : ℝ} (h1 : π / (m + 1) < θ)
    (h2 : θ < π / m) : tlWeight (2 * cos θ) m < 0 := by
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hθ0 : 0 < θ := lt_trans (by positivity) h1
  have hθπ : θ < π := lt_of_lt_of_le h2 (by rw [div_le_iff₀ hm0]; nlinarith [pi_pos])
  have hs : 0 < sin θ := sin_pos_of_pos_of_lt_pi hθ0 hθπ
  have key := tlWeight_two_cos_mul_sin θ m
  -- `(m+1)θ ∈ (π, 2π)`
  have hlo : π < ((m : ℝ) + 1) * θ := by
    rw [div_lt_iff₀ (by positivity)] at h1; linarith
  have hhi : ((m : ℝ) + 1) * θ < 2 * π := by
    rw [lt_div_iff₀ hm0] at h2; nlinarith [pi_pos]
  have hneg : sin (((m : ℝ) + 1) * θ) < 0 := by
    have : sin (((m : ℝ) + 1) * θ) = -sin (((m : ℝ) + 1) * θ - π) := by
      rw [sin_sub_pi]; ring
    rw [this, neg_lt_zero]
    exact sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  by_contra hc
  push_neg at hc
  have : 0 ≤ tlWeight (2 * cos θ) m * sin θ := mul_nonneg hc hs.le
  linarith

/-- **Jones positivity on `TL₂` at `q = e^{iπ/m}`, `m ≥ 3`.** -/
theorem tl2_trace_pos_rootOfUnity {m : ℕ} (hm : 3 ≤ m) (x : TL2 ℝ) :
    0 ≤ TL2.tr (2 * cos (π / m)) (TL2.mul (2 * cos (π / m)) x x) := by
  have hm2 : 2 ≤ m := by omega
  have hδ : 0 < 2 * cos (π / m) := by
    have := tlWeight_rootOfUnity_pos hm2 (k := 1) (by omega)
    simpa using this
  refine (TL2.tl2_trace_pos_iff _ hδ (IsUnit.mk0 _ hδ.ne')).2 ?_ x
  rcases Nat.lt_or_ge 3 m with h | h
  · exact (tlWeight_rootOfUnity_pos hm2 (k := 2) h).le
  · have : m = 3 := by omega
    subst this
    have := tlWeight_rootOfUnity_vanish (m := 3) (by norm_num)
    simp at this
    simp [this]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights

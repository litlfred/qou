import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# M_tower front F3d — an all-colour bound on the whole-word binding ratio (F10j(c))

Probe-side Lean for `computations/probes/mtower/f3d_ratio_bound_probe.py` (epic `qou-mfx2`, bean `qou-5a9z`).

Setting: `M(w) = Σ_k w_k f(x_k(w))` with weights `w_k ≥ 0`, `Σ_k w_k` summable (the Markov colour weights
`[k+1]/[2]^k`, total `[2]²`), and slot values `0 ≤ f(x_k) ≤ f(1)` (because `0 < x_k ≤ 1` by Cauchy–Schwarz and
`f` is increasing with `f(0) = 0`).

* `tail_le`: a tail `Σ_{k} w_{k+K+1} g_{k+K+1}` with `0 ≤ g ≤ c` is at most `c · Σ_k w_{k+K+1}`.
* `tail_nonneg`: and it is nonnegative.
* `whole_le_free`: dropping the bound word's own (nonnegative) mass can only increase `B = M(free) − M(W)`.
* `cluster_binding_le`: under cluster decomposition, `B_cd = Σ_k w_k (f(Π x) − f(x_W))` is at most
  `Σ_k w_k f(Π x)` for every whole word, because `f(x_W) ≥ 0` (any coupler).
* `cluster_binding_le_D`: in the D form (scored tower sign), `B_D = Σ_k w_k (f(x_W) − f(Π x))` is at most
  `Σ_k w_k (f(1) − f(Π x))` for every whole word, because `f(x_W) ≤ f(1)` (`x_W ≤ 1`, Cauchy–Schwarz).
  With `cluster_binding_le`, the bound is sign-independent.
* `ratio_le`: if `0 ≤ B_A ≤ U` and `0 < L ≤ B_2`, then `B_A / B_2 ≤ U / L`.

The numbers `U` (nucleons exact to colour `K_N`, tail `A f(1) T(K_N)`) and `L` (²H exact to `K_D`, tail
`−f(1) T(K_D)`) are computed in the probe; these lemmas are the whole logical content of the bound.

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.WholeWordRatioBound

/-- A tail of nonnegative weights times values in `[0, c]` is at most `c` times the weight tail. -/
theorem tail_le (w g : ℕ → ℝ) (c : ℝ) (K : ℕ) (hw : ∀ k, 0 ≤ w k) (hg0 : ∀ k, 0 ≤ g k)
    (hgc : ∀ k, g k ≤ c) (hs : Summable fun k => w (k + K + 1)) :
    ∑' k, w (k + K + 1) * g (k + K + 1) ≤ c * ∑' k, w (k + K + 1) := by
  have hs' : Summable fun k => c * w (k + K + 1) := hs.mul_left c
  rw [← tsum_mul_left]
  refine Summable.tsum_le_tsum (fun k => ?_) ?_ hs'
  · have := mul_le_mul_of_nonneg_left (hgc (k + K + 1)) (hw (k + K + 1))
    linarith [mul_comm (w (k + K + 1)) c]
  · refine Summable.of_nonneg_of_le (fun k => mul_nonneg (hw _) (hg0 _)) (fun k => ?_) hs'
    have := mul_le_mul_of_nonneg_left (hgc (k + K + 1)) (hw (k + K + 1))
    linarith [mul_comm (w (k + K + 1)) c]

/-- The same tail is nonnegative. -/
theorem tail_nonneg (w g : ℕ → ℝ) (K : ℕ) (hw : ∀ k, 0 ≤ w k) (hg0 : ∀ k, 0 ≤ g k) :
    0 ≤ ∑' k, w (k + K + 1) * g (k + K + 1) :=
  tsum_nonneg fun k => mul_nonneg (hw _) (hg0 _)

/-- `B = M(free) − M(W) ≤ M(free)` when the bound word's mass is nonnegative. -/
theorem whole_le_free (Mfree MW : ℝ) (hMW : 0 ≤ MW) : Mfree - MW ≤ Mfree := by linarith

/-- **Coupler-independent cluster bound.** For nonnegative weights and `f(x_W) ≥ 0`,
`Σ_{k<N} w_k (a_k − b_k) ≤ Σ_{k<N} w_k a_k` with `a_k = f(Π_Y x_k(Y))`, `b_k = f(x_k(W))`. -/
theorem cluster_binding_le (w a b : ℕ → ℝ) (N : ℕ) (hw : ∀ k, 0 ≤ w k) (hb : ∀ k, 0 ≤ b k) :
    ∑ k ∈ Finset.range N, w k * (a k - b k) ≤ ∑ k ∈ Finset.range N, w k * a k := by
  apply Finset.sum_le_sum
  intro k _
  have := mul_nonneg (hw k) (hb k)
  nlinarith

/-- **D-form cluster bound (the scored sign).** If `f(x_k(W)) ≤ f(1)` for all `k`, then
`Σ_{k<N} w_k (b_k − a_k) ≤ Σ_{k<N} w_k (f(1) − a_k)` for every whole word (any coupler). -/
theorem cluster_binding_le_D (w a b : ℕ → ℝ) (f1 : ℝ) (N : ℕ) (hw : ∀ k, 0 ≤ w k) (hb : ∀ k, b k ≤ f1) :
    ∑ k ∈ Finset.range N, w k * (b k - a k) ≤ ∑ k ∈ Finset.range N, w k * (f1 - a k) := by
  apply Finset.sum_le_sum
  intro k _
  exact mul_le_mul_of_nonneg_left (by linarith [hb k]) (hw k)

/-- **Ratio bound.** `0 ≤ B_A ≤ U` and `0 < L ≤ B_2` give `B_A / B_2 ≤ U / L`. -/
theorem ratio_le (BA B2 U L : ℝ) (hBA : 0 ≤ BA) (hU : BA ≤ U) (hL : 0 < L) (hLB : L ≤ B2) :
    BA / B2 ≤ U / L := by
  have hB2 : 0 < B2 := lt_of_lt_of_le hL hLB
  rw [div_le_div_iff₀ hB2 hL]
  have h1 : BA * L ≤ U * L := mul_le_mul_of_nonneg_right hU hL.le
  have h2 : U * L ≤ U * B2 := mul_le_mul_of_nonneg_left hLB (le_trans hBA hU)
  linarith

end QOU.MassTheory.MTower.WholeWordRatioBound

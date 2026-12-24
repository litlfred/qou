import QOU.Core.TarskiSignKashaev
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.Core.KashaevLevelProduct — the level-`N` Kashaev sum, algebraically

Bean `qou-tnz7` (tiny-Transcendental swarm, Kashaev asymptotics family). Owner rule
(Carl, 2026-12-04): every transcendental module reduces to one archimedean statement;
the rest is algebra, in Core, over a commutative ring.

## The object

At level `N` the figure-eight Kashaev invariant is a finite sum of finite products,

    ⟨4₁⟩_N = ∑_{k<N} g_k,      g_k = ∏_{j=1}^{k} y_j,      y_j = 2 − C_j(c),

with `C_j` the Dickson polynomial (`QOU.Core.TarskiSignKashaev.dicksonC`) and
`c = ζ_N + ζ_N⁻¹`. Everything below is about a sequence of factors `y` in a
commutative ring, ordered where signs are needed. Nothing here knows about `sin`,
`cos` or `π`.

## Results (no axiom, no `sorry`)

* `levelProd` and its recursion `levelProd_succ`; `kashaevFigureEight_eq_sum_levelProd`
  writes `⟨4₁⟩_N` as `∑_{k<N} levelProd (2 − C_•(c)) k` over any commutative ring.
* Monotone runs (`levelProd_le_of_rising`, `levelProd_le_of_falling`): the terms rise
  while the factor is `≥ 1` and fall while it is in `[0, 1]`.
* `levelProd_le_argmax`: the down–up–down shape. If the factors are `≤ 1` on
  `[1, n₁]`, `≥ 1` on `(n₁, k*]`, `≤ 1` on `(k*, N)`, and the last term is `≥ 1`, then
  `k*` is the largest term. With `y_j = (2 sin(jπ/N))²` this is the discrete saddle
  `k* = ⌊5N/6⌋`: the only analytic input is where `2 sin` crosses `1`.
* `argmax_le_sum`, `sum_le_card_mul_argmax`: the level sandwich
  `g_{k*} ≤ ∑_{k<N} g_k ≤ N · g_{k*}`.
* `sineSeq` and `sineSeq_cassini`: the sequence `x₀ = 0`, `x₁ = s`,
  `x_{j+2} = c·x_{j+1} − x_j` satisfies `x_{j+1}² − x_j x_{j+2} = s²` in any commutative
  ring. At `c = 2cos h`, `s = 2 sin h` this is `sin²a − sin(a−h) sin(a+h) = sin² h`;
  `sineSeq_log_concave` is the ordered consequence `x_j x_{j+2} ≤ x_{j+1}²`. It is the
  algebraic form of the concavity of `log(2 sin θ)` that the Gaussian tails use.
* The algebraic Gaussian tail. `rot C S` is the orbit of `(0, 1)` under
  `(x, w) ↦ (C x + S w, C w − S x)`; at `C = cos h`, `S = sin h` it is `(sin jh, cos jh)`
  (identified once, in `Transcendental/BraidKnotOctonion/KashaevRotationReading`).
  `rot_pyth` (`x² + w² = 1`), `rot_wronskian` (`w_j x_{j+1} − x_j w_{j+1} = S`),
  `rot_cot_step` (`w ≤ −α x` propagates to `w ≤ −(α + S) x`: the cotangent drifts down
  by at least `S` per step), `rot_ratio_step` (`x_{j+1} ≤ (1 − β S) x_j`), and
  `rot_tail_le`: past the saddle, `x_{m+i} ≤ x_m ∏_{l<i} (1 − (α + l S) S)`. This
  q-Gaussian is the algebraic form of the Gaussian decay of the Kashaev terms; it needs
  only `0 ≤ C ≤ 1`, `0 ≤ S` and positivity of the `x`. `levelProd_add_le` turns
  factor bounds into bounds on the level products.
* Small helper lemmas moved out of `QOU/Transcendental/` (re-exported there under their
  old names): `mul_pred_le_of_le`, `osc_le`, `sum_Ico_one_telescope`, `cell_defect_width_nonneg`,
  `leading_match_forces_hbar_sq` (the last two restated over a commutative ring:
  `⅟2` for `1/2`, units for non-zero denominators).

No empirical value enters this file.
-/

namespace QOU.Core.KashaevLevelProduct

open Finset

/-! ### The level product over a commutative ring -/

section Ring

variable {R : Type*} [CommRing R]

/-- `g_k = ∏_{j=1}^{k} y_j`. -/
def levelProd (y : ℕ → R) (k : ℕ) : R := ∏ j ∈ Icc 1 k, y j

@[simp] theorem levelProd_zero (y : ℕ → R) : levelProd y 0 = 1 := by
  simp [levelProd]

/-- `g_{k+1} = g_k · y_{k+1}`. -/
theorem levelProd_succ (y : ℕ → R) (k : ℕ) :
    levelProd y (k + 1) = levelProd y k * y (k + 1) := by
  unfold levelProd
  rw [Finset.prod_Icc_succ_top (by omega)]

/-- The figure-eight Kashaev sum is the sum of the level products of the factors
`2 − C_j(c)`. -/
theorem kashaevFigureEight_eq_sum_levelProd (c : R) (N : ℕ) :
    QOU.Core.TarskiSignKashaev.kashaevFigureEight c N
      = ∑ k ∈ range N,
          levelProd (fun j => 2 - QOU.Core.TarskiSignKashaev.dicksonC c j) k := by
  unfold QOU.Core.TarskiSignKashaev.kashaevFigureEight
  have h : ∀ k : ℕ, ∏ j ∈ range k, (2 - QOU.Core.TarskiSignKashaev.dicksonC c (j + 1))
      = levelProd (fun j => 2 - QOU.Core.TarskiSignKashaev.dicksonC c j) k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.prod_range_succ, ih, levelProd_succ]
  exact Finset.sum_congr rfl fun k _ => h k

/-- The sine sequence: `x₀ = 0`, `x₁ = s`, `x_{j+2} = c·x_{j+1} − x_j`. At
`c = 2cos h`, `s = 2 sin h` it is `x_j = 2 sin(jh)`. -/
def sineSeq (c s : R) : ℕ → R
  | 0 => 0
  | 1 => s
  | j + 2 => c * sineSeq c s (j + 1) - sineSeq c s j

@[simp] theorem sineSeq_zero (c s : R) : sineSeq c s 0 = 0 := rfl
@[simp] theorem sineSeq_one (c s : R) : sineSeq c s 1 = s := rfl
theorem sineSeq_add_two (c s : R) (j : ℕ) :
    sineSeq c s (j + 2) = c * sineSeq c s (j + 1) - sineSeq c s j := rfl

/-- **Cassini identity for the sine sequence:** `x_{j+1}² − x_j x_{j+2} = s²`.
The trigonometric reading is `sin²a − sin(a−h) sin(a+h) = sin²h`. -/
theorem sineSeq_cassini (c s : R) (j : ℕ) :
    sineSeq c s (j + 1) ^ 2 - sineSeq c s j * sineSeq c s (j + 2) = s ^ 2 := by
  induction j with
  | zero => simp [sineSeq_add_two]
  | succ j ih =>
    have hd : sineSeq c s (j + 1 + 1) = c * sineSeq c s (j + 1) - sineSeq c s j :=
      sineSeq_add_two c s j
    have he : sineSeq c s (j + 2) = sineSeq c s (j + 1 + 1) := rfl
    rw [sineSeq_add_two c s (j + 1)]
    linear_combination ih + sineSeq c s (j + 1 + 1) * hd
      - sineSeq c s j * he

end Ring

/-! ### Signs: monotone runs and the argmax -/

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem levelProd_nonneg {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) (k : ℕ) :
    0 ≤ levelProd y k :=
  Finset.prod_nonneg fun j _ => hy j

/-- A factor `≥ 1` makes the next term at least as large. -/
theorem levelProd_le_succ {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {k : ℕ}
    (h : 1 ≤ y (k + 1)) : levelProd y k ≤ levelProd y (k + 1) := by
  rw [levelProd_succ]
  have := levelProd_nonneg hy k
  nlinarith

/-- A factor in `[0, 1]` makes the next term at most as large. -/
theorem levelProd_succ_le {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {k : ℕ}
    (h : y (k + 1) ≤ 1) : levelProd y (k + 1) ≤ levelProd y k := by
  rw [levelProd_succ]
  have := levelProd_nonneg hy k
  nlinarith

/-- Rising run: `g_a ≤ g_b` when every factor `y_j`, `a < j ≤ b`, is `≥ 1`. -/
theorem levelProd_le_of_rising {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {a b : ℕ} (hab : a ≤ b)
    (h : ∀ j, a < j → j ≤ b → 1 ≤ y j) : levelProd y a ≤ levelProd y b := by
  induction b, hab using Nat.le_induction with
  | base => exact le_rfl
  | succ n hn ih =>
    exact le_trans (ih fun j hj1 hj2 => h j hj1 (by omega))
      (levelProd_le_succ hy (h (n + 1) (by omega) le_rfl))

/-- Falling run: `g_b ≤ g_a` when every factor `y_j`, `a < j ≤ b`, is `≤ 1`. -/
theorem levelProd_le_of_falling {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {a b : ℕ} (hab : a ≤ b)
    (h : ∀ j, a < j → j ≤ b → y j ≤ 1) : levelProd y b ≤ levelProd y a := by
  induction b, hab using Nat.le_induction with
  | base => exact le_rfl
  | succ n hn ih =>
    exact le_trans (levelProd_succ_le hy (h (n + 1) (by omega) le_rfl))
      (ih fun j hj1 hj2 => h j hj1 (by omega))

/-- **The down–up–down argmax.** Factors `≤ 1` on `[1, n₁]`, `≥ 1` on `(n₁, k*]`,
`≤ 1` on `(k*, N)`, and a last term `g_{N−1} ≥ 1`: then `g_k ≤ g_{k*}` for every
`k < N`. -/
theorem levelProd_le_argmax {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {N n₁ kstar : ℕ}
    (h2 : kstar < N)
    (hsmall : ∀ j, 1 ≤ j → j ≤ n₁ → y j ≤ 1)
    (hrise : ∀ j, n₁ < j → j ≤ kstar → 1 ≤ y j)
    (hfall : ∀ j, kstar < j → j < N → y j ≤ 1)
    (hend : 1 ≤ levelProd y (N - 1)) {k : ℕ} (hk : k < N) :
    levelProd y k ≤ levelProd y kstar := by
  have hone : 1 ≤ levelProd y kstar :=
    le_trans hend (levelProd_le_of_falling hy (by omega) fun j hj1 hj2 => hfall j hj1 (by omega))
  rcases le_or_gt k n₁ with hlow | hlow
  · have h0 : levelProd y k ≤ levelProd y 0 :=
      levelProd_le_of_falling hy (Nat.zero_le k) fun j hj1 hj2 => hsmall j hj1 (by omega)
    rw [levelProd_zero] at h0
    exact le_trans h0 hone
  · rcases le_or_gt k kstar with hmid | hhigh
    · exact levelProd_le_of_rising hy hmid fun j hj1 hj2 => hrise j (by omega) hj2
    · exact levelProd_le_of_falling hy (le_of_lt hhigh) fun j hj1 hj2 => hfall j hj1 (by omega)

/-- Lower half of the level sandwich: `g_{k*} ≤ ∑_{k<N} g_k`. -/
theorem argmax_le_sum {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {N kstar : ℕ} (h : kstar < N) :
    levelProd y kstar ≤ ∑ k ∈ range N, levelProd y k :=
  Finset.single_le_sum (fun k _ => levelProd_nonneg hy k) (Finset.mem_range.mpr h)

/-- Upper half of the level sandwich: `∑_{k<N} g_k ≤ N · g_{k*}` when `k*` is the
argmax. -/
theorem sum_le_card_mul_argmax {y : ℕ → K} {N kstar : ℕ}
    (hmax : ∀ k, k < N → levelProd y k ≤ levelProd y kstar) :
    ∑ k ∈ range N, levelProd y k ≤ (N : K) * levelProd y kstar := by
  have h := Finset.sum_le_card_nsmul (range N) (fun k => levelProd y k) (levelProd y kstar)
    fun k hk => hmax k (Finset.mem_range.mp hk)
  simpa [nsmul_eq_mul] using h

/-- **Below the window, an endpoint dominates.**  If the factors fall (`y_j ≤ 1`)
on `(0, n₁]` and rise (`1 ≤ y_j`) on `(n₁, w]`, then `g_k ≤ max 1 g_w` for every
`k ≤ w`: `g_0 = 1` covers the falling stretch and `g_w` the rising one.  (Was
`kashaevProd_le_max_of_le` in `KashaevTailBound`, there with `n₁ = N/6`.) -/
theorem levelProd_le_max_of_le {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {n₁ k w : ℕ} (hkw : k ≤ w)
    (hfall : ∀ j, 0 < j → j ≤ n₁ → y j ≤ 1) (hrise : ∀ j, n₁ < j → j ≤ w → 1 ≤ y j) :
    levelProd y k ≤ max 1 (levelProd y w) := by
  rcases le_or_gt k n₁ with hlow | hhigh
  · have h := levelProd_le_of_falling hy (Nat.zero_le k) fun j hj1 hj2 => hfall j hj1 (by omega)
    rw [levelProd_zero] at h
    exact le_trans h (le_max_left _ _)
  · exact le_trans (levelProd_le_of_rising hy hkw fun j hj1 hj2 => hrise j (by omega) hj2)
      (le_max_right _ _)

/-- **The region below the window is at most `w · max 1 g_w`** (was
`sum_kashaevProd_below_window_le`). -/
theorem sum_levelProd_below_le {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {n₁ w : ℕ}
    (hfall : ∀ j, 0 < j → j ≤ n₁ → y j ≤ 1) (hrise : ∀ j, n₁ < j → j ≤ w → 1 ≤ y j) :
    ∑ k ∈ range w, levelProd y k ≤ (w : K) * max 1 (levelProd y w) := by
  have h := Finset.sum_le_card_nsmul (range w) (fun k => levelProd y k)
    (max 1 (levelProd y w)) fun k hk =>
      levelProd_le_max_of_le hy (le_of_lt (Finset.mem_range.mp hk)) hfall hrise
  simpa [nsmul_eq_mul] using h

/-- **Log-concavity of the sine sequence:** `x_j x_{j+2} ≤ x_{j+1}²`, from Cassini. -/
theorem sineSeq_log_concave (c s : K) (j : ℕ) :
    sineSeq c s j * sineSeq c s (j + 2) ≤ sineSeq c s (j + 1) ^ 2 := by
  have h := sineSeq_cassini c s j
  nlinarith [sq_nonneg s]

/-! ### Small helpers moved out of `QOU/Transcendental/` -/

/-- The composite Euler–Maclaurin oscillation step, in ring form (was the private
`osc_bound_le` of `KashaevAsymptotic`, stated there with `a = 1/h²`, `b = 1/S²`,
`c = 1/θ²`, `d = 1/T²`, `k = h²/12`): if `k ≥ 0`, `a ≤ b` and `c ≥ 0`, then
`k·((a − b) − (c − d)) ≤ k·d`. -/
theorem osc_le {k a b c d : K} (hk : 0 ≤ k) (hab : a ≤ b) (hc : 0 ≤ c) :
    k * ((a - b) - (c - d)) ≤ k * d :=
  mul_le_mul_of_nonneg_left (by linarith) hk

/-- `d(d−1) ≥ (W+1)W` once `d ≥ W+1` (was in `KashaevBeyondWindow`). -/
theorem mul_pred_le_of_le {W d : ℕ} (hd : W + 1 ≤ d) :
    ((W : K) + 1) * (W : K) ≤ (d : K) * ((d : K) - 1) := by
  have h1 : ((W : K) + 1) ≤ (d : K) := by exact_mod_cast hd
  have h2 : (0 : K) ≤ (W : K) := Nat.cast_nonneg W
  nlinarith

end Ordered

/-- **Distance reindexing.**  An interval sum `∑_{k ∈ [w, K]} f k` read from the top
end: `∑_{d ≤ K − w} f (K − d)` (was `sum_kashaevProd_Icc_eq`, with `K = ⌊5N/6⌋`). -/
theorem sum_Icc_eq_sum_range_reflect {M : Type*} [AddCommMonoid M] (f : ℕ → M) {w K : ℕ}
    (hw : w ≤ K) :
    ∑ k ∈ Finset.Icc w K, f k = ∑ d ∈ Finset.range (K - w + 1), f (K - d) := by
  have h1 : Finset.Icc w K = Finset.Ico w (K + 1) := (Finset.Ico_succ_right_eq_Icc w K).symm
  rw [h1, Finset.sum_Ico_eq_sum_range]
  have h2 : K + 1 - w = K - w + 1 := by omega
  rw [h2, ← Finset.sum_range_reflect (fun i => f (w + i)) (K - w + 1)]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  rw [Finset.mem_range] at hj
  congr 1
  omega

/-- Telescoping a difference over `Finset.Ico 1 n` (was in `LogSineSharpConstant`). -/
theorem sum_Ico_one_telescope {M : Type*} [AddCommGroup M] (G : ℕ → M) {n : ℕ}
    (hn : 1 ≤ n) : ∑ i ∈ Finset.Ico 1 n, (G (i + 1) - G i) = G n - G 1 := by
  rw [Finset.sum_Ico_eq_sum_range]
  have hkey := Finset.sum_range_sub (fun j => G (1 + j)) (n - 1)
  have hshift : (∑ j ∈ Finset.range (n - 1), (G (1 + j + 1) - G (1 + j)))
      = ∑ j ∈ Finset.range (n - 1), (G (1 + (j + 1)) - G (1 + j)) :=
    Finset.sum_congr rfl fun j _ => by rw [Nat.add_assoc]
  rw [hshift, hkey]
  have hn1 : 1 + (n - 1) = n := by omega
  rw [hn1]

/-- Non-negativity of the per-cell Euler–Maclaurin bracket width (was in
`EulerMaclaurinFirst`): for `f'` antitone on `[a, a + h]` with `0 < h`,
`h²·½·(f'(a) − f'(a + h)) ≥ 0`. Any ordered commutative ring in which `2` is
invertible. -/
theorem cell_defect_width_nonneg {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Invertible (2 : K)] {f' : K → K} {a h : K} (hh : 0 < h)
    (hanti : AntitoneOn f' (Set.Icc a (a + h))) :
    0 ≤ h ^ 2 * ⅟2 * (f' a - f' (a + h)) := by
  have hab : a ≤ a + h := by linarith
  have hfa : f' (a + h) ≤ f' a := hanti ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab
  have h2 : (2 : K) * ⅟2 = 1 := mul_invOf_self 2
  have hhalf : (0 : K) ≤ ⅟2 := by nlinarith
  have hh2 : (0 : K) ≤ h ^ 2 * ⅟2 := mul_nonneg (sq_nonneg h) hhalf
  exact mul_nonneg hh2 (sub_nonneg.mpr hfa)

/-- Matching the Kashaev leading exponent `V/ℏ_K` to `V/ℏ_q²` forces `ℏ_K = ℏ_q²`
(was in `MuonKashaevReading`, over a field). Over any commutative ring, with the
divisions written as `Ring.inverse` and the non-zero hypotheses as units. -/
theorem leading_match_forces_hbar_sq {R : Type*} [CommRing R] {V hK hq : R}
    (hV : IsUnit V) (hK0 : IsUnit hK) (hq0 : IsUnit hq)
    (heq : V * Ring.inverse hK = V * Ring.inverse (hq ^ 2)) :
    hK = hq ^ 2 := by
  have h1 : Ring.inverse hK = Ring.inverse (hq ^ 2) := hV.mul_left_cancel heq
  have hk : hK * Ring.inverse hK = 1 := Ring.mul_inverse_cancel hK hK0
  have hq2 : (hq ^ 2) * Ring.inverse (hq ^ 2) = 1 := Ring.mul_inverse_cancel _ (hq0.pow 2)
  calc hK = hK * (hq ^ 2 * Ring.inverse (hq ^ 2)) := by rw [hq2, mul_one]
    _ = hq ^ 2 * (hK * Ring.inverse hK) := by rw [h1]; ring
    _ = hq ^ 2 := by rw [hk, mul_one]

/-! ### Rotation sequence and the algebraic Gaussian tail

`rot C S j = (x_j, w_j)` with `(x₀, w₀) = (0, 1)` and the rotation step
`x_{j+1} = C x_j + S w_j`, `w_{j+1} = C w_j − S x_j`. At `C = cos h`, `S = sin h` this is
`(sin jh, cos jh)`, by the angle-addition formulas. The tail of the Kashaev terms past the
saddle is controlled by `w_j ≤ −α x_j` (`cot θ_j ≤ −α`): each step adds `S` to `α`
(`rot_cot_step`, the algebraic shadow of `cot` decreasing), and the term ratio is at most
`1 − α S` (`rot_ratio_step`). Chained, `x_{m+i} ≤ x_m ∏_{l<i} (1 − (α + l S) S)`
(`rot_tail_le`): a q-Gaussian in `i`, with no `exp`. -/

section Rotation

variable {R : Type*} [CommRing R]

/-- The rotation sequence `(x_j, w_j)`. -/
def rot (C S : R) : ℕ → R × R
  | 0 => (0, 1)
  | j + 1 => (C * (rot C S j).1 + S * (rot C S j).2, C * (rot C S j).2 - S * (rot C S j).1)

@[simp] theorem rot_zero (C S : R) : rot C S 0 = (0, 1) := rfl

theorem rot_succ_fst (C S : R) (j : ℕ) :
    (rot C S (j + 1)).1 = C * (rot C S j).1 + S * (rot C S j).2 := rfl

theorem rot_succ_snd (C S : R) (j : ℕ) :
    (rot C S (j + 1)).2 = C * (rot C S j).2 - S * (rot C S j).1 := rfl

/-- `x_j² + w_j² = 1` when `C² + S² = 1`. -/
theorem rot_pyth {C S : R} (h : C ^ 2 + S ^ 2 = 1) (j : ℕ) :
    (rot C S j).1 ^ 2 + (rot C S j).2 ^ 2 = 1 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [rot_succ_fst, rot_succ_snd]
    linear_combination ((rot C S j).1 ^ 2 + (rot C S j).2 ^ 2) * h + ih

/-- The Wronskian `w_j x_{j+1} − x_j w_{j+1} = S` (the trigonometric reading is
`sin((j+1)h − jh) = sin h`). -/
theorem rot_wronskian {C S : R} (h : C ^ 2 + S ^ 2 = 1) (j : ℕ) :
    (rot C S j).2 * (rot C S (j + 1)).1 - (rot C S j).1 * (rot C S (j + 1)).2 = S := by
  rw [rot_succ_fst, rot_succ_snd]
  linear_combination S * rot_pyth h j

end Rotation

section RotationOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **One step of the cotangent drift.** If `0 ≤ C ≤ 1`, `0 ≤ S`, `0 ≤ α`, `0 ≤ x_j` and
`w_j ≤ −α x_j`, then `w_{j+1} ≤ −(α + S) x_{j+1}`. -/
theorem rot_cot_step {C S α : K} (hC0 : 0 ≤ C) (hC1 : C ≤ 1) (hS : 0 ≤ S) (hα : 0 ≤ α)
    {j : ℕ} (hx : 0 ≤ (rot C S j).1) (hw : (rot C S j).2 ≤ -α * (rot C S j).1) :
    (rot C S (j + 1)).2 ≤ -(α + S) * (rot C S (j + 1)).1 := by
  rw [rot_succ_fst, rot_succ_snd]
  set x := (rot C S j).1
  set w := (rot C S j).2
  have hcoef : 0 ≤ C + (α + S) * S := by positivity
  have h1 : (C + (α + S) * S) * w ≤ (C + (α + S) * S) * (-α * x) :=
    mul_le_mul_of_nonneg_left hw hcoef
  have h2 : 0 ≤ x * S * (1 - C + α ^ 2 + α * S) := by
    have : 0 ≤ 1 - C + α ^ 2 + α * S := by nlinarith [sq_nonneg α, mul_nonneg hα hS]
    exact mul_nonneg (mul_nonneg hx hS) this
  nlinarith [h1, h2]

/-- **The term ratio past the saddle.** If `0 ≤ C ≤ 1`, `0 ≤ S`, `0 ≤ x_j` and
`w_j ≤ −β x_j`, then `x_{j+1} ≤ (1 − β S) x_j`. -/
theorem rot_ratio_step {C S β : K} (hC1 : C ≤ 1) (hS : 0 ≤ S)
    {j : ℕ} (hx : 0 ≤ (rot C S j).1) (hw : (rot C S j).2 ≤ -β * (rot C S j).1) :
    (rot C S (j + 1)).1 ≤ (1 - β * S) * (rot C S j).1 := by
  rw [rot_succ_fst]
  have h1 : S * (rot C S j).2 ≤ S * (-β * (rot C S j).1) := mul_le_mul_of_nonneg_left hw hS
  have h2 : C * (rot C S j).1 ≤ 1 * (rot C S j).1 := mul_le_mul_of_nonneg_right hC1 hx
  nlinarith [h1, h2]

/-- **The algebraic Gaussian tail.** Start at `m` with `w_m ≤ −α x_m`. If the `x` stay
non-negative on `[m, m+i]` and the factors `1 − (α + l S) S`, `l < i`, are non-negative,
then `x_{m+i} ≤ x_m · ∏_{l<i} (1 − (α + l S) S)` and `w_{m+i} ≤ −(α + i S) x_{m+i}`. -/
theorem rot_tail_le {C S α : K} (hC0 : 0 ≤ C) (hC1 : C ≤ 1) (hS : 0 ≤ S) (hα : 0 ≤ α)
    {m : ℕ} (hw : (rot C S m).2 ≤ -α * (rot C S m).1) (i : ℕ)
    (hx : ∀ l, l ≤ i → 0 ≤ (rot C S (m + l)).1)
    (hf : ∀ l, l < i → 0 ≤ 1 - (α + l * S) * S) :
    (rot C S (m + i)).1 ≤ (rot C S m).1 * ∏ l ∈ range i, (1 - (α + l * S) * S) ∧
      (rot C S (m + i)).2 ≤ -(α + i * S) * (rot C S (m + i)).1 := by
  induction i with
  | zero => simpa using hw
  | succ i ih =>
    obtain ⟨ih1, ih2⟩ := ih (fun l hl => hx l (by omega)) (fun l hl => hf l (by omega))
    have hxi : 0 ≤ (rot C S (m + i)).1 := hx i (by omega)
    have hαi : 0 ≤ α + i * S := by positivity
    have hstep := rot_ratio_step hC1 hS hxi ih2
    have hcot := rot_cot_step hC0 hC1 hS hαi hxi ih2
    have hfi : 0 ≤ 1 - (α + i * S) * S := hf i (by omega)
    refine ⟨?_, ?_⟩
    · rw [Finset.prod_range_succ, ← Nat.add_assoc]
      calc (rot C S (m + i + 1)).1 ≤ (1 - (α + i * S) * S) * (rot C S (m + i)).1 := hstep
        _ ≤ (1 - (α + i * S) * S) * ((rot C S m).1 * ∏ l ∈ range i, (1 - (α + l * S) * S)) :=
            mul_le_mul_of_nonneg_left ih1 hfi
        _ = _ := by ring
    · rw [← Nat.add_assoc]
      have : (α + ((i + 1 : ℕ) : K) * S) = α + i * S + S := by push_cast; ring
      rw [this]
      exact hcot

/-- Products of bounded non-negative factors: if `0 ≤ y_{m+i} ≤ b_i` for `1 ≤ i ≤ d` and
`y ≥ 0`, then `g_{m+d} ≤ g_m · ∏_{i=1}^{d} b_i`. -/
theorem levelProd_add_le {y b : ℕ → K} (hy : ∀ j, 0 ≤ y j) {m : ℕ} (d : ℕ)
    (hb : ∀ i, 1 ≤ i → i ≤ d → y (m + i) ≤ b i) :
    levelProd y (m + d) ≤ levelProd y m * ∏ i ∈ Icc 1 d, b i := by
  induction d with
  | zero => simp
  | succ d ih =>
    have ih' := ih fun i h1 h2 => hb i h1 (by omega)
    have hbd : y (m + (d + 1)) ≤ b (d + 1) := hb (d + 1) (by omega) le_rfl
    have hg : 0 ≤ levelProd y (m + d) := levelProd_nonneg hy _
    have hyd : 0 ≤ y (m + (d + 1)) := hy _
    rw [← Nat.add_assoc, levelProd_succ, Finset.prod_Icc_succ_top (by omega), ← mul_assoc]
    have hb0 : 0 ≤ b (d + 1) := le_trans hyd hbd
    calc levelProd y (m + d) * y (m + d + 1)
        ≤ levelProd y (m + d) * b (d + 1) := mul_le_mul_of_nonneg_left hbd hg
      _ ≤ (levelProd y m * ∏ i ∈ Icc 1 d, b i) * b (d + 1) :=
          mul_le_mul_of_nonneg_right ih' hb0

end RotationOrdered

end QOU.Core.KashaevLevelProduct

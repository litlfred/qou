import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import QOU.MassTheory.TwoTermTowerCounts

/-!
# Colour–fidelity tower on chain words: one-step recursion, bounded whole-word binding,
# and why the per-bond sum is not derived from the multiplicative chart

Pure algebra and real analysis; no measured value.

The colour–fidelity tower (`def:mass-tower-colour-fidelity`) is
`M = Σ_k w_k (f(x_k) − f(1))` over colours `k`, with chart values `x_k = 1/R̂_k ∈ (0, 1]`.
Owner ruling 2026-12-05: on a composite link the chart is taken per prime piece and
multiplied. If the closure of a chain word is the connected sum of its pieces (named hypothesis,
not proved here: the pn bond letter is an averaged letter, not a braid), the chart of a chain is
the product of the piece charts (`chainChart`). This file proves, for any finite colour set,
any weights and any slot function `f`:

* `tower_step`: the one-step recursion `M(l ++ [p]) = Σ_k w_k (f(X_k(l) · p_k) − f(1))`;
* `tower_step_deficit`: `M(l ++ [p]) = M(l) + M(p) + Σ_k w_k D(X_k(l), p_k)` with the Cauchy
  deficit `D(x, y) = f(xy) − f(x) − f(y) + f(1)`;
* `chainChart_mem_Icc`, `tower_bounds`, `binding_bounded`: if `w ≥ 0`, `f` is monotone on
  `[0, 1]` and every piece chart lies in `[0, 1]`, then every whole-word tower lies in
  `[−Σ w_k (f 1 − f 0), 0]`, so the whole-word binding `M(free) − M(atom)` is bounded by
  `Σ w_k (f 1 − f 0)` for every chain length: the binding per nucleon tends to `0`;
* `const_of_deficit_zero`: if `D ≡ 0` on `(0, 1]²` and `f` is bounded on `(0, 1]`, then `f` is
  constant on `(0, 1]`. So for a non-constant bounded slot function the whole-word tower is never
  the per-bond sum for all chart values: the production per-bond binding is a separate choice,
  not a consequence of the multiplicative chart.

Two further statements locate the missing principle (locality):

* `c20_pos`, `c11_pos`, `c02_pos`, `kappa_pos`, `two_term_binding_not_affine`: for the two-term
  tower of `TwoTermTowerCounts`, if `g` is strictly increasing on `(0, ∞)`, `w > 0`, the nucleon
  slots are positive and every bond slot lies in `(0, 1)`, then `κ > 0` (the doubled coefficient of `TwoTermTowerCounts`), so its binding is not
  affine in `A`. No choice of slot values with nontrivial bonds saturates it.
* `adjSum_snoc_append`, `adjTower_affine`: with the pair sum restricted to adjacent slots, appending
  a fixed block adds a fixed amount (one boundary pair), so the tower of a chain grown block by
  block is affine in the number of blocks.
-/

namespace QOU.MassTheory.MTower.ChainChartRecursion

open Finset

section Tower

variable {ι : Type*} (s : Finset ι) (w : ι → ℝ) (f : ℝ → ℝ)

/-- The tower of a chart vector `x : ι → ℝ` over the colours in `s`. -/
def towerOf (x : ι → ℝ) : ℝ := ∑ k ∈ s, w k * (f (x k) - f 1)

/-- The chart of a chain under the multiplicative (per-prime-piece) ruling. -/
def chainChart (l : List (ι → ℝ)) (k : ι) : ℝ := (l.map fun p => p k).prod

theorem chainChart_append (l : List (ι → ℝ)) (p : ι → ℝ) (k : ι) :
    chainChart (l ++ [p]) k = chainChart l k * p k := by
  simp [chainChart, List.map_append, List.prod_append]

/-- **One-step recursion.** -/
theorem tower_step (l : List (ι → ℝ)) (p : ι → ℝ) :
    towerOf s w f (chainChart (l ++ [p])) = ∑ k ∈ s, w k * (f (chainChart l k * p k) - f 1) := by
  simp only [towerOf, chainChart_append]

/-- The Cauchy deficit of `f`. -/
def deficit (x y : ℝ) : ℝ := f (x * y) - f x - f y + f 1

/-- **Recursion with the deficit.** The whole-word tower is the sum of the old tower and the new
piece's tower plus the weighted deficits. -/
theorem tower_step_deficit (l : List (ι → ℝ)) (p : ι → ℝ) :
    towerOf s w f (chainChart (l ++ [p])) =
      towerOf s w f (chainChart l) + towerOf s w f p
        + ∑ k ∈ s, w k * deficit f (chainChart l k) (p k) := by
  simp only [towerOf, chainChart_append, deficit, ← sum_add_distrib]
  refine sum_congr rfl fun k _ => ?_
  ring

/-- Products of charts in `[0, 1]` stay in `[0, 1]`. -/
theorem chainChart_mem_Icc (l : List (ι → ℝ)) (k : ι)
    (hl : ∀ p ∈ l, p k ∈ Set.Icc (0 : ℝ) 1) : chainChart l k ∈ Set.Icc (0 : ℝ) 1 := by
  induction l with
  | nil => simp [chainChart]
  | cons p l ih =>
    have hp := hl p (by simp)
    have ht := ih fun r hr => hl r (by simp [hr])
    simp only [chainChart, List.map_cons, List.prod_cons] at ht ⊢
    exact ⟨mul_nonneg hp.1 ht.1, mul_le_one₀ hp.2 ht.1 ht.2⟩

/-- **Every tower with charts in `[0, 1]` lies in `[−Σ w (f 1 − f 0), 0]`.** -/
theorem tower_bounds (hw : ∀ k ∈ s, 0 ≤ w k) (hf : MonotoneOn f (Set.Icc 0 1))
    (x : ι → ℝ) (hx : ∀ k ∈ s, x k ∈ Set.Icc (0 : ℝ) 1) :
    -(∑ k ∈ s, w k * (f 1 - f 0)) ≤ towerOf s w f x ∧ towerOf s w f x ≤ 0 := by
  have h1 : (1 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have h0 : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  constructor
  · rw [← sum_neg_distrib]
    refine sum_le_sum fun k hk => ?_
    have := hf h0 (hx k hk) (hx k hk).1
    nlinarith [hw k hk]
  · refine sum_nonpos fun k hk => ?_
    exact mul_nonpos_of_nonneg_of_nonpos (hw k hk)
      (sub_nonpos.mpr (hf (hx k hk) h1 (hx k hk).2))

/-- **The whole-word binding is bounded independently of the chain length.** -/
theorem binding_bounded (hw : ∀ k ∈ s, 0 ≤ w k) (hf : MonotoneOn f (Set.Icc 0 1))
    (x y : ι → ℝ) (hx : ∀ k ∈ s, x k ∈ Set.Icc (0 : ℝ) 1)
    (hy : ∀ k ∈ s, y k ∈ Set.Icc (0 : ℝ) 1) :
    |towerOf s w f x - towerOf s w f y| ≤ ∑ k ∈ s, w k * (f 1 - f 0) := by
  obtain ⟨a1, a2⟩ := tower_bounds s w f hw hf x hx
  obtain ⟨b1, b2⟩ := tower_bounds s w f hw hf y hy
  rw [abs_le]; constructor <;> linarith

/-- Per nucleon: with `n ≥ 1` pieces, `|B| / n ≤ C / n`. -/
theorem binding_per_piece_le (hw : ∀ k ∈ s, 0 ≤ w k) (hf : MonotoneOn f (Set.Icc 0 1))
    (x y : ι → ℝ) (hx : ∀ k ∈ s, x k ∈ Set.Icc (0 : ℝ) 1)
    (hy : ∀ k ∈ s, y k ∈ Set.Icc (0 : ℝ) 1) (n : ℕ) (hn : 0 < n) :
    |towerOf s w f x - towerOf s w f y| / n ≤ (∑ k ∈ s, w k * (f 1 - f 0)) / n :=
  div_le_div_of_nonneg_right (binding_bounded s w f hw hf x y hx hy) (by positivity)

end Tower

section NoGo

variable (f : ℝ → ℝ)

/-- **No-go.** A slot function bounded on `(0, 1]` whose Cauchy deficit vanishes on `(0, 1]²`
is constant there. -/
theorem const_of_deficit_zero
    (hd : ∀ x ∈ Set.Ioc (0 : ℝ) 1, ∀ y ∈ Set.Ioc (0 : ℝ) 1, deficit f x y = 0)
    (M : ℝ) (hM : ∀ x ∈ Set.Ioc (0 : ℝ) 1, |f x| ≤ M) :
    ∀ x ∈ Set.Ioc (0 : ℝ) 1, f x = f 1 := by
  intro x hx
  have hpow : ∀ n : ℕ, x ^ (n + 1) ∈ Set.Ioc (0 : ℝ) 1 :=
    fun n => ⟨pow_pos hx.1 _, pow_le_one₀ hx.1.le hx.2⟩
  have key : ∀ n : ℕ, f (x ^ (n + 1)) - f 1 = ((n : ℝ) + 1) * (f x - f 1) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have h := hd (x ^ (n + 1)) (hpow n) x hx
      unfold deficit at h
      rw [pow_succ]
      push_cast
      linear_combination h + ih
  by_contra hne
  have hpos : 0 < |f x - f 1| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * M / |f x - f 1|)
  have hb : |f (x ^ (n + 1)) - f 1| ≤ 2 * M := by
    have e1 := hM _ (hpow n)
    have e2 := hM 1 ⟨one_pos, le_rfl⟩
    calc |f (x ^ (n + 1)) - f 1| ≤ |f (x ^ (n + 1))| + |f 1| := abs_sub _ _
      _ ≤ 2 * M := by linarith
  rw [key n, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)] at hb
  have h2 := (div_lt_iff₀ hpos).mp hn
  nlinarith

/-- **The per-bond sum is not the whole-word chart.** If `f` is bounded on `(0, 1]` and takes
two different values there, its Cauchy deficit is nonzero somewhere in `(0, 1]²`. -/
theorem exists_deficit_ne_zero (M : ℝ) (hM : ∀ x ∈ Set.Ioc (0 : ℝ) 1, |f x| ≤ M)
    (a : ℝ) (ha : a ∈ Set.Ioc (0 : ℝ) 1) (hfa : f a ≠ f 1) :
    ∃ x ∈ Set.Ioc (0 : ℝ) 1, ∃ y ∈ Set.Ioc (0 : ℝ) 1, deficit f x y ≠ 0 := by
  by_contra h
  push_neg at h
  exact hfa (const_of_deficit_zero f h M hM a ha)

end NoGo

section TwoTermPositive

open QOU.MassTheory.TwoTermTowerCounts

variable (g : ℝ → ℝ) (w p₁ p₂ n₁ n₂ bpp bpn bnn : ℝ)

private theorem gap {t b : ℝ} (hg : StrictMonoOn g (Set.Ioi 0)) (ht : 0 < t) (hb0 : 0 < b)
    (hb1 : b < 1) : 0 < g (t * 1) - g (t * b) :=
  sub_pos.mpr (hg (show t * b ∈ Set.Ioi (0 : ℝ) from mul_pos ht hb0)
    (show t * 1 ∈ Set.Ioi (0 : ℝ) by simpa using ht) (by nlinarith))

theorem c20_pos (hg : StrictMonoOn g (Set.Ioi 0)) (hw : 0 < w) (h₁ : 0 < p₁) (h₂ : 0 < p₂)
    (hb0 : 0 < bpp) (hb1 : bpp < 1) : 0 < c20 g w p₁ p₂ bpp := by
  have e0 := gap g hg one_pos (mul_pos hb0 hb0) (by nlinarith)
  have e1 := gap g hg h₁ hb0 hb1
  have e2 := gap g hg h₂ hb0 hb1
  unfold c20
  simp only [one_mul] at e0 ⊢
  apply mul_pos hw
  nlinarith

theorem c02_pos (hg : StrictMonoOn g (Set.Ioi 0)) (hw : 0 < w) (h₁ : 0 < n₁) (h₂ : 0 < n₂)
    (hb0 : 0 < bnn) (hb1 : bnn < 1) : 0 < c02 g w n₁ n₂ bnn := by
  have e0 := gap g hg one_pos (mul_pos hb0 hb0) (by nlinarith)
  have e1 := gap g hg h₁ hb0 hb1
  have e2 := gap g hg h₂ hb0 hb1
  unfold c02
  simp only [one_mul] at e0 ⊢
  apply mul_pos hw
  nlinarith

theorem c11_pos (hg : StrictMonoOn g (Set.Ioi 0)) (hw : 0 < w) (hp₁ : 0 < p₁) (hp₂ : 0 < p₂)
    (hn₁ : 0 < n₁) (hn₂ : 0 < n₂) (ha0 : 0 < bpp) (ha1 : bpp < 1) (hb0 : 0 < bnn)
    (hb1 : bnn < 1) : 0 < c11 g w p₁ p₂ n₁ n₂ bpp bnn := by
  have e0 := gap g hg one_pos (mul_pos ha0 hb0) (by nlinarith)
  have e1 := gap g hg hp₁ hb0 hb1
  have e2 := gap g hg hp₂ hb0 hb1
  have e3 := gap g hg hn₁ ha0 ha1
  have e4 := gap g hg hn₂ ha0 ha1
  unfold c11
  simp only [one_mul] at e0 ⊢
  apply mul_pos two_pos
  apply mul_pos hw
  nlinarith

theorem kappa_pos (hg : StrictMonoOn g (Set.Ioi 0)) (hw : 0 < w) (hp₁ : 0 < p₁) (hp₂ : 0 < p₂)
    (hn₁ : 0 < n₁) (hn₂ : 0 < n₂) (ha0 : 0 < bpp) (ha1 : bpp < 1) (hb0 : 0 < bnn)
    (hb1 : bnn < 1) : 0 < kappa g w p₁ p₂ n₁ n₂ bpp bnn := by
  unfold kappa
  have := c20_pos g w p₁ p₂ bpp hg hw hp₁ hp₂ ha0 ha1
  have := c11_pos g w p₁ p₂ n₁ n₂ bpp bnn hg hw hp₁ hp₂ hn₁ hn₂ ha0 ha1 hb0 hb1
  have := c02_pos g w n₁ n₂ bnn hg hw hn₁ hn₂ hb0 hb1
  linarith

/-- **The two-term tower never saturates with nontrivial bonds.** -/
theorem two_term_binding_not_affine (hg : StrictMonoOn g (Set.Ioi 0)) (hw : 0 < w)
    (hp₁ : 0 < p₁) (hp₂ : 0 < p₂) (hn₁ : 0 < n₁) (hn₂ : 0 < n₂) (ha0 : 0 < bpp) (ha1 : bpp < 1)
    (hb0 : 0 < bnn) (hb1 : bnn < 1) :
    ¬ ∃ c d : ℝ, ∀ n : ℕ, binding g w p₁ p₂ n₁ n₂ bpp bpn bnn n n = c * n + d := by
  rintro ⟨c, d, h⟩
  have := kappa_eq_zero_of_linear g w p₁ p₂ n₁ n₂ bpp bpn bnn c d h
  have := kappa_pos g w p₁ p₂ n₁ n₂ bpp bnn hg hw hp₁ hp₂ hn₁ hn₂ ha0 ha1 hb0 hb1
  linarith

end TwoTermPositive

section Local

variable {R : Type*} [CommRing R] (g : R → R)

/-- `g(a · head t)`, or `0` when `t` is empty. -/
def headTerm (a : R) : List R → R
  | [] => 0
  | b :: _ => g (a * b)

/-- Sum of `g(vᵢ vᵢ₊₁)` over adjacent slots only. -/
def adjSum : List R → R
  | [] => 0
  | a :: t => headTerm g a t + adjSum t

private theorem headTerm_snoc_append (a v : R) (l m : List R) :
    headTerm g a ((l ++ [v]) ++ m) = headTerm g a (l ++ [v]) := by
  cases l <;> simp [headTerm]

/-- **Locality step.** Joining two chains adds exactly one boundary pair. -/
theorem adjSum_snoc_append (l : List R) (v u : R) (m : List R) :
    adjSum g ((l ++ [v]) ++ (u :: m)) = adjSum g (l ++ [v]) + g (v * u) + adjSum g (u :: m) := by
  induction l with
  | nil => simp [adjSum, headTerm]
  | cons a l ih =>
    have h := headTerm_snoc_append g a v l (u :: m)
    simp only [List.cons_append] at h ⊢
    rw [adjSum, adjSum, h, ih]
    ring

/-- The local tower: single sum plus `w` times the adjacent pair sum. -/
def adjTower (w : R) (l : List R) : R := (l.map g).sum + w * adjSum g l

/-- **A local tower grown block by block is affine in the number of blocks.** -/
theorem adjTower_affine (w v u : R) (m : List R) (L : ℕ → List R)
    (hlast : ∀ n, ∃ l, L n = l ++ [v]) (hstep : ∀ n, L (n + 1) = L n ++ (u :: m)) (n : ℕ) :
    adjTower g w (L n) =
      adjTower g w (L 0) + n * (((u :: m).map g).sum + w * (g (v * u) + adjSum g (u :: m))) := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨l, hl⟩ := hlast n
    rw [hstep n, adjTower, List.map_append, List.sum_append, hl, adjSum_snoc_append, ← hl]
    rw [adjTower] at ih
    push_cast
    linear_combination ih

end Local

end QOU.MassTheory.MTower.ChainChartRecursion

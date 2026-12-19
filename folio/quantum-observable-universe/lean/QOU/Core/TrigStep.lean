import QOU.Core.OddModulus
import MathlibExt.RangeEqIco

/-!
# QOU.Core.TrigStep — cos and sin at rationals on cuts, with modulus and monotonicity

Owner, 2026-12-05. This answers a request from the per-theorem strangler thread for cos and sin
as cuts (exponential family). They are the even and odd parts of the divided-power exponential
tower of `QOU.Core.ExpStep`, `cos x = Σ (−1)ᵏ γ_{2k}(x)` and `sin x = Σ (−1)ᵏ γ_{2k+1}(x)`, with
no `/k!`. Nothing here mentions `ℝ`.

* `trigStep e x` (`e = 0` cos, `e = 1` sin): the `X`-adic tower
  `Σ_{k<n} (−1)ᵏ γ_{2k+e}(1) X^{2k+e}` modulo `(X^{2n+e})`, evaluated at `x`, with rate
  `expRate x (2n+e)`, the exponential's rate (`abs_trig_tail_le`).
* **Uniform modulus on every `[lo, hi]`** (`trigCut_uniformOn`). The stages are Lipschitz with
  constant `expRate X 0` for `|x| ≤ X`, because `|γ_{j+1}(y) − γ_{j+1}(x)| ≤ γ_j(X)|y − x|`
  (`abs_dpow_succ_sub_le`). This is the divided-power form of `d/dx γ_{j+1} = γ_j`.
* **Monotonicity, by pairing** (`pair_mono_gen`): if `X² ≤ p(p+1)` then
  `γ_p(x) − γ_{p+2}(x)` is monotone on `[0, X]`. Hence
  * `cosCut_neg_monoOn`: `x ↦ cos(−x)` is monotone, that is, `cos` is decreasing on `[0, X]`,
    for `X² ≤ 6`;
  * `sinCut_monoOn`: `sin` is monotone on `[−X, X]` for `X² ≤ 2`.
  These ranges are what the pairing gives with no derivative. They are smaller than the full
  `[0, π]` and `[−π/2, π/2]`. Reaching the full ranges needs the double-angle formulas on cuts,
  which is not done here.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.TrigStep

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep QOU.Core.ExpStep
open QOU.Core.CutApply QOU.Core.OddModulus Polynomial Finset

/-! ## The exponential rate is antitone -/

theorem absTerm_anti (x : ℚ) {a b : ℕ} (ha : expIndex x ≤ a) (hab : a ≤ b) :
    absTerm x b ≤ absTerm x a := by
  induction b, hab using Nat.le_induction with
  | base => exact le_rfl
  | succ b hb ih =>
    have := absTerm_halving x b (ha.trans hb)
    linarith [absTerm_nonneg x (b + 1)]

theorem expRate_anti (x : ℚ) {a b : ℕ} (hab : a ≤ b) : expRate x b ≤ expRate x a := by
  set N := expIndex x
  have h0 := absTerm_nonneg x
  unfold expRate
  by_cases hb : N ≤ b
  · rw [if_pos hb]
    by_cases ha : N ≤ a
    · rw [if_pos ha]; linarith [absTerm_anti x ha hab]
    · rw [if_neg ha]
      have := absTerm_anti x le_rfl hb
      have : 0 ≤ ∑ k ∈ range N, absTerm x k := sum_nonneg fun k _ => h0 k
      linarith
  · rw [if_neg hb, if_neg (fun ha => hb (ha.trans hab))]

/-! ## The towers -/

/-- Stage `n`: `Σ_{k<n} (−1)ᵏ γ_{2k+e}(x)`. -/
noncomputable def T (e n : ℕ) (x : ℚ) : ℚ := ∑ k ∈ range n, (-1) ^ k * γ.dpow (2 * k + e) x

noncomputable def trigPoly (e n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C ((-1) ^ k * γ.dpow (2 * k + e) 1) * X ^ (2 * k + e)

noncomputable def trigTower (e : ℕ) : AdicCut ℚ[X] where
  ideal n := xIdeal (2 * n + e)
  ideal_anti := fun _ _ h => xIdeal_anti (by omega)
  stage := trigPoly e
  compat n := by
    rw [trigPoly, trigPoly, sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem eval_trigPoly (e n : ℕ) (x : ℚ) : (trigPoly e n).eval x = T e n x := by
  rw [trigPoly, eval_finset_sum, T]
  refine sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X, mul_assoc, γ_one_mul_pow]

/-- A sum over the indices `2k + e`, `k ∈ [n, m)`, is at most the sum over `[2n+e, 2m+e)`. -/
theorem sum_parity_le (f : ℕ → ℚ) (hf : ∀ j, 0 ≤ f j) (e : ℕ) {n m : ℕ} :
    ∑ k ∈ Ico n m, f (2 * k + e) ≤ ∑ j ∈ Ico (2 * n + e) (2 * m + e), f j := by
  rw [← sum_image (f := f) (s := Ico n m) (g := fun k => 2 * k + e) (fun a _ b _ h => by
    simp only at h; omega)]
  refine sum_le_sum_of_subset_of_nonneg ?_ (fun j _ _ => hf j)
  intro j hj
  simp only [mem_image, mem_Ico] at hj ⊢
  omega

theorem abs_trig_tail_le (e : ℕ) (x : ℚ) {n m : ℕ} (hnm : n ≤ m) :
    |∑ k ∈ Ico n m, (-1) ^ k * γ.dpow (2 * k + e) x| ≤ expRate x (2 * n + e) := by
  calc |∑ k ∈ Ico n m, (-1) ^ k * γ.dpow (2 * k + e) x|
      ≤ ∑ k ∈ Ico n m, |(-1) ^ k * γ.dpow (2 * k + e) x| := abs_sum_le_sum_abs _ _
    _ = ∑ k ∈ Ico n m, absTerm x (2 * k + e) := by
        refine sum_congr rfl fun k _ => ?_
        rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_γ]
    _ ≤ ∑ j ∈ Ico (2 * n + e) (2 * m + e), absTerm x j := sum_parity_le _ (absTerm_nonneg x) e
    _ ≤ expRate x (2 * n + e) := sum_Ico_absTerm_le x (by omega)

/-- **cos (`e = 0`) and sin (`e = 1`) at a rational point, in adelic form.** -/
noncomputable def trigStep (e : ℕ) (x : ℚ) : AdelicStep ℚ[X] ℚ where
  tower := trigTower e
  real := evalRingHom x
  rate n := expRate x (2 * n + e)
  tail n m hnm := by
    show |(trigPoly e m).eval x - (trigPoly e n).eval x| ≤ expRate x (2 * n + e)
    rw [eval_trigPoly, eval_trigPoly, T, T, ← sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    exact abs_trig_tail_le e x hnm
  rate_small ε hε := by
    obtain ⟨n0, hn0⟩ := expRate_small x ε hε
    exact ⟨n0, lt_of_le_of_lt (expRate_anti x (by omega)) hn0⟩

theorem trigStep_realStage (e : ℕ) (x : ℚ) (n : ℕ) : (trigStep e x).realStage n = T e n x :=
  eval_trigPoly e n x

/-- The trig cut. -/
noncomputable def trigCut (e : ℕ) (x : ℚ) : Cut ℚ := (trigStep e x).realCut

theorem lower_probe (e : ℕ) (x : ℚ) (n : ℕ) :
    (trigCut e x).lower (T e n x - expRate x (2 * n + e)) := by
  refine ⟨n, fun m hm => ?_⟩
  have h := (trigStep e x).tail n m hm
  have e1 := trigStep_realStage e x m
  have e2 := trigStep_realStage e x n
  simp only [AdelicStep.realStage] at e1 e2
  rw [e1, e2] at h
  have hr : (trigStep e x).rate n = expRate x (2 * n + e) := rfl
  rw [hr] at h
  show _ ≤ (trigStep e x).realStage m
  rw [trigStep_realStage]
  linarith [(abs_le.mp h).1]

theorem upper_probe (e : ℕ) (x : ℚ) (n : ℕ) :
    (trigCut e x).upper (T e n x + expRate x (2 * n + e)) := by
  refine ⟨n, fun m hm => ?_⟩
  have h := (trigStep e x).tail n m hm
  have e1 := trigStep_realStage e x m
  have e2 := trigStep_realStage e x n
  simp only [AdelicStep.realStage] at e1 e2
  rw [e1, e2] at h
  have hr : (trigStep e x).rate n = expRate x (2 * n + e) := rfl
  rw [hr] at h
  show (trigStep e x).realStage m ≤ _
  rw [trigStep_realStage]
  linarith [(abs_le.mp h).2]

/-! ## Uniform modulus -/

theorem γ_mono {k : ℕ} {a b : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) : γ.dpow k a ≤ γ.dpow k b := by
  rw [← γ_one_mul_pow k a, ← γ_one_mul_pow k b]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ha hab k) (γ_nonneg k zero_le_one)

/-- `|γ_{j+1}(y) − γ_{j+1}(x)| ≤ γ_j(X)|y − x|` for `|x|, |y| ≤ X`. -/
theorem abs_dpow_succ_sub_le {x y X : ℚ} (hx : |x| ≤ X) (hy : |y| ≤ X) (j : ℕ) :
    |γ.dpow (j + 1) y - γ.dpow (j + 1) x| ≤ γ.dpow j X * |y - x| := by
  have hX : 0 ≤ X := (abs_nonneg x).trans hx
  rw [← γ_one_mul_pow, ← γ_one_mul_pow (j + 1) x, ← mul_sub, abs_mul,
    abs_of_nonneg (γ_nonneg _ zero_le_one)]
  have h1 := abs_pow_sub_pow_le hy hx (j + 1)
  rw [show j + 1 - 1 = j by omega] at h1
  have hrec := succ_mul_γ j 1
  rw [one_mul] at hrec
  calc γ.dpow (j + 1) 1 * |y ^ (j + 1) - x ^ (j + 1)|
      ≤ γ.dpow (j + 1) 1 * (((j + 1 : ℕ) : ℚ) * X ^ j * |y - x|) :=
        mul_le_mul_of_nonneg_left h1 (γ_nonneg _ zero_le_one)
    _ = (((j : ℚ) + 1) * γ.dpow (j + 1) 1) * X ^ j * |y - x| := by push_cast; ring
    _ = γ.dpow j X * |y - x| := by rw [hrec, γ_one_mul_pow]

/-- Lipschitz stages: `|T e n y − T e n x| ≤ expRate X 0 · |y − x|`. -/
theorem abs_T_sub_le (e : ℕ) {x y X : ℚ} (hx : |x| ≤ X) (hy : |y| ≤ X) (n : ℕ) :
    |T e n y - T e n x| ≤ expRate X 0 * |y - x| := by
  have hX : 0 ≤ X := (abs_nonneg x).trans hx
  set Δ : ℕ → ℚ := fun j => |γ.dpow j y - γ.dpow j x|
  have hΔ0 : Δ 0 = 0 := by simp [Δ, γ.dpow_zero Submodule.mem_top]
  rw [T, T, ← sum_sub_distrib]
  calc |∑ k ∈ range n, ((-1) ^ k * γ.dpow (2 * k + e) y - (-1) ^ k * γ.dpow (2 * k + e) x)|
      ≤ ∑ k ∈ range n, Δ (2 * k + e) := by
        refine (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun k _ => ?_))
        rw [← mul_sub, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
    _ ≤ ∑ j ∈ range (2 * n + e + 1), Δ j := by
        have := sum_parity_le Δ (fun j => abs_nonneg _) e (n := 0) (m := n)
        simp only [mul_zero, zero_add, ← range_eq_Ico_fun] at this
        refine this.trans (sum_le_sum_of_subset_of_nonneg ?_ (fun j _ _ => abs_nonneg _))
        intro j hj; simp only [mem_range, mem_Ico] at hj ⊢; omega
    _ = ∑ j ∈ range (2 * n + e), Δ (j + 1) := by rw [sum_range_succ', hΔ0, add_zero]
    _ ≤ ∑ j ∈ range (2 * n + e), absTerm X j * |y - x| := by
        refine sum_le_sum fun j _ => ?_
        rw [absTerm, abs_of_nonneg hX]
        exact abs_dpow_succ_sub_le hx hy j
    _ = (∑ j ∈ Ico 0 (2 * n + e), absTerm X j) * |y - x| := by rw [sum_mul, range_eq_Ico_fun]
    _ ≤ expRate X 0 * |y - x| :=
        mul_le_mul_of_nonneg_right (sum_Ico_absTerm_le X (Nat.zero_le _)) (abs_nonneg _)

theorem expRate_le_of_abs {x X : ℚ} (hx : |x| ≤ X) {m : ℕ} (hm : expIndex X ≤ m) :
    expRate x m ≤ expRate X m := by
  have hX : 0 ≤ X := (abs_nonneg x).trans hx
  have hix : expIndex x ≤ expIndex X := Nat.ceil_mono (by rw [abs_of_nonneg hX]; linarith)
  rw [expRate, expRate, if_pos (hix.trans hm), if_pos hm, absTerm, absTerm, abs_of_nonneg hX]
  linarith [γ_mono (k := m) (abs_nonneg x) hx]

/-- **Uniform modulus** of cos and sin on every `[lo, hi]`. -/
theorem trigCut_uniformOn (e : ℕ) (lo hi : ℚ) : Cut.UniformOn (trigCut e) lo hi := by
  set X := max |lo| |hi|
  have hin : ∀ y, lo ≤ y → y ≤ hi → |y| ≤ X := fun y h1 h2 => abs_le_max_abs_abs h1 h2
  intro ε hε
  set L := expRate X 0 + 1
  have hL0 : 0 < L := by
    have : 0 ≤ expRate X 0 := by
      have := sum_Ico_absTerm_le X (le_refl 0); simpa using this
    linarith
  obtain ⟨n1, hn1⟩ := expRate_small X (ε / 3) (by positivity)
  set n := n1 + expIndex X
  have hn : expRate X (2 * n + e) < ε / 3 :=
    lt_of_le_of_lt (expRate_anti X (by omega)) hn1
  have hidx : expIndex X ≤ 2 * n + e := by omega
  refine ⟨ε / 3 / L, by positivity, fun a' b' h1 h2 h3 h4 => ?_⟩
  have ha := hin a' h1 (h2.trans h3)
  have hb := hin b' (h1.trans h2) h3
  refine ⟨_, _, lower_probe e a' n, upper_probe e b' n, ?_⟩
  have hlip := abs_T_sub_le e ha hb n
  have hdist : |b' - a'| ≤ ε / 3 / L := by rw [abs_of_nonneg (by linarith)]; exact h4
  have hstage : T e n b' - T e n a' ≤ ε / 3 := by
    have e1 : expRate X 0 * |b' - a'| ≤ L * (ε / 3 / L) :=
      mul_le_mul (by linarith) hdist (abs_nonneg _) hL0.le
    rw [mul_div_cancel₀ _ hL0.ne'] at e1
    linarith [(abs_le.mp hlip).2]
  have r1 := expRate_le_of_abs ha hidx
  have r2 := expRate_le_of_abs hb hidx
  linarith

/-! ## Monotonicity by pairing -/

/-- `p(b^{p+2} − a^{p+2}) ≤ p(p+1)(p+2)(b^p − a^p)` on `[0, X]` when `X² ≤ p(p+1)`. -/
theorem pair_mono_gen {a b X : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ X) {p : ℕ} (hp : 1 ≤ p)
    (hX : X ^ 2 ≤ p * (p + 1)) :
    (b ^ (p + 2) - a ^ (p + 2)) ≤ (p + 1) * (p + 2) * (b ^ p - a ^ p) := by
  have hge := pow_sub_pow_ge ha hab p
  have hD : 0 ≤ b ^ p - a ^ p := sub_nonneg.mpr (pow_le_pow_left₀ ha hab p)
  have hp1 : (1 : ℚ) ≤ p := by exact_mod_cast hp
  have hX0 : 0 ≤ X := ha.trans (hab.trans hb)
  have hb2 : b ^ 2 ≤ X ^ 2 := pow_le_pow_left₀ (ha.trans hab) hb 2
  have hap : a ^ p ≤ X * a ^ (p - 1) := by
    have e : a ^ p = a * a ^ (p - 1) := by rw [← pow_succ', Nat.sub_add_cancel hp]
    rw [e]
    exact mul_le_mul_of_nonneg_right (hab.trans hb) (pow_nonneg ha _)
  have hba : 0 ≤ b - a := by linarith
  have e : b ^ (p + 2) - a ^ (p + 2) = b ^ 2 * (b ^ p - a ^ p) + a ^ p * ((b - a) * (b + a)) := by
    ring
  -- `a^p (b−a)(b+a) ≤ 2X² a^{p−1}(b−a) ≤ (2X²/p)(b^p − a^p)`
  have t2 : (p : ℚ) * (a ^ p * ((b - a) * (b + a))) ≤ 2 * X ^ 2 * (b ^ p - a ^ p) := by
    have h1 : (b - a) * (b + a) ≤ (b - a) * (2 * X) :=
      mul_le_mul_of_nonneg_left (by linarith) hba
    have h2 : a ^ p * ((b - a) * (b + a)) ≤ X * a ^ (p - 1) * ((b - a) * (2 * X)) :=
      mul_le_mul hap h1 (mul_nonneg hba (by linarith)) (mul_nonneg hX0 (pow_nonneg ha _))
    have h3 : (p : ℚ) * (X * a ^ (p - 1) * ((b - a) * (2 * X)))
        = 2 * X ^ 2 * (p * a ^ (p - 1) * (b - a)) := by ring
    have h4 := mul_le_mul_of_nonneg_left hge (show (0 : ℚ) ≤ 2 * X ^ 2 by positivity)
    nlinarith [mul_le_mul_of_nonneg_left h2 (show (0 : ℚ) ≤ p by linarith)]
  have t1 : b ^ 2 * (b ^ p - a ^ p) ≤ X ^ 2 * (b ^ p - a ^ p) :=
    mul_le_mul_of_nonneg_right hb2 hD
  -- `p · LHS ≤ (p+2) X² D ≤ p(p+1)(p+2) D`
  have hpos : (0 : ℚ) < p := by linarith
  have key : (p : ℚ) * (b ^ (p + 2) - a ^ (p + 2)) ≤ p * ((p + 1) * (p + 2) * (b ^ p - a ^ p)) := by
    rw [e]
    have h5 : ((p : ℚ) + 2) * X ^ 2 * (b ^ p - a ^ p)
        ≤ (p + 2) * (p * (p + 1)) * (b ^ p - a ^ p) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hX (by positivity)) hD
    nlinarith
  exact le_of_mul_le_mul_left key hpos

/-- `γ_p(x) − γ_{p+2}(x)` is monotone on `[0, X]` when `X² ≤ p(p+1)`. -/
theorem dpow_pair_mono {a b X : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ X) {p : ℕ} (hp : 1 ≤ p)
    (hX : X ^ 2 ≤ p * (p + 1)) :
    γ.dpow p a - γ.dpow (p + 2) a ≤ γ.dpow p b - γ.dpow (p + 2) b := by
  have hpm := pair_mono_gen ha hab hb hp hX
  have r1 := succ_mul_γ p 1
  have r2 := succ_mul_γ (p + 1) 1
  rw [one_mul] at r1 r2
  have hc : γ.dpow p 1 = ((p : ℚ) + 1) * ((p : ℚ) + 2) * γ.dpow (p + 2) 1 := by
    rw [← r1, ← r2]; push_cast; ring
  rw [← γ_one_mul_pow p a, ← γ_one_mul_pow p b, ← γ_one_mul_pow (p + 2) a,
    ← γ_one_mul_pow (p + 2) b, hc]
  have hg : 0 ≤ γ.dpow (p + 2) 1 := γ_nonneg _ zero_le_one
  nlinarith [mul_le_mul_of_nonneg_left hpm hg]

theorem dpow_neg (k : ℕ) (y : ℚ) : γ.dpow k (-y) = (-1) ^ k * γ.dpow k y := by
  rw [← γ_one_mul_pow, ← γ_one_mul_pow k y, neg_pow]; ring

/-- Odd cos stages `T 0 (2n+1)` are antitone on `[0, X]`, `X² ≤ 6`. -/
theorem cos_stage_anti {a b X : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ X) (hX : X ^ 2 ≤ 6)
    (n : ℕ) : T 0 (2 * n + 1) b ≤ T 0 (2 * n + 1) a := by
  induction n with
  | zero => simp [T, γ.dpow_zero Submodule.mem_top]
  | succ n ih =>
    have e : ∀ y, T 0 (2 * (n + 1) + 1) y
        = T 0 (2 * n + 1) y - (γ.dpow (4 * n + 2) y - γ.dpow (4 * n + 2 + 2) y) := fun y => by
      have i1 : 2 * (2 * n + 1) + 0 = 4 * n + 2 := by ring
      have i2 : 2 * (2 * n + 1 + 1) + 0 = 4 * n + 2 + 2 := by ring
      rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 1 + 1 by ring, T, sum_range_succ, sum_range_succ,
        ← T, i1, i2, Odd.neg_one_pow ⟨n, rfl⟩, Even.neg_one_pow ⟨n + 1, by ring⟩]
      ring
    rw [e, e]
    have hX' : X ^ 2 ≤ ((4 * n + 2 : ℕ) : ℚ) * (((4 * n + 2 : ℕ) : ℚ) + 1) := by
      push_cast; nlinarith
    have := dpow_pair_mono ha hab hb (p := 4 * n + 2) (by omega) hX'
    linarith

/-- Even sin stages `T 1 (2n)` are monotone on `[0, X]`, `X² ≤ 2`. -/
theorem sin_stage_mono {a b X : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ X) (hX : X ^ 2 ≤ 2)
    (n : ℕ) : T 1 (2 * n) a ≤ T 1 (2 * n) b := by
  induction n with
  | zero => simp [T]
  | succ n ih =>
    have e : ∀ y, T 1 (2 * (n + 1)) y
        = T 1 (2 * n) y + (γ.dpow (4 * n + 1) y - γ.dpow (4 * n + 1 + 2) y) := fun y => by
      have i1 : 2 * (2 * n) + 1 = 4 * n + 1 := by ring
      have i2 : 2 * (2 * n + 1) + 1 = 4 * n + 1 + 2 := by ring
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, T, sum_range_succ, sum_range_succ, ← T,
        i1, i2, Even.neg_one_pow ⟨n, by ring⟩, Odd.neg_one_pow ⟨n, rfl⟩]
      ring
    rw [e, e]
    have hX' : X ^ 2 ≤ ((4 * n + 1 : ℕ) : ℚ) * (((4 * n + 1 : ℕ) : ℚ) + 1) := by
      push_cast; nlinarith
    have := dpow_pair_mono ha hab hb (p := 4 * n + 1) (by omega) hX'
    linarith

theorem T_sin_neg (n : ℕ) (y : ℚ) : T 1 n (-y) = -T 1 n y := by
  rw [T, T, ← sum_neg_distrib]
  refine sum_congr rfl fun k _ => ?_
  rw [dpow_neg, pow_succ, pow_mul, neg_one_sq, one_pow]; ring

/-- Even sin stages are monotone on `[−X, X]`, `X² ≤ 2`. -/
theorem sin_stage_mono' {a b X : ℚ} (ha : -X ≤ a) (hab : a ≤ b) (hb : b ≤ X) (hX : X ^ 2 ≤ 2)
    (n : ℕ) : T 1 (2 * n) a ≤ T 1 (2 * n) b := by
  have h0 : T 1 (2 * n) 0 = 0 := by
    simp [T, γ.dpow_eval_zero (I := ⊤) (n := _)]
  rcases le_total 0 a with ha0 | ha0
  · exact sin_stage_mono ha0 hab hb hX n
  rcases le_total b 0 with hb0 | hb0
  · have := sin_stage_mono (neg_nonneg.mpr hb0) (neg_le_neg hab) (by linarith) hX n
    rw [T_sin_neg, T_sin_neg] at this
    linarith
  · have h1 := sin_stage_mono le_rfl (neg_nonneg.mpr ha0) (by linarith) hX n
    have h2 := sin_stage_mono le_rfl hb0 hb hX n
    rw [T_sin_neg] at h1
    linarith

/-- **`sin` is monotone on cuts** over `[lo, hi]` with `lo² ≤ 2`, `hi² ≤ 2`. -/
theorem sinCut_monoOn {lo hi : ℚ} (hlo : lo ^ 2 ≤ 2) (hhi : hi ^ 2 ≤ 2) :
    Cut.MonoOn (trigCut 1) lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hX : (max |lo| |hi|) ^ 2 ≤ 2 := by
    rcases le_total |lo| |hi| with h | h
    · rw [max_eq_right h, sq_abs]; exact hhi
    · rw [max_eq_left h, sq_abs]; exact hlo
  have ha' := abs_le_max_abs_abs h1 (h2.trans h3)
  have hb' := abs_le_max_abs_abs (h1.trans h2) h3
  obtain ⟨N, hN⟩ := ha
  obtain ⟨M, hM⟩ := hb
  set K := 2 * max N M
  have hA := hN K (by omega)
  have hB := hM K (by omega)
  rw [trigStep_realStage] at hA hB
  have hm := sin_stage_mono' (X := max |lo| |hi|) (by linarith [(abs_le.mp ha').1]) h2
    (by linarith [(abs_le.mp hb').2]) hX (max N M)
  linarith

/-- **`cos` is decreasing on cuts**: `x ↦ cos(−x)` is monotone over `[lo, hi]` with
`lo² ≤ 6`, `hi ≤ 0`. (`cos` is even, so `cos(−x) = cos x`; this is `cos` decreasing on
`[−hi, −lo] ⊂ [0, √6]`, in the form `applyMono` takes.) -/
theorem cosCut_neg_monoOn {lo hi : ℚ} (hlo : lo ^ 2 ≤ 6) (hhi : hi ≤ 0) :
    Cut.MonoOn (fun x => trigCut 0 (-x)) lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  obtain ⟨N, hN⟩ := ha
  obtain ⟨M, hM⟩ := hb
  set K := 2 * max N M + 1
  have hA := hN K (by omega)
  have hB := hM K (by omega)
  rw [trigStep_realStage] at hA hB
  have hX : (-lo) ^ 2 ≤ 6 := by rw [neg_sq]; exact hlo
  have hm := cos_stage_anti (X := -lo) (a := -b') (b := -a') (by linarith) (by linarith)
    (by linarith) hX (max N M)
  linarith

end QOU.Core.TrigStep

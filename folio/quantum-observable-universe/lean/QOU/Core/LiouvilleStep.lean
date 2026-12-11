import QOU.Core.TowerProfile
import QOU.Core.ExpStep

/-!
# QOU.Core.LiouvilleStep — a Liouville number, transcendental on cuts

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:10–21:14Z:
Liouville-type growth, one framing for every family; family `Bridges/Liouville/`,
"transcendence comes from approximation speed alone").

`L = Σ_{k≥0} t^{(k+1)!}` with `t = 1/10`, as an `X`-adic tower
`Σ_{k<n} X^{(k+1)!}` modulo `(X^{(n+1)!})` evaluated at `X = t`.

* **Rate.** Consecutive terms at least halve, so the tail from `n` is at most
  `2 t^{(n+1)!}` (the halving lemma of `QOU.Core.ExpStep`).
* **Profile.** Stage `n` has denominator `Dₙ = 10^{n!}`.
* **Liouville scale.** `C · 2t^{(n+1)!} · Dₙᵈ = 2C · 10^{(d−n−1)·n!}`, below `1`
  for large `n` (`liouvilleScale`).
* **Transcendence on cuts** (`liouvilleStep_not_root`): no nonzero integer
  polynomial vanishes on the cut, by `QOU.Core.Profile.not_root_of_liouvilleScale`.
  All over `ℚ`; no `ℝ`, no conjecture.

Human statement: *the partial sums of `Σ 10^{−(k+1)!}` form a located cut that is
not a root of any nonzero integer polynomial.*

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LiouvilleStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ExpStep QOU.Core.Profile
open QOU.Core.Atlas Polynomial Finset

/-- The base point `t = 1/10`. -/
def t : ℚ := (10 : ℚ)⁻¹

theorem t_pos : 0 < t := by unfold t; norm_num
theorem t_le_half : t ≤ 1 / 2 := by unfold t; norm_num

/-- The exponents `e k = (k+1)!`. -/
def e (k : ℕ) : ℕ := (k + 1).factorial

theorem e_lt_succ (k : ℕ) : e k < e (k + 1) := by
  unfold e
  rw [Nat.factorial_succ (k + 1)]
  have := Nat.factorial_pos (k + 1)
  nlinarith

theorem e_mono : Monotone e := monotone_nat_of_le_succ fun k => (e_lt_succ k).le

/-- Stage `n`: `Σ_{k<n} X^{(k+1)!}`. -/
noncomputable def lPoly (n : ℕ) : ℚ[X] := ∑ k ∈ range n, X ^ e k

/-- **Finite places.** The stages agree modulo `(X^{(n+1)!})`. -/
noncomputable def lTower : AdicCut ℚ[X] where
  ideal n := xIdeal (e n)
  ideal_anti := fun _ _ h => xIdeal_anti (e_mono h)
  stage := lPoly
  compat n := by
    rw [lPoly, lPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.subset_span rfl

/-- The terms `a k = t^{(k+1)!}`. -/
def a (k : ℕ) : ℚ := t ^ e k

theorem a_pos (k : ℕ) : 0 < a k := pow_pos t_pos _

theorem a_halving (k : ℕ) : 2 * a (k + 1) ≤ a k := by
  unfold a
  have h := e_lt_succ k
  obtain ⟨j, hj⟩ : ∃ j, e (k + 1) = e k + (j + 1) := ⟨e (k + 1) - e k - 1, by omega⟩
  rw [hj, pow_add, pow_succ]
  have h1 : t ^ j ≤ 1 := pow_le_one₀ t_pos.le (by linarith [t_le_half])
  have h2 := pow_pos t_pos (e k)
  have h4 : t ^ j * t ≤ 1 / 2 := (mul_le_of_le_one_left t_pos.le h1).trans t_le_half
  have h5 : t ^ e k * (t ^ j * t) ≤ t ^ e k * (1 / 2) := mul_le_mul_of_nonneg_left h4 h2.le
  linarith

theorem eval_lPoly (n : ℕ) : (lPoly n).eval t = ∑ k ∈ range n, a k := by
  rw [lPoly, eval_finset_sum]
  exact Finset.sum_congr rfl fun k _ => by rw [eval_pow, eval_X]; rfl

/-- The rate `2 t^{(n+1)!}`. -/
def lRate (n : ℕ) : ℚ := 2 * a n

/-- **`L` in adelic form.** -/
noncomputable def liouvilleStep : AdelicStep ℚ[X] ℚ where
  tower := lTower
  real := evalRingHom t
  rate := lRate
  tail n m hnm := by
    show |(lPoly m).eval t - (lPoly n).eval t| ≤ lRate n
    rw [eval_lPoly, eval_lPoly, ← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left,
      abs_of_nonneg (Finset.sum_nonneg fun k _ => (a_pos k).le)]
    exact sum_Ico_le_two_mul_of_halving (fun k => (a_pos k).le) (fun k _ => a_halving k) hnm
  rate_small ε hε := by
    obtain ⟨j, hj⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by unfold t; norm_num : t < 1)
    refine ⟨j, ?_⟩
    have : a j ≤ t ^ j := pow_le_pow_of_le_one t_pos.le (by unfold t; norm_num)
      (Nat.self_le_factorial (j + 1) |>.trans' (Nat.le_succ j))
    unfold lRate; linarith

theorem liouvilleStep_realStage (n : ℕ) : liouvilleStep.realStage n = ∑ k ∈ range n, a k :=
  eval_lPoly n

/-- The stages strictly increase, so they take infinitely many values. -/
theorem realStage_injective : Function.Injective liouvilleStep.realStage := by
  have hs : StrictMono liouvilleStep.realStage := strictMono_nat_of_lt_succ fun n => by
    rw [liouvilleStep_realStage, liouvilleStep_realStage, Finset.sum_range_succ]
    linarith [a_pos n]
  exact hs.injective

/-! ## Profile: denominators `10^{n!}` -/

theorem a_mul_den (k n : ℕ) (hk : k < n) :
    a k * (10 : ℚ) ^ n.factorial = (10 : ℚ) ^ (n.factorial - e k) := by
  have hle : e k ≤ n.factorial := Nat.factorial_le (by omega)
  unfold a t
  rw [inv_pow, ← Nat.sub_add_cancel hle, pow_add, Nat.add_sub_cancel]
  have : (10 : ℚ) ^ e k ≠ 0 := pow_ne_zero _ (by norm_num)
  rw [mul_comm, mul_assoc, mul_inv_cancel₀ this, mul_one]

/-- **The profile**: stage `n` is `pₙ/10^{n!}`. -/
noncomputable def profile : TowerProfile liouvilleStep where
  num n := ∑ k ∈ range n, (10 : ℤ) ^ (n.factorial - e k)
  den n := 10 ^ n.factorial
  den_pos n := by positivity
  stage_eq n := by
    rw [liouvilleStep_realStage, eq_div_iff (by positivity)]
    push_cast
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun k hk => a_mul_den k n (Finset.mem_range.mp hk)

/-- **Liouville scale.** -/
theorem liouvilleScale : LiouvilleScale profile := by
  intro d C
  obtain ⟨M, hM⟩ := exists_nat_gt (2 * |C|)
  refine ⟨d + M + 1, fun n hn => ?_⟩
  show C * lRate n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d < 1
  have hpow : a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d * (10 : ℚ) ^ n.factorial ≤ 1 := by
    unfold a t e
    push_cast
    rw [← pow_mul, inv_pow, Nat.factorial_succ]
    have h10 : (1 : ℚ) ≤ 10 := by norm_num
    have hexp : n.factorial * d + n.factorial ≤ (n + 1) * n.factorial := by
      have : d + 1 ≤ n + 1 := by omega
      nlinarith [Nat.factorial_pos n]
    have hp : (0 : ℚ) < 10 ^ ((n + 1) * n.factorial) := by positivity
    rw [mul_assoc, ← pow_add, inv_mul_le_iff₀ hp, mul_one]
    exact pow_le_pow_right₀ h10 hexp
  have hbig : (2 * |C| : ℚ) < (10 : ℚ) ^ n.factorial := by
    have h1 : (M : ℚ) ≤ n := by exact_mod_cast (by omega : M ≤ n)
    have h2 : (n : ℚ) < 10 ^ n := by exact_mod_cast Nat.lt_pow_self (by norm_num : 1 < 10)
    have h3 : (10 : ℚ) ^ n ≤ 10 ^ n.factorial :=
      pow_le_pow_right₀ (by norm_num) (Nat.self_le_factorial n)
    linarith
  have hD : (0 : ℚ) < (10 : ℚ) ^ n.factorial := by positivity
  have ha := (a_pos n).le
  have hd0 : (0 : ℚ) ≤ ((10 ^ n.factorial : ℕ) : ℚ) ^ d := by positivity
  have hX : 0 < a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d :=
    mul_pos (a_pos n) (by positivity)
  have hC := le_abs_self C
  unfold lRate
  have e1 : C * (2 * a n) * ((10 ^ n.factorial : ℕ) : ℚ) ^ d
      = 2 * C * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d) := by ring
  rw [e1]
  have h1 : 2 * C * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d)
      ≤ 2 * |C| * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d) :=
    mul_le_mul_of_nonneg_right (by linarith) hX.le
  have h2 : 2 * |C| * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d)
      < (10 : ℚ) ^ n.factorial * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d) :=
    mul_lt_mul_of_pos_right hbig hX
  have h3 : (10 : ℚ) ^ n.factorial * (a n * ((10 ^ n.factorial : ℕ) : ℚ) ^ d) ≤ 1 := by
    rw [mul_comm]; exact hpow
  linarith

/-- **Transcendence on cuts.** No nonzero integer polynomial vanishes on the
Liouville cut `Σ 10^{−(k+1)!}`. -/
theorem liouvilleStep_not_root (P : ℤ[X]) (hP : P ≠ 0) :
    ¬ Agree (fun n => (P.map (Int.castRingHom ℚ)).eval (liouvilleStep.realStage n))
      (fun _ => 0) :=
  not_root_of_liouvilleScale liouvilleStep profile liouvilleScale realStage_injective P hP

end QOU.Core.LiouvilleStep

import QOU.Core.CutAtlas
import QOU.Core.OddPowerStep
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.QGammaStep — the q-Gamma function on cuts, with its q-functional equation

Owner, 2026-12-04 (Carl, tnz1 thread: Γ_q on the card's remaining options;
"these are all the patches … here is function form on this patch"; q-holo vs
q-meromorphic in the divided-power regime). The q-analogue of Γ is

  `Γ_q(x) = (q;q)_∞ / (q^x;q)_∞ · (1 − q)^{1−x}`   (`0 < q < 1`).

Its transcendental part is the infinite product
`G_q(a) = Π_{k≥0} (1 − q^{k+1})/(1 − a q^k)` at `a = q^x`; the factor
`(1 − q)^{1−x}` is an explicit algebraic power at rational `x`. This file puts
`G_q` on cuts. Nothing here mentions `ℝ`.

* **The patch `0 ≤ a ≤ q`** (that is `x ≥ 1`). Each factor
  `f_k = (1 − q^{k+1})/(1 − a q^k)` lies in `(0, 1]`, so the partial products
  `Pₙ(a)` decrease, and `1 − f_k ≤ q^{k+1}/(1 − q)`. With
  `1 − Π f_k ≤ Σ (1 − f_k)` (`one_sub_prod_le_sum`), the tail from `n` is at most
  `q·qⁿ/(1 − q)²` (`gRate`). `qGammaStep q a` is the resulting adelic step.
* **The q-functional equation at stage level** (`stage_fe`):
  `Pₙ(qa)·(1 − a qⁿ) = (1 − a)·Pₙ(a)`, exactly, by induction; no limit.
* **On cuts** (`qgamma_fe_agree`): `G_q(qa) = (1 − a)·G_q(a)`, that is
  `Γ_q(x + 1) = [x]_q Γ_q(x)` with `[x]_q = (1 − q^x)/(1 − q)`.
* **Integer points are exact** (`stage_at_q`): `Pₙ(q) = 1` for every `n`, so
  `G_q(q) = 1`. The functional equation then gives `G_q(q^j) = (q;q)_{j−1}`, which is
  `Γ_q(j) = [j − 1]_q!`, a polynomial in `q`. The cut is needed only at non-integer `x`.

The continuation off the patch is the functional equation read backwards,
`G_q(a) = G_q(qa)/(1 − a)`. Its excluded points are `a = q^{−j}` (`x = −j`), one per
sheet of the q-spiral, so the excluded set is discrete with no accumulation in
`a`. That makes `Γ_q` *q-meromorphic*. The finite places here are trivial (`unitTower`): the
`q`-adic structure of `G_q` is the factorisation `(q;q)_∞ · e_q(a)`, with
`e_q(a) = 1/(a;q)_∞` the q-exponential (`QOU.Core.QExpAtlas`, on its patch
`|a| < 1 − q`).

The classical limit `Γ_q → Γ` as `q → 1⁻` is an archimedean T1 statement and
is not made here.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QGammaStep

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas QOU.Core.OddPowerStep
open Finset

/-! ## Products of factors in `[0,1]` -/

/-- `1 − Π f ≤ Σ (1 − f)` for factors in `[0, 1]`. -/
theorem one_sub_prod_le_sum {f : ℕ → ℚ} (h0 : ∀ k, 0 ≤ f k) (h1 : ∀ k, f k ≤ 1) (n : ℕ) :
    ∀ m, n ≤ m → 1 - ∏ k ∈ Ico n m, f k ≤ ∑ k ∈ Ico n m, (1 - f k) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    rw [Finset.prod_Ico_succ_top hm, Finset.sum_Ico_succ_top hm]
    have hP0 : 0 ≤ ∏ k ∈ Ico n m, f k := Finset.prod_nonneg fun k _ => h0 k
    have hP1 : ∏ k ∈ Ico n m, f k ≤ 1 := Finset.prod_le_one₀ (fun k _ => h0 k) fun k _ => h1 k
    nlinarith [h0 m, h1 m]

/-! ## The factors and partial products -/

variable (q : ℚ)

/-- The `k`-th factor `(1 − q^{k+1})/(1 − a q^k)`. -/
def fac (a : ℚ) (k : ℕ) : ℚ := (1 - q ^ (k + 1)) / (1 - a * q ^ k)

/-- The partial product `Pₙ(a) = Π_{k<n} f_k`. -/
def P (a : ℚ) (n : ℕ) : ℚ := ∏ k ∈ range n, fac q a k

variable {q}

theorem aq_le {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    a * q ^ k ≤ q := by
  have : q ^ k ≤ 1 := pow_le_one₀ h0.le h1.le
  nlinarith [pow_nonneg h0.le k]

theorem den_pos {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    0 < 1 - a * q ^ k := by
  linarith [aq_le h0 h1 ha0 haq k]

theorem den_ge {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    1 - q ≤ 1 - a * q ^ k := by
  linarith [aq_le h0 h1 ha0 haq k]

theorem fac_nonneg {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    0 ≤ fac q a k := by
  have : q ^ (k + 1) ≤ 1 := pow_le_one₀ h0.le h1.le
  exact div_nonneg (by linarith) (den_pos h0 h1 ha0 haq k).le

theorem fac_le_one {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    fac q a k ≤ 1 := by
  rw [fac, div_le_one (den_pos h0 h1 ha0 haq k)]
  have : a * q ^ k ≤ q * q ^ k := mul_le_mul_of_nonneg_right haq (pow_nonneg h0.le k)
  rw [pow_succ]; nlinarith

theorem one_sub_fac_le {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (k : ℕ) :
    1 - fac q a k ≤ q / (1 - q) * q ^ k := by
  have hd := den_pos h0 h1 ha0 haq k
  have hq : 0 < 1 - q := by linarith
  have e : 1 - fac q a k = q ^ k * (q - a) / (1 - a * q ^ k) := by
    rw [fac, eq_div_iff hd.ne', sub_mul, div_mul_cancel₀ _ hd.ne', pow_succ]; ring
  rw [e, div_le_iff₀ hd]
  have hk : 0 ≤ q ^ k := pow_nonneg h0.le k
  have h2 : q ^ k * (q - a) ≤ q ^ k * q := mul_le_mul_of_nonneg_left (by linarith) hk
  have h3 : q / (1 - q) * q ^ k * (1 - q) ≤ q / (1 - q) * q ^ k * (1 - a * q ^ k) :=
    mul_le_mul_of_nonneg_left (den_ge h0 h1 ha0 haq k) (by positivity)
  have h4 : q / (1 - q) * q ^ k * (1 - q) = q ^ k * q := by
    rw [mul_comm (q / (1 - q)) _, mul_assoc, div_mul_cancel₀ _ hq.ne']
  linarith

/-! ## The patch `0 ≤ a ≤ q`: rate and adelic step -/

/-- The tail rate `q·qⁿ/(1 − q)²`. -/
def gRate (q : ℚ) (n : ℕ) : ℚ := q / (1 - q) * (q ^ n / (1 - q))

theorem P_nonneg {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (n : ℕ) :
    0 ≤ P q a n := Finset.prod_nonneg fun k _ => fac_nonneg h0 h1 ha0 haq k

theorem P_le_one {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (n : ℕ) :
    P q a n ≤ 1 :=
  Finset.prod_le_one₀ (fun k _ => fac_nonneg h0 h1 ha0 haq k) fun k _ => fac_le_one h0 h1 ha0 haq k

theorem abs_P_sub_le {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) {n m : ℕ}
    (hnm : n ≤ m) : |P q a m - P q a n| ≤ gRate q n := by
  have hsplit : P q a m = P q a n * ∏ k ∈ Ico n m, fac q a k := by
    rw [P, P, ← Finset.prod_range_mul_prod_Ico _ hnm]
  set T := ∏ k ∈ Ico n m, fac q a k
  have hT0 : 0 ≤ T := Finset.prod_nonneg fun k _ => fac_nonneg h0 h1 ha0 haq k
  have hT1 : T ≤ 1 :=
    Finset.prod_le_one₀ (fun k _ => fac_nonneg h0 h1 ha0 haq k) fun k _ => fac_le_one h0 h1 ha0 haq k
  have hP0 := P_nonneg h0 h1 ha0 haq n
  have hP1 := P_le_one h0 h1 ha0 haq n
  have hq : 0 < 1 - q := by linarith
  have hsum : 1 - T ≤ gRate q n := by
    refine (one_sub_prod_le_sum (fac_nonneg h0 h1 ha0 haq) (fac_le_one h0 h1 ha0 haq) n m
      hnm).trans ?_
    refine (Finset.sum_le_sum fun k _ => one_sub_fac_le h0 h1 ha0 haq k).trans ?_
    rw [← Finset.mul_sum, gRate]
    exact mul_le_mul_of_nonneg_left (geom_Ico_le h0.le h1 hnm) (by positivity)
  rw [hsplit, show P q a n * T - P q a n = -(P q a n * (1 - T)) by ring, abs_neg,
    abs_of_nonneg (mul_nonneg hP0 (by linarith))]
  nlinarith

theorem gRate_small (h0 : 0 < q) (h1 : q < 1) (ε : ℚ) (hε : 0 < ε) : ∃ n, gRate q n < ε := by
  have hq : 0 < 1 - q := by linarith
  have hc : 0 < q / (1 - q) := div_pos h0 hq
  obtain ⟨n, hn⟩ := pow_small h1 (ε / (q / (1 - q)) * (1 - q)) (by positivity)
  refine ⟨n, ?_⟩
  have h2 : q ^ n / (1 - q) < ε / (q / (1 - q)) := (div_lt_iff₀ hq).mpr hn
  rw [gRate]
  calc q / (1 - q) * (q ^ n / (1 - q)) < q / (1 - q) * (ε / (q / (1 - q))) :=
        mul_lt_mul_of_pos_left h2 hc
    _ = ε := mul_div_cancel₀ ε hc.ne'

/-- The trivial tower over `ℚ`: unit ideals, so the finite places carry no constraint. -/
def unitTower (s : ℕ → ℚ) : AdicCut ℚ where
  ideal _ := ⊤
  ideal_anti := fun _ _ _ => le_rfl
  stage := s
  compat _ := Submodule.mem_top

/-- **`G_q(a)` on the patch `0 ≤ a ≤ q`, in adelic form.** -/
def qGammaStep (h0 : 0 < q) (h1 : q < 1) (a : ℚ) (ha0 : 0 ≤ a) (haq : a ≤ q) :
    AdelicStep ℚ ℚ where
  tower := unitTower (P q a)
  real := RingHom.id ℚ
  rate := gRate q
  tail _ _ hnm := abs_P_sub_le h0 h1 ha0 haq hnm
  rate_small := gRate_small h0 h1

theorem qGammaStep_realStage (h0 : 0 < q) (h1 : q < 1) (a : ℚ) (ha0 : 0 ≤ a) (haq : a ≤ q)
    (n : ℕ) : (qGammaStep h0 h1 a ha0 haq).realStage n = P q a n := rfl

/-! ## The q-functional equation -/

/-- **Stage identity.** `Pₙ(qa)·(1 − a qⁿ) = (1 − a)·Pₙ(a)`, exactly. -/
theorem stage_fe {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) (n : ℕ) :
    P q (q * a) n * (1 - a * q ^ n) = (1 - a) * P q a n := by
  induction n with
  | zero => simp [P]
  | succ n ih =>
    have hd := den_pos h0 h1 ha0 haq n
    have hd' : 1 - a * q ^ (n + 1) ≠ 0 := (den_pos h0 h1 ha0 haq (n + 1)).ne'
    have e1 : fac q (q * a) n = (1 - q ^ (n + 1)) / (1 - a * q ^ (n + 1)) := by
      rw [fac, pow_succ]; ring_nf
    rw [P, P, Finset.prod_range_succ, Finset.prod_range_succ, ← P, ← P, e1, fac,
      mul_assoc, div_mul_cancel₀ _ hd']
    calc P q (q * a) n * (1 - q ^ (n + 1))
        = P q (q * a) n * (1 - a * q ^ n) * ((1 - q ^ (n + 1)) / (1 - a * q ^ n)) := by
          rw [mul_assoc, mul_div_cancel₀ _ hd.ne']
      _ = (1 - a) * (P q a n * ((1 - q ^ (n + 1)) / (1 - a * q ^ n))) := by rw [ih]; ring

/-- **The q-functional equation on cuts**: `G_q(qa) = (1 − a)·G_q(a)`, i.e.
`Γ_q(x + 1) = [x]_q Γ_q(x)`. -/
theorem qgamma_fe_agree {a : ℚ} (h0 : 0 < q) (h1 : q < 1) (ha0 : 0 ≤ a) (haq : a ≤ q) :
    Agree (P q (q * a)) (fun n => (1 - a) * P q a n) := by
  intro ε hε
  have hqa0 : 0 ≤ q * a := mul_nonneg h0.le ha0
  have hqaq : q * a ≤ q := by nlinarith
  obtain ⟨N, hN⟩ := pow_small h1 ε hε
  refine ⟨N, fun n hn => ?_⟩
  have hfe := stage_fe h0 h1 ha0 haq n
  have hdiff : P q (q * a) n - (1 - a) * P q a n = P q (q * a) n * (a * q ^ n) := by
    linear_combination hfe
  rw [hdiff, abs_of_nonneg (mul_nonneg (P_nonneg h0 h1 hqa0 hqaq n)
    (mul_nonneg ha0 (pow_nonneg h0.le n)))]
  have hP1 := P_le_one h0 h1 hqa0 hqaq n
  have hP0 := P_nonneg h0 h1 hqa0 hqaq n
  have ha1 : a ≤ 1 := by linarith
  have hqn : q ^ n ≤ q ^ N := pow_le_pow_of_le_one h0.le h1.le hn
  have hk : 0 ≤ q ^ n := pow_nonneg h0.le n
  have : a * q ^ n ≤ q ^ n := by nlinarith
  nlinarith

/-- **Integer points are exact.** `Pₙ(q) = 1` for every `n`: each factor is
`(1 − q^{k+1})/(1 − q^{k+1})`. Hence `G_q(q) = 1` and, by the functional
equation, `G_q(q^j) = (q;q)_{j−1}`, i.e. `Γ_q(j) = [j − 1]_q!`. -/
theorem stage_at_q (h0 : 0 < q) (h1 : q < 1) (n : ℕ) : P q q n = 1 := by
  refine Finset.prod_eq_one fun k _ => ?_
  have hd : 1 - q * q ^ k ≠ 0 := (den_pos h0 h1 h0.le le_rfl k).ne'
  rw [fac, ← pow_succ', div_self (by rwa [pow_succ'])]

end QOU.Core.QGammaStep

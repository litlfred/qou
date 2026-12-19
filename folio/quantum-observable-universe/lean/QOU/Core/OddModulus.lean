import QOU.Core.OddPowerStep
import QOU.Core.CutApply
import Mathlib.Algebra.Ring.GeomSum
import MathlibExt.RangeEqIco

/-!
# QOU.Core.OddModulus — uniform moduli and monotonicity for the log and arctan cuts

Owner, 2026-12-05. This answers a request from the per-theorem strangler thread for its
shards: `QOU.Core.CutApply.Cut.applyMono` needs the map's monotonicity and a uniform modulus,
so that `Real.log` and `Real.arctan` can be applied to *real* cut arguments. The work is
over `ℚ` with no limits.

* `oddCut c B y`: the real-place cut of the odd harmonic tower `Σ c_k y^{2k+1}` at
  `y² < 1`, and a point cut otherwise.
* **Probes** (`lower_probe`, `upper_probe`): `Sₙ(y) ∓ rₙ(y)` are lower and upper probes.
* **Lipschitz stages** (`abs_stage_sub_le`): if `|c_k|(2k+1) ≤ B'` and `|y|, |y'| ≤ Y < 1`,
  then `|Sₙ(y') − Sₙ(y)| ≤ B'/(1 − Y²)·|y' − y|` for every `n`. This uses only the geometric
  sum `a^m − b^m = (a − b)Σ aⁱb^{m−1−i}`.
* `oddCut_uniformOn`: a uniform modulus on every `[lo, hi] ⊂ (−1, 1)`.
* `oddCut_monoOn`: monotone when every `c_k ≥ 0`. Each stage is then monotone, since odd
  powers are.
* **Log** (`logCut a = oddCut artanhCoeff 2 ((a−1)/(a+1))`, equal to
  `(logStep a).realCut` for `a > 0`): `logCut_monoOn` and `logCut_uniformOn` on every
  `[lo, hi]` with `0 < lo`.
* **Arctan** (`arctanCut y`): `arctanCut_uniformOn` and `arctanCut_monoOn` on
  `[lo, hi] ⊂ (−1, 1)`. The coefficients alternate in sign, so the monotonicity proof
  pairs consecutive terms: each pair `y^p/p − y^{p+2}/(p+2)` is monotone on `[0, 1]`
  by two polynomial inequalities. No derivative and no ℝ are used.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.OddModulus

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep QOU.Core.OddPowerStep
open QOU.Core.CutApply Finset

/-! ## Powers -/

/-- `|a^m − b^m| ≤ m Y^{m−1} |a − b|` for `|a|, |b| ≤ Y`. -/
theorem abs_pow_sub_pow_le {a b Y : ℚ} (ha : |a| ≤ Y) (hb : |b| ≤ Y) (m : ℕ) :
    |a ^ m - b ^ m| ≤ m * Y ^ (m - 1) * |a - b| := by
  have hY : 0 ≤ Y := (abs_nonneg a).trans ha
  rw [← geom_sum₂_mul, abs_mul]
  refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
  calc |∑ i ∈ range m, a ^ i * b ^ (m - 1 - i)|
      ≤ ∑ i ∈ range m, |a ^ i * b ^ (m - 1 - i)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i ∈ range m, Y ^ (m - 1) := by
        refine sum_le_sum fun i hi => ?_
        have hi' : i + (m - 1 - i) = m - 1 := by have := mem_range.mp hi; omega
        rw [abs_mul, abs_pow, abs_pow]
        calc |a| ^ i * |b| ^ (m - 1 - i) ≤ Y ^ i * Y ^ (m - 1 - i) :=
              mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) ha _)
                (pow_le_pow_left₀ (abs_nonneg _) hb _) (by positivity) (by positivity)
          _ = Y ^ (m - 1) := by rw [← pow_add, hi']
    _ = m * Y ^ (m - 1) := by rw [sum_const, card_range, nsmul_eq_mul]

/-! ## The odd cut -/

variable (c : ℕ → ℚ) (B : ℚ) (hB : ∀ k, |c k| ≤ B)

/-- The stages `Sₙ(y) = Σ_{k<n} c_k y^{2k+1}`. -/
def S (n : ℕ) (y : ℚ) : ℚ := ∑ k ∈ range n, c k * y ^ (2 * k + 1)

/-- The real-place cut of the odd tower at `y` (a point cut when `y² ≥ 1`). -/
noncomputable def oddCut (y : ℚ) : Cut ℚ :=
  if h : y ^ 2 < 1 then (oddStep c B y hB h).realCut else Cut.ofPoint 0

variable {c B hB}

theorem lower_probe {y : ℚ} (hy : y ^ 2 < 1) (n : ℕ) :
    (oddCut c B hB y).lower (S c n y - oddRate B y n) := by
  rw [oddCut, dif_pos hy]
  refine ⟨n, fun m hm => ?_⟩
  have h := (oddStep c B y hB hy).tail n m hm
  have e1 := oddStep_realStage c B y hB hy m
  have e2 := oddStep_realStage c B y hB hy n
  simp only [AdelicStep.realStage] at e1 e2
  rw [e1, e2] at h
  show S c n y - oddRate B y n ≤ (oddStep c B y hB hy).realStage m
  rw [oddStep_realStage]
  have := (abs_le.mp h).1
  have hr : (oddStep c B y hB hy).rate n = oddRate B y n := rfl
  rw [hr] at this
  simp only [S]
  linarith

theorem upper_probe {y : ℚ} (hy : y ^ 2 < 1) (n : ℕ) :
    (oddCut c B hB y).upper (S c n y + oddRate B y n) := by
  rw [oddCut, dif_pos hy]
  refine ⟨n, fun m hm => ?_⟩
  have h := (oddStep c B y hB hy).tail n m hm
  have e1 := oddStep_realStage c B y hB hy m
  have e2 := oddStep_realStage c B y hB hy n
  simp only [AdelicStep.realStage] at e1 e2
  rw [e1, e2] at h
  show (oddStep c B y hB hy).realStage m ≤ S c n y + oddRate B y n
  rw [oddStep_realStage]
  have := (abs_le.mp h).2
  have hr : (oddStep c B y hB hy).rate n = oddRate B y n := rfl
  rw [hr] at this
  simp only [S]
  linarith

/-- Lipschitz stages, uniformly in `n`. -/
theorem abs_stage_sub_le {B' Y : ℚ} (hB' : ∀ k, |c k| * (2 * k + 1) ≤ B') (hY : Y ^ 2 < 1)
    {y y' : ℚ} (hy : |y| ≤ Y) (hy' : |y'| ≤ Y) (n : ℕ) :
    |S c n y' - S c n y| ≤ B' / (1 - Y ^ 2) * |y' - y| := by
  have hY0 : 0 ≤ Y := (abs_nonneg y).trans hy
  have hB'0 : 0 ≤ B' := (mul_nonneg (abs_nonneg _) (by positivity)).trans (hB' 0)
  have hd : 0 < 1 - Y ^ 2 := by linarith
  rw [S, S, ← sum_sub_distrib]
  calc |∑ k ∈ range n, (c k * y' ^ (2 * k + 1) - c k * y ^ (2 * k + 1))|
      ≤ ∑ k ∈ range n, |c k * y' ^ (2 * k + 1) - c k * y ^ (2 * k + 1)| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ range n, B' * (Y ^ 2) ^ k * |y' - y| := by
        refine sum_le_sum fun k _ => ?_
        rw [← mul_sub, abs_mul]
        have h1 := abs_pow_sub_pow_le hy' hy (2 * k + 1)
        rw [show 2 * k + 1 - 1 = 2 * k by omega, pow_mul] at h1
        push_cast at h1
        calc |c k| * |y' ^ (2 * k + 1) - y ^ (2 * k + 1)|
            ≤ |c k| * ((2 * k + 1) * (Y ^ 2) ^ k * |y' - y|) :=
              mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
          _ = (|c k| * (2 * k + 1)) * (Y ^ 2) ^ k * |y' - y| := by ring
          _ ≤ B' * (Y ^ 2) ^ k * |y' - y| := by
              gcongr
              exact hB' k
    _ = B' * (∑ k ∈ range n, (Y ^ 2) ^ k) * |y' - y| := by rw [mul_sum, sum_mul]
    _ ≤ B' * (1 / (1 - Y ^ 2)) * |y' - y| := by
        gcongr
        have := geom_Ico_le (sq_nonneg Y) hY (Nat.zero_le n)
        rwa [← range_eq_Ico_fun, pow_zero] at this
    _ = B' / (1 - Y ^ 2) * |y' - y| := by ring

/-- The rate at `|y| ≤ Y` is at most the rate at `Y`. -/
theorem oddRate_le {Y y : ℚ} (hB0 : 0 ≤ B) (hY : Y ^ 2 < 1) (hy : |y| ≤ Y) (n : ℕ) :
    oddRate B y n ≤ oddRate B Y n := by
  have hY0 : 0 ≤ Y := (abs_nonneg y).trans hy
  have hy2 : y ^ 2 ≤ Y ^ 2 := by
    rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hy 2
  have hd : 0 < 1 - Y ^ 2 := by linarith
  rw [oddRate, oddRate, abs_of_nonneg hY0]
  apply div_le_div₀ (mul_nonneg hB0 (pow_nonneg hY0 _))
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) hy _) hB0) hd (by linarith)

/-- **Uniform modulus** of the odd cut on `[lo, hi] ⊂ (−1, 1)`. -/
theorem oddCut_uniformOn {B' : ℚ} (hB' : ∀ k, |c k| * (2 * k + 1) ≤ B') {lo hi : ℚ}
    (hlo : lo ^ 2 < 1) (hhi : hi ^ 2 < 1) : Cut.UniformOn (oddCut c B hB) lo hi := by
  set Y := max |lo| |hi| with hYdef
  have hY : Y ^ 2 < 1 := by
    rcases le_total |lo| |hi| with h | h
    · rw [hYdef, max_eq_right h, sq_abs]; exact hhi
    · rw [hYdef, max_eq_left h, sq_abs]; exact hlo
  have hd : 0 < 1 - Y ^ 2 := by linarith
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0)
  have hin : ∀ y, lo ≤ y → y ≤ hi → |y| ≤ Y ∧ y ^ 2 < 1 := fun y h1 h2 => by
    have h := abs_le_max_abs_abs h1 h2
    refine ⟨h, ?_⟩
    have : y ^ 2 ≤ Y ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h 2
    linarith
  intro ε hε
  set L := |B'| / (1 - Y ^ 2) + 1 with hL
  have hL0 : 0 < L := by positivity
  obtain ⟨n, hn⟩ := oddRate_small (B := B) hY (ε / 3) (by positivity)
  refine ⟨ε / 3 / L, by positivity, fun a' b' h1 h2 h3 h4 => ?_⟩
  obtain ⟨ha, ha2⟩ := hin a' h1 (h2.trans h3)
  obtain ⟨hb, hb2⟩ := hin b' (h1.trans h2) h3
  refine ⟨_, _, lower_probe ha2 n, upper_probe hb2 n, ?_⟩
  have hlip := abs_stage_sub_le (c := c) hB' hY ha hb n
  have hB'abs : B' / (1 - Y ^ 2) ≤ L := by
    rw [hL]
    have : B' / (1 - Y ^ 2) ≤ |B'| / (1 - Y ^ 2) :=
      div_le_div_of_nonneg_right (le_abs_self _) hd.le
    linarith
  have hdist : |b' - a'| ≤ ε / 3 / L := by rw [abs_of_nonneg (by linarith)]; exact h4
  have hstage : S c n b' - S c n a' ≤ ε / 3 := by
    have e1 : B' / (1 - Y ^ 2) * |b' - a'| ≤ L * (ε / 3 / L) :=
      mul_le_mul hB'abs hdist (abs_nonneg _) hL0.le
    rw [mul_div_cancel₀ _ hL0.ne'] at e1
    linarith [(abs_le.mp hlip).2]
  have r1 := oddRate_le hB0 hY ha n
  have r2 := oddRate_le hB0 hY hb n
  linarith

/-- **Monotone** odd cut on `[lo, hi] ⊂ (−1, 1)` when every coefficient is non-negative. -/
theorem oddCut_monoOn (hc : ∀ k, 0 ≤ c k) {lo hi : ℚ} (hlo : lo ^ 2 < 1) (hhi : hi ^ 2 < 1) :
    Cut.MonoOn (oddCut c B hB) lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hin : ∀ y, lo ≤ y → y ≤ hi → y ^ 2 < 1 := fun y hl hh => by
    have h := abs_le_max_abs_abs hl hh
    have : y ^ 2 ≤ (max |lo| |hi|) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h 2
    rcases le_total |lo| |hi| with h' | h'
    · rw [max_eq_right h', sq_abs] at this; linarith
    · rw [max_eq_left h', sq_abs] at this; linarith
  have ha2 := hin a' h1 (h2.trans h3)
  have hb2 := hin b' (h1.trans h2) h3
  rw [oddCut, dif_pos ha2] at ha
  rw [oddCut, dif_pos hb2] at hb
  obtain ⟨N, hN⟩ := ha
  obtain ⟨M, hM⟩ := hb
  have hA := hN (max N M) (le_max_left _ _)
  have hB' := hM (max N M) (le_max_right _ _)
  have e1 := oddStep_realStage c B a' hB ha2 (max N M)
  have e2 := oddStep_realStage c B b' hB hb2 (max N M)
  rw [e1] at hA
  rw [e2] at hB'
  have hmono : ∑ k ∈ range (max N M), c k * a' ^ (2 * k + 1)
      ≤ ∑ k ∈ range (max N M), c k * b' ^ (2 * k + 1) :=
    sum_le_sum fun k _ => mul_le_mul_of_nonneg_left
      ((Odd.strictMono_pow (⟨k, rfl⟩ : Odd (2 * k + 1))).monotone h2) (hc k)
  linarith

/-! ## Log -/

/-- `y = (a−1)/(a+1)` is monotone on `a > 0`. -/
theorem logPoint_mono {a b : ℚ} (ha : 0 < a) (hab : a ≤ b) : logPoint a ≤ logPoint b := by
  rw [logPoint, logPoint, div_le_div_iff₀ (by linarith) (by linarith)]
  nlinarith

/-- `y = (a−1)/(a+1)` is `2`-Lipschitz on `a > 0`. -/
theorem logPoint_sub_le {a b : ℚ} (ha : 0 < a) (hab : a ≤ b) :
    logPoint b - logPoint a ≤ 2 * (b - a) := by
  have h1 : 0 < a + 1 := by linarith
  have h2 : 0 < b + 1 := by linarith
  have e : logPoint b - logPoint a = 2 * (b - a) / ((a + 1) * (b + 1)) := by
    rw [logPoint, logPoint, div_sub_div _ _ h2.ne' h1.ne', eq_div_iff (by positivity)]
    rw [div_mul_eq_mul_div, div_eq_iff (by positivity)]
    ring
  rw [e, div_le_iff₀ (by positivity)]
  have : 0 ≤ b - a := by linarith
  have hp : 0 ≤ (a + 1) * (b + 1) - 1 := by nlinarith
  nlinarith [mul_nonneg this hp]

/-- The log cut `a ↦ log a` (a point cut off `a > 0`). -/
noncomputable def logCut (a : ℚ) : Cut ℚ := oddCut artanhCoeff 2 abs_artanhCoeff_le (logPoint a)

theorem logCut_eq {a : ℚ} (ha : 0 < a) : logCut a = (logStep a ha).realCut := by
  rw [logCut, oddCut, dif_pos (logPoint_sq_lt_one ha)]
  rfl

theorem artanhCoeff_nonneg (k : ℕ) : 0 ≤ artanhCoeff k := by
  rw [artanhCoeff]; positivity

theorem artanhCoeff_mul_le (k : ℕ) : |artanhCoeff k| * (2 * k + 1) ≤ 2 := by
  rw [abs_of_nonneg (artanhCoeff_nonneg k), artanhCoeff, div_mul_cancel₀]
  positivity

/-- **`log` is monotone on cuts** over `[lo, hi]`, `0 < lo`. -/
theorem logCut_monoOn {lo hi : ℚ} (hlo : 0 < lo) : Cut.MonoOn logCut lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hm := oddCut_monoOn (B := 2) (hB := abs_artanhCoeff_le) artanhCoeff_nonneg
    (logPoint_sq_lt_one (hlo.trans_le h1)) (logPoint_sq_lt_one (hlo.trans_le (h1.trans h2)))
  exact hm _ _ le_rfl (logPoint_mono (hlo.trans_le h1) h2) le_rfl a b ha hb

/-- **Uniform modulus of `log`** on `[lo, hi]`, `0 < lo`. -/
theorem logCut_uniformOn {lo hi : ℚ} (hlo : 0 < lo) : Cut.UniformOn logCut lo hi := by
  intro ε hε
  have hu := oddCut_uniformOn (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le)
    artanhCoeff_mul_le (logPoint_sq_lt_one hlo)
    (logPoint_sq_lt_one (show 0 < max hi lo from hlo.trans_le (le_max_right _ _)))
  obtain ⟨δ, hδ, hmod⟩ := hu ε hε
  refine ⟨δ / 2, by positivity, fun a' b' h1 h2 h3 h4 => ?_⟩
  have ha : 0 < a' := hlo.trans_le h1
  exact hmod (logPoint a') (logPoint b') (logPoint_mono hlo h1) (logPoint_mono ha h2)
    (logPoint_mono (ha.trans_le h2) (h3.trans (le_max_left _ _)))
    (by have := logPoint_sub_le ha h2; linarith)

/-! ## Arctan -/

/-- The arctan cut `y ↦ arctan y` (a point cut off `y² < 1`). -/
noncomputable def arctanCut (y : ℚ) : Cut ℚ := oddCut arctanCoeff 1 abs_arctanCoeff_le y

theorem arctanCut_eq {y : ℚ} (hy : y ^ 2 < 1) : arctanCut y = (arctanStep y hy).realCut := by
  rw [arctanCut, oddCut, dif_pos hy]
  rfl

theorem arctanCoeff_mul_le (k : ℕ) : |arctanCoeff k| * (2 * k + 1) ≤ 1 := by
  rw [arctanCoeff, abs_div, abs_pow, abs_neg, abs_one, one_pow,
    abs_of_pos (by positivity), div_mul_cancel₀]
  positivity

/-- **Uniform modulus of `arctan`** on `[lo, hi] ⊂ (−1, 1)`. -/
theorem arctanCut_uniformOn {lo hi : ℚ} (hlo : lo ^ 2 < 1) (hhi : hi ^ 2 < 1) :
    Cut.UniformOn arctanCut lo hi :=
  oddCut_uniformOn arctanCoeff_mul_le hlo hhi

/-! ### Arctan monotonicity on cuts, by pairing stages

The arctan coefficients alternate, so we pair them: the even stage `A_{2n}(y)` is
`Σ_{j<n} g_{4j+1}(y)`, where `g_p(y) = y^p/p − y^{p+2}/(p+2)`. Each `g_p` is monotone on `[0, 1]`
(`pair_mono`). The proof uses two inequalities: `b^p − a^p ≥ p a^{p−1}(b − a)`, and
`p(b^{p+2} − a^{p+2}) ≤ (p+2)(b^p − a^p)`. Oddness extends monotonicity to `[−1, 1]`. -/

/-- `b^p − a^p ≥ p a^{p−1}(b − a)` for `0 ≤ a ≤ b`. -/
theorem pow_sub_pow_ge {a b : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (p : ℕ) :
    p * a ^ (p - 1) * (b - a) ≤ b ^ p - a ^ p := by
  rw [← geom_sum₂_mul, mul_comm (_ * _) (b - a), mul_comm (∑ i ∈ range p, _) (b - a)]
  refine mul_le_mul_of_nonneg_left ?_ (by linarith)
  calc (p : ℚ) * a ^ (p - 1) = ∑ _i ∈ range p, a ^ (p - 1) := by
        rw [sum_const, card_range, nsmul_eq_mul]
    _ ≤ ∑ i ∈ range p, b ^ i * a ^ (p - 1 - i) := by
        refine sum_le_sum fun i hi => ?_
        have hi' : i + (p - 1 - i) = p - 1 := by have := mem_range.mp hi; omega
        calc a ^ (p - 1) = a ^ i * a ^ (p - 1 - i) := by rw [← pow_add, hi']
          _ ≤ b ^ i * a ^ (p - 1 - i) :=
              mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ha hab i) (pow_nonneg ha _)

/-- **One pair is monotone on `[0, 1]`.** `p(b^{p+2} − a^{p+2}) ≤ (p+2)(b^p − a^p)`. -/
theorem pair_mono {a b : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) {p : ℕ} (hp : 1 ≤ p) :
    (p : ℚ) * (b ^ (p + 2) - a ^ (p + 2)) ≤ (p + 2) * (b ^ p - a ^ p) := by
  have hge := pow_sub_pow_ge ha hab p
  have hD : 0 ≤ b ^ p - a ^ p := sub_nonneg.mpr (pow_le_pow_left₀ ha hab p)
  have hp0 : (0 : ℚ) ≤ p := Nat.cast_nonneg p
  have hb2 : b ^ 2 ≤ 1 := by nlinarith
  have hap : a ^ p ≤ a ^ (p - 1) := by
    have e : a ^ p = a * a ^ (p - 1) := by rw [← pow_succ', Nat.sub_add_cancel hp]
    rw [e]
    have ha1 : a ≤ 1 := hab.trans hb
    nlinarith [pow_nonneg ha (p - 1)]
  have e : (p : ℚ) * (b ^ (p + 2) - a ^ (p + 2))
      = p * b ^ 2 * (b ^ p - a ^ p) + p * a ^ p * ((b - a) * (b + a)) := by ring
  rw [e]
  have t1 : (p : ℚ) * b ^ 2 * (b ^ p - a ^ p) ≤ p * (b ^ p - a ^ p) := by
    have := mul_le_mul_of_nonneg_right hb2 (mul_nonneg hp0 hD)
    nlinarith
  have hba : 0 ≤ b - a := by linarith
  have hsum : b + a ≤ 2 := by linarith
  have t2 : (p : ℚ) * a ^ p * ((b - a) * (b + a)) ≤ p * a ^ (p - 1) * (b - a) * 2 := by
    have h1 : (b - a) * (b + a) ≤ (b - a) * 2 := mul_le_mul_of_nonneg_left hsum hba
    have h2 : (p : ℚ) * a ^ p ≤ p * a ^ (p - 1) := mul_le_mul_of_nonneg_left hap hp0
    have h3 : 0 ≤ (p : ℚ) * a ^ p := mul_nonneg hp0 (pow_nonneg ha p)
    calc (p : ℚ) * a ^ p * ((b - a) * (b + a)) ≤ p * a ^ p * ((b - a) * 2) :=
          mul_le_mul_of_nonneg_left h1 h3
      _ ≤ p * a ^ (p - 1) * ((b - a) * 2) :=
          mul_le_mul_of_nonneg_right h2 (by linarith)
      _ = p * a ^ (p - 1) * (b - a) * 2 := by ring
  linarith

theorem arctanCoeff_even (j : ℕ) : arctanCoeff (2 * j) = 1 / (4 * j + 1) := by
  rw [arctanCoeff, pow_mul, neg_one_sq, one_pow]; push_cast; ring_nf

theorem arctanCoeff_odd (j : ℕ) : arctanCoeff (2 * j + 1) = -(1 / (4 * j + 3)) := by
  rw [arctanCoeff, pow_succ, pow_mul, neg_one_sq, one_pow]; push_cast; ring_nf

/-- Even arctan stages are monotone on `[0, 1]`. -/
theorem arctan_even_stage_mono {a b : ℚ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) (n : ℕ) :
    S arctanCoeff (2 * n) a ≤ S arctanCoeff (2 * n) b := by
  induction n with
  | zero => simp [S]
  | succ n ih =>
    have e : ∀ y, S arctanCoeff (2 * (n + 1)) y = S arctanCoeff (2 * n) y
        + (y ^ (4 * n + 1) / (4 * n + 1) - y ^ (4 * n + 3) / (4 * n + 3)) := fun y => by
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, S, sum_range_succ, sum_range_succ, ← S,
        arctanCoeff_even, show 2 * n + 1 = 2 * n + 1 from rfl, arctanCoeff_odd,
        show 2 * (2 * n) + 1 = 4 * n + 1 by ring, show 2 * (2 * n + 1) + 1 = 4 * n + 3 by ring]
      ring
    rw [e, e]
    have hp := pair_mono ha hab hb (p := 4 * n + 1) (by omega)
    have h1 : (0 : ℚ) < 4 * n + 1 := by positivity
    have h3 : (0 : ℚ) < 4 * n + 3 := by positivity
    have key : a ^ (4 * n + 1) / (4 * n + 1) - a ^ (4 * n + 3) / (4 * n + 3)
        ≤ b ^ (4 * n + 1) / (4 * n + 1) - b ^ (4 * n + 3) / (4 * n + 3) := by
      rw [show 4 * n + 1 + 2 = 4 * n + 3 by ring] at hp
      push_cast at hp
      rw [div_sub_div _ _ h1.ne' h3.ne', div_sub_div _ _ h1.ne' h3.ne',
        div_le_div_iff_of_pos_right (by positivity)]
      nlinarith
    linarith

theorem S_neg (c : ℕ → ℚ) (n : ℕ) (y : ℚ) : S c n (-y) = -S c n y := by
  rw [S, S, ← sum_neg_distrib]
  refine sum_congr rfl fun k _ => ?_
  rw [Odd.neg_pow ⟨k, rfl⟩]; ring

/-- Even arctan stages are monotone on `[−1, 1]`. -/
theorem arctan_even_stage_mono' {a b : ℚ} (ha : -1 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) (n : ℕ) :
    S arctanCoeff (2 * n) a ≤ S arctanCoeff (2 * n) b := by
  have h0 : S arctanCoeff (2 * n) 0 = 0 := by simp [S]
  rcases le_total 0 a with ha0 | ha0
  · exact arctan_even_stage_mono ha0 hab hb n
  rcases le_total b 0 with hb0 | hb0
  · have := arctan_even_stage_mono (neg_nonneg.mpr hb0) (neg_le_neg hab) (by linarith) n
    rw [S_neg, S_neg] at this
    linarith
  · have h1 := arctan_even_stage_mono le_rfl (neg_nonneg.mpr ha0) (by linarith) n
    have h2 := arctan_even_stage_mono le_rfl hb0 hb n
    rw [S_neg, h0] at h1
    rw [h0] at h2
    linarith

/-- **`arctan` is monotone on cuts** over `[lo, hi] ⊂ (−1, 1)`. -/
theorem arctanCut_monoOn {lo hi : ℚ} (hlo : lo ^ 2 < 1) (hhi : hi ^ 2 < 1) :
    Cut.MonoOn arctanCut lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hlo' : -1 < lo := by nlinarith
  have hhi' : hi < 1 := by nlinarith
  have ha2 : a' ^ 2 < 1 := by nlinarith
  have hb2 : b' ^ 2 < 1 := by nlinarith
  rw [arctanCut, oddCut, dif_pos ha2] at ha
  rw [arctanCut, oddCut, dif_pos hb2] at hb
  obtain ⟨N, hN⟩ := ha
  obtain ⟨M, hM⟩ := hb
  set K := 2 * max N M
  have hA := hN K (by omega)
  have hB := hM K (by omega)
  rw [oddStep_realStage] at hA hB
  have hm := arctan_even_stage_mono' (by linarith) h2 (by linarith) (max N M)
  simp only [S] at hm
  linarith

end QOU.Core.OddModulus

import QOU.Core.ExpLogCut
import QOU.Core.LogCutOrder

/-!
# QOU.Core.LogCutAdd — `log (ab) = log a + log b` on cuts, over `ℚ`

Strangler shard S2 (2026-12-05), step 3 (research card "Over ℚ, starting from exp"). For
rationals `a, b > 0` the log cut of `ab` agrees with the sum of the log cuts of `a` and `b`
(`logCut_mul`). The proof stays at finite stage and over `ℚ`:

* Write `uₘ, vₘ, wₘ` for the `m`-th log stages at `a`, `b`, `ab`, and `E_N` for the
  divided-power exponential stage.
* **Step 2** (`QOU.Core.ExpLogCut`): `E_{m+1}(uₘ) ≈ a`, `E_{m+1}(vₘ) ≈ b`,
  `E_{m+1}(wₘ) ≈ ab`, with error `4r^{m+1}/(1 − r)`.
* **Step 1** (`QOU.Core.ExpCutAdd`): `E_N(uₘ + vₘ) ≈ E_N(uₘ)·E_N(vₘ)`, uniformly for
  arguments in `[−U, U]` (`mulDefect_le`).
* So `E_{m+1}(wₘ) ≈ E_{m+1}(uₘ + vₘ)`. The stage exponential is **injective with a modulus**
  on `[−U, U]` (`inj_modulus`): `|t − s|/(2B) ≤ |E_N t − E_N s| + ε_N`, where `B` bounds
  `|E_N|` there. This uses `E_N(d) ≥ 1 + d` for `d ≥ 0` and a positive floor
  `E_N(s) ≥ 1/(2B)` from `E_N(s)·E_N(−s) ≈ E_N(0) = 1`.
* Hence `wₘ − (uₘ + vₘ) → 0` (`logStage_add_close`), and the cuts agree.

No limit, no `ℝ`, no axiom.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LogCutAdd

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep QOU.Core.ExpStep
open QOU.Core.TrigStep QOU.Core.OddPowerStep QOU.Core.OddModulus QOU.Core.ExpCutAdd
open QOU.Core.ExpLogCut QOU.Core.CutApply Finset

/-! ## Uniform bounds for the stage exponential on `[−U, U]` -/

theorem absTerm_le {x U : ℚ} (h : |x| ≤ U) (i : ℕ) : absTerm x i ≤ absTerm U i := by
  have hU : 0 ≤ U := (abs_nonneg x).trans h
  unfold absTerm
  rw [abs_of_nonneg hU]
  exact γ_mono (abs_nonneg x) h

theorem expRate_nonneg (x : ℚ) (n : ℕ) : 0 ≤ expRate x n :=
  (sum_nonneg fun _ _ => absTerm_nonneg x _).trans (sum_Ico_absTerm_le x (le_refl n))

theorem abs_E_le {x U : ℚ} (h : |x| ≤ U) (N : ℕ) : |E N x| ≤ expRate U 0 := by
  rw [E]
  calc |∑ k ∈ range N, γ.dpow k x| ≤ ∑ k ∈ range N, absTerm x k :=
        (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun k _ => abs_γ k x))
    _ ≤ ∑ k ∈ range N, absTerm U k := sum_le_sum fun k _ => absTerm_le h k
    _ ≤ expRate U 0 := sum_range_absTerm_le U N

/-- The uniform multiplication defect on `[−U, U]`. -/
noncomputable def eps (U : ℚ) (N : ℕ) : ℚ := 2 * (expRate U (N / 2) * expRate U 0)

theorem eps_nonneg (U : ℚ) (N : ℕ) : 0 ≤ eps U N := by
  have := expRate_nonneg U (N / 2); have := expRate_nonneg U 0
  unfold eps; positivity

theorem mulDefect_le {x y U : ℚ} (hx : |x| ≤ U) (hy : |y| ≤ U) (N : ℕ) :
    |E N x * E N y - E N (x + y)| ≤ eps U N := by
  refine (abs_expPartial_mul_sub_le_sums N x y).trans ?_
  have a1 : ∑ i ∈ Ico (N / 2) N, absTerm x i ≤ expRate U (N / 2) :=
    (sum_le_sum fun i _ => absTerm_le hx i).trans (sum_Ico_absTerm_le U (by omega))
  have a2 : ∑ i ∈ Ico (N / 2) N, absTerm y i ≤ expRate U (N / 2) :=
    (sum_le_sum fun i _ => absTerm_le hy i).trans (sum_Ico_absTerm_le U (by omega))
  have b1 : ∑ i ∈ range N, absTerm x i ≤ expRate U 0 :=
    (sum_le_sum fun i _ => absTerm_le hx i).trans (sum_range_absTerm_le U N)
  have b2 : ∑ i ∈ range N, absTerm y i ≤ expRate U 0 :=
    (sum_le_sum fun i _ => absTerm_le hy i).trans (sum_range_absTerm_le U N)
  have c2 : 0 ≤ ∑ j ∈ range N, absTerm y j := sum_nonneg fun _ _ => absTerm_nonneg y _
  have c4 : 0 ≤ ∑ j ∈ Ico (N / 2) N, absTerm y j := sum_nonneg fun _ _ => absTerm_nonneg y _
  have m1 := mul_le_mul a1 b2 c2 (expRate_nonneg U _)
  have m2 := mul_le_mul b1 a2 c4 (expRate_nonneg U _)
  unfold eps
  linarith

theorem eps_small (U ε : ℚ) (hε : 0 < ε) : ∃ M, ∀ N, M ≤ N → eps U N ≤ ε := by
  have hB := expRate_nonneg U 0
  have hB1 : (0 : ℚ) < expRate U 0 + 1 := by linarith
  obtain ⟨n, hn⟩ := expRate_small U (ε / (2 * (expRate U 0 + 1))) (by positivity)
  refine ⟨2 * n, fun N hN => ?_⟩
  have k := expRate_anti U (show n ≤ N / 2 by omega)
  have h1 : expRate U (N / 2) * expRate U 0 ≤
      ε / (2 * (expRate U 0 + 1)) * (expRate U 0 + 1) :=
    mul_le_mul (k.trans hn.le) (by linarith) hB (by positivity)
  have e : ε / (2 * (expRate U 0 + 1)) * (expRate U 0 + 1) = ε / 2 := by
    rw [div_mul_eq_mul_div, mul_div_mul_right ε 2 hB1.ne']
  unfold eps
  linarith

theorem E_ge_one_add {d : ℚ} (hd : 0 ≤ d) {N : ℕ} (hN : 2 ≤ N) : 1 + d ≤ E N d := by
  rw [E, ← sum_range_add_sum_Ico _ hN]
  have h0 : γ.dpow 0 d = 1 := γ.dpow_zero Submodule.mem_top
  have h1 : γ.dpow 1 d = d := γ.dpow_one Submodule.mem_top
  have ht : 0 ≤ ∑ k ∈ Ico 2 N, γ.dpow k d := sum_nonneg fun k _ => γ_nonneg k hd
  rw [sum_range_succ, sum_range_one, h0, h1]
  linarith

theorem E_zero {N : ℕ} (hN : 1 ≤ N) : E N 0 = 1 := by
  rw [E, ← sum_range_add_sum_Ico _ hN, sum_range_one, γ.dpow_zero Submodule.mem_top]
  rw [sum_eq_zero fun k hk => γ.dpow_eval_zero (by rw [mem_Ico] at hk; omega), add_zero]

theorem one_le_B {U : ℚ} (hU : 0 ≤ U) : 1 ≤ expRate U 0 := by
  have h := abs_E_le (x := 0) (U := U) (by rw [abs_zero]; exact hU) 1
  rwa [E_zero le_rfl, abs_one] at h

/-- **A positive floor** for the stage exponential on `[−U, U]`. -/
theorem E_floor {s U : ℚ} (hs : |s| ≤ U) {N : ℕ} (hN : 2 ≤ N) (hε : eps U N ≤ 1 / 2) :
    1 / (2 * expRate U 0) ≤ E N s := by
  have hU : 0 ≤ U := (abs_nonneg s).trans hs
  have hB := one_le_B hU
  have hc : 1 / (2 * expRate U 0) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  rcases le_total 0 s with h0 | h0
  · have := E_ge_one_add h0 hN; linarith
  · have hns : 0 ≤ -s := by linarith
    have he1 := E_ge_one_add hns hN
    have heB := (abs_le.mp (abs_E_le (x := -s) (U := U) (by rw [abs_neg]; exact hs) N)).2
    have hd := mulDefect_le hs (show |-s| ≤ U by rwa [abs_neg]) N
    rw [add_neg_cancel, E_zero (by omega)] at hd
    have hprod : 1 / 2 ≤ E N s * E N (-s) := by linarith [(abs_le.mp hd).1]
    have he0 : 0 < E N (-s) := by linarith
    have h2 : 1 / (2 * E N (-s)) ≤ E N s := by
      rw [div_le_iff₀ (by positivity)]; linarith
    have h3 : 1 / (2 * expRate U 0) ≤ 1 / (2 * E N (-s)) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith

theorem inj_one_side {s t U : ℚ} (hs : |s| ≤ U) (hd : |t - s| ≤ U) (hst : s ≤ t) {N : ℕ}
    (hN : 2 ≤ N) (hε : eps U N ≤ 1 / 2) :
    (t - s) * (1 / (2 * expRate U 0)) ≤ E N t - E N s + eps U N := by
  set d := t - s
  have hd0 : 0 ≤ d := by simp only [d]; linarith
  have hf := E_floor hs hN hε
  have hdef := mulDefect_le hs hd N
  rw [show s + d = t by simp only [d]; ring] at hdef
  have he := E_ge_one_add hd0 hN
  have hc0 : 0 < 1 / (2 * expRate U 0) := by
    have := one_le_B ((abs_nonneg s).trans hs); positivity
  have k1 : E N s * (1 + d) ≤ E N s * E N d := mul_le_mul_of_nonneg_left he (hc0.le.trans hf)
  have k2 : d * (1 / (2 * expRate U 0)) ≤ d * E N s := mul_le_mul_of_nonneg_left hf hd0
  have k3 := (abs_le.mp hdef).2
  nlinarith

/-- **The stage exponential is injective with a modulus** on `[−U, U]`. -/
theorem inj_modulus {s t U : ℚ} (hs : |s| ≤ U) (ht : |t| ≤ U) (hd : |t - s| ≤ U) {N : ℕ}
    (hN : 2 ≤ N) (hε : eps U N ≤ 1 / 2) :
    |t - s| * (1 / (2 * expRate U 0)) ≤ |E N t - E N s| + eps U N := by
  rcases le_total s t with h | h
  · rw [abs_of_nonneg (by linarith : 0 ≤ t - s)]
    have := inj_one_side hs hd h hN hε
    linarith [le_abs_self (E N t - E N s)]
  · rw [abs_of_nonpos (by linarith : t - s ≤ 0)]
    have := inj_one_side ht (by rwa [abs_sub_comm]) h hN hε
    have e : -(t - s) = s - t := by ring
    rw [e]
    linarith [neg_abs_le (E N t - E N s)]

/-! ## Log stages -/

/-- The `m`-th log stage at `a`. -/
noncomputable def L (a : ℚ) (m : ℕ) : ℚ := S artanhCoeff m (logPoint a)

theorem abs_S_le {y : ℚ} (hy : |y| < 1) (m : ℕ) : |S artanhCoeff m y| ≤ 2 / (1 - |y|) := by
  have hr0 : 0 ≤ |y| := abs_nonneg y
  have hd : 0 < 1 - |y| := by linarith
  rw [S, le_div_iff₀ hd]
  calc |∑ k ∈ range m, artanhCoeff k * y ^ (2 * k + 1)| * (1 - |y|)
      ≤ (∑ k ∈ range m, 2 * |y| ^ k) * (1 - |y|) := by
        refine mul_le_mul_of_nonneg_right ((abs_sum_le_sum_abs _ _).trans
          (sum_le_sum fun k _ => ?_)) hd.le
        rw [abs_mul, abs_pow]
        have h1 := abs_artanhCoeff_le k
        have h2 : |y| ^ (2 * k + 1) ≤ |y| ^ k :=
          pow_le_pow_of_le_one hr0 (by linarith) (by omega)
        exact mul_le_mul h1 h2 (pow_nonneg hr0 _) (by norm_num)
    _ = 2 * ((∑ k ∈ range m, |y| ^ k) * (1 - |y|)) := by rw [← mul_sum]; ring
    _ ≤ 2 := by
        rw [geom_sum_mul_neg]
        have := pow_nonneg hr0 m
        linarith

theorem abs_logPoint_lt {a : ℚ} (ha : 0 < a) : |logPoint a| < 1 := by
  have h := logPoint_sq_lt_one ha
  rw [← sq_abs] at h
  nlinarith [abs_nonneg (logPoint a)]

/-- **The log stages add, in the limit:** `wₘ − (uₘ + vₘ) → 0`. -/
theorem logStage_add_close {a b : ℚ} (ha : 0 < a) (hb : 0 < b) :
    ∀ ε : ℚ, 0 < ε → ∃ M, ∀ m, M ≤ m → |L (a * b) m - (L a m + L b m)| ≤ ε := by
  intro ε hε
  have hab : 0 < a * b := mul_pos ha hb
  set ya := logPoint a
  set yb := logPoint b
  set yw := logPoint (a * b)
  set r := max (max |ya| |yb|) |yw| with hr
  have hra : |ya| ≤ r := le_trans (le_max_left _ _) (le_max_left _ _)
  have hrb : |yb| ≤ r := le_trans (le_max_right _ _) (le_max_left _ _)
  have hrw : |yw| ≤ r := le_max_right _ _
  have hr1 : r < 1 := max_lt (max_lt (abs_logPoint_lt ha) (abs_logPoint_lt hb))
    (abs_logPoint_lt hab)
  have hr0 : 0 ≤ r := (abs_nonneg ya).trans hra
  have hd : 0 < 1 - r := by linarith
  set U0 := 2 / (1 - r)
  have hU0 : 0 ≤ U0 := by positivity
  set U := 4 * U0
  have bnd : ∀ {y : ℚ}, |y| ≤ r → ∀ m, |S artanhCoeff m y| ≤ U0 := fun {y} hy m =>
    (abs_S_le (lt_of_le_of_lt hy hr1) m).trans
      (div_le_div_of_nonneg_left (by norm_num) hd (by linarith))
  set B := expRate U 0
  have hB : 1 ≤ B := one_le_B (by positivity)
  set c := 1 / (2 * B)
  have hc : 0 < c := by positivity
  set K := 1 + B + a
  have hK : 0 < K := by linarith
  -- target precision for the exponential side
  set η := ε * c / 4
  have hη : 0 < η := by positivity
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (show 0 < η * (1 - r) / (4 * K) by positivity) hr1
  obtain ⟨M₁, hM₁⟩ := eps_small U (min (η / 2) (1 / 2)) (by positivity)
  refine ⟨n₀ + M₁ + 2, fun m hm => ?_⟩
  set N := m + 1
  have hN2 : 2 ≤ N := by omega
  have hε1 : eps U N ≤ min (η / 2) (1 / 2) := hM₁ N (by omega)
  have hεa : eps U N ≤ η / 2 := hε1.trans (min_le_left _ _)
  have hεb : eps U N ≤ 1 / 2 := hε1.trans (min_le_right _ _)
  set u := L a m
  set v := L b m
  set w := L (a * b) m
  have hu : |u| ≤ U0 := bnd hra m
  have hv : |v| ≤ U0 := bnd hrb m
  have hw : |w| ≤ U0 := bnd hrw m
  -- step 2 errors
  set e2 := 4 * r ^ (m + 1) / (1 - r)
  have hpow : r ^ (m + 1) < η * (1 - r) / (4 * K) :=
    lt_of_le_of_lt (pow_le_pow_of_le_one hr0 hr1.le (by omega)) hn₀
  have he2 : e2 * K < η := by
    have : e2 = 4 * r ^ (m + 1) / (1 - r) := rfl
    rw [this, div_mul_eq_mul_div, div_lt_iff₀ hd]
    have := mul_lt_mul_of_pos_left hpow (show (0 : ℚ) < 4 * K by positivity)
    rw [mul_div_cancel₀ _ (by positivity : (4 * K : ℚ) ≠ 0)] at this
    linarith
  have stage2 : ∀ {x y : ℚ}, 0 < x → y = logPoint x → |y| ≤ r →
      |E N (S artanhCoeff m y) - x| ≤ e2 := by
    intro x y hx hy hyr
    subst hy
    refine (abs_expLog_stage_sub_le hx m).trans ?_
    have h1 : |logPoint x| ^ (m + 1) ≤ r ^ (m + 1) := pow_le_pow_left₀ (abs_nonneg _) hyr _
    have h2 : 1 - r ≤ 1 - |logPoint x| := by linarith
    have h3 : 0 < 1 - |logPoint x| := by linarith
    calc 4 * |logPoint x| ^ (m + 1) / (1 - |logPoint x|)
        ≤ 4 * r ^ (m + 1) / (1 - |logPoint x|) := by gcongr
      _ ≤ 4 * r ^ (m + 1) / (1 - r) :=
          div_le_div_of_nonneg_left (by positivity) hd h2
  have eu : |E N u - a| ≤ e2 := stage2 ha rfl hra
  have ev : |E N v - b| ≤ e2 := stage2 hb rfl hrb
  have ew : |E N w - a * b| ≤ e2 := stage2 hab rfl hrw
  -- product
  have hEv : |E N v| ≤ B := abs_E_le (by linarith) N
  have hprod : |E N u * E N v - a * b| ≤ e2 * (B + a) := by
    have e : E N u * E N v - a * b = (E N u - a) * E N v + a * (E N v - b) := by ring
    rw [e]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_pos ha]
    have k1 := mul_le_mul eu hEv (abs_nonneg _) ((abs_nonneg _).trans eu)
    have k2 := mul_le_mul_of_nonneg_left ev ha.le
    linarith
  have hdef := mulDefect_le (x := u) (y := v) (U := U) (by linarith) (by linarith) N
  have hwp : |E N w - E N (u + v)| ≤ e2 * K + eps U N := by
    have e : E N w - E N (u + v) =
        (E N w - a * b) - (E N u * E N v - a * b) + (E N u * E N v - E N (u + v)) := by ring
    rw [e]
    calc |(E N w - a * b) - (E N u * E N v - a * b) + (E N u * E N v - E N (u + v))|
        ≤ |(E N w - a * b) - (E N u * E N v - a * b)| + |E N u * E N v - E N (u + v)| :=
          abs_add_le _ _
      _ ≤ (|E N w - a * b| + |E N u * E N v - a * b|) + |E N u * E N v - E N (u + v)| := by
          gcongr; exact abs_sub _ _
      _ ≤ (e2 + e2 * (B + a)) + eps U N := by gcongr
      _ = e2 * K + eps U N := by simp only [K]; ring
  have hinj := inj_modulus (s := u + v) (t := w) (U := U)
    (by have := abs_add_le u v; linarith) (by linarith)
    (by have := abs_sub w (u + v); have := abs_add_le u v; linarith) hN2 hεb
  -- conclude
  have key : |w - (u + v)| * c ≤ ε * c := by
    have : |w - (u + v)| * c ≤ e2 * K + 2 * eps U N := by
      have h := hinj
      simp only [c] at h ⊢
      linarith
    have h4 : ε * c = 4 * η := by simp only [η]; ring
    linarith
  exact le_of_mul_le_mul_right key hc

/-! ## The cut statement -/

theorem logCut_eq_seqCut {x : ℚ} (hx : 0 < x) : logCut x = seqCut (L x) := by
  rw [logCut, oddCut, dif_pos (logPoint_sq_lt_one hx)]
  show seqCut _ = _
  congr 1
  funext n
  rw [oddStep_realStage]
  rfl

/-- **`log (ab) = log a + log b` on cuts.** For rationals `a, b > 0`, no lower probe of either
`logCut (ab)` or `logCut a + logCut b` lies above an upper probe of the other. -/
theorem logCut_mul {a b : ℚ} (ha : 0 < a) (hb : 0 < b) :
    CutAgree (logCut (a * b)) (Cut.add (logCut a) (logCut b)) := by
  rw [logCut_eq_seqCut (mul_pos ha hb), logCut_eq_seqCut ha, logCut_eq_seqCut hb]
  have hclose := logStage_add_close ha hb
  constructor
  · rintro s t ⟨N, hN⟩ ⟨b₁, b₂, ⟨N₁, h₁⟩, ⟨N₂, h₂⟩, hb⟩
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨M, hM⟩ := hclose ε hε
    set m := max (max N M) (max N₁ N₂)
    have k0 := hN m (by omega)
    have k1 := h₁ m (by omega)
    have k2 := h₂ m (by omega)
    have k3 := (abs_le.mp (hM m (by omega))).2
    linarith
  · rintro s t ⟨a₁, a₂, ⟨N₁, h₁⟩, ⟨N₂, h₂⟩, ha'⟩ ⟨N, hN⟩
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨M, hM⟩ := hclose ε hε
    set m := max (max N M) (max N₁ N₂)
    have k0 := hN m (by omega)
    have k1 := h₁ m (by omega)
    have k2 := h₂ m (by omega)
    have k3 := (abs_le.mp (hM m (by omega))).1
    linarith

end QOU.Core.LogCutAdd

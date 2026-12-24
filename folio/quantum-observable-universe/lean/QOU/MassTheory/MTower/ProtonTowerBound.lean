import QOU.MassTheory.MTower.ColourTailBound

/-!
# The ruled mass tower cannot carry the proton's rest mass (no-go, scope b)

Owner, 2026-12-07: the proton identity `m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12` "should" come from the
mass tower. This file proves the obstruction for the tower as ruled
(`rem:mtower-assumed-principles`): vacuum form S (item 9), fidelity orientation `x_k = 1/R̂_k ∈ (0, 1]`
(item 10), exclusion slot `f(x) = h Σ_m ln(1 + x q^{-(2m+1)})` (items 2, 5), colour weights
`τ_k = [k+1]/[2]^k` (item 1), energy unit `U = m_e/f_U`, `f_U = q²(q² − 1)/(q⁴ + 1)` (item 6).

Under these, each colour term `f(1/R̂_k) − f(1)` lies in `[−f(1), 0]`, and `f(1) ≤ 1`
(`dilogq_linear_majorant_le`, the linear majorant `ln(1 + y) ≤ y` summed, at `x = 1`). So

* `tower_abs_le` : `|Σ_{k=1}^{n} τ_k s_k| ≤ C·([2]² − 1)` whenever `−C ≤ s_k ≤ 0`;
* `tower_abs_le_of_le_one` : with `C ≤ 1`, `|M| ≤ [2]² − 1 = q² + 1 + q⁻²` for every word, every
  truncation `n`, every `q > 1`;
* `mass_ratio_le` : a rest mass `m = U·|M|` therefore satisfies, cleared of denominators,
  `m · q²(q² − 1) ≤ m_e · ([2]² − 1)(q⁴ + 1)`.

Nothing measured enters. The comparison with the proton identity is made outside the proof
(`docs/audits/2026-12-07-proton-identity-vs-ruled-tower.md`): the identity's value in units of `U`
exceeds the bound by a factor of about 83 at the proton pin, so the identity cannot be the tower's
mass of a single word unless item 6, 9 or 10 is relaxed. Generic strict ordered commutative ring;
`q⁻¹` is `Ring.inverse q`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonTowerBound

open QOU.MTower.ColourTailBound QOU.Core.QStepIdentities Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `τ_0 = 1`. -/
theorem tau_zero (q : K) : tau q 0 = 1 := by
  simp [tau, bal]

/-- **The colour weights from `k = 1`** sum to at most `[2]² − 1`, at every truncation. -/
theorem tau_sum_succ_le {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (n : ℕ) :
    ∑ k ∈ range n, tau q (k + 1) ≤ (q + Ring.inverse q) ^ 2 - 1 := by
  have h := partial_sum_eq hu hm hp n
  rw [sum_range_succ', tau_zero] at h
  have ht := (tail_bounds hq hu hm hp n).1
  linarith

/-- **Tower bound.** If every colour term lies in `[−C, 0]`, the tower sum over `k = 1, …, n`
has absolute value at most `C·([2]² − 1)`. -/
theorem tower_abs_le {q C : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (n : ℕ) :
    |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| ≤ C * ((q + Ring.inverse q) ^ 2 - 1) := by
  have hC : 0 ≤ C := by linarith [hlo 0, hhi 0]
  have hτ : ∀ k, 0 ≤ tau q k := tau_nonneg hq hu hm hp
  have hnp : ∑ k ∈ range n, tau q (k + 1) * s (k + 1) ≤ 0 :=
    sum_nonpos fun k _ => mul_nonpos_of_nonneg_of_nonpos (hτ _) (hhi _)
  have hge : -(C * ∑ k ∈ range n, tau q (k + 1)) ≤ ∑ k ∈ range n, tau q (k + 1) * s (k + 1) := by
    rw [mul_sum, ← sum_neg_distrib]
    exact sum_le_sum fun k _ => by nlinarith [hτ (k + 1), hlo (k + 1)]
  have hS := tau_sum_succ_le hq hu hm hp n
  rw [abs_of_nonpos hnp]
  nlinarith

/-- With `C = f(1) ≤ 1`: every tower mass has `|M| ≤ [2]² − 1`. -/
theorem tower_abs_le_of_le_one {q C : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (hC1 : C ≤ 1) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k)
    (hhi : ∀ k, s k ≤ 0) (n : ℕ) :
    |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| ≤ (q + Ring.inverse q) ^ 2 - 1 := by
  have h := tower_abs_le hq hu hm hp s hlo hhi n
  have hS : 0 ≤ (q + Ring.inverse q) ^ 2 - 1 :=
    le_trans (sum_nonneg fun k _ => tau_nonneg hq hu hm hp (k + 1)) (tau_sum_succ_le hq hu hm hp n)
  nlinarith

/-- The slot constant at `x = 1` on any number of levels: `(q − q⁻¹) Σ_{m<M} q⁻¹(q⁻²)^m ≤ 1`,
the majorant of `f(1) = h Σ_m ln(1 + q^{-(2m+1)})` (`ln(1 + y) ≤ y`, real form in
`ColourTailBoundReal.dilogq_partial_le`). -/
theorem slot_one_majorant_le_one {q : K} (hq : 1 < q) (hu : IsUnit q) (M : ℕ) :
    (q - Ring.inverse q) * ∑ m ∈ range M, (1 * Ring.inverse q * (Ring.inverse q ^ 2) ^ m) ≤ 1 :=
  dilogq_linear_majorant_le hq hu zero_le_one M

/-- **No-go in mass units.** A rest mass read as `m = U·|M|` in the ruled unit `U` (`U·f_U = m_e`,
`f_U = q²(q² − 1)/(q⁴ + 1)`, written `U·q²(q² − 1) = m_e(q⁴ + 1)`) from a tower whose colour
terms lie in `[−C, 0]`, `C ≤ 1`, obeys `m · q²(q² − 1) ≤ m_e · ([2]² − 1)(q⁴ + 1)`. -/
theorem mass_ratio_le {q C U me m : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (hC1 : C ≤ 1) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k)
    (hhi : ∀ k, s k ≤ 0) (n : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1))
    (hmass : m = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|) :
    m * (q ^ 2 * (q ^ 2 - 1)) ≤ me * (((q + Ring.inverse q) ^ 2 - 1) * (q ^ 4 + 1)) := by
  have h := tower_abs_le_of_le_one hq hu hm hp hC1 s hlo hhi n
  have hq2 : 0 ≤ q ^ 2 * (q ^ 2 - 1) := by
    have h1 : 1 < q ^ 2 := by nlinarith
    exact mul_nonneg (by positivity) (by linarith)
  have hUM : m ≤ U * ((q + Ring.inverse q) ^ 2 - 1) := by
    rw [hmass]; exact mul_le_mul_of_nonneg_left h hU0
  calc m * (q ^ 2 * (q ^ 2 - 1)) ≤ U * ((q + Ring.inverse q) ^ 2 - 1) * (q ^ 2 * (q ^ 2 - 1)) :=
        mul_le_mul_of_nonneg_right hUM hq2
    _ = ((q + Ring.inverse q) ^ 2 - 1) * (U * (q ^ 2 * (q ^ 2 - 1))) := by ring
    _ = me * (((q + Ring.inverse q) ^ 2 - 1) * (q ^ 4 + 1)) := by rw [hU]; ring

end QOU.MassTheory.MTower.ProtonTowerBound

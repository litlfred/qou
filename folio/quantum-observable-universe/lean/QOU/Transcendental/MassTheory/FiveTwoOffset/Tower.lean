import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.MassTheory.FiveTwoOffset.ESum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The eighteen 5₂ towers (bean qou-sdx1)

`H⁺_{k,j−1}(q) = Σₙ termP` and `H⁻_{k,j−1}(q) = Σₙ termM` (GGM eqs 89–90), with the `E`-values
of `FiveTwoOffset.ESum`, on `[0, 1/10]`: continuous, and within `10⁻¹²` of their first six
summands. The summand majorant `towerMaj` and its geometric bounds are algebraic
(`QOU.Mass.FiveTwoOffset.Bounds`).

Archimedean step: T2 `tower_facts` (integer-index towers summed at a point, rate `1/2`).
-/

namespace QOU.Transcendental.FiveTwoOffset

open QOU.Mass.FiveTwoOffset QOU.Core.CutLimit

/-- The `E`-values at `q`. -/
noncomputable def eVals (q : ℝ) : ℕ → ℕ → ℝ := fun l n => eSum l n q

/-- `H⁺_{k, j−1}(q)`. -/
noncomputable def towerP (k j : ℕ) (q : ℝ) : ℝ := ∑' n, termP (eVals q) q k j n

/-- `H⁻_{k, j−1}(q)`. -/
noncomputable def towerM (k j : ℕ) (q : ℝ) : ℝ := ∑' n, termM (eVals q) q k j n

/-- **The towers on `[0, 1/10]`**: continuous, within `10⁻¹²` of their first six summands, and
the located cuts of their partial sums (geometric rate `1/2`); the `E`-values satisfy the bounds
`EBounds` used by the summand majorant. -/
theorem tower_facts {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) :
    (∀ q ∈ Set.Icc (0 : ℝ) (1 / 10), EBounds (eVals q)) ∧
    ContinuousOn (towerP k j) (Set.Icc 0 (1 / 10)) ∧ ContinuousOn (towerM k j) (Set.Icc 0 (1 / 10)) ∧
    ∀ q ∈ Set.Icc (0 : ℝ) (1 / 10),
      |towerP k j q - ∑ n ∈ Finset.range 6, termP (eVals q) q k j n| ≤ 1 / 10 ^ 12 ∧
      |towerM k j q - ∑ n ∈ Finset.range 6, termM (eVals q) q k j n| ≤ 1 / 10 ^ 12 ∧
      ConvergesTo (fun N => ∑ n ∈ Finset.range N, termP (eVals q) q k j n) (towerP k j q) ∧
      ConvergesTo (fun N => ∑ n ∈ Finset.range N, termM (eVals q) q k j n) (towerM k j q) := by
  set I := Set.Icc (0 : ℝ) (1 / 10) with hI
  have hE : ∀ q ∈ I, EBounds (eVals q) := by
    intro q hq
    have b : ∀ l, l ≤ 2 → ∀ n, |eSum l n q| ≤ 1 / 3 := by
      intro l hl n
      obtain ⟨-, h⟩ := eSum_facts hl n
      obtain ⟨h0, h1, -⟩ := h q hq
      rw [abs_le]; constructor <;> linarith
    exact ⟨b 1 (by norm_num), b 2 le_rfl, ((eSum_facts le_rfl 0).2 q hq).1⟩
  have hEc : ∀ l, l ≤ 2 → ∀ n, ContinuousOn (fun q => eSum l n q) I := fun l hl n =>
    (eSum_facts hl n).1
  have hpoch : ∀ n, ContinuousOn (fun q : ℝ => poch q n) I := fun n => by
    unfold poch; fun_prop
  have hpoch0 : ∀ n, ∀ q ∈ I, poch q n ^ 3 ≠ 0 := fun n q hq => by
    have := eight_ninths_le_poch hq.1 hq.2 n; positivity
  have hmaj : Summable (fun n : ℕ => (112 : ℝ) * (1 / 2) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 112
  have htailsum : ∑' m : ℕ, (729 / 512 * 259 / 10 ^ 15 : ℝ) * (1 / 2) ^ m ≤ 1 / 10 ^ 12 := by
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  have key : ∀ f : ℕ → ℝ → ℝ, (∀ n, ContinuousOn (f n) I) → (∀ n, ∀ q ∈ I, |f n q| ≤ towerMaj n) →
      ContinuousOn (fun q => ∑' n, f n q) I ∧
        (∀ q ∈ I, |∑' n, f n q - ∑ n ∈ Finset.range 6, f n q| ≤ 1 / 10 ^ 12) ∧
        ∀ q ∈ I, ConvergesTo (fun N => ∑ n ∈ Finset.range N, f n q) (∑' n, f n q) := by
    intro f hc hb
    refine ⟨continuousOn_tsum hc hmaj (fun n q hq => ?_), fun q hq => ?_, fun q hq => ?_⟩
    · rw [Real.norm_eq_abs]; exact le_trans (hb n q hq) (towerMaj_le n)
    · have hs : Summable (fun n => f n q) :=
        Summable.of_norm_bounded hmaj (fun n => by
          rw [Real.norm_eq_abs]; exact le_trans (hb n q hq) (towerMaj_le n))
      rw [← hs.sum_add_tsum_nat_add 6, add_sub_cancel_left]
      have hs6 : Summable (fun n => f (n + 6) q) := (summable_nat_add_iff 6).mpr hs
      have hg : Summable (fun m : ℕ => (729 / 512 * 259 / 10 ^ 15 : ℝ) * (1 / 2) ^ m) :=
        (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
      calc |∑' n, f (n + 6) q| = ‖∑' n, f (n + 6) q‖ := (Real.norm_eq_abs _).symm
        _ ≤ ∑' n, ‖f (n + 6) q‖ := norm_tsum_le_tsum_norm hs6.norm
        _ ≤ ∑' m : ℕ, (729 / 512 * 259 / 10 ^ 15 : ℝ) * (1 / 2) ^ m :=
            hs6.norm.tsum_le_tsum (fun m => by
              rw [Real.norm_eq_abs]; exact le_trans (hb (m + 6) q hq) (towerMaj_tail_le m)) hg
        _ ≤ 1 / 10 ^ 12 := htailsum
    · have hs : Summable (fun n => f n q) :=
        Summable.of_norm_bounded hmaj (fun n => by
          rw [Real.norm_eq_abs]; exact le_trans (hb n q hq) (towerMaj_le n))
      refine convergesTo_of_geometric (r := 1 / 2) (C := 224) (K₀ := 0) (by norm_num) (by norm_num)
        fun N _ => ?_
      rw [Nat.sub_zero, abs_sub_comm, ← hs.sum_add_tsum_nat_add N, add_sub_cancel_left]
      have hsN : Summable (fun n => f (n + N) q) := (summable_nat_add_iff N).mpr hs
      have hg : Summable (fun m : ℕ => (112 * (1 / 2) ^ N : ℝ) * (1 / 2) ^ m) :=
        (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
      calc |∑' n, f (n + N) q| = ‖∑' n, f (n + N) q‖ := (Real.norm_eq_abs _).symm
        _ ≤ ∑' n, ‖f (n + N) q‖ := norm_tsum_le_tsum_norm hsN.norm
        _ ≤ ∑' m : ℕ, (112 * (1 / 2) ^ N : ℝ) * (1 / 2) ^ m :=
            hsN.norm.tsum_le_tsum (fun m => by
              rw [Real.norm_eq_abs]
              refine le_trans (hb (m + N) q hq) (le_trans (towerMaj_le _) (le_of_eq ?_))
              rw [pow_add]; ring) hg
        _ = 224 * (1 / 2) ^ N := by
            rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num; ring
  have hcP : ∀ n, ContinuousOn (fun q => termP (eVals q) q k j n) I := by
    intro n
    have h1 := hEc 1 (by norm_num) n
    have h2 := hEc 2 le_rfl n
    have h20 := hEc 2 le_rfl 0
    unfold termP eVals cPlus
    apply ContinuousOn.mul
    · exact ContinuousOn.div (by fun_prop) (by fun_prop) (fun q hq => hpoch0 n q hq)
    · interval_cases k <;> simp only [pk] <;> fun_prop
  have hcM : ∀ n, ContinuousOn (fun q => termM (eVals q) q k j n) I := by
    intro n
    have h1 := hEc 1 (by norm_num) n
    have h2 := hEc 2 le_rfl n
    have h20 := hEc 2 le_rfl 0
    unfold termM eVals cMinus
    apply ContinuousOn.mul
    · exact ContinuousOn.div (by fun_prop) (by fun_prop) (fun q hq => hpoch0 n q hq)
    · interval_cases k <;> simp only [pk] <;> fun_prop
  obtain ⟨cP, tP, gP⟩ := key (fun n q => termP (eVals q) q k j n) hcP
    (fun n q hq => abs_termP_le (hE q hq) hq.1 hq.2 hk hj n)
  obtain ⟨cM, tM, gM⟩ := key (fun n q => termM (eVals q) q k j n) hcM
    (fun n q hq => abs_termM_le (hE q hq) hq.1 hq.2 hk hj n)
  exact ⟨hE, cP, cM, fun q hq => ⟨tP q hq, tM q hq, gP q hq, gM q hq⟩⟩

end QOU.Transcendental.FiveTwoOffset

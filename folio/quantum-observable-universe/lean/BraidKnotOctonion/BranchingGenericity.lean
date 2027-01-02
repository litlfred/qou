import BraidKnotOctonion.SchurPrincipalBranching
import HeckeTemperleyLieb.WenzlWeightLevelR

/-!
# QOU.SchurWeyl.BranchingGenericity — the four side conditions, from one hypothesis

`schurPrincipal_addCell_eq` carries four non-vanishing hypotheses, and the headline sum needs a
fifth (injectivity of the nodes) plus a row-count bound.  **They are all the same hypothesis**:
`Q` is not a root of unity, in the exact form `QBeta.WenzlWeight.schurPrincipal_eq_zero_iff` already
states it,

`hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1`.

Deriving them here, once, keeps that condition from appearing five times over in every downstream
signature.

| | |
|---|---|
| `one_sub_pow_ne_zero` | `1 − Qⁿ ≠ 0` for `n ≠ 0` — the primitive all four rest on |
| `descFactF_ne_zero`, `levelConst_ne_zero` | the `μ`-independent constant is invertible |
| `rowColProd_ne_zero` | the row-`a` and column-`a` factors are invertible |
| `hookProd_ne_zero` | the hook product is invertible (hooks are `≥ 1`) |
| `betaR_pow_injOn` | `i ↦ Q^{β_i}` is injective on the `r` rows |
| `colLen_zero_addCell_le` | adding a box at row `a` keeps the row count `≤ max(colLen, a+1)` |
| `sum_schurPrincipal_addCellOrSelf` | **`∑_a s_{μ+□ at a} = [r]_Q · s_μ`** — general-`r` branching |
| `sum_wenzlWeight_addCellOrSelf` | the same for the **normalised** weight: `∑_a w_{μ+□ at a} = w_μ` |
| `wenzlWeight_addCell_beyond_eq_zero` | the addable cell the `range r` sum omits has weight `0` |
| `betaR_ne_succ_of_addable` | no other β is `β_i + 1` when row `i` admits a box |

The last is not a genericity fact at all — it is the shape bound that keeps `μ + □` inside the
`≤ r`-row hypothesis — but it belongs with the others because it is the remaining side condition.

## Base ring (§7c)

Generic `[CommRing F]`; `colLen_zero_addCell_le` is pure combinatorics.  No ordering, no `ℝ`.

LaTeX label: `lem:branching-genericity`
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.Mathlib _root_.LagrangeCoeffSum _root_.VandermondeUpdateRatio QOU.Mathlib.SYTBeta

variable {F : Type*} [CommRing F]

/-- **The primitive.**  Under `hgen`, `1 − Qⁿ` is a unit for every `n ≠ 0`. -/
theorem one_sub_pow_isUnit {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    {n : ℕ} (hn : n ≠ 0) : IsUnit ((1 : F) - Q ^ n) :=
  hgen n (Nat.pos_of_ne_zero hn)

/-- **The primitive (nonzero form).**  In a nontrivial ring, `1 − Qⁿ ≠ 0` for `n ≠ 0`. -/
theorem one_sub_pow_ne_zero [Nontrivial F] {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    {n : ℕ} (hn : n ≠ 0) : (1 : F) - Q ^ n ≠ 0 :=
  (one_sub_pow_isUnit hgen hn).ne_zero

private theorem isUnit_finset_prod {ι : Type*} (s : Finset ι) (f : ι → F)
    (hf : ∀ i ∈ s, IsUnit (f i)) : IsUnit (∏ i ∈ s, f i) :=
  Finset.prod_induction f (fun x => IsUnit x) (fun _ _ ha hb => ha.mul hb) isUnit_one hf

theorem descFactF_isUnit {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (m : ℕ) :
    IsUnit (descFactF (fun n => 1 - Q ^ n) m) := by
  rw [descFactF]
  exact isUnit_finset_prod _ _ fun j hj => one_sub_pow_isUnit hgen (by rw [Finset.mem_range] at hj; omega)

theorem descFactF_ne_zero [Nontrivial F] {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    (m : ℕ) : descFactF (fun n => 1 - Q ^ n) m ≠ 0 :=
  (descFactF_isUnit hgen m).ne_zero

theorem levelConst_isUnit {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (r : ℕ) :
    IsUnit (levelConst Q r) :=
  isUnit_finset_prod _ _ fun _ _ => descFactF_isUnit hgen _

theorem levelConst_ne_zero [Nontrivial F] {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    (r : ℕ) : levelConst Q r ≠ 0 :=
  (levelConst_isUnit hgen r).ne_zero

theorem rowColProd_isUnit {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) {r a : ℕ}
    (ha : a < r) (μ : YoungDiagram) : IsUnit (rowColProd Q r a μ) := by
  rw [rowColProd]
  refine (isUnit_finset_prod _ _ fun j hj => ?_).mul (isUnit_finset_prod _ _ fun i hi => ?_)
  · rw [Finset.mem_Ico] at hj
    exact one_sub_pow_isUnit hgen
      (by have := betaR_lt (μ := μ) (r := r) (by omega : a < j) hj.2; omega)
  · rw [Finset.mem_range] at hi
    exact one_sub_pow_isUnit hgen
      (by have := betaR_lt (μ := μ) (r := r) hi ha; omega)

theorem rowColProd_ne_zero [Nontrivial F] {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    {r a : ℕ} (ha : a < r) (μ : YoungDiagram) : rowColProd Q r a μ ≠ 0 :=
  (rowColProd_isUnit hgen ha μ).ne_zero

theorem hookProd_isUnit {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (μ : YoungDiagram) :
    IsUnit (∏ c ∈ μ.cells, (1 - Q ^ QOU.QBeta.WenzlWeight.hook μ c)) :=
  isUnit_finset_prod _ _ fun c hc =>
    one_sub_pow_isUnit hgen (by have := QOU.QBeta.WenzlWeight.one_le_hook hc; omega)

theorem hookProd_ne_zero [Nontrivial F] {Q : F} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    (μ : YoungDiagram) :
    (∏ c ∈ μ.cells, (1 - Q ^ QOU.QBeta.WenzlWeight.hook μ c)) ≠ 0 :=
  (hookProd_isUnit hgen μ).ne_zero

/-- **Distinct exponents give unit differences of powers.** -/
theorem pow_sub_pow_isUnit {Q : F} (hQ : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) {m n : ℕ} (hmn : m ≠ n) :
    IsUnit (Q ^ m - Q ^ n) := by
  rcases Nat.lt_or_ge m n with h | h
  · have hfac : Q ^ m - Q ^ n = Q ^ m * (1 - Q ^ (n - m)) := by
      rw [mul_sub, mul_one, ← pow_add, Nat.add_sub_cancel' h.le]
    rw [hfac]
    exact (hQ.pow m).mul (one_sub_pow_isUnit hgen (by omega))
  · have hlt : n < m := by omega
    have hfac : Q ^ m - Q ^ n = -(Q ^ n * (1 - Q ^ (m - n))) := by
      rw [mul_sub, mul_one, ← pow_add, Nat.add_sub_cancel' hlt.le, neg_sub]
    rw [hfac]
    exact ((hQ.pow n).mul (one_sub_pow_isUnit hgen (by omega))).neg

/-- **The node differences are units** on `range r`. -/
theorem betaR_pow_sub_isUnit {Q : F} (hQ : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (r : ℕ) (μ : YoungDiagram) :
    ∀ i ∈ Finset.range r, ∀ j ∈ Finset.range r, i ≠ j →
      IsUnit (Q ^ betaR r μ i - Q ^ betaR r μ j) := by
  intro i hi j hj hij
  rw [Finset.mem_range] at hi hj
  refine pow_sub_pow_isUnit hQ hgen ?_
  rcases lt_or_gt_of_ne hij with h | h
  · exact (betaR_lt (μ := μ) h hj).ne'
  · exact (betaR_lt (μ := μ) h hi).ne

/-- **The nodes are distinct** (in a nontrivial ring). -/
theorem betaR_pow_injOn [Nontrivial F] {Q : F} (hQ : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (r : ℕ) (μ : YoungDiagram) :
    Set.InjOn (fun i => Q ^ betaR r μ i) (Finset.range r) := by
  intro i hi j hj hEq
  by_contra hij
  have hu := betaR_pow_sub_isUnit hQ hgen r μ i hi j hj hij
  exact hu.ne_zero (sub_eq_zero.mpr hEq)

/-- **Adding a box does not raise the row count past `max(colLen 0, a+1)`.** -/
theorem colLen_zero_addCell_le {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    (addCell μ s hs).colLen 0 ≤ max (μ.colLen 0) (s.1 + 1) := by
  by_contra hcon
  push_neg at hcon
  have hmem : ((max (μ.colLen 0) (s.1 + 1), 0) : ℕ × ℕ) ∈ addCell μ s hs :=
    mem_iff_lt_colLen.mpr hcon
  rcases (mem_addCell μ s _ hs).mp hmem with heq | hmemμ
  · have hfst : max (μ.colLen 0) (s.1 + 1) = s.1 := congrArg Prod.fst heq
    omega
  · have := mem_iff_lt_colLen.mp hmemμ
    omega

/-- **An addable row leaves a gap of two below it.**

If row `i` admits a box then `μ_i < μ_{i−1}`, so `β_{i−1} ≥ β_i + 2` — the row-length inequality and
the shift each contribute one.  Hence **no** other β equals `β_i + 1`: rows above are at least
`β_i + 2`, rows below are strictly less than `β_i`.

`betaR_lt` alone does not give this.  It says the β are strictly decreasing, which allows
`β_{i−1} = β_i + 1`; ruling that out is exactly what addability buys, and it is what discharges the
`hne` hypothesis of `LagrangeCoeffSum.sum_prod_qratio_weighted` — the hypothesis whose failure would make
a summand `0/0`. -/
theorem betaR_ne_succ_of_addable {r : ℕ} {μ : YoungDiagram} {i b : ℕ}
    (hs : IsAddableCell μ (i, μ.rowLen i)) (hi : i < r) (hb : b < r) (hbi : b ≠ i) :
    betaR r μ b ≠ betaR r μ i + 1 := by
  rcases lt_or_gt_of_ne hbi with hlt | hgt
  · have hipos : 0 < i := by
      by_contra hz
      have : i = 0 := by omega
      omega
    have hrow : μ.rowLen i < μ.rowLen (i - 1) := by
      rcases (isAddableCell_rowEnd_iff μ i).mp hs with h | h
      · omega
      · exact h
    have hgap : betaR r μ i + 2 ≤ betaR r μ (i - 1) := by
      unfold betaR
      omega
    have hmono : betaR r μ (i - 1) ≤ betaR r μ b := by
      rcases Nat.lt_or_ge b (i - 1) with hlt2 | hge2
      · exact le_of_lt (betaR_lt (μ := μ) hlt2 (by omega))
      · have hbe : b = i - 1 := by omega
        rw [hbe]
    omega
  · have := betaR_lt (μ := μ) hgt hb
    omega

/-! ## General-`r` branching for `schurPrincipal` -/

/-- **General-`r` branching for the corpus weight.**

`∑_{a < r} s_{μ + □ at row a}(1, Q, …, Q^{r−1}) = (1 + Q + ⋯ + Q^{r−1}) · s_μ(1, Q, …, Q^{r−1})`,

the sum running over all `r` rows with the non-addable ones contributing `0`.

This is what #5575 proves at `r = 2` by way of `schurPrincipal_twoRow`'s telescoping closed form —
now at every level, for `QBeta.WenzlWeight.schurPrincipal` itself.  The single hypothesis `hgen` is
the same root-of-unity genericity `schurPrincipal_eq_zero_iff` carries; everything else is derived
above.

The summand is total (`addCellOrSelf` guarded by the decidable `IsAddableCell`) rather than indexed
by addability proofs, which is what `qratio_prod_eq_zero_of_not_addable` buys: on a row that cannot
take a box the `q`-ratio is already zero, so the guarded sum and a sum over addable rows agree. -/
theorem sum_schurPrincipal_addCellOrSelf (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) {r : ℕ} {μ : YoungDiagram} (hrμ : μ.colLen 0 ≤ r) :
    (∑ a ∈ Finset.range r,
        (if IsAddableCell μ (a, μ.rowLen a) then
          QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCellOrSelf μ (a, μ.rowLen a)) else 0))
      = (∑ k ∈ Finset.range r, Q ^ k) * QOU.QBeta.WenzlWeight.schurPrincipal r Q μ := by
  have hQ1 : IsUnit (Q - 1) := isUnit_sub_one_of_gen hgen
  have hkey := LagrangeCoeffSum.sum_prod_qratio_ring
    (s := Finset.range r) (v := fun i => Q ^ betaR r μ i)
    (betaR_pow_sub_isUnit hQ0 hgen r μ) (fun i _ => hQ0.pow _) hQ0 hQ1
  rw [Finset.card_range] at hkey
  have hterm : ∀ a ∈ Finset.range r,
      (if IsAddableCell μ (a, μ.rowLen a) then
        QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCellOrSelf μ (a, μ.rowLen a)) else 0)
        = (∏ j ∈ (Finset.range r).erase a, (Q * Q ^ betaR r μ a - Q ^ betaR r μ j))
            * Ring.inverse (∏ j ∈ (Finset.range r).erase a, (Q ^ betaR r μ a - Q ^ betaR r μ j))
            * QOU.QBeta.WenzlWeight.schurPrincipal r Q μ := by
    intro a hi
    rw [Finset.mem_range] at hi
    by_cases hadd : IsAddableCell μ (a, μ.rowLen a)
    · rw [if_pos hadd, addCellOrSelf_of hadd]
      have hrν : (addCell μ (a, μ.rowLen a) hadd).colLen 0 ≤ r :=
        le_trans (colLen_zero_addCell_le hadd) (by simp only [max_le_iff]; omega)
      have hadd_eq := schurPrincipal_addCell_eq Q hQ0 hadd hi hrμ hrν
        (fun c hc => one_sub_pow_isUnit hgen (by have := QOU.QBeta.WenzlWeight.one_le_hook hc; omega))
        (fun c hc => one_sub_pow_isUnit hgen (by have := QOU.QBeta.WenzlWeight.one_le_hook hc; omega))
        (levelConst_isUnit hgen r)
        (fun j hj => one_sub_pow_isUnit hgen (by
          dsimp only at hj ⊢
          rw [Finset.mem_Ico] at hj
          have := betaR_lt (μ := μ) (r := r) (by omega : a < j) hj.2; omega))
        (fun j hj => one_sub_pow_isUnit hgen (by
          dsimp only at hj ⊢
          rw [Finset.mem_range] at hj
          have := betaR_lt (μ := μ) (r := r) hj hi; omega))
      rw [hadd_eq]
      congr 1
      rw [Finset.prod_mul_distrib]
      congr 1
      exact (QOU.QInteger.inverse_prod _ _).symm
    · rw [if_neg hadd]
      obtain ⟨hpos, heq⟩ := not_isAddableCell_rowEnd μ hadd
      rw [qratio_prod_eq_zero_of_not_addable Q hpos hi heq, zero_mul, zero_mul]
  rw [Finset.sum_congr rfl hterm, ← Finset.sum_mul, hkey]

theorem card_addCell {μ : YoungDiagram} {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    (addCell μ s hs).cells.card = μ.cells.card + 1 := by
  have hnot : s ∉ μ.cells := fun h => hs.1 (by simpa using h)
  have hcells : (addCell μ s hs).cells = insert s μ.cells := by
    ext c
    simp only [YoungDiagram.mem_cells, mem_addCell, Finset.mem_insert]
  rw [hcells, Finset.card_insert_of_notMem hnot]

/-- **Branching for the normalised weight**: `∑_{a<r} w_{μ + □ at row a} = w_μ`.

The normalisation `w_μ = s_μ · ([r]_Q^{|μ|})⁻¹` is chosen so that the `[r]_Q` produced by
`sum_schurPrincipal_addCellOrSelf` is exactly absorbed by the one extra cell each summand carries. -/
theorem sum_wenzlWeight_addCellOrSelf (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) {r : ℕ} {μ : YoungDiagram} (hrμ : μ.colLen 0 ≤ r)
    (hbr : IsUnit (levelBracket r Q)) :
    (∑ a ∈ Finset.range r,
        (if IsAddableCell μ (a, μ.rowLen a) then
          wenzlWeight r Q (addCellOrSelf μ (a, μ.rowLen a)) else 0))
      = wenzlWeight r Q μ := by
  have hrw : ∀ a ∈ Finset.range r,
      (if IsAddableCell μ (a, μ.rowLen a) then
          wenzlWeight r Q (addCellOrSelf μ (a, μ.rowLen a)) else 0)
        = (if IsAddableCell μ (a, μ.rowLen a) then
            QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCellOrSelf μ (a, μ.rowLen a)) else 0)
          * Ring.inverse (levelBracket r Q ^ (μ.cells.card + 1)) := by
    intro a _
    by_cases h : IsAddableCell μ (a, μ.rowLen a)
    · rw [if_pos h, if_pos h, wenzlWeight, addCellOrSelf_of h, card_addCell h]
    · rw [if_neg h, if_neg h, zero_mul]
  rw [Finset.sum_congr rfl hrw, ← Finset.sum_mul,
    sum_schurPrincipal_addCellOrSelf Q hQ0 hgen hrμ,
    show (∑ k ∈ Finset.range r, Q ^ k) = levelBracket r Q from rfl, wenzlWeight, pow_succ,
    Ring.mul_inverse_rev]
  have ebr := Ring.mul_inverse_cancel _ hbr
  linear_combination (QOU.QBeta.WenzlWeight.schurPrincipal r Q μ
    * Ring.inverse (levelBracket r Q ^ μ.cells.card)) * ebr

/-- **The one addable cell the `range r` sum omits carries weight zero** (over any commutative ring). -/
theorem wenzlWeight_addCell_beyond_eq_zero {Q : F} {r a : ℕ} {μ : YoungDiagram}
    (hra : r ≤ a) (hs : IsAddableCell μ (a, μ.rowLen a)) :
    wenzlWeight r Q (addCell μ (a, μ.rowLen a) hs) = 0 := by
  refine wenzlWeight_eq_zero_of_lt_colLen Q ?_
  have hmem : ((a, μ.rowLen a) : ℕ × ℕ) ∈ addCell μ (a, μ.rowLen a) hs :=
    (mem_addCell μ _ _ hs).mpr (Or.inl rfl)
  have hcol : a < (addCell μ (a, μ.rowLen a) hs).colLen 0 :=
    mem_iff_lt_colLen.mp
      ((addCell μ (a, μ.rowLen a) hs).up_left_mem (le_refl a) (Nat.zero_le _) hmem)
  omega

end QOU.SchurWeyl

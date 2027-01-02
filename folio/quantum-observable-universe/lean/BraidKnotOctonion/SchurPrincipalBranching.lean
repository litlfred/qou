import BraidKnotOctonion.QRatioBetaFactors
import HeckeTemperleyLieb.PairProductSplit
import MathlibExt.VandermondeUpdateRatio

/-!
# QOU.SchurWeyl.SchurPrincipalBranching — the box-addition ratio for `schurPrincipal`

The last assembly.  `schurPrincipal_mul_const` writes

`s_μ · C(r) = Q^{n(μ)} · P_μ`,   `P_μ = ∏_{i<j<r}(1 − Q^{β_i−β_j})`,

with `C(r)` independent of `μ`.  Adding a box at row `a` changes `P` only in the pairs involving `a`,
and the two boundary factors are exactly the `q`-ratio's (`QRatioBetaFactors`).  Putting those
together gives the box-addition ratio.

| | |
|---|---|
| `betaPairProd Q r μ` | `P_μ`, in interval indexing |
| `levelConst Q r` | `C(r)`, the `μ`-independent constant |
| `rowColProd Q r a μ` | the row-`a` and column-`a` factors of `P_μ` |
| `betaPairProd_addCell` | `P_ν · (row·col)_μ = P_μ · (row·col)_ν` |
| `schurPrincipal_addCell_mul` | **the box-addition ratio, cross-multiplied** |
| `qratio_prod_eq_rowColProd` | the `q`-ratio **is** `Q^a · (row·col)_ν/(row·col)_μ` |
| `schurPrincipal_addCell_eq` | **`s_ν = (q-ratio) · s_μ`** — the branching hypothesis itself |
| `qratio_prod_eq_zero_of_not_addable` | a row that cannot take a box contributes `0` |
| `isAddableCell_rowEnd_iff` | row `a` takes a box ⟺ `a = 0` or `μ_a < μ_{a−1}` |

The headline is stated **division-free** on purpose: as a cross-multiplied equation it needs no
non-vanishing hypothesis beyond the two the closed form already carries, so it stays true at the
roots of unity where the quotient form is `0/0`.  The quotient form is a corollary for whoever
supplies the genericity.

## Base ring (§7c)

Generic `[CommRing F]` with explicit `IsUnit` hypotheses on inverted denominators.  No ordering, no `ℝ`.

LaTeX label: `thm:schur-principal-branching`
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.Mathlib _root_.LagrangeCoeffSum _root_.VandermondeUpdateRatio QOU.Mathlib.SYTBeta
open _root_.VandermondeUpdateRatio

/-- Offset indexing (`∏_{k < r−(i+1)}`) and interval indexing (`∏_{j ∈ Ico (i+1) r}`) agree. -/
theorem prod_offset_eq_prod_Ico {M : Type*} [CommMonoid M] (r : ℕ) (g : ℕ → ℕ → M) :
    (∏ i ∈ Finset.range r, ∏ k ∈ Finset.range (r - (i + 1)), g i (i + 1 + k))
      = ∏ i ∈ Finset.range r, ∏ j ∈ Finset.Ico (i + 1) r, g i j :=
  Finset.prod_congr rfl fun _ _ => (Finset.prod_Ico_eq_prod_range _ _ _).symm

variable {F : Type*} [CommRing F]

/-- `P_μ = ∏_{i<j<r} (1 − Q^{β_i − β_j})`. -/
noncomputable def betaPairProd (Q : F) (r : ℕ) (μ : YoungDiagram) : F :=
  ∏ i ∈ Finset.range r, ∏ j ∈ Finset.Ico (i + 1) r, (1 - Q ^ (betaR r μ i - betaR r μ j))

/-- `C(r)`, the `μ`-independent constant of the closed form. -/
noncomputable def levelConst (Q : F) (r : ℕ) : F :=
  ∏ i ∈ Finset.range r, descFactF (fun n => 1 - Q ^ n) (r - 1 - i)

/-- The row-`a` and column-`a` factors of `P_μ` — the ones a box at row `a` changes. -/
noncomputable def rowColProd (Q : F) (r a : ℕ) (μ : YoungDiagram) : F :=
  (∏ j ∈ Finset.Ico (a + 1) r, (1 - Q ^ (betaR r μ a - betaR r μ j)))
    * ∏ i ∈ Finset.range a, (1 - Q ^ (betaR r μ i - betaR r μ a))

/-- The closed form, in interval indexing. -/
theorem schurPrincipal_mul_levelConst (Q : F) {r : ℕ} {μ : YoungDiagram}
    (hr : μ.colLen 0 ≤ r)
    (hD : ∀ c ∈ μ.cells, IsUnit (1 - Q ^ QOU.QBeta.WenzlWeight.hook μ c)) :
    QOU.QBeta.WenzlWeight.schurPrincipal r Q μ * levelConst Q r
      = Q ^ QOU.QBeta.WenzlWeight.nPart μ * betaPairProd Q r μ := by
  rw [levelConst, betaPairProd, ← prod_offset_eq_prod_Ico]
  exact schurPrincipal_mul_const Q hr hD

/-- **Only the pairs involving `a` change.** -/
theorem betaPairProd_addCell (Q : F) {r : ℕ} {μ : YoungDiagram} {s : ℕ × ℕ}
    (hs : IsAddableCell μ s) (ha : s.1 < r) :
    betaPairProd Q r (addCell μ s hs) * rowColProd Q r s.1 μ
      = betaPairProd Q r μ * rowColProd Q r s.1 (addCell μ s hs) := by
  have hfix : ∀ i, i ≠ s.1 → betaR r (addCell μ s hs) i = betaR r μ i := fun i hi => by
    rw [betaR_addCell hs i, if_neg hi, Nat.add_zero]
  refine prod_pairs_split_ne ha
    (fun i j => 1 - Q ^ (betaR r μ i - betaR r μ j))
    (fun i j => 1 - Q ^ (betaR r (addCell μ s hs) i - betaR r (addCell μ s hs) j))
    (fun i j hi hj => by rw [hfix i (by omega), hfix j hj])
    (fun i j hi hj => by rw [hfix i (by omega), hfix j (by omega)])

/-- **The box-addition ratio for `schurPrincipal`, cross-multiplied.**

`s_ν · C · (row·col)_μ = Q^{a} · (row·col)_ν · s_μ · C`,   `ν = μ + □ at row `a`.

Dividing (where the factors are invertible) gives
`s_ν/s_μ = Q^a · (row·col)_ν/(row·col)_μ`, and `QRatioBetaFactors` identifies that right-hand side
with `∏_{j ≠ a}(Q·x_a − x_j)/(x_a − x_j)` at `x_i = Q^{β_i}` — the hypothesis
`LagrangeCoeffSum.sum_eq_bracket_mul_of_qratio_scaling` is waiting on. -/
theorem schurPrincipal_addCell_mul (Q : F) {r : ℕ} {μ : YoungDiagram} {s : ℕ × ℕ}
    (hs : IsAddableCell μ s) (ha : s.1 < r)
    (hrμ : μ.colLen 0 ≤ r) (hrν : (addCell μ s hs).colLen 0 ≤ r)
    (hDμ : ∀ c ∈ μ.cells, IsUnit (1 - Q ^ QOU.QBeta.WenzlWeight.hook μ c))
    (hDν : ∀ c ∈ (addCell μ s hs).cells,
      IsUnit (1 - Q ^ QOU.QBeta.WenzlWeight.hook (addCell μ s hs) c)) :
    QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCell μ s hs) * levelConst Q r
        * rowColProd Q r s.1 μ
      = Q ^ s.1 * rowColProd Q r s.1 (addCell μ s hs)
        * (QOU.QBeta.WenzlWeight.schurPrincipal r Q μ * levelConst Q r) := by
  have hν := schurPrincipal_mul_levelConst Q hrν hDν
  have hμ := schurPrincipal_mul_levelConst Q hrμ hDμ
  have hsplit := betaPairProd_addCell Q hs ha
  have hn : QOU.QBeta.WenzlWeight.nPart (addCell μ s hs)
      = QOU.QBeta.WenzlWeight.nPart μ + s.1 := nPart_addCell hs
  rw [hν, hμ, hn, pow_add]
  calc Q ^ QOU.QBeta.WenzlWeight.nPart μ * Q ^ s.1 * betaPairProd Q r (addCell μ s hs)
        * rowColProd Q r s.1 μ
      = Q ^ QOU.QBeta.WenzlWeight.nPart μ * Q ^ s.1
          * (betaPairProd Q r (addCell μ s hs) * rowColProd Q r s.1 μ) := by ring
    _ = Q ^ QOU.QBeta.WenzlWeight.nPart μ * Q ^ s.1
          * (betaPairProd Q r μ * rowColProd Q r s.1 (addCell μ s hs)) := by rw [hsplit]
    _ = Q ^ s.1 * rowColProd Q r s.1 (addCell μ s hs)
          * (Q ^ QOU.QBeta.WenzlWeight.nPart μ * betaPairProd Q r μ) := by ring

/-! ## The `q`-ratio, identified -/

/-- **The `q`-ratio is `Q^a` times the row-column ratio.**

`∏_{j ≠ a} (Q·x_a − x_j) · (x_a − x_j)⁻¹ = Q^a · (row·col)_ν · (row·col)_μ⁻¹`,  `x_i = Q^{β_i}`.

Over any commutative ring where `Q` and the row-column denominator factors are units, the two
`QRatioBetaFactors` lemmas supply the factorwise identity — `j > a` exactly, `j < a` with one `Q`.
The `a` copies of `Q` from the rows above are what becomes `Q^a`. -/
theorem qratio_prod_eq_rowColProd (Q : F) (hQ : IsUnit Q) {r : ℕ} {μ : YoungDiagram} {s : ℕ × ℕ}
    (hs : IsAddableCell μ s) (ha : s.1 < r)
    (hdownU : ∀ j ∈ Finset.Ico (s.1 + 1) r, IsUnit (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
    (hupU : ∀ j ∈ Finset.range s.1, IsUnit (1 - Q ^ (betaR r μ j - betaR r μ s.1))) :
    (∏ j ∈ (Finset.range r).erase s.1,
        (Q * Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
          * Ring.inverse (Q ^ betaR r μ s.1 - Q ^ betaR r μ j))
      = Q ^ s.1 * (rowColProd Q r s.1 (addCell μ s hs) * Ring.inverse (rowColProd Q r s.1 μ)) := by
  have hνa : betaR r (addCell μ s hs) s.1 = betaR r μ s.1 + 1 := by
    rw [betaR_addCell hs, if_pos rfl]
  have hνj : ∀ j, j ≠ s.1 → betaR r (addCell μ s hs) j = betaR r μ j := fun j hj => by
    rw [betaR_addCell hs j, if_neg hj, Nat.add_zero]
  rw [VandermondeUpdateRatio.prod_erase_range_split r s.1 ha]
  -- rows above `a`: one `Q` each
  have hup : ∀ j ∈ Finset.range s.1,
      (Q * Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
        * Ring.inverse (Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
        = Q * ((1 - Q ^ (betaR r (addCell μ s hs) j - betaR r (addCell μ s hs) s.1))
            * Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1))) := by
    intro j hj
    rw [Finset.mem_range] at hj
    have h := qratio_factor_upper Q hQ _ _ (betaR_lt (μ := μ) hj ha)
    rw [h, hνa, hνj j (by omega), Nat.sub_sub]
  -- rows below `a`: exact
  have hdown : ∀ j ∈ Finset.Ico (s.1 + 1) r,
      (Q * Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
        * Ring.inverse (Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
        = (1 - Q ^ (betaR r (addCell μ s hs) s.1 - betaR r (addCell μ s hs) j))
            * Ring.inverse (1 - Q ^ (betaR r μ s.1 - betaR r μ j)) := by
    intro j hj
    rw [Finset.mem_Ico] at hj
    have h := qratio_factor_lower Q hQ _ _ (le_of_lt (betaR_lt (μ := μ) (show s.1 < j by omega) hj.2))
    rw [h, hνa, hνj j (by omega)]
  have hrc_inv :
      (∏ j ∈ Finset.Ico (s.1 + 1) r, Ring.inverse (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
        * (∏ j ∈ Finset.range s.1, Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1)))
      = Ring.inverse (rowColProd Q r s.1 μ) := by
    have hP1 : IsUnit (∏ j ∈ Finset.Ico (s.1 + 1) r, (1 - Q ^ (betaR r μ s.1 - betaR r μ j))) :=
      Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one hdownU
    have hP2 : IsUnit (∏ j ∈ Finset.range s.1, (1 - Q ^ (betaR r μ j - betaR r μ s.1))) :=
      Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one hupU
    have hRCU : IsUnit (rowColProd Q r s.1 μ) := hP1.mul hP2
    have h1 : (∏ j ∈ Finset.Ico (s.1 + 1) r, (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
        * (∏ j ∈ Finset.Ico (s.1 + 1) r, Ring.inverse (1 - Q ^ (betaR r μ s.1 - betaR r μ j))) = 1 := by
      rw [← Finset.prod_mul_distrib]
      exact Finset.prod_eq_one fun j hj => Ring.mul_inverse_cancel _ (hdownU j hj)
    have h2 : (∏ j ∈ Finset.range s.1, (1 - Q ^ (betaR r μ j - betaR r μ s.1)))
        * (∏ j ∈ Finset.range s.1, Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1))) = 1 := by
      rw [← Finset.prod_mul_distrib]
      exact Finset.prod_eq_one fun j hj => Ring.mul_inverse_cancel _ (hupU j hj)
    have hmul : rowColProd Q r s.1 μ *
        ((∏ j ∈ Finset.Ico (s.1 + 1) r, Ring.inverse (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
          * (∏ j ∈ Finset.range s.1, Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1)))) = 1 := by
      rw [rowColProd]
      linear_combination
        ((∏ j ∈ Finset.range s.1, (1 - Q ^ (betaR r μ j - betaR r μ s.1)))
          * (∏ j ∈ Finset.range s.1, Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1)))) * h1
        + h2
    have e := Ring.inverse_mul_cancel _ hRCU
    linear_combination Ring.inverse (rowColProd Q r s.1 μ) * hmul
      - ((∏ j ∈ Finset.Ico (s.1 + 1) r, Ring.inverse (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
        * (∏ j ∈ Finset.range s.1, Ring.inverse (1 - Q ^ (betaR r μ j - betaR r μ s.1)))) * e
  rw [Finset.prod_congr rfl hup, Finset.prod_congr rfl hdown, Finset.prod_mul_distrib,
    Finset.prod_const, Finset.card_range, Finset.prod_mul_distrib, Finset.prod_mul_distrib,
    ← hrc_inv, rowColProd]
  ring

/-- **The box-addition ratio, in quotient form — the branching hypothesis itself.**

`s_{μ+□ at row a}(1,…,Q^{r−1}) = (∏_{j ≠ a} (Q·x_a − x_j) · (x_a − x_j)⁻¹) · s_μ(1,…,Q^{r−1})`,
`x_i = Q^{β_i}`.

This is `hw` of `LagrangeCoeffSum.sum_eq_bracket_mul_of_qratio_scaling` for `schurPrincipal`, so with it
`∑_a s_{μ+□ at a} = [r]_Q · s_μ` — general-`r` branching for the corpus weight. -/
theorem schurPrincipal_addCell_eq (Q : F) (hQ : IsUnit Q) {r : ℕ} {μ : YoungDiagram} {s : ℕ × ℕ}
    (hs : IsAddableCell μ s) (ha : s.1 < r)
    (hrμ : μ.colLen 0 ≤ r) (hrν : (addCell μ s hs).colLen 0 ≤ r)
    (hDμ : ∀ c ∈ μ.cells, IsUnit (1 - Q ^ QOU.QBeta.WenzlWeight.hook μ c))
    (hDν : ∀ c ∈ (addCell μ s hs).cells,
      IsUnit (1 - Q ^ QOU.QBeta.WenzlWeight.hook (addCell μ s hs) c))
    (hC : IsUnit (levelConst Q r))
    (hdownU : ∀ j ∈ Finset.Ico (s.1 + 1) r, IsUnit (1 - Q ^ (betaR r μ s.1 - betaR r μ j)))
    (hupU : ∀ j ∈ Finset.range s.1, IsUnit (1 - Q ^ (betaR r μ j - betaR r μ s.1))) :
    QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCell μ s hs)
      = (∏ j ∈ (Finset.range r).erase s.1,
          (Q * Q ^ betaR r μ s.1 - Q ^ betaR r μ j)
            * Ring.inverse (Q ^ betaR r μ s.1 - Q ^ betaR r μ j))
        * QOU.QBeta.WenzlWeight.schurPrincipal r Q μ := by
  have hRC : IsUnit (rowColProd Q r s.1 μ) :=
    (Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one hdownU).mul
      (Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one hupU)
  have h := schurPrincipal_addCell_mul Q hs ha hrμ hrν hDμ hDν
  have h' : QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCell μ s hs) * rowColProd Q r s.1 μ
      = Q ^ s.1 * rowColProd Q r s.1 (addCell μ s hs)
        * QOU.QBeta.WenzlWeight.schurPrincipal r Q μ := by
    refine hC.mul_right_cancel ?_
    linear_combination h
  rw [qratio_prod_eq_rowColProd Q hQ hs ha hdownU hupU]
  linear_combination Ring.inverse (rowColProd Q r s.1 μ) * h'
    - QOU.QBeta.WenzlWeight.schurPrincipal r Q (addCell μ s hs) * Ring.mul_inverse_cancel _ hRC

/-- **A row that cannot take a box contributes nothing.**

Row `a > 0` is addable exactly when `μ_{a−1} > μ_a`.  When instead `μ_{a−1} = μ_a`, the β-numbers
satisfy `β_{a−1} = β_a + 1`, so `Q·x_a = x_{a−1}` and the `j = a−1` factor of the `q`-ratio's
numerator is zero.

This is what lets a sum over **all `r` rows** stand in for a sum over the **addable** ones — the
`schurPrincipal`-level counterpart of `VandermondeUpdateRatio.vandPairProd_update_eq_zero`, and the reason the
`r = 2` chain's `rowLen_two_addCell_row2` needs no general-`r` analogue. -/
theorem qratio_prod_eq_zero_of_not_addable (Q : F) {r a : ℕ} {μ : YoungDiagram}
    (hpos : 0 < a) (ha : a < r) (heq : μ.rowLen (a - 1) = μ.rowLen a) :
    (∏ j ∈ (Finset.range r).erase a,
      (Q * Q ^ betaR r μ a - Q ^ betaR r μ j)) = 0 := by
  have hmem : a - 1 ∈ (Finset.range r).erase a :=
    Finset.mem_erase.mpr ⟨by omega, Finset.mem_range.mpr (by omega)⟩
  refine Finset.prod_eq_zero hmem ?_
  have hβ : betaR r μ (a - 1) = betaR r μ a + 1 := by
    rw [betaR, betaR, heq]
    omega
  rw [hβ, ← pow_succ']
  exact sub_self _

/-! ## Which rows take a box -/

/-- **Row `a` takes a box exactly when `a = 0` or the row above is strictly longer.**

The other two clauses of `IsAddableCell` are automatic at the end of a row: `(a, μ_a)` is never in
`μ`, and its left neighbour is present whenever the row is nonempty. -/
theorem isAddableCell_rowEnd_iff (μ : YoungDiagram) (a : ℕ) :
    IsAddableCell μ (a, μ.rowLen a) ↔ (a = 0 ∨ μ.rowLen a < μ.rowLen (a - 1)) := by
  unfold IsAddableCell
  dsimp only
  constructor
  · rintro ⟨-, h1, -⟩
    rcases h1 with h | h
    · exact Or.inl h
    · exact Or.inr (mem_iff_lt_rowLen.mp h)
  · intro h
    refine ⟨by simp [mem_iff_lt_rowLen], ?_, ?_⟩
    · rcases h with h | h
      · exact Or.inl h
      · exact Or.inr (mem_iff_lt_rowLen.mpr h)
    · rcases Nat.eq_zero_or_pos (μ.rowLen a) with h0 | h0
      · exact Or.inl h0
      · exact Or.inr (mem_iff_lt_rowLen.mpr (by omega))

/-- The contrapositive, in the form `qratio_prod_eq_zero_of_not_addable` consumes. -/
theorem not_isAddableCell_rowEnd (μ : YoungDiagram) {a : ℕ}
    (h : ¬ IsAddableCell μ (a, μ.rowLen a)) :
    0 < a ∧ μ.rowLen (a - 1) = μ.rowLen a := by
  rw [isAddableCell_rowEnd_iff] at h
  push_neg at h
  have hanti := μ.rowLen_anti (a - 1) a (by omega)
  exact ⟨Nat.pos_of_ne_zero h.1, by omega⟩

end QOU.SchurWeyl

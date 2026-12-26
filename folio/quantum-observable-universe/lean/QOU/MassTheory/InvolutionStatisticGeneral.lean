import BraidKnotOctonion.SchenstedInvolutionMaj
import QOU.MassTheory.InvolutionStatisticHookMinimum
import HeckeTemperleyLieb.QHookDimensionBalanced
import MathlibExt.InvolutionNumbers

/-!
# The balanced dimension sum as an involution statistic, for every `n`

`prop:binding-period-involution-statistic`: for every `n`,

  `S^bal(n; q) · q^{n(n−1)/2} = Σ_{w ∈ Inv(Sₙ)} q^{2·maj(w) + content(λ(w))}`.

The proof has three steps, each machine-checked here or in the bricks imported.

1. **RSK on involutions.** An involution `w` has `P(w) = Q(w)` (`Schensted.rskPair_diag`,
   from the growth-diagram symmetry `P(w) = Q(w⁻¹)`), so `w ↦ (λ(w), Q(w))` is a bijection from
   the involutions of `Sₙ` onto the standard tableaux with `n` cells
   (`Schensted.involutionSYTEquiv`), and it keeps the descent set, so `maj(w) = maj(Q(w))`
   (`Schensted.majPerm_eq_maj`). Hence the involution sum is
   `Σ_{λ ⊢ n} q^{content(λ)} f_λ(q²)`, `f_λ(Q) = Σ_{T ∈ SYT(λ)} Q^{maj T}`
   (`sum_involutions_statistic`).
2. **The `q`-hook formula** `f_λ(Q) · ∏_c [h(c)]_Q = Q^{n(λ)} [n]_Q!`
   (`QOU.Mathlib.MajFormula.fmaj_mul_qHook`), evaluated at `Q = q²`.
3. **Balancing.** `[k]_bal = q^{−(k−1)} [k]_{q²}` and `Σ_c (h(c) − 1) = n(λ) + n(λ')`, where
   `n(λ) = Σ_{(i,j)} i` and `n(λ') = Σ_{(i,j)} j`; so `content(λ) = n(λ') − n(λ)`, and the
   powers of `q` cancel (`balanced_term`).

Nothing is divided. The parameter `q` is a unit of a commutative ring `R`, and `q⁻¹` enters
only through `q · q⁻¹ = 1`. The balanced integer is the Laurent polynomial
`[k]_bal = Σ_{i<k} q^{k−1−i} q^{−i}`, which equals the quotient `(q^k − q^{−k})/(q − q^{−1})`
wherever `q − q⁻¹` is a unit (`qIntL_eq_qIntBal`). The balanced dimension is the unique
`d_λ` with `d_λ · ∏_c [h(c)]_bal = [n]_bal!` when the hook product is a unit; `balanced_term`
shows that `q^{content(λ) − n(n−1)/2} f_λ(q²)` is such a `d_λ`, and
`binding_period_involution_statistic_general` sums it.

## References

- [stanley1999] Enumerative Combinatorics 2, Cor. 7.21.5 (q-hook-length formula) and
  Ex. 7.23 / §7.11 (RSK on involutions); [sagan2001] §3.6, Thm. 3.6.3 and §3.9 (descents).
- [leitner2026] §mass-endomorphism/binding-period-involution-statistic.
-/

namespace QOU.Mass
namespace InvolutionStatisticGeneral

open Finset Polynomial
open _root_.QOU.Mathlib _root_.QOU.Mathlib.MajFormula

variable {R : Type*} [CommRing R]

/-! ## Statistics of a diagram -/

/-- `n(λ') = Σ_{(i,j) ∈ λ} j`, the column-index sum. -/
def colSum (μ : YoungDiagram) : ℕ := ∑ c ∈ μ.cells, c.2

/-- The content `Σ_{(i,j) ∈ λ} (j − i) = n(λ') − n(λ)`. -/
def content (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, ((c.2 : ℤ) - c.1)

theorem content_eq (μ : YoungDiagram) :
    content μ = (colSum μ : ℤ) - (QOU.QBeta.WenzlWeight.nPart μ : ℤ) := by
  simp [content, colSum, QOU.QBeta.WenzlWeight.nPart, Finset.sum_sub_distrib]

theorem hook_eq_hookLength (μ : YoungDiagram) {c : ℕ × ℕ} (hc : c ∈ μ.cells) :
    QOU.QBeta.WenzlWeight.hook μ c =
      QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength μ c := by
  have h1 := YoungDiagram.mem_iff_lt_rowLen.1 ((YoungDiagram.mem_cells _).1 hc)
  have h2 := YoungDiagram.mem_iff_lt_colLen.1 ((YoungDiagram.mem_cells _).1 hc)
  simp only [QOU.QBeta.WenzlWeight.hook,
    QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength]
  omega

/-- `Σ_c (h(c) − 1) = n(λ) + n(λ')`. -/
theorem sum_hook_sub_one (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, (QOU.QBeta.WenzlWeight.hook μ c - 1) =
      QOU.QBeta.WenzlWeight.nPart μ + colSum μ := by
  have e : ∑ c ∈ μ.cells, (QOU.QBeta.WenzlWeight.hook μ c - 1) =
      ∑ c ∈ μ.cells, (QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength μ c - 1) :=
    Finset.sum_congr rfl fun c hc => by rw [hook_eq_hookLength μ hc]
  have h := QOU.MassTheory.InvolutionStatisticHookMinimum.sum_hookLength μ
  have e2 : ∑ c ∈ μ.cells, (QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength μ c - 1)
      + ∑ c ∈ μ.cells, 1 =
      ∑ c ∈ μ.cells, QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength μ c := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun c _ => ?_
    simp only [QOU.MassTheory.InvolutionStatisticHookMinimum.hookLength]; omega
  have e3 : ∑ c ∈ μ.cells, QOU.MassTheory.InvolutionStatisticHookMinimum.level c =
      QOU.QBeta.WenzlWeight.nPart μ + colSum μ + ∑ c ∈ μ.cells, 1 := by
    simp only [QOU.MassTheory.InvolutionStatisticHookMinimum.level, Finset.sum_add_distrib,
      QOU.QBeta.WenzlWeight.nPart, colSum]
  rw [e]; omega

/-! ## The balanced integer as a Laurent polynomial -/

/-- `[k]_bal = Σ_{i<k} q^{k−1−i} q^{−i}`, the Laurent form of `(q^k − q^{−k})/(q − q^{−1})`. -/
def qIntL (q : Rˣ) (k : ℕ) : R :=
  ∑ i ∈ range k, (q : R) ^ (k - 1 - i) * ((q⁻¹ : Rˣ) : R) ^ i

/-- `[k]_bal = q^{−(k−1)} · [k]_{q²}`. -/
theorem qIntL_eq (q : Rˣ) (k : ℕ) :
    qIntL q k = ((q⁻¹ : Rˣ) : R) ^ (k - 1) * ∑ i ∈ range k, ((q : R) ^ 2) ^ i := by
  set r : R := ((q⁻¹ : Rˣ) : R)
  have hu : (q : R) * r = 1 := q.mul_inv
  rw [qIntL, mul_sum, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi := Finset.mem_range.1 hi
  obtain ⟨a, rfl⟩ : ∃ a, k = i + a + 1 := ⟨k - i - 1, by omega⟩
  have e1 : i + a + 1 - 1 - (i + a + 1 - 1 - i) = i := by omega
  have e2 : i + a + 1 - 1 - i = a := by omega
  have e3 : i + a + 1 - 1 = i + a := by omega
  rw [e1, e2, e3, ← pow_mul]
  calc (q : R) ^ i * r ^ a = (q : R) ^ i * r ^ a * ((q : R) * r) ^ (2 * i) := by
        rw [hu, one_pow, mul_one]
    _ = r ^ (i + a) * (q : R) ^ (2 * i) * ((q : R) ^ i * r ^ i) := by ring
    _ = r ^ (i + a) * (q : R) ^ (2 * i) := by rw [← mul_pow, hu, one_pow, mul_one]

/-- Over a ring where `q² − 1` is a unit, the Laurent form is the quotient form
`QOU.Mass.QHookDimensionBalanced.qIntBal`. -/
theorem qIntL_eq_qIntBal (q : Rˣ) (hq2 : IsUnit ((q : R) ^ 2 - 1)) (k : ℕ) :
    qIntL q k = QOU.Mass.QHookDimensionBalanced.qIntBal (q : R) k := by
  rw [QOU.Mass.QHookDimensionBalanced.qIntBal_eq_twist_of_isUnit (q : R) k q.isUnit hq2,
    qIntL_eq, Ring.inverse_unit]
  rfl

/-! ## Step 3: one shape -/

/-- `f_λ(q²)`, the `maj` generating function of `SYT(λ)` evaluated at `q²`. -/
noncomputable def fmajAt (q : Rˣ) (μ : YoungDiagram) : R :=
  (fmaj μ).eval₂ (Int.castRingHom R) ((q : R) ^ 2)

/-- **The balanced term.** For every diagram `λ` with `n` cells,
`q^{n(λ')} q^{−n(λ)} f_λ(q²) · ∏_c [h(c)]_bal = q^{n(n−1)/2} [n]_bal!`;
that is, `q^{−n(n−1)/2} · q^{content(λ)} f_λ(q²)` is the balanced `q`-hook dimension. -/
theorem balanced_term (q : Rˣ) (μ : YoungDiagram) :
    (q : R) ^ colSum μ * ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ * fmajAt q μ *
        ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c)
      = (q : R) ^ (∑ m ∈ range μ.cells.card, m) *
          ∏ m ∈ range μ.cells.card, qIntL q (m + 1) := by
  set r : R := ((q⁻¹ : Rˣ) : R)
  have hu : (q : R) * r = 1 := q.mul_inv
  set B := QOU.QBeta.WenzlWeight.nPart μ
  set A := colSum μ
  set N := ∑ m ∈ range μ.cells.card, m
  have hk := congrArg (Polynomial.eval₂ (Int.castRingHom R) ((q : R) ^ 2))
    (fmaj_mul_qHook μ)
  simp only [eval₂_mul, eval₂_finset_prod, eval₂_X_pow,
    QOU.SchurWeyl.HookDivisibility.qIntPoly, eval₂_finset_sum] at hk
  simp_rw [qIntL_eq, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, sum_hook_sub_one μ]
  have hN : ∑ m ∈ range μ.cells.card, (m + 1 - 1) = N := by simp [N]
  rw [hN]
  change (q : R) ^ A * r ^ B * fmajAt q μ * (r ^ (B + A) * _) = _
  rw [fmajAt]
  calc (q : R) ^ A * r ^ B * (fmaj μ).eval₂ (Int.castRingHom R) ((q : R) ^ 2) *
        (r ^ (B + A) * ∏ c ∈ μ.cells, ∑ i ∈ range (QOU.QBeta.WenzlWeight.hook μ c), ((q : R) ^ 2) ^ i)
      = (q : R) ^ A * r ^ B * r ^ (B + A) *
          ((∏ c ∈ μ.cells, ∑ i ∈ range (QOU.QBeta.WenzlWeight.hook μ c), ((q : R) ^ 2) ^ i) *
            (fmaj μ).eval₂ (Int.castRingHom R) ((q : R) ^ 2)) := by ring
    _ = (q : R) ^ A * r ^ B * r ^ (B + A) * (((q : R) ^ 2) ^ B *
          ∏ m ∈ range μ.cells.card, ∑ i ∈ range (m + 1), ((q : R) ^ 2) ^ i) := by rw [hk]
    _ = ((q : R) * r) ^ A * ((q : R) * r) ^ (2 * B) *
          ∏ m ∈ range μ.cells.card, ∑ i ∈ range (m + 1), ((q : R) ^ 2) ^ i := by ring
    _ = ((q : R) * r) ^ N * ∏ m ∈ range μ.cells.card, ∑ i ∈ range (m + 1), ((q : R) ^ 2) ^ i := by
        rw [hu]; simp
    _ = _ := by ring

/-! ## Steps 1–2: the involution sum -/

/-- **The involution sum by shape.** `Σ_{w ∈ Inv(Sₙ)} q^{2 maj(w)} q^{n(λ(w)')} q^{−n(λ(w))}
= Σ_{λ ⊢ n} q^{n(λ')} q^{−n(λ)} f_λ(q²)`. -/
theorem sum_involutions_statistic (q : Rˣ) (n : ℕ) :
    ∑ σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1},
        ((q : R) ^ 2) ^ Schensted.majPerm σ.1 * (q : R) ^ colSum (Schensted.rskPair σ.1).1 *
          ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart (Schensted.rskPair σ.1).1
      = ∑ μ : {μ : YoungDiagram // μ.cells.card = n},
          (q : R) ^ colSum μ.1 * ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ.1 *
            fmajAt q μ.1 := by
  rw [Schensted.sum_involutions_eq_sum_SYTe n (fun μ m => ((q : R) ^ 2) ^ m * (q : R) ^ colSum μ *
    ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ)]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [fmajAt, fmaj, eval₂_finset_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [eval₂_X_pow]; ring


/-- `q^{2m + content(λ)}`, read into `R`, is `(q²)^m q^{n(λ')} q^{−n(λ)}`. -/
theorem zpow_statistic (q : Rˣ) (m : ℕ) (μ : YoungDiagram) :
    ((q ^ (2 * (m : ℤ) + content μ) : Rˣ) : R)
      = ((q : R) ^ 2) ^ m * (q : R) ^ colSum μ *
          ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ := by
  rw [content_eq, show 2 * (m : ℤ) + ((colSum μ : ℤ) - (QOU.QBeta.WenzlWeight.nPart μ : ℤ))
      = ((2 * m + colSum μ : ℕ) : ℤ) + -((QOU.QBeta.WenzlWeight.nPart μ : ℕ) : ℤ) by push_cast; ring,
    zpow_add, zpow_neg, zpow_natCast, zpow_natCast, ← inv_pow, Units.val_mul,
    Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, pow_add, pow_mul]

/-- **`prop:binding-period-involution-statistic`, for every `n`.** Let `q` be a unit of a
commutative ring `R`, and let `d_λ` be the balanced `q`-hook dimensions of the diagrams with
`n` cells: `d_λ · ∏_c [h(c)]_bal = [n]_bal!` with the hook product a unit (over a field these
say `d_λ = [n]_bal!/∏_c [h(c)]_bal`, the hook product being nonzero). Then

  `(Σ_{λ ⊢ n} d_λ) · q^{n(n−1)/2} = Σ_{w ∈ Inv(Sₙ)} q^{2 maj(w) + content(λ(w))}`,

where `λ(w)` is the RSK shape of `w` and `maj` its major index. -/
theorem binding_period_involution_statistic_general (q : Rˣ) (n : ℕ)
    (d : YoungDiagram → R)
    (hd : ∀ μ : YoungDiagram, μ.cells.card = n →
      d μ * ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c)
        = ∏ m ∈ range n, qIntL q (m + 1))
    (hunit : ∀ μ : YoungDiagram, μ.cells.card = n →
      IsUnit (∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c))) :
    (∑ μ : {μ : YoungDiagram // μ.cells.card = n}, d μ.1) * (q : R) ^ (∑ m ∈ range n, m)
      = ∑ σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1},
          ((q ^ (2 * (Schensted.majPerm σ.1 : ℤ) + content (Schensted.rskPair σ.1).1) : Rˣ) : R) := by
  simp_rw [zpow_statistic]
  rw [sum_involutions_statistic, Finset.sum_mul]
  refine Finset.sum_congr rfl fun μ _ => ?_
  obtain ⟨μ, hμ⟩ := μ
  refine (hunit μ hμ).mul_left_cancel ?_
  have hb := balanced_term q μ
  rw [hμ] at hb
  have h1 := hd μ hμ
  show _ * (d μ * _) = _ * (_ * _ * fmajAt q μ)
  linear_combination (q : R) ^ (∑ m ∈ range n, m) * h1 - hb

/-! ## The balanced dimension sum `S(n)` from first principles, and its Habiro tail -/

/-- The balanced `q`-hook dimension of `λ ⊢ n`, `dim_bal(λ) = q^{content(λ) − n(n−1)/2} f_λ(q²)`,
written with nonnegative powers of `q` and `q⁻¹`. `dimBal_mul_hook` shows it satisfies the
hook-length formula `dim_bal(λ) · ∏_c [h(c)]_bal = [n]_bal!`. -/
noncomputable def dimBal (q : Rˣ) (μ : YoungDiagram) : R :=
  (q : R) ^ colSum μ *
    ((q⁻¹ : Rˣ) : R) ^ (QOU.QBeta.WenzlWeight.nPart μ + ∑ m ∈ range μ.cells.card, m) *
      fmajAt q μ

/-- **The balanced hook-length formula** for `dimBal`. -/
theorem dimBal_mul_hook (q : Rˣ) (μ : YoungDiagram) :
    dimBal q μ * ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c)
      = ∏ m ∈ range μ.cells.card, qIntL q (m + 1) := by
  have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hb := balanced_term q μ
  set N := ∑ m ∈ range μ.cells.card, m
  calc dimBal q μ * ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c)
      = ((q⁻¹ : Rˣ) : R) ^ N * ((q : R) ^ colSum μ *
          ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ * fmajAt q μ *
            ∏ c ∈ μ.cells, qIntL q (QOU.QBeta.WenzlWeight.hook μ c)) := by
        rw [dimBal, pow_add]; ring
    _ = ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ N * ∏ m ∈ range μ.cells.card, qIntL q (m + 1) := by
        rw [hb]; ring
    _ = _ := by rw [hu, one_pow, one_mul]

/-- `S(n) = Σ_{λ ⊢ n} dim_bal(λ)`, the balanced dimension sum. -/
noncomputable def Sbal (q : Rˣ) (n : ℕ) : R :=
  ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, dimBal q μ.1

/-- **`S(n)` as an involution statistic**, with no hypothesis on `q`:
`S(n) · q^{n(n−1)/2} = Σ_{w ∈ Inv(Sₙ)} q^{2 maj(w) + content(λ(w))}`. -/
theorem Sbal_mul_pow (q : Rˣ) (n : ℕ) :
    Sbal q n * (q : R) ^ (∑ m ∈ range n, m)
      = ∑ σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1},
          ((q ^ (2 * (Schensted.majPerm σ.1 : ℤ) + content (Schensted.rskPair σ.1).1) : Rˣ) : R) := by
  have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp_rw [zpow_statistic]
  rw [sum_involutions_statistic, Sbal, Finset.sum_mul]
  refine Finset.sum_congr rfl fun μ _ => ?_
  obtain ⟨μ, hμ⟩ := μ
  simp only [dimBal, hμ, pow_add]
  calc (q : R) ^ colSum μ * (((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ *
          ((q⁻¹ : Rˣ) : R) ^ ∑ m ∈ range n, m) * fmajAt q μ * (q : R) ^ ∑ m ∈ range n, m
      = ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ (∑ m ∈ range n, m) * ((q : R) ^ colSum μ *
          ((q⁻¹ : Rˣ) : R) ^ QOU.QBeta.WenzlWeight.nPart μ * fmajAt q μ) := by ring
    _ = _ := by rw [hu, one_pow, one_mul]

/-- **At `q = 1`, `S(n)` is the involution number** `I(n)` (OEIS A000085). -/
theorem Sbal_one (n : ℕ) : Sbal (1 : Rˣ) n = (InvolutionNumbers.involutionNumber n : R) := by
  have h := Sbal_mul_pow (1 : Rˣ) n
  simp only [Units.val_one, one_pow, mul_one, one_zpow, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at h
  rw [h, InvolutionNumbers.card_involutions_eq_involutionNumber]

/-- `[k]_bal` at `q = 1` is `k`. -/
theorem qIntL_one (k : ℕ) : qIntL (1 : Rˣ) k = (k : R) := by
  simp [qIntL]

/-- **The Habiro tail** `D(n+2) = S(n+2) − S(n+1) − [n+1]_bal S(n)`, defined for every `n`. -/
noncomputable def tailD (q : Rˣ) (n : ℕ) : R :=
  Sbal q (n + 2) - Sbal q (n + 1) - qIntL q (n + 1) * Sbal q n

/-- **The tail vanishes at `q = 1`**: `S(n)` satisfies the telephone recurrence
`I(n+2) = I(n+1) + (n+1) I(n)` at `q = 1`, so `D(n+2)|_{q=1} = 0` for every `n`. -/
theorem tailD_one (n : ℕ) : tailD (1 : Rˣ) n = 0 := by
  rw [tailD, Sbal_one, Sbal_one, Sbal_one, qIntL_one, InvolutionNumbers.involutionNumber]
  push_cast; ring

end InvolutionStatisticGeneral
end QOU.Mass

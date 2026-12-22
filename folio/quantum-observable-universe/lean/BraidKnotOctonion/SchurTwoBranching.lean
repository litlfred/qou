import BraidKnotOctonion.MarkovNormalisation
import BraidKnotOctonion.SchurWeylMarkovWeights
import BraidKnotOctonion.SplitTraceWeights
import BraidKnotOctonion.TwoRowIdxReindex

/-!
# The Markov weights sum to one, with no condition on roots of unity

Write `s_λ(x, y)` for the Schur polynomial in two letters and `f^λ` for the number of standard
tableaux of shape `λ`. Over every commutative ring,

    Σ_{λ ⊢ n} f^λ s_λ(x, y) = (x + y)ⁿ                       (`sum_numSYT_mul_schurTwo`).

Adding one cell to `ν` in every possible way multiplies the Schur polynomial by `x + y`
(`schurTwo_addable_sum`), and removing one cell from `λ` in every possible way counts the tableaux
of shape `λ`; the sum over pairs (diagram, removable cell) is the sum over pairs (diagram, addable
cell), so the left side is multiplied by `x + y` when `n` grows by one.

At `(x, y) = (q, q⁻¹)` the right side is `[2]ⁿ`. So the weights `y_λ = s_λ(q, q⁻¹)/[2]ⁿ` of the
Markov trace satisfy `Σ f^λ y_λ = 1` as soon as `[2]` is a unit (`sum_numSYT_mul_weight_eq_one`).
When `q` is not a root of unity they are the coefficients of the Markov trace on the characters of
the blocks (`wedderburn_trace_identity`), and the sum is the trace of the identity. In terms of
`Q = q²` the same weights are the hook-content products divided by `(1+q²)ⁿ` (`y_lambda_recipe`).

## Base ring (§7c)

`[CommRing R]`. The branching rule and the sum need no unit; the normalised sum needs `[2]`.

LaTeX labels: `prop:wedderburn-trace-identity`, `prop:y-lambda-recipe-from-partition`
-/

namespace QOU.SchurWeyl.MarkovWeights

open YoungDiagram Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter

variable {R : Type*} [CommRing R]

/-- The complete homogeneous polynomials in two letters satisfy
`h_{d+2} + x y h_d = (x + y) h_{d+1}`. -/
theorem geomTwo_rec (x y : R) (d : ℕ) :
    (∑ i ∈ range (d + 3), x ^ (d + 2 - i) * y ^ i)
        + x * y * ∑ i ∈ range (d + 1), x ^ (d - i) * y ^ i
      = (x + y) * ∑ i ∈ range (d + 2), x ^ (d + 1 - i) * y ^ i := by
  have key : ∀ e : ℕ, ∑ i ∈ range (e + 2), x ^ (e + 1 - i) * y ^ i
      = x * (∑ i ∈ range (e + 1), x ^ (e - i) * y ^ i) + y ^ (e + 1) := by
    intro e
    rw [sum_range_succ, Nat.sub_self, pow_zero, one_mul, mul_sum]
    congr 1
    refine sum_congr rfl fun i hi => ?_
    rw [show e + 1 - i = (e - i) + 1 by have := mem_range.mp hi; omega, pow_succ]
    ring
  linear_combination key (d + 1) - y * key d

theorem schurTwo_twoRow (x y : R) {M K : ℕ} (h : K ≤ M) :
    schurTwo x y (twoRow M K h)
      = (x * y) ^ K * ∑ i ∈ range (M - K + 1), x ^ (M - K - i) * y ^ i := by
  rw [schurTwo_of_two_rows x y _ (TwoRowIdxReindex.rowLen_twoRow_two h), rowLen_twoRow_zero,
    rowLen_twoRow_one]

/-- **Branching.** The Schur polynomials of the diagrams with one more cell sum to
`(x + y) s_ν(x, y)`. -/
theorem schurTwo_addable_sum (x y : R) (ν : YoungDiagram) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, schurTwo x y (addCell ν s.1 s.2)
      = (x + y) * schurTwo x y ν := by
  rcases Nat.eq_zero_or_pos (ν.rowLen 2) with h2 | h2
  · obtain ⟨M, K, hMK, rfl⟩ : ∃ M K, ∃ hMK : K ≤ M, ν = twoRow M K hMK :=
      ⟨ν.rowLen 0, ν.rowLen 1, YoungDiagram.rowLen_anti ν 0 1 (by omega),
        eq_twoRow_of_rowLen_two_eq_zero ν h2⟩
    have hcell : ∑ s : {s : ℕ × ℕ // IsAddableCell (twoRow M K hMK) s},
        schurTwo x y (addCell (twoRow M K hMK) s.1 s.2)
        = ∑ s : {s : ℕ × ℕ // IsAddableCell (twoRow M K hMK) s},
            (fun c => schurTwo x y (addCellOrSelf (twoRow M K hMK) c)) s.1 :=
      sum_congr rfl fun s _ => by rw [← addCellOrSelf_of s.2]
    rw [hcell, sum_addable_twoRow hMK (fun c => schurTwo x y (addCellOrSelf (twoRow M K hMK) c)),
      sum_addableTwoRow_expand]
    have h0 : addCellOrSelf (twoRow M K hMK) (0, M) = twoRow (M + 1) K (by omega) := by
      rw [addCellOrSelf_of ((isAddableCell_twoRow_iff hMK (0, M)).mpr (Or.inl rfl)),
        addCell_twoRow_row0]
    have hthird : (if 0 < K then schurTwo x y (addCellOrSelf (twoRow M K hMK) (2, 0)) else 0)
        = 0 := by
      split_ifs with hk0
      · have hadd : IsAddableCell (twoRow M K hMK) (2, 0) :=
          (isAddableCell_twoRow_iff hMK (2, 0)).mpr (Or.inr (Or.inr ⟨rfl, hk0⟩))
        rw [addCellOrSelf_of hadd]
        exact schurTwo_eq_zero_of_three_rows x y _ (rowLen_two_addCell_row2 hMK hadd)
      · rfl
    rw [h0, hthird, add_zero, schurTwo_twoRow, schurTwo_twoRow]
    rcases Nat.lt_or_ge K M with hkm | hkm
    · have h1 : addCellOrSelf (twoRow M K hMK) (1, K) = twoRow M (K + 1) (by omega) := by
        rw [addCellOrSelf_of ((isAddableCell_twoRow_iff hMK (1, K)).mpr
          (Or.inr (Or.inl ⟨rfl, hkm⟩))), addCell_twoRow_row1 hMK hkm]
      rw [if_pos hkm, h1, schurTwo_twoRow]
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hkm
      rw [show K + d + 1 + 1 - K = d + 2 by omega, show K + d + 1 - (K + 1) = d by omega,
        show K + d + 1 - K = d + 1 by omega, pow_succ]
      linear_combination (x * y) ^ K * geomTwo_rec x y d
    · obtain rfl : K = M := by omega
      rw [if_neg (by omega), add_zero, show K + 1 - K = 1 by omega, Nat.sub_self]
      simp only [sum_range_succ, range_zero, sum_empty]
      ring
  · rw [schurTwo_eq_zero_of_three_rows x y ν h2, mul_zero]
    exact sum_eq_zero fun s _ =>
      schurTwo_eq_zero_of_three_rows x y _ (rowLen_two_pos_addCell s.2 h2)

theorem schurTwo_bot (x y : R) : schurTwo x y ⊥ = 1 := by
  have h0 : ∀ i, (⊥ : YoungDiagram).rowLen i = 0 := fun i =>
    Nat.eq_zero_of_not_pos fun h => notMem_bot (i, 0) (mem_iff_lt_rowLen.mpr h)
  rw [schurTwo_of_two_rows x y ⊥ (h0 2), h0, h0]
  simp

/-- `Σ_{λ ⊢ n} f^λ s_λ(x, y) = (x + y)ⁿ` over every commutative ring. -/
theorem sum_numSYT_mul_schurTwo (x y : R) (n : ℕ) :
    ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R) * schurTwo x y ν.1 = (x + y) ^ n := by
  induction n with
  | zero =>
    have hb : (⊥ : YoungDiagram).cells.card = 0 := by rw [YoungDiagram.cells_bot]; rfl
    rw [Fintype.sum_eq_single (⟨⊥, hb⟩ : {ν : YoungDiagram // ν.cells.card = 0})
      (fun z hz => absurd (Subtype.ext (eq_bot_of_card_zero z.1 z.2)) hz)]
    rw [schurTwo_bot, numStandardYoungTableaux_bot, Nat.cast_one, one_mul, pow_zero]
  | succ n ih =>
    set F : {ν : YoungDiagram // ν.cells.card = n} → (ℕ × ℕ) → R :=
      fun ν c => (numStandardYoungTableaux ν.1 : R) * schurTwo x y (addCellOrSelf ν.1 c) with hF
    have step : ∀ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
        (numStandardYoungTableaux L.1 : R) * schurTwo x y L.1
          = ∑ c : {c : ℕ × ℕ // IsCornerCell L.1 c},
              F ⟨eraseCorner L.1 c.1 c.2, by
                have := card_eraseCorner L.1 c.1 c.2
                have := L.2
                omega⟩ c.1 := by
      intro L
      have hpos : 0 < L.1.cells.card := by rw [L.2]; omega
      rw [numStandardYoungTableaux_branching hpos, Nat.cast_sum, sum_mul]
      refine sum_congr rfl fun c _ => ?_
      have hadd : addCellOrSelf (eraseCorner L.1 c.1 c.2) c.1 = L.1 := by
        rw [addCellOrSelf_of (isAddableCell_eraseCorner c.1 c.2), addCell_eraseCorner]
      simp only [hF, hadd]
    rw [sum_congr rfl fun L _ => step L, sum_corner_eq_sum_addable n F, pow_succ, ← ih, sum_mul]
    refine sum_congr rfl fun ν _ => ?_
    simp only [hF]
    rw [← mul_sum, sum_congr rfl fun (s : {s : ℕ × ℕ // IsAddableCell ν.1 s}) _ =>
      congrArg (schurTwo x y) (addCellOrSelf_of s.2), schurTwo_addable_sum]
    ring

/-- **The Markov weights sum to one**: `Σ_{λ ⊢ n} f^λ s_λ(q, q⁻¹)/[2]ⁿ = 1` whenever `[2]` is a
unit. -/
theorem sum_numSYT_mul_weight_eq_one (q qi : R) (h2 : IsUnit (q + qi)) (n : ℕ) :
    ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : R)
          * (schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ n)) = 1 := by
  simp only [← mul_assoc]
  rw [← sum_mul, sum_numSYT_mul_schurTwo, Ring.mul_inverse_cancel _ (h2.pow n)]

/-- **The trace identity.**

1. If the Hecke algebra splits, `H ≃ ∏ᵢ End(R^{dᵢ})`, every trace `τ` with `τ(1) = 1` is
   `Σ yᵢ χᵢ`, and `Σ dᵢ yᵢ = 1`.
2. With `y_λ = s_λ(q, q⁻¹)/[2]^{n+1}`, the sum `Σ f^λ y_λ` is `1` as soon as `[2]` is a unit.
3. When `q` is not a root of unity, every Markov trace with parameter `q³/(q²+1)` is `Σ y_λ χ^λ`
   for these `y_λ`, and `χ^λ(1) = f^λ`. -/
theorem wedderburn_trace_identity (q qi : R) (hqi : q * qi = 1) (n : ℕ) :
    (∀ (ι : Type) [Fintype ι] [DecidableEq ι] (d : ι → ℕ)
      (E : Hecke R q qi n ≃ₐ[R] ∀ i, Module.End R (Fin (d i) → R)) (τ : Hecke R q qi n →ₗ[R] R),
      (∀ x y, τ (x * y) = τ (y * x)) → τ 1 = 1 →
      ∃ y : ι → R, (∀ x, τ x = ∑ i, y i * LinearMap.trace R _ (E x i)) ∧
        ∑ i, (d i : R) * y i = 1) ∧
    (IsUnit (q + qi) → ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (numStandardYoungTableaux ν.1 : R)
          * (schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))) = 1) ∧
    ∀ hq2 : GenericUnits q,
      (∀ (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
        (x : Hecke R q qi n),
        T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))
            * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
      ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 1).trace
          = (numStandardYoungTableaux ν.1 : R) := by
  refine ⟨fun ι _ _ d E τ hτ h1 =>
      ⟨_, SplitTraceWeights.hecke_trace_weights E τ hτ h1⟩,
    fun h2 => sum_numSYT_mul_weight_eq_one q qi h2 (n + 1), fun hq2 =>
    ⟨fun T x => markov_trace_eq_sum_schur q qi hqi hq2 T n x, fun ν => ?_⟩⟩
  rw [map_one, Matrix.trace_one, numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]

/-- **The weights recipe.** Put `Q = q²` and `S_λ = Q^{n(λ)} ∏ (1 - Q^{2+c})/(1 - Q^h)`, the
hook-content product over the cells of `λ` (`schurPrincipal 2 Q λ`). When `q` is not a root of
unity, every Markov trace with parameter `q³/(q²+1)` is `Σ S_λ/(1+q²)^{n+1} χ^λ`; the normaliser is
`Σ f^λ S_λ = (1+q²)^{n+1}`; and `S_λ = 0` when `λ` has three or more rows. -/
theorem y_lambda_recipe (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) (n : ℕ) :
    (∀ (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
      (x : Hecke R q qi n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        QOU.QBeta.WenzlWeight.schurPrincipal 2 (q ^ 2) ν.1 * Ring.inverse ((1 + q ^ 2) ^ (n + 1))
          * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (numStandardYoungTableaux ν.1 : R) * QOU.QBeta.WenzlWeight.schurPrincipal 2 (q ^ 2) ν.1
      = (1 + q ^ 2) ^ (n + 1)) ∧
    ∀ ν : YoungDiagram, 0 < ν.rowLen 2 →
      QOU.QBeta.WenzlWeight.schurPrincipal 2 (q ^ 2) ν = 0 := by
  have hq : IsUnit q := isUnit_of_mul_eq_one q qi hqi
  have e : 1 + q ^ 2 = q * (q + qi) := by linear_combination -hqi
  refine ⟨fun T x => ?_, ?_, fun ν h => ?_⟩
  · rw [markov_trace_eq_sum_schur q qi hqi hq2 T n x]
    refine sum_congr rfl fun ν _ => congrArg (· * _) ?_
    have hw := wenzlWeightR_two_eq q qi hqi hq2 ν.1
    rw [ν.2] at hw
    rw [← hw, wenzlWeightR, levelBracket_two, ν.2]
  · rw [e, mul_pow, ← sum_numSYT_mul_schurTwo, mul_sum]
    refine sum_congr rfl fun ν _ => ?_
    rw [schurPrincipal_two_eq q qi hqi hq2 ν.1, ν.2]
    ring
  · rw [schurPrincipal_two_eq q qi hqi hq2 ν, schurTwo_eq_zero_of_three_rows q qi ν h, mul_zero]

end QOU.SchurWeyl.MarkovWeights

import BraidKnotOctonion.WenzlRingTransfer
import BraidKnotOctonion.MarkovConventionD
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution
import HeckeTemperleyLieb.QIntegerCanonical
import HeckeTemperleyLieb.RSSYTSchur

/-!
# The Markov trace weights are two-variable Schur polynomials

For a Markov trace on the tower `H_1(q) ⊂ H_2(q) ⊂ ⋯` with parameter `z = q³/(q² + 1)`, and every
`x` on `n` strands,

    tr(x) = Σ_{λ ⊢ n} s_λ(q, q⁻¹) / [2]ⁿ · χ^λ(x),

where `s_λ(q, q⁻¹)` is the sum over semistandard tableaux of shape `λ` with two letters, and `χ^λ`
is the trace of the seminormal representation of shape `λ` (`markov_trace_eq_sum_schur`). The
weight vanishes when `λ` has three or more rows (`schurTwo_eq_zero_of_three_rows`), and is the
hook-content product `Π [2 + c(x)] / Π [h(x)]` of balanced `q`-integers
(`schurTwo_eq_hook_content`).

The trace is determined by its Markov property (`eq_wenzlWtraceOf_of_markov`), so the content here
is the identification of the weights: the principal specialisation `s_λ(1, q²)` of the
hook-content product is `qⁿ s_λ(q, q⁻¹)`, and `1 + q² = q [2]`.

## Base ring (§7c)

Generic `[CommRing R]`, with `q` and every `1 − q^m`, `m ≠ 0`, units (`GenericUnits`).

LaTeX label: `prop:schur-weyl-mass-decomposition`
-/

namespace QOU.SchurWeyl.MarkovWeights

open YoungDiagram Finset QOU.QInteger QOU.SchurWeyl QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.WenzlRingTransfer QOU.QBeta.WenzlWeight
open QOU.Mathlib.RSSYTSchur QOU.Mathlib.Bialternant MajStandardization

variable {R : Type*} [CommRing R]

/-- The Schur polynomial `s_μ(x, y)`: the sum over tableaux of shape `μ` with two letters, rows
weakly and columns strictly monotone, of the product of the letters. -/
noncomputable def schurTwo (x y : R) (μ : YoungDiagram) : R := bsum μ 2 ![x, y]

/-- A column of length three cannot be filled strictly with two letters. -/
theorem schurTwo_eq_zero_of_three_rows (x y : R) (μ : YoungDiagram) (h : 0 < μ.rowLen 2) :
    schurTwo x y μ = 0 := by
  have hmem : (2, 0) ∈ μ.cells := by
    rw [mem_cells, mem_iff_lt_rowLen]; exact h
  unfold schurTwo bsum
  rw [filter_false_of_mem, sum_empty]
  intro T _ hT
  have := val_add_row_le T hT 2 0 hmem
  omega

/-- `s_{(a,b)}(x, y) = (xy)^b Σ_{i ≤ a−b} x^{a−b−i} y^i`. -/
theorem schurTwo_of_two_rows (x y : R) (μ : YoungDiagram) (h : μ.rowLen 2 = 0) :
    schurTwo x y μ = (x * y) ^ μ.rowLen 1 *
      ∑ i ∈ range (μ.rowLen 0 - μ.rowLen 1 + 1), x ^ (μ.rowLen 0 - μ.rowLen 1 - i) * y ^ i := by
  have hanti := μ.rowLen_anti 0 1 (by omega)
  have hcol : μ.colLen 0 ≤ 2 := by
    by_contra hc
    have : (2, 0) ∈ μ := mem_iff_lt_colLen.mpr (by omega)
    rw [mem_iff_lt_rowLen] at this
    omega
  unfold schurTwo
  rw [bsum_eq_schur 2 μ hcol]
  rw [schur, ← (Equiv.piUnique fun j : Fin 1 =>
    Fin (seq 2 μ j.succ + 1 - seq 2 μ j.castSucc)).symm.sum_comp]
  have h0 : seq 2 μ (0 : Fin 2) = μ.rowLen 1 := rfl
  have h1 : seq 2 μ (1 : Fin 2) = μ.rowLen 0 := rfl
  have key : ∀ k : Fin (μ.rowLen 0 + 1 - μ.rowLen 1),
      x ^ (μ.rowLen 1 + (μ.rowLen 0 - (μ.rowLen 1 + (k : ℕ)))) * y ^ (μ.rowLen 1 + (k : ℕ))
        = (x * y) ^ μ.rowLen 1 * (x ^ (μ.rowLen 0 - μ.rowLen 1 - (k : ℕ)) * y ^ (k : ℕ)) := by
    intro k
    rw [Nat.sub_add_eq, pow_add, pow_add, mul_pow]; ring
  rw [mul_sum, show μ.rowLen 0 - μ.rowLen 1 + 1 = μ.rowLen 0 + 1 - μ.rowLen 1 by omega,
    ← Fin.sum_univ_eq_sum_range (fun i => (x * y) ^ μ.rowLen 1
      * (x ^ (μ.rowLen 0 - μ.rowLen 1 - i) * y ^ i)) (μ.rowLen 0 + 1 - μ.rowLen 1)]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← key k]
  simp [schur, Fin.tail, seq, Equiv.piUnique_symm_apply, Fin.default_eq_zero, uniqueElim_default,
    Finset.card_univ, Fintype.card_unique, Finset.univ_unique, Finset.card_singleton]
  (try rfl)

/-- `q² + 1 = q (q + q⁻¹)` is a unit. -/
theorem isUnit_sq_add_one {q : R} (hq2 : GenericUnits q) : IsUnit (q ^ 2 + 1) := by
  have h := isUnit_levelBracket hq2 (r := 2) (by omega)
  rwa [levelBracket_two, add_comm] at h

/-- **The hook-content product is a Schur polynomial**: `s_μ(1, q²) = q^{|μ|} s_μ(q, q⁻¹)`. -/
theorem schurPrincipal_two_eq (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (μ : YoungDiagram) :
    schurPrincipal 2 (q ^ 2) μ = q ^ μ.cells.card * schurTwo q qi μ := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hq21 := isUnit_sq_add_one hq2
  rcases Nat.eq_zero_or_pos (μ.rowLen 2) with h | h
  · have hanti := μ.rowLen_anti 0 1 (by omega)
    rw [schurTwo_of_two_rows q qi μ h, hqi, one_pow, one_mul]
    have hμ := eq_twoRow_of_rowLen_two_eq_zero μ h
    have hcard : μ.cells.card = μ.rowLen 0 + μ.rowLen 1 := by
      conv_lhs => rw [hμ]
      exact card_twoRow hanti
    have hp : schurPrincipal 2 (q ^ 2) μ = _ :=
      (congrArg (schurPrincipal 2 (q ^ 2)) hμ).trans
        (schurPrincipal_twoRow_ring (q ^ 2) (fun i hi => isUnit_one_sub_sq_pow hq2 hi) hanti)
    rw [hp, hcard, ← sum_range_reflect, mul_sum, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    have hi' := mem_range.mp hi
    obtain ⟨e, he⟩ : ∃ e, μ.rowLen 0 = μ.rowLen 1 + i + e :=
      ⟨μ.rowLen 0 - μ.rowLen 1 - i, by omega⟩
    rw [show μ.rowLen 0 - μ.rowLen 1 + 1 - 1 - i = e by omega,
      show μ.rowLen 0 - μ.rowLen 1 - i = e by omega, he]
    have hi1 : q ^ i * qi ^ i = 1 := by rw [← mul_pow, hqi, one_pow]
    linear_combination (-(q ^ (2 * μ.rowLen 1 + 2 * e))) * hi1
  · rw [schurTwo_eq_zero_of_three_rows q qi μ h, mul_zero]
    have h1 := ocneanuWeight_conventionD_eq_zero_of_three_rows_ring q hq21 μ h
    rw [ocneanuWeight_conventionD_eq_schurPrincipal_ring q hq hq21 μ] at h1
    exact ((hq21.pow _).ringInverse.mul_left_eq_zero).mp h1

/-- `q^{a−b} = q^a (q⁻¹)^b` for `ringZpow`. -/
theorem ringZpow_natCast_sub {q qi : R} (hqi : q * qi = 1) (a b : ℕ) :
    ringZpow q ((a : ℤ) - b) = q ^ a * qi ^ b := by
  have hinv : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have h1 : ∀ m : ℕ, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hqi, one_pow]
  rcases le_or_gt b a with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [show ((b + d : ℕ) : ℤ) - b = (d : ℕ) by push_cast; ring, ringZpow_natCast]
    linear_combination (-(q ^ d)) * h1 b
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
    rw [ringZpow, if_neg (by push_cast; omega), hinv,
      show (-((a : ℤ) - (a + d + 1 : ℕ))).toNat = d + 1 by push_cast; omega]
    linear_combination (-(qi ^ (d + 1))) * h1 a

/-- **Hook-content form**: `s_μ(q, q⁻¹) = Π_x [2 + c(x)] / Π_x [h(x)]`, with balanced
`q`-integers `[k] = (q^k − q^{−k})/(q − q⁻¹)`. -/
theorem schurTwo_eq_hook_content (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (μ : YoungDiagram) :
    schurTwo q qi μ = (∏ c ∈ μ.cells, qIntBalZ q (2 + content c))
      * Ring.inverse (∏ c ∈ μ.cells, qIntBalZ q (hook μ c)) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have hstep : IsUnit (q - qi) := by
    have h := isUnit_one_sub_pow hq2 (m := 2) (by omega)
    have e : q - qi = -qi * (1 - q ^ 2) := by linear_combination (-q) * hqi
    rw [e]
    exact (IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm]; exact hqi)).neg.mul h
  have hstep1 := Ring.mul_inverse_cancel _ hstep
  -- one cell
  have hcell : ∀ c ∈ μ.cells,
      qIntBalZ q (2 + content c) * Ring.inverse (qIntBalZ q (hook μ c))
        = (q ^ 2) ^ c.1 * ((1 - ringZpow (q ^ 2) ((2 : ℕ) + content c))
            * Ring.inverse (1 - (q ^ 2) ^ hook μ c))
          * (q ^ hook μ c * qi ^ (c.1 + c.2 + 2)) := by
    rintro ⟨i, j⟩ hc
    set h := hook μ (i, j) with hh
    have hu : IsUnit (1 - (q ^ 2) ^ h) := isUnit_one_sub_sq_pow hq2 (one_le_hook hc)
    have hu1 := Ring.mul_inverse_cancel _ hu
    have ha : q ^ h * qi ^ h = 1 := by rw [← mul_pow, hqi, one_pow]
    have hi : q ^ i * qi ^ i = 1 := by rw [← mul_pow, hqi, one_pow]
    have hj : q ^ (j + 2) * qi ^ (j + 2) = 1 := by rw [← mul_pow, hqi, one_pow]
    have hden : Ring.inverse (qIntBalZ q (h : ℤ))
        = -(q ^ h * Ring.inverse (1 - (q ^ 2) ^ h)) * (q - qi) := by
      refine inverse_eq_of_mul_eq_one ?_
      have e1 : ringZpow q (h : ℤ) = q ^ h := ringZpow_natCast q h
      have e2 : ringZpow q (-(h : ℤ)) = qi ^ h := by
        have := ringZpow_natCast_sub hqi 0 h
        simpa using this
      rw [qIntBalZ, hinv, e1, e2]
      linear_combination (-(q ^ h * (q ^ h - qi ^ h)) * Ring.inverse (1 - (q ^ 2) ^ h)) * hstep1
        + Ring.inverse (1 - (q ^ 2) ^ h) * ha + hu1
    have hnum : qIntBalZ q (2 + content (i, j))
        = (q ^ (j + 2) * qi ^ i - q ^ i * qi ^ (j + 2)) * Ring.inverse (q - qi) := by
      have c1 : (2 : ℤ) + content (i, j) = ((j + 2 : ℕ) : ℤ) - i := by
        unfold content; push_cast; ring
      have c2 : -((2 : ℤ) + content (i, j)) = (i : ℤ) - (j + 2 : ℕ) := by rw [c1]; ring
      rw [qIntBalZ, hinv, c2, c1, ringZpow_natCast_sub hqi, ringZpow_natCast_sub hqi]
    have hs := schurPrincipalNumFactor_ring q hq i j
    rw [hden, hnum]
    simp only [Nat.cast_ofNat]
    linear_combination
      (-(q ^ (j + 2) * qi ^ i - q ^ i * qi ^ (j + 2)) * q ^ h
        * Ring.inverse (1 - (q ^ 2) ^ h)) * hstep1
      - (Ring.inverse (1 - (q ^ 2) ^ h) * q ^ h * qi ^ (i + j + 2)) * hs
      - (Ring.inverse (1 - (q ^ 2) ^ h) * q ^ h * q ^ i * qi ^ (j + 2)) * hi
      + (Ring.inverse (1 - (q ^ 2) ^ h) * q ^ h * q ^ (j + 2) * qi ^ i) * hj
  have hsum : ∑ c ∈ μ.cells, hook μ c = ∑ c ∈ μ.cells, (c.1 + c.2 + 1) := by
    rw [← WindowInvolution.sum_hookLength]
    exact sum_congr rfl fun c hc => (hookLength_eq_hook hc).symm
  have hpow : (∏ c ∈ μ.cells, q ^ hook μ c * qi ^ (c.1 + c.2 + 2)) = qi ^ μ.cells.card := by
    rw [prod_mul_distrib, prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, hsum]
    have : ∑ c ∈ μ.cells, (c.1 + c.2 + 2) = ∑ c ∈ μ.cells, (c.1 + c.2 + 1) + μ.cells.card := by
      rw [card_eq_sum_ones, ← sum_add_distrib]
    rw [this, pow_add, ← mul_assoc, ← mul_pow, hqi, one_pow, one_mul]
  have hpr : (∏ c ∈ μ.cells, qIntBalZ q (2 + content c))
      * Ring.inverse (∏ c ∈ μ.cells, qIntBalZ q (hook μ c))
        = schurPrincipal 2 (q ^ 2) μ * qi ^ μ.cells.card := by
    rw [inverse_prod, ← prod_mul_distrib, prod_congr rfl hcell, prod_mul_distrib, hpow,
      prod_mul_distrib, prod_pow_eq_pow_sum, schurPrincipal, nPart]
  rw [hpr, schurPrincipal_two_eq q qi hqi hq2 μ]
  have h1 : q ^ μ.cells.card * qi ^ μ.cells.card = 1 := by rw [← mul_pow, hqi, one_pow]
  linear_combination (-(schurTwo q qi μ)) * h1

/-- The normalised weight: `s_μ(1, q²)/(1 + q²)^{|μ|} = s_μ(q, q⁻¹)/[2]^{|μ|}`. -/
theorem wenzlWeightR_two_eq (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (μ : YoungDiagram) :
    wenzlWeightR 2 (q ^ 2) μ = schurTwo q qi μ * Ring.inverse ((q + qi) ^ μ.cells.card) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have e : levelBracket 2 (q ^ 2) = q * (q + qi) := by
    rw [levelBracket_two]; linear_combination (-1 : R) * hqi
  have hb : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel q hq
  rw [wenzlWeightR, e, schurPrincipal_two_eq q qi hqi hq2 μ, inverse_pow, inverse_pow,
    Ring.mul_inverse_rev, mul_pow]
  have h1 : Ring.inverse q ^ μ.cells.card * q ^ μ.cells.card = 1 := by
    rw [← mul_pow, hb, one_pow]
  linear_combination (schurTwo q qi μ * Ring.inverse (q + qi) ^ μ.cells.card) * h1

/-- The parameter `q³/(q² + 1)` is the level-two parameter. -/
theorem wenzlZR_two (q : R) (hq : IsUnit q) :
    wenzlZR q 2 = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rw [wenzlZR, levelBracket_two, Ring.mul_inverse_rev, add_comm (1 : R)]
  linear_combination (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * h1

/-- **The Markov trace is the Schur-weighted sum of characters.** For every Markov trace with
parameter `q³/(q² + 1)` and every `x` on `n + 1` strands,
`tr(x) = Σ_{λ ⊢ n+1} s_λ(q, q⁻¹)/[2]^{n+1} · χ^λ(x)`. -/
theorem markov_trace_eq_sum_schur (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
    (n : ℕ) (x : Hecke R q qi n) :
    T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))
        * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  revert T
  rw [← wenzlZR_two q hq]
  intro T
  rw [SeminormalRep.eq_wenzlWtraceOf_of_markov q qi hqi hq2 two_ne_zero T n x,
    SeminormalRep.wtraceWOf_apply]
  refine sum_congr rfl fun ν _ => ?_
  rw [wenzlWeightR_two_eq q qi hqi hq2, ν.2]

/-- Such a Markov trace exists, so the formula is not vacuous. -/
theorem exists_markovTraceFamily (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) :
    Nonempty (HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) := by
  rw [← wenzlZR_two q (IsUnit.of_mul_eq_one (a := q) qi hqi)]
  exact ⟨SeminormalRep.wenzlMarkovTraceOf q qi hqi hq2 two_ne_zero⟩

/-- **The whole statement of `prop:schur-weyl-mass-decomposition`**: a Markov trace with parameter
`q³/(q² + 1)` exists; every such trace is the sum of the irreducible characters with weights
`s_λ(q, q⁻¹)/[2]^{n+1}`; the weights have the hook-content form; and they vanish as soon as `λ`
has a third row. The block takes `n + 1 = 3A` and `x` the atomic braid. -/
theorem schur_weyl_mass_decomposition (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) :
    Nonempty (HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1))) ∧
    (∀ (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
      (n : ℕ) (x : Hecke R q qi n),
      T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))
          * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
    (∀ μ : YoungDiagram, schurTwo q qi μ = (∏ c ∈ μ.cells, qIntBalZ q (2 + content c))
      * Ring.inverse (∏ c ∈ μ.cells, qIntBalZ q (hook μ c))) ∧
    ∀ μ : YoungDiagram, 0 < μ.rowLen 2 → schurTwo q qi μ = 0 :=
  ⟨exists_markovTraceFamily q qi hqi hq2, markov_trace_eq_sum_schur q qi hqi hq2,
    schurTwo_eq_hook_content q qi hqi hq2, schurTwo_eq_zero_of_three_rows q qi⟩

end QOU.SchurWeyl.MarkovWeights

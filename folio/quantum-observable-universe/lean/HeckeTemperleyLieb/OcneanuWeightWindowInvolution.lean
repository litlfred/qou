import HeckeTemperleyLieb.OcneanuWeight
import Mathlib.Tactic.LinearCombination

/-!
# QOU.SchurWeyl.OcneanuWeightWindowInvolution — which involution acts on `z` as `z ↦ h − z`

`h = q − q⁻¹`.  The positive window `0 ≤ z ≤ h` of the Ocneanu weights
(`QOU.SchurWeyl.PositiveWindow.forall_pos_iff`) is mapped to itself by `z ↦ h − z`, with
fixed point `h/2`.  This file identifies the involution behind that reflection and separates
it from the Kazhdan–Lusztig bar involution, with which it is easily confused.

## The two identities (over any field, `q ≠ 0`)

* **Sign-transpose** (`ocneanuWeight_transpose_reflect`):

      w_{μ'}(q, h − z) = w_μ(q, z).

  This is the weight-level shadow of the algebra automorphism `σ ↦ −σ⁻¹` of `H_n(q)`
  (coefficients untouched).  It preserves the Hecke relation (eigenvalues `q ↔ −q⁻¹`),
  sends `tr(σ) = z` to `tr(−σ⁻¹) = tr(h − σ) = h − z`, and carries `V_λ` to `V_{λ'}`
  (`computations/hecke_conjugation_duality_sign_probe.py` checks the last fact on words).
  Cell by cell: the factor of `(i,j)` at `z` equals the factor of `(j,i)` at `h − z`, and
  hook lengths are transpose-invariant (`hookLength_transpose`).

* **Bar** (`ocneanuWeight_bar`):

      w_μ(q⁻¹, z − h) = w_μ(q, z).

  This is the shadow of `σ ↦ σ⁻¹, q ↦ q⁻¹`, which fixes each `V_λ`.  Each cell factor
  picks up `−q^{−2(i+j+1)}` and each hook factor `−q^{−2·hook}`, and these cancel because
  `Σ hook = Σ (i + j + 1)` (`sum_hookLength`).

## What each one forces

* **The sign-transpose involution has a unique fixed parameter.**
  `transpose_symmetric_iff_half`: `w_{μ'}(q,z) = w_μ(q,z)` for every `μ` iff `z = h/2`
  (given `q ≠ 0`, `q² ≠ 1`, `q⁴ ≠ 1`, `2 ≠ 0`); the `n = 2` pair `(2) ↔ (1,1)` already forces it.

* **Bar-invariance does not.**  The bar-conjugate of the trace with parameter `z(q)` has
  parameter `z(q⁻¹) + h(q)`, so a bar-invariant trace needs `z(q) − z(q⁻¹) = h`
  (`BarInvariantParam`).  `barInvariant_iff_even`: writing `z = h/2 + u`, this holds iff `u` is
  bar-even — a whole function's worth of freedom.  Members proved here: `h/2`
  (`barInvariant_half`), every Ocneanu rank parameter `z_k = h q^{2k}/(q^{2k} − 1)`
  (`barInvariant_rank`; `z_1 = q`, `z_2 = q³/(q²+1)`), convention D itself
  (`barInvariant_conventionD`), and the mirror `h − z` of any member
  (`barInvariant_reflect`).  Inside the window, `h/2 + h²/(1+h²)` is bar-invariant and
  differs from `h/2` (checked exactly in
  `computations/deltalambda/ocneanu_window_involution_probe.py`).  So the bar involution
  alone does **not** single out `h/2` — scope (a): a statement about this one condition.

## Relation to the corpus (not new where it is not)

* The converse direction at character level — normalised transpose-symmetric weights give
  effective parameter `h/2` — is `QOU.BraidsAndKnots.markov_param_eq_half_h`
  (`TransposeSymmetricWeightsForceHalfH`).  What is added here is the identity on the
  Ocneanu closed form itself, valid at every `z`, from which the fixed-point statement follows.
* That convention D satisfies `bar(z) = z − h` and that `h/2` is the unique bar-**odd** member
  of that class is recorded in `docs/audits/2026-08-31-cds1-block-bar-defect-and-conjugation.md`
  (Result 4).  Adding the condition "bar-odd" (`z(q⁻¹) = −z(q)`) to bar-invariance is exactly
  adding sign-transpose invariance, and that is what pins `h/2`.
* Nothing here adopts a Markov parameter.  Convention D (owner ruling 2026-08-15) is
  bar-invariant and lies outside the window; this file says only which symmetry each
  parameter has.

## What is NOT claimed

That `ocneanuWeight` is the Markov trace's weight system at general `n` is proved only at
`n = 3` (`OcneanuWeightMarkov3`); the trace-level reading above is conditional on it.  The
identities themselves are unconditional statements about the closed form.  Whether either
invariance is *required* by any derivation in the corpus is not settled here.

## Base ring (§7c)

Generic `[Field R]`; `ℝ` appears nowhere.

`Ref: [jones1987]`, `[wenzl1988]`; the sign twist `σ ↦ −σ⁻¹` is standard, `[iwahori1964]`.

LaTeX label: `prop:ocneanu-weight-window-involution`
-/
namespace QOU.SchurWeyl.WindowInvolution
open QOU.SchurWeyl YoungDiagram

theorem prod_cells_transpose {M : Type*} [CommMonoid M] (mu : YoungDiagram)
    (f : ℕ × ℕ → M) :
    ∏ c ∈ mu.transpose.cells, f c = ∏ c ∈ mu.cells, f c.swap := by
  show ∏ c ∈ (Equiv.prodComm _ _).finsetCongr mu.cells, f c = _
  rw [Equiv.finsetCongr_apply, Finset.prod_map]
  rfl

theorem sum_cells_transpose {M : Type*} [AddCommMonoid M] (mu : YoungDiagram)
    (f : ℕ × ℕ → M) :
    ∑ c ∈ mu.transpose.cells, f c = ∑ c ∈ mu.cells, f c.swap := by
  show ∑ c ∈ (Equiv.prodComm _ _).finsetCongr mu.cells, f c = _
  rw [Equiv.finsetCongr_apply, Finset.sum_map]
  rfl

theorem card_filter_transpose (mu : YoungDiagram) (P : ℕ × ℕ → Prop) [DecidablePred P] :
    (mu.transpose.cells.filter P).card = (mu.cells.filter (fun e => P e.swap)).card := by
  rw [Finset.card_eq_sum_ones, Finset.card_eq_sum_ones, Finset.sum_filter, Finset.sum_filter,
    sum_cells_transpose]

theorem card_row_le (s : Finset (ℕ × ℕ)) {c : ℕ × ℕ} (hc : c ∈ s) :
    (s.filter (fun e => e.1 = c.1 ∧ c.2 ≤ e.2)).card
      = (s.filter (fun e => e.1 = c.1 ∧ c.2 < e.2)).card + 1 := by
  have : s.filter (fun e => e.1 = c.1 ∧ c.2 ≤ e.2)
      = insert c (s.filter (fun e => e.1 = c.1 ∧ c.2 < e.2)) := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨he, h1, h2⟩
      rcases Nat.lt_or_eq_of_le h2 with h | h
      · exact Or.inr ⟨he, h1, h⟩
      · exact Or.inl (Prod.ext h1 h.symm)
    · rintro (rfl | ⟨he, h1, h2⟩)
      · exact ⟨hc, rfl, le_rfl⟩
      · exact ⟨he, h1, h2.le⟩
  rw [this, Finset.card_insert_of_notMem]
  simp

theorem card_col_le (s : Finset (ℕ × ℕ)) {c : ℕ × ℕ} (hc : c ∈ s) :
    (s.filter (fun e => e.2 = c.2 ∧ c.1 ≤ e.1)).card
      = (s.filter (fun e => e.2 = c.2 ∧ c.1 < e.1)).card + 1 := by
  have : s.filter (fun e => e.2 = c.2 ∧ c.1 ≤ e.1)
      = insert c (s.filter (fun e => e.2 = c.2 ∧ c.1 < e.1)) := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨he, h1, h2⟩
      rcases Nat.lt_or_eq_of_le h2 with h | h
      · exact Or.inr ⟨he, h1, h⟩
      · exact Or.inl (Prod.ext h.symm h1)
    · rintro (rfl | ⟨he, h1, h2⟩)
      · exact ⟨hc, rfl, le_rfl⟩
      · exact ⟨he, h1, h2.le⟩
  rw [this, Finset.card_insert_of_notMem]
  simp

theorem hookLength_transpose (mu : YoungDiagram) {c : ℕ × ℕ} (hc : c ∈ mu.cells) :
    hookLength mu.transpose c.swap = hookLength mu c := by
  unfold hookLength
  rw [card_filter_transpose, card_filter_transpose]
  simp only [Prod.fst_swap, Prod.snd_swap]
  rw [card_row_le _ hc, card_col_le _ hc]
  omega


/-- Swap a double count: `Σ_c #{d ∈ s : P c d} = Σ_d #{c ∈ s : P c d}`. -/
theorem sum_card_filter_comm (s : Finset (ℕ × ℕ)) (P : ℕ × ℕ → ℕ × ℕ → Prop)
    [∀ c d, Decidable (P c d)] :
    ∑ c ∈ s, (s.filter (fun d => P c d)).card = ∑ d ∈ s, (s.filter (fun c => P c d)).card := by
  simp only [Finset.card_eq_sum_ones, Finset.sum_filter]
  exact Finset.sum_comm

theorem card_row_prefix (mu : YoungDiagram) {d : ℕ × ℕ} (hd : d ∈ mu.cells) :
    (mu.cells.filter (fun c => d.1 = c.1 ∧ c.2 ≤ d.2)).card = d.2 + 1 := by
  have : mu.cells.filter (fun c => d.1 = c.1 ∧ c.2 ≤ d.2)
      = (Finset.range (d.2 + 1)).map ⟨fun j => (d.1, j), Prod.mk_right_injective d.1⟩ := by
    ext ⟨a, b⟩
    simp only [Finset.mem_filter, Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk,
      Prod.mk.injEq]
    constructor
    · rintro ⟨-, h1, h2⟩
      exact ⟨b, by omega, h1, rfl⟩
    · rintro ⟨j, hj, rfl, rfl⟩
      refine ⟨?_, rfl, by omega⟩
      rw [YoungDiagram.mem_cells] at hd ⊢
      exact mu.up_left_mem le_rfl (by omega) hd
  rw [this, Finset.card_map, Finset.card_range]

theorem card_col_prefix (mu : YoungDiagram) {d : ℕ × ℕ} (hd : d ∈ mu.cells) :
    (mu.cells.filter (fun c => d.2 = c.2 ∧ c.1 < d.1)).card = d.1 := by
  have : mu.cells.filter (fun c => d.2 = c.2 ∧ c.1 < d.1)
      = (Finset.range d.1).map ⟨fun i => (i, d.2), Prod.mk_left_injective d.2⟩ := by
    ext ⟨a, b⟩
    simp only [Finset.mem_filter, Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk,
      Prod.mk.injEq]
    constructor
    · rintro ⟨-, h1, h2⟩
      exact ⟨a, h2, rfl, h1⟩
    · rintro ⟨i, hi, rfl, rfl⟩
      refine ⟨?_, rfl, hi⟩
      rw [YoungDiagram.mem_cells] at hd ⊢
      exact mu.up_left_mem hi.le le_rfl hd
  rw [this, Finset.card_map, Finset.card_range]

/-- **The hook lengths sum to `Σ_{(i,j)} (i + j + 1)`.** -/
theorem sum_hookLength (mu : YoungDiagram) :
    ∑ c ∈ mu.cells, hookLength mu c = ∑ c ∈ mu.cells, (c.1 + c.2 + 1) := by
  unfold hookLength
  rw [Finset.sum_add_distrib]
  rw [sum_card_filter_comm mu.cells (fun c d => d.1 = c.1 ∧ c.2 ≤ d.2),
    sum_card_filter_comm mu.cells (fun c d => d.2 = c.2 ∧ c.1 < d.1)]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun d hd => ?_
  have e1 : (mu.cells.filter (fun c => d.1 = c.1 ∧ c.2 ≤ d.2)).card = d.2 + 1 :=
    card_row_prefix mu hd
  have e2 : (mu.cells.filter (fun c => d.2 = c.2 ∧ c.1 < d.1)).card = d.1 :=
    card_col_prefix mu hd
  simp only [e1, e2]
  omega


section Ring

variable {R : Type*} [CommRing R]

/-- **Sign-transpose identity over a commutative ring.** `w_{μ'}(q, h − z) = w_μ(q, z)` with
`h = q − qi` and `q · qi = 1`.  No unit hypothesis on the hook factors: the two weights have the
same denominator product (`hookLength_transpose`), and the numerators agree cell by cell. -/
theorem ocneanuWeight_transpose_reflect_of_mul_eq_one (q qi z : R) (hqi : q * qi = 1)
    (mu : YoungDiagram) :
    ocneanuWeight q (q - qi - z) mu.transpose = ocneanuWeight q z mu := by
  unfold ocneanuWeight
  rw [prod_cells_transpose, prod_cells_transpose]
  congr 1
  · refine Finset.prod_congr rfl fun c _ => ?_
    simp only [Prod.fst_swap, Prod.snd_swap]
    linear_combination (q ^ (2 * c.2) - q ^ (2 * c.1)) * hqi
  · congr 1
    refine Finset.prod_congr rfl fun c hc => ?_
    rw [hookLength_transpose mu hc]

end Ring

variable {R : Type*} [CommRing R]

private theorem ri_ri {a : R} (ha : IsUnit a) : Ring.inverse (Ring.inverse a) = a := by
  obtain ⟨u, rfl⟩ := ha
  rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]

private theorem mul_ringInverse_mul_left {u a b : R} (hu : IsUnit u) :
    (u * a) * Ring.inverse (u * b) = a * Ring.inverse b := by
  by_cases hb : IsUnit b
  · have hub : IsUnit (u * b) := hu.mul hb
    have hinv : Ring.inverse (u * b) = Ring.inverse u * Ring.inverse b := by
      apply hub.mul_left_cancel
      rw [Ring.mul_inverse_cancel _ hub]
      symm
      calc (u * b) * (Ring.inverse u * Ring.inverse b)
          = (u * Ring.inverse u) * (b * Ring.inverse b) := by ring
        _ = 1 := by rw [Ring.mul_inverse_cancel _ hu, Ring.mul_inverse_cancel _ hb, mul_one]
    rw [hinv]
    calc (u * a) * (Ring.inverse u * Ring.inverse b)
        = (u * Ring.inverse u) * (a * Ring.inverse b) := by ring
      _ = a * Ring.inverse b := by rw [Ring.mul_inverse_cancel _ hu, one_mul]
  · have hnb : ¬ IsUnit (u * b) := fun h => hb (isUnit_of_mul_isUnit_right h)
    rw [Ring.inverse_non_unit _ hb, Ring.inverse_non_unit _ hnb, mul_zero, mul_zero]

/-- **Sign-transpose identity.** `w_{μ'}(q, h − z) = w_μ(q, z)`, `h = q − q⁻¹`. -/
theorem ocneanuWeight_transpose_reflect (q z : R) (hq : IsUnit q) (mu : YoungDiagram) :
    ocneanuWeight q (q - Ring.inverse q - z) mu.transpose = ocneanuWeight q z mu :=
  ocneanuWeight_transpose_reflect_of_mul_eq_one q (Ring.inverse q) z (Ring.mul_inverse_cancel _ hq) mu

/-- **Bar identity.** `w_μ(q⁻¹, z − h) = w_μ(q, z)`, `h = q − q⁻¹`, over any commutative ring `R`. -/
theorem ocneanuWeight_bar (q z : R) (hq : IsUnit q) (mu : YoungDiagram) :
    ocneanuWeight (Ring.inverse q) (z - (q - Ring.inverse q)) mu = ocneanuWeight q z mu := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have e' : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel _ hq
  have hnum : ∀ c : ℕ × ℕ,
      Ring.inverse q ^ (2 * c.1) * (Ring.inverse q ^ 2 - 1 - Ring.inverse q * (z - (q - Ring.inverse q)))
          + Ring.inverse q ^ (2 * c.2 + 1) * (z - (q - Ring.inverse q))
        = (-1) * (Ring.inverse q ^ 2) ^ (c.1 + c.2 + 1)
            * (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z) := by
    intro c
    have eA : Ring.inverse q ^ (2 * c.1) * q ^ (2 * c.1) = 1 := by
      rw [← mul_pow, e', one_pow]
    have eB : Ring.inverse q ^ (2 * c.2) * q ^ (2 * c.2) = 1 := by
      rw [← mul_pow, e', one_pow]
    linear_combination
      (-(Ring.inverse q ^ (2 * c.2)) * Ring.inverse q ^ 2 * (-q ^ 2 + q * z + 1)) * eA
      + (Ring.inverse q ^ (2 * c.1) * q * Ring.inverse q ^ 2 * z) * eB
      + (Ring.inverse q ^ (2 * c.1) * Ring.inverse q * z + Ring.inverse q ^ (2 * c.1)
          + Ring.inverse q ^ (2 * c.2) * q * Ring.inverse q
          - Ring.inverse q ^ (2 * c.2) * Ring.inverse q * z) * e
  have hden : ∀ c : ℕ × ℕ, Ring.inverse q ^ (2 * hookLength mu c) - 1
      = (-1) * (Ring.inverse q ^ 2) ^ hookLength mu c * (q ^ (2 * hookLength mu c) - 1) := by
    intro c
    have eH : Ring.inverse q ^ (2 * hookLength mu c) * q ^ (2 * hookLength mu c) = 1 := by
      rw [← mul_pow, e', one_pow]
    linear_combination eH
  unfold ocneanuWeight
  simp only [hnum, hden, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, sum_hookLength]
  have hu : IsUnit ((∏ _c ∈ mu.cells, (-1 : R)) * (Ring.inverse q ^ 2) ^ ∑ c ∈ mu.cells, (c.1 + c.2 + 1)) := by
    refine IsUnit.mul ?_ ((hq.ringInverse.pow 2).pow _)
    rw [Finset.prod_const]
    exact (isUnit_one.neg).pow _
  exact mul_ringInverse_mul_left hu

/-- The one-row diagram `(2)`. -/
def row2 : YoungDiagram where
  cells := {(0, 0), (0, 1)}
  isLowerSet := by
    intro a b hba hb
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff,
      Set.mem_singleton_iff] at hb ⊢
    obtain ⟨h1, h2⟩ := hba
    rcases hb with rfl | rfl
    · left; exact Prod.ext (Nat.le_zero.mp h1) (Nat.le_zero.mp h2)
    · rcases Nat.le_one_iff_eq_zero_or_eq_one.mp h2 with h | h
      · left; exact Prod.ext (Nat.le_zero.mp h1) h
      · right; exact Prod.ext (Nat.le_zero.mp h1) h

theorem ocneanuWeight_row2 (q z : R) :
    ocneanuWeight q z row2
      = ((q ^ 2 - 1) * ((q ^ 2 - 1 - q * z) + q ^ 3 * z))
          * Ring.inverse ((q ^ 4 - 1) * (q ^ 2 - 1)) := by
  have h00 : hookLength row2 (0, 0) = 2 := by decide
  have h01 : hookLength row2 (0, 1) = 1 := by decide
  unfold ocneanuWeight
  show (∏ c ∈ ({(0, 0), (0, 1)} : Finset (ℕ × ℕ)), _)
      * Ring.inverse (∏ c ∈ ({(0, 0), (0, 1)} : Finset (ℕ × ℕ)), _) = _
  rw [Finset.prod_pair (by decide), Finset.prod_pair (by decide), h00, h01]
  congr 1
  ring

theorem ocneanuWeight_row2_transpose (q z : R) :
    ocneanuWeight q z row2.transpose
      = ((q ^ 2 - 1) * (q ^ 2 * (q ^ 2 - 1 - q * z) + q * z))
          * Ring.inverse ((q ^ 4 - 1) * (q ^ 2 - 1)) := by
  unfold ocneanuWeight
  rw [prod_cells_transpose, prod_cells_transpose]
  have h00 : hookLength row2.transpose (0, 0) = 2 := by
    exact (hookLength_transpose row2 (c := (0, 0)) (by decide)).trans (by decide)
  have h10 : hookLength row2.transpose (1, 0) = 1 := by
    exact (hookLength_transpose row2 (c := (0, 1)) (by decide)).trans (by decide)
  show (∏ c ∈ ({(0, 0), (0, 1)} : Finset (ℕ × ℕ)), _)
      * Ring.inverse (∏ c ∈ ({(0, 0), (0, 1)} : Finset (ℕ × ℕ)), _) = _
  rw [Finset.prod_pair (by decide), Finset.prod_pair (by decide)]
  simp only [Prod.swap_prod_mk, h00, h10]
  congr 1
  ring

/-- **The sign-transpose involution has exactly one fixed Markov parameter, `z = h/2`**,
over any commutative ring `R` in which `q`, `q² − 1`, `q⁴ − 1`, and `2` are units. -/
theorem transpose_symmetric_iff_half (q z : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (hq4 : IsUnit (q ^ 4 - 1)) (h2 : IsUnit (2 : R)) :
    (∀ mu : YoungDiagram, ocneanuWeight q z mu.transpose = ocneanuWeight q z mu)
      ↔ z = (q - Ring.inverse q) * Ring.inverse 2 := by
  constructor
  · intro h
    have e := h row2
    rw [ocneanuWeight_row2_transpose, ocneanuWeight_row2] at e
    have hd : IsUnit ((q ^ 4 - 1) * (q ^ 2 - 1)) := hq4.mul hq2
    have e' : (q ^ 2 - 1) * (q ^ 2 * (q ^ 2 - 1 - q * z) + q * z)
        = (q ^ 2 - 1) * ((q ^ 2 - 1 - q * z) + q ^ 3 * z) :=
      hd.ringInverse.mul_right_cancel e
    have e2 : (q ^ 2 - 1) * ((q ^ 2 - 1) * ((q ^ 2 - 1) - 2 * q * z)) = 0 := by
      linear_combination e'
    have h' : (q ^ 2 - 1) * ((q ^ 2 - 1) - 2 * q * z) = 0 :=
      hq2.mul_left_cancel (by rw [e2, mul_zero])
    have h'' : (q ^ 2 - 1) - 2 * q * z = 0 :=
      hq2.mul_left_cancel (by rw [h', mul_zero])
    linear_combination (q * Ring.inverse 2 - z) * Ring.mul_inverse_cancel _ hq
      + (-q * z * Ring.inverse q) * Ring.mul_inverse_cancel _ h2
      + (-Ring.inverse q * Ring.inverse 2) * h''
  · rintro rfl mu
    have := ocneanuWeight_transpose_reflect q ((q - Ring.inverse q) * Ring.inverse 2) hq mu
    have hh : q - Ring.inverse q - (q - Ring.inverse q) * Ring.inverse 2
        = (q - Ring.inverse q) * Ring.inverse 2 := by
      linear_combination (-(q - Ring.inverse q)) * Ring.mul_inverse_cancel _ h2
    rwa [hh] at this

/-! ### Bar-invariance of the parameter does not single out `h/2` -/

/-- The parameter condition for a bar-invariant Markov trace: `z(q) − z(q⁻¹) = q − q⁻¹`. -/
def BarInvariantParam (zf : R → R) (q : R) : Prop := zf q - zf (Ring.inverse q) = q - Ring.inverse q

theorem barInvariant_half (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R)) :
    BarInvariantParam (fun x : R => (x - Ring.inverse x) * Ring.inverse 2) q := by
  unfold BarInvariantParam
  dsimp only
  rw [ri_ri hq]
  linear_combination (q - Ring.inverse q) * Ring.mul_inverse_cancel _ h2

/-- The rank-`k` Ocneanu parameter `z_k = h q^{2k}/(q^{2k} − 1)` is bar-invariant. -/
theorem barInvariant_rank (k : ℕ) (q : R) (hq : IsUnit q) (hk : IsUnit (q ^ (2 * k) - 1)) :
    BarInvariantParam (fun x : R => (x - Ring.inverse x) * x ^ (2 * k) * Ring.inverse (x ^ (2 * k) - 1)) q := by
  unfold BarInvariantParam
  dsimp only
  rw [ri_ri hq]
  set Q := q ^ (2 * k) with hQ
  have hQ0 : IsUnit Q := hq.pow (2 * k)
  have hQi : Ring.inverse q ^ (2 * k) = Ring.inverse Q := by
    rw [hQ, ← Ring.inverse_pow]
  rw [hQi]
  have hk' : IsUnit (Ring.inverse Q - 1) := by
    have : Ring.inverse Q - 1 = -(Ring.inverse Q * (Q - 1)) := by
      linear_combination Ring.inverse_mul_cancel _ hQ0
    rw [this]
    exact (hQ0.ringInverse.mul hk).neg
  have eQ := Ring.mul_inverse_cancel _ hQ0
  have ek := Ring.mul_inverse_cancel _ hk
  have h1 : Ring.inverse Q * Ring.inverse (Ring.inverse Q - 1) = -Ring.inverse (Q - 1) := by
    apply hk'.mul_left_cancel
    rw [← mul_assoc, mul_comm (Ring.inverse Q - 1) (Ring.inverse Q), mul_assoc,
      Ring.mul_inverse_cancel _ hk', mul_one]
    linear_combination Ring.inverse (Q - 1) * eQ - Ring.inverse Q * ek
  rw [mul_assoc (Ring.inverse q - q), h1]
  linear_combination (q - Ring.inverse q) * ek

/-- Convention D, `z_D = q³/(q²+1)`, is bar-invariant. -/
theorem barInvariant_conventionD (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    BarInvariantParam (fun x : R => x ^ 3 * Ring.inverse (x ^ 2 + 1)) q := by
  unfold BarInvariantParam
  dsimp only
  have h' : IsUnit (Ring.inverse q ^ 2 + 1) := by
    have : Ring.inverse q ^ 2 + 1 = Ring.inverse q ^ 2 * (q ^ 2 + 1) := by
      have e2 : Ring.inverse q ^ 2 * q ^ 2 = 1 := by
        rw [← mul_pow, Ring.inverse_mul_cancel _ hq, one_pow]
      linear_combination -e2
    rw [this]
    exact (hq.ringInverse.pow 2).mul hq2
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eD : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  have eE : (Ring.inverse q ^ 2 + 1) * Ring.inverse (Ring.inverse q ^ 2 + 1) = 1 :=
    Ring.mul_inverse_cancel _ h'
  generalize Ring.inverse q = r at e eE ⊢
  generalize Ring.inverse (q ^ 2 + 1) = D at eD ⊢
  generalize Ring.inverse (r ^ 2 + 1) = E at eE ⊢
  linear_combination (q - E * r) * eD + (D * q - r) * eE + E * D * (q - r) * e

/-- The mirror `h − z` of a bar-invariant parameter is bar-invariant. -/
theorem barInvariant_reflect (zf : R → R) (q : R) (hq : IsUnit q) (h : BarInvariantParam zf q) :
    BarInvariantParam (fun x : R => (x - Ring.inverse x) - zf x) q := by
  unfold BarInvariantParam at h ⊢
  dsimp only
  rw [ri_ri hq]
  linear_combination -h

/-- **Bar-invariance fixes only the bar-odd part of the parameter.** Writing `z = h/2 + u`,
the trace is bar-invariant iff `u` is bar-even: `u(q) = u(q⁻¹)`.  Any bar-even `u` is allowed. -/
theorem barInvariant_iff_even (u : R → R) (q : R) (hq : IsUnit q) (h2 : IsUnit (2 : R)) :
    BarInvariantParam (fun x : R => (x - Ring.inverse x) * Ring.inverse 2 + u x) q
      ↔ u q = u (Ring.inverse q) := by
  unfold BarInvariantParam
  dsimp only
  rw [ri_ri hq]
  generalize u q = a
  generalize u (Ring.inverse q) = b
  have e : (q - Ring.inverse q) * Ring.inverse 2 + a
      - ((Ring.inverse q - q) * Ring.inverse 2 + b) - (q - Ring.inverse q) = a - b := by
    linear_combination (q - Ring.inverse q) * Ring.mul_inverse_cancel _ h2
  constructor
  · intro h
    linear_combination -e + h
  · intro h
    linear_combination e + h

end QOU.SchurWeyl.WindowInvolution

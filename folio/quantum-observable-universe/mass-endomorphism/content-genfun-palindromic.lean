import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.Laurent
import HeckeTemperleyLieb.Mathlib.StandardYoungTableau
import MathlibExt.LRSymmetry.Branching

/-!
# QOU.Mass — the content generating function is palindromic and bar-even

The content-only face of the binding statistic (lever-1),

  `C_n(q) = Σ_{λ⊢n} f^λ · q^{content(λ)}`,     `content(λ) = Σ_{(i,j)∈λ} (j−i)`,

is **palindromic** `C_n(q) = C_n(q⁻¹)` and its q-deformation is **bar-even**
`C_n(q) − C_n(1) = O((q−1)²)` — the q-rigidity of the level-1/2 alien datum
`Δ_{ω₀}` (`computations/lever1-bridge-alien-datum.witness.json`). LaTeX label:
`prop:content-genfun-palindromic`.

Both facts hold for **every** `n` and follow from a single structural input —
partition conjugation `λ ↦ λ'` is an anti-invariant involution (`f^{λ'} = f^λ`,
`content(λ') = −content(λ)`) — proved generally in
[`AntiInvolutionPalindrome`](../lean/QOU/Common/AntiInvolutionPalindrome.lean)
(`palindromic_sum_of_antiInvolution`, `first_moment_zero_of_antiInvolution`).
This sibling records the **concrete `n = 4` instance**, fully machine-checked:
the five partitions of `4` carry `(f, content)` pairs

  `(4)↦(1,6)`, `(3,1)↦(3,2)`, `(2,2)↦(2,0)`, `(2,1,1)↦(3,−2)`, `(1⁴)↦(1,−6)`,

so `C_4(q) = q⁶ + 3q² + 2 + 3q⁻² + q⁻⁶`, manifestly palindromic, with first moment
`1·6 + 3·2 + 2·0 + 3·(−2) + 1·(−6) = 0`.

## Ground ring (§7c) — a `CommRing` with `q` carried as a unit

The content exponents are **negative as well as positive**, so `q` must be
invertible; it need not lie in a field. Carrying `q : Rˣ` and reading the
generating function back into `R` through the unit coercion puts the block on
its natural base ring — `ℤ[q, q⁻¹] = LaurentPolynomial ℤ` is the intended
instance, and it is not a field. The `Units` group supplies the `ℤ`-power
`q ^ (e : ℤ)` directly, so no ring-level division appears anywhere.

This is strictly stronger than the earlier `[Field K]` + `q ≠ 0` statement:
instantiate `R := K` and `q := Units.mk0 q hq` to recover it.
-/

namespace QOU.Mass
namespace ContentGenfun

variable {R : Type*} [CommRing R]

/-- `C_4(q) = q⁶ + 3q² + 2 + 3q⁻² + q⁻⁶` (the `n = 4` content generating
function), read into `R` through the unit coercion. -/
def C4 (q : Rˣ) : R :=
  ↑(q ^ (6 : ℤ)) + 3 * ↑(q ^ (2 : ℤ)) + 2 + 3 * ↑(q ^ (-2 : ℤ)) + ↑(q ^ (-6 : ℤ))

/-- **Palindromy (n = 4 instance)**: `C_4(q) = C_4(q⁻¹)`. Over the unit group the
exponent flip `q ^ e ↦ q ^ (-e)` permutes the five terms, so no non-vanishing
hypothesis is needed. -/
theorem C4_palindromic (q : Rˣ) : C4 (R := R) q = C4 q⁻¹ := by
  have e : ∀ n : ℤ, (q⁻¹ : Rˣ) ^ n = q ^ (-n) := fun n => by rw [inv_zpow, zpow_neg]
  unfold C4
  simp only [e, neg_neg]
  ring

/-- **First moment vanishes (n = 4 instance)**: `Σ_λ f^λ · content(λ) = 0` — the
bar-even `O((q−1)²)` rigidity coefficient's linear term. -/
theorem C4_first_moment_zero :
    (1 * 6 + 3 * 2 + 2 * 0 + 3 * (-2) + 1 * (-6) : ℤ) = 0 := by decide

/-! ## Every `n`: the generating function on genuine partitions and tableaux

The declarations below state the proposition on the real objects: `shapes n` is the finite set of
all Young diagrams with `n` cells, `syt μ = #SYT(μ)` counts the standard Young tableaux of shape
`μ` (`QOU.Mathlib.numStandardYoungTableaux`), and `content μ = Σ_{(i,j) ∈ μ} (j − i)`.
The two structural inputs are proved here, not assumed: `#SYT(μ') = #SYT(μ)` by transposing
tableaux (`syt_transpose`), and `content(μ') = −content(μ)` (`content_transpose`).

* `contentGenfun_palindromic`: `C_n(q) = C_n(q⁻¹)` for every `n` and every unit `q` of every
  commutative ring;
* `contentGenfun_bar_even`: `C_n(q) − C_n(1) = (q − 1)² · g` for some `g`, for every `n`;
  `contentGenfun_bar_even_laurent` takes `q = T` in `ℤ[T, T⁻¹]`, so `g` is a Laurent polynomial
  and `C_n(q) − C_n(1) = O((q − 1)²)` as `q → 1`.

The value `C_n(1) = Σ_λ f^λ` (`contentGenfun_one`) equals the number `I(n)` of involutions of
`S_n` by the RSK correspondence; that identification is cited (Stanley, EC2, Cor. 7.13.9) and is
not formalised here (Mathlib has no RSK). -/

open Finset YoungDiagram

/-- The `n × n` box diagram. -/
def box (n : ℕ) : YoungDiagram where
  cells := range n ×ˢ range n
  isLowerSet := by
    intro a b hba hb
    simp only [Finset.coe_product, Finset.coe_range, Set.mem_prod, Set.mem_Iio] at hb ⊢
    exact ⟨lt_of_le_of_lt hba.1 hb.1, lt_of_le_of_lt hba.2 hb.2⟩

/-- A diagram with `n` cells fits in the `n × n` box. -/
theorem lt_of_mem_of_card {μ : YoungDiagram} {n : ℕ} (h : μ.cells.card = n) {i j : ℕ}
    (hij : (i, j) ∈ μ) : i < n ∧ j < n := by
  constructor
  · have hsub : (range (i + 1)).image (fun k => (k, 0)) ⊆ μ.cells := by
      intro c hc
      simp only [mem_image, mem_range] at hc
      obtain ⟨k, hk, rfl⟩ := hc
      rw [mem_cells]
      exact μ.up_left_mem (by omega) (Nat.zero_le _) hij
    have hc := card_le_card hsub
    rw [card_image_of_injective _ (fun a b hab => by simpa using hab), card_range] at hc
    omega
  · have hsub : (range (j + 1)).image (fun k => (0, k)) ⊆ μ.cells := by
      intro c hc
      simp only [mem_image, mem_range] at hc
      obtain ⟨k, hk, rfl⟩ := hc
      rw [mem_cells]
      exact μ.up_left_mem (Nat.zero_le _) (by omega) hij
    have hc := card_le_card hsub
    rw [card_image_of_injective _ (fun a b hab => by simpa using hab), card_range] at hc
    omega

/-- **The partitions of `n`**, as Young diagrams: all diagrams with `n` cells. -/
noncomputable def shapes (n : ℕ) : Finset YoungDiagram :=
  (LittlewoodRichardson.subdiagrams (box n)).filter (fun μ => μ.cells.card = n)

theorem mem_shapes {n : ℕ} {μ : YoungDiagram} : μ ∈ shapes n ↔ μ.cells.card = n := by
  unfold shapes
  rw [mem_filter, LittlewoodRichardson.mem_subdiagrams]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  rw [← cells_subset_iff]
  intro c hc
  rw [mem_cells] at hc
  have := lt_of_mem_of_card h (i := c.1) (j := c.2) hc
  simp [box, this.1, this.2]

theorem card_transpose (μ : YoungDiagram) : μ.transpose.cells.card = μ.cells.card := by
  simp [YoungDiagram.transpose]

/-- The content sum `content(μ) = Σ_{(i,j) ∈ μ} (j − i)`. -/
def content (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, ((c.2 : ℤ) - c.1)

/-- Transposition negates the content sum. -/
theorem content_transpose (μ : YoungDiagram) : content μ.transpose = - content μ := by
  unfold content
  simp only [YoungDiagram.transpose, Equiv.finsetCongr_apply, sum_map,
    Equiv.coe_toEmbedding, Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap]
  rw [← sum_neg_distrib]
  exact sum_congr rfl (fun c _ => by ring)

open QOU.Mathlib in
/-- The transpose of a standard Young tableau. -/
def sytTranspose {μ : YoungDiagram} (T : StandardYoungTableau μ) :
    StandardYoungTableau μ.transpose where
  toSsyt :=
    { entry := fun i j => T.entry j i
      row_weak' := by
        intro i j1 j2 hj hcell
        rw [mem_transpose] at hcell
        exact (T.toSsyt.col_strict hj hcell).le
      col_strict' := by
        intro i1 i2 j hi hcell
        rw [mem_transpose] at hcell
        exact T.row_strict hi hcell
      zeros' := by
        intro i j hij
        rw [mem_transpose] at hij
        exact T.toSsyt.zeros hij }
  bijOn := by
    rw [card_transpose]
    have hs : Set.BijOn Prod.swap (μ.transpose.cells : Set (ℕ × ℕ)) (μ.cells : Set (ℕ × ℕ)) := by
      refine ⟨?_, Prod.swap_injective.injOn, ?_⟩
      · intro c hc
        simp only [Finset.mem_coe, mem_cells, mem_transpose] at hc ⊢
        exact hc
      · intro c hc
        refine ⟨c.swap, ?_, Prod.swap_swap c⟩
        simp only [Finset.mem_coe, mem_cells, mem_transpose, Prod.swap_swap] at hc ⊢
        exact hc
    exact T.bijOn.comp hs

open QOU.Mathlib in
theorem sytTranspose_injective {μ : YoungDiagram} :
    Function.Injective (sytTranspose : StandardYoungTableau μ → _) := by
  intro T1 T2 h
  have hall : ∀ i j, T1.toSsyt.entry i j = T2.toSsyt.entry i j := fun i j =>
    congrArg (fun S : StandardYoungTableau μ.transpose => S.toSsyt.entry j i) h
  have hssyt : T1.toSsyt = T2.toSsyt := SemistandardYoungTableau.ext hall
  cases T1; cases T2; cases hssyt; rfl

/-- `f^μ`, the number of standard Young tableaux of shape `μ`. -/
noncomputable def syt (μ : YoungDiagram) : ℕ := QOU.Mathlib.numStandardYoungTableaux μ

theorem syt_le_syt_transpose (μ : YoungDiagram) : syt μ ≤ syt μ.transpose :=
  @Fintype.card_le_of_injective _ _ (Fintype.ofFinite _) (Fintype.ofFinite _) _
    sytTranspose_injective

/-- **`f^{μ'} = f^μ`.** -/
theorem syt_transpose (μ : YoungDiagram) : syt μ.transpose = syt μ := by
  refine le_antisymm ?_ (syt_le_syt_transpose μ)
  have h := syt_le_syt_transpose μ.transpose
  rwa [transpose_transpose] at h

theorem transpose_mem_shapes {n : ℕ} {μ : YoungDiagram} (h : μ ∈ shapes n) :
    μ.transpose ∈ shapes n := by
  rw [mem_shapes] at h ⊢; rw [card_transpose]; exact h

/-- **First moment vanishes**: `Σ_{λ ⊢ n} f^λ · content(λ) = 0`. -/
theorem first_moment_zero (n : ℕ) :
    ∑ μ ∈ shapes n, (syt μ : ℤ) * content μ = 0 := by
  have h : ∑ μ ∈ shapes n, (syt μ : ℤ) * content μ
      = ∑ μ ∈ shapes n, -((syt μ : ℤ) * content μ) := by
    refine Finset.sum_nbij' (fun μ => μ.transpose) (fun μ => μ.transpose)
      (fun μ hμ => transpose_mem_shapes hμ) (fun μ hμ => transpose_mem_shapes hμ)
      (fun μ _ => transpose_transpose μ) (fun μ _ => transpose_transpose μ) ?_
    intro μ _
    rw [syt_transpose, content_transpose]; ring
  rw [sum_neg_distrib] at h
  linarith

variable {R : Type*} [CommRing R]

/-- **The content generating function** `C_n(q) = Σ_{λ ⊢ n} f^λ q^{content(λ)}`, for a unit `q`
of a commutative ring (the intended instance is `q = T` in `ℤ[T, T⁻¹]`). -/
noncomputable def contentGenfun (n : ℕ) (q : Rˣ) : R :=
  ∑ μ ∈ shapes n, (syt μ : R) * ↑(q ^ content μ)

/-- **Palindromy, every `n`**: `C_n(q) = C_n(q⁻¹)`. -/
theorem contentGenfun_palindromic (n : ℕ) (q : Rˣ) :
    contentGenfun n q = contentGenfun n q⁻¹ := by
  unfold contentGenfun
  refine Finset.sum_nbij' (fun μ => μ.transpose) (fun μ => μ.transpose)
    (fun μ hμ => transpose_mem_shapes hμ) (fun μ hμ => transpose_mem_shapes hμ)
    (fun μ _ => transpose_transpose μ) (fun μ _ => transpose_transpose μ) ?_
  intro μ _
  rw [syt_transpose, content_transpose, inv_zpow, zpow_neg, inv_inv]

/-- `C_n(1) = Σ_{λ ⊢ n} f^λ` (which RSK identifies with the involution count `I(n)`; cited). -/
theorem contentGenfun_one (n : ℕ) :
    contentGenfun n (1 : Rˣ) = ∑ μ ∈ shapes n, (syt μ : R) := by
  unfold contentGenfun
  simp

/-- One monomial: `q^c − 1 − c(q − 1)` is divisible by `(q − 1)²`, for every integer `c`. -/
theorem zpow_sub_one_sub_mul (q : Rˣ) (c : ℤ) :
    ∃ g : R, (↑(q ^ c) : R) - 1 - c * (↑q - 1) = (↑q - 1) ^ 2 * g := by
  have hu : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  induction c using Int.induction_on with
  | zero => exact ⟨0, by simp⟩
  | succ i ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨(q : R) * g + i, ?_⟩
    rw [zpow_add_one, Units.val_mul]
    push_cast at hg ⊢
    linear_combination (q : R) * hg
  | pred i ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨(↑q⁻¹ : R) * g - (-(i : R) - 1) * ↑q⁻¹, ?_⟩
    rw [zpow_sub_one, Units.val_mul]
    push_cast at hg ⊢
    linear_combination (↑q⁻¹ : R) * hg + ((2 + (i : R)) + (-(i : R) - 1) * (q : R)) * hu

/-- **Bar-even of second order, every `n`**: `C_n(q) − C_n(1) = (q − 1)² · g`. -/
theorem contentGenfun_bar_even (n : ℕ) (q : Rˣ) :
    ∃ g : R, contentGenfun n q - contentGenfun n 1 = (↑q - 1) ^ 2 * g := by
  choose g hg using fun μ : YoungDiagram => zpow_sub_one_sub_mul q (content μ)
  refine ⟨∑ μ ∈ shapes n, (syt μ : R) * g μ, ?_⟩
  have hfm : ∑ μ ∈ shapes n, (syt μ : R) * (content μ : R) = 0 := by
    have := congrArg (Int.cast : ℤ → R) (first_moment_zero n)
    push_cast at this
    exact this
  have key : contentGenfun n q - contentGenfun n 1 = ∑ μ ∈ shapes n,
      ((syt μ : R) * ((↑(q ^ content μ) : R) - 1 - content μ * (↑q - 1))
        + (↑q - 1) * ((syt μ : R) * content μ)) := by
    unfold contentGenfun
    rw [← sum_sub_distrib]
    refine sum_congr rfl (fun μ _ => ?_)
    simp only [one_zpow, Units.val_one]
    ring
  rw [key, sum_add_distrib, ← mul_sum, hfm, mul_zero, add_zero, mul_sum]
  refine sum_congr rfl (fun μ _ => ?_)
  rw [hg μ]; ring

open LaurentPolynomial in
/-- **Bar-even in `ℤ[T, T⁻¹]`**: with `q = T`, the quotient `g` is a Laurent polynomial, so
`C_n(q) − C_n(1) = O((q − 1)²)` as `q → 1`. -/
theorem contentGenfun_bar_even_laurent (n : ℕ) :
    ∃ g : LaurentPolynomial ℤ,
      contentGenfun n (isUnit_T (R := ℤ) 1).unit - contentGenfun n 1 = (T 1 - 1) ^ 2 * g :=
  contentGenfun_bar_even n _

/-- **`prop:content-genfun-palindromic`** (every `n`): palindromy, the vanishing first moment and
the second-order bar-even deviation, together. -/
theorem content_genfun_palindromic (n : ℕ) (q : Rˣ) :
    contentGenfun n q = contentGenfun n q⁻¹ ∧
      ∑ μ ∈ shapes n, (syt μ : ℤ) * content μ = 0 ∧
      ∃ g : R, contentGenfun n q - contentGenfun n 1 = (↑q - 1) ^ 2 * g :=
  ⟨contentGenfun_palindromic n q, first_moment_zero n, contentGenfun_bar_even n q⟩

end ContentGenfun
end QOU.Mass

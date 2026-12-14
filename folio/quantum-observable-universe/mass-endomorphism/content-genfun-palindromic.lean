import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# QOU.Mass — the content generating function is palindromic and bar-even

The content-only face of the binding statistic (lever-1),

  `C_n(q) = Σ_{λ⊢n} f^λ · q^{content(λ)}`,     `content(λ) = Σ_{(i,j)∈λ} (j−i)`,

is **palindromic** `C_n(q) = C_n(q⁻¹)` and its q-deformation is **bar-even**
`C_n(q) − C_n(1) = O((q−1)²)`. LaTeX label: `prop:content-genfun-palindromic`.

## What is formalised, for every `n`

Partitions of `n` are Mathlib `YoungDiagram`s with `n` cells (`SizeN n`, proved finite);
`f^λ` is `numSYT λ`, the number of injective fillings of the cells by `Fin |λ|` that
increase strictly in the componentwise cell order (standard Young tableaux).

* `content_transpose`  — `content(λᵀ) = −content(λ)`;
* `numSYT_transpose`   — `f^{λᵀ} = f^λ` (transpose the tableau);
* `C_palindromic`      — `C_n(q) = C_n(q⁻¹)`;
* `first_moment_zero`  — `Σ_λ f^λ content(λ) = 0`;
* `C_sub_C_one_sq_dvd` — `(q − 1)² ∣ C_n(q) − C_n(1)`.

The identity `C_n(1) = Σ_λ f^λ = I(n)` (involutions of `S_n`) is RSK and is cited, not
formalised. The `n = 4` instance `C_4(q) = q⁶ + 3q² + 2 + 3q⁻² + q⁻⁶` is kept below as a
worked example.

## Ground ring (§7c) — a `CommRing` with `q` carried as a unit

Content exponents are negative as well as positive, so `q : Rˣ`; the intended instance
is `ℤ[q, q⁻¹] = LaurentPolynomial ℤ`. No division appears.
-/

set_option autoImplicit false

namespace QOU.Mass
namespace ContentGenfun

open YoungDiagram

/-- The content sum `content(μ) = Σ_{(i,j)∈μ} (j − i)`. -/
def content (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, ((c.2 : ℤ) - c.1)

/-- Transposition negates the content. -/
theorem content_transpose (μ : YoungDiagram) : content μ.transpose = - content μ := by
  simp only [content, YoungDiagram.transpose, Equiv.finsetCongr_apply, Finset.sum_map,
    Equiv.coe_toEmbedding, Equiv.prodComm_apply, Prod.fst_swap, Prod.snd_swap]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun c _ => by ring

theorem card_cells_transpose (μ : YoungDiagram) : μ.transpose.cells.card = μ.cells.card := by
  simp [YoungDiagram.transpose]

/-- A filling `T` of the cells of `μ` by `Fin N` is **standard** when it is injective and
strictly increasing in the componentwise order on cells (so along every row and down every
column). -/
def IsStd (μ : YoungDiagram) {N : ℕ} (T : μ.cells → Fin N) : Prop :=
  Function.Injective T ∧
    ∀ a b : μ.cells, a.1.1 ≤ b.1.1 → a.1.2 ≤ b.1.2 → a ≠ b → T a < T b

/-- Number of standard fillings of `μ` by `Fin N`. -/
noncomputable def stdCount (μ : YoungDiagram) (N : ℕ) : ℕ :=
  Nat.card {T : μ.cells → Fin N // IsStd μ T}

/-- `f^μ`: the number of standard Young tableaux of shape `μ` (entries `0, …, |μ| − 1`). -/
noncomputable def numSYT (μ : YoungDiagram) : ℕ := stdCount μ μ.cells.card

/-- The cells of `μᵀ` are the swapped cells of `μ`. -/
def cellsTransposeEquiv (μ : YoungDiagram) : μ.transpose.cells ≃ μ.cells where
  toFun c := ⟨c.1.swap, by
    have := c.2; rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose] at this
    exact (YoungDiagram.mem_cells _).2 this⟩
  invFun c := ⟨c.1.swap, by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, Prod.swap_swap]
    exact (YoungDiagram.mem_cells _).1 c.2⟩
  left_inv c := by simp
  right_inv c := by simp

theorem stdCount_transpose (μ : YoungDiagram) (N : ℕ) :
    stdCount μ.transpose N = stdCount μ N := by
  unfold stdCount
  refine Nat.card_congr (Equiv.subtypeEquiv
    ((cellsTransposeEquiv μ).arrowCongr (Equiv.refl _)) ?_)
  intro T
  set e := cellsTransposeEquiv μ
  have hT : ∀ c, ((e.arrowCongr (Equiv.refl _)) T) c = T (e.symm c) := fun c => rfl
  constructor
  · rintro ⟨hinj, hmono⟩
    refine ⟨fun a b h => ?_, fun a b h1 h2 hne => ?_⟩
    · rw [hT, hT] at h; exact e.symm.injective (hinj h)
    · rw [hT, hT]
      refine hmono _ _ h2 h1 fun h => hne (e.symm.injective h)
  · rintro ⟨hinj, hmono⟩
    refine ⟨fun a b h => ?_, fun a b h1 h2 hne => ?_⟩
    · have := @hinj (e a) (e b) (by rw [hT, hT]; simpa using h)
      exact e.injective this
    · have := hmono (e a) (e b) h2 h1 (fun h => hne (e.injective h))
      rw [hT, hT] at this; simpa using this

/-- **`f^{μᵀ} = f^μ`**: transposing a standard tableau gives a standard tableau. -/
theorem numSYT_transpose (μ : YoungDiagram) : numSYT μ.transpose = numSYT μ := by
  unfold numSYT; rw [card_cells_transpose, stdCount_transpose]

/-- Every cell of `μ` has both coordinates below `|μ|`. -/
theorem cell_lt_card (μ : YoungDiagram) {c : ℕ × ℕ} (hc : c ∈ μ.cells) :
    c.1 < μ.cells.card ∧ c.2 < μ.cells.card := by
  rw [YoungDiagram.mem_cells] at hc
  constructor
  · have hsub : (Finset.range (c.1 + 1)).map ⟨fun k => (k, c.2), fun a b h => by simpa using h⟩
        ⊆ μ.cells := by
      intro x hx
      simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk] at hx
      obtain ⟨k, hk, rfl⟩ := hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem (by omega) le_rfl hc)
    have := Finset.card_le_card hsub
    simp at this; omega
  · have hsub : (Finset.range (c.2 + 1)).map ⟨fun k => (c.1, k), fun a b h => by simpa using h⟩
        ⊆ μ.cells := by
      intro x hx
      simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk] at hx
      obtain ⟨k, hk, rfl⟩ := hx
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (by omega) hc)
    have := Finset.card_le_card hsub
    simp at this; omega

/-- Young diagrams with `n` cells (partitions of `n`). -/
abbrev SizeN (n : ℕ) := {μ : YoungDiagram // μ.cells.card = n}

instance (n : ℕ) : Finite (SizeN n) := by
  let S := ((Finset.range n) ×ˢ (Finset.range n)).powerset
  refine Finite.of_injective (fun μ : SizeN n => (⟨μ.1.cells, ?_⟩ : S)) ?_
  · rw [Finset.mem_powerset]
    intro c hc
    have := cell_lt_card μ.1 hc
    rw [μ.2] at this
    simp [this.1, this.2]
  · intro μ ν h
    apply Subtype.ext
    exact YoungDiagram.ext (congrArg Subtype.val h)

noncomputable instance (n : ℕ) : Fintype (SizeN n) := Fintype.ofFinite _

/-- Transposition as an involution of the partitions of `n`. -/
def transposeSizeN (n : ℕ) : SizeN n ≃ SizeN n where
  toFun μ := ⟨μ.1.transpose, by rw [card_cells_transpose]; exact μ.2⟩
  invFun μ := ⟨μ.1.transpose, by rw [card_cells_transpose]; exact μ.2⟩
  left_inv μ := Subtype.ext (transpose_transpose _)
  right_inv μ := Subtype.ext (transpose_transpose _)

variable {R : Type*} [CommRing R]

/-- The content generating function `C_n(q) = Σ_{λ⊢n} f^λ q^{content(λ)}`, `q` a unit. -/
noncomputable def C (n : ℕ) (q : Rˣ) : R :=
  ∑ μ : SizeN n, (numSYT μ.1 : R) * ↑(q ^ content μ.1)

/-- **Palindromy for every `n`**: `C_n(q) = C_n(q⁻¹)`. -/
theorem C_palindromic (n : ℕ) (q : Rˣ) : C n q = C n q⁻¹ := by
  unfold C
  rw [← (transposeSizeN n).sum_comp]
  refine Finset.sum_congr rfl fun μ _ => ?_
  simp only [transposeSizeN, Equiv.coe_fn_mk, numSYT_transpose, content_transpose,
    inv_zpow']

/-- **First moment vanishes for every `n`**: `Σ_{λ⊢n} f^λ content(λ) = 0`. -/
theorem first_moment_zero (n : ℕ) :
    ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1 = 0 := by
  have h : ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1
      = - ∑ μ : SizeN n, (numSYT μ.1 : ℤ) * content μ.1 := by
    conv_lhs => rw [← (transposeSizeN n).sum_comp]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun μ _ => ?_
    simp only [transposeSizeN, Equiv.coe_fn_mk, numSYT_transpose, content_transpose]
    ring
  omega


/-- `(q − 1)² ∣ qᵐ − 1 − m(q − 1)` for natural `m` (ring-first: `X_{m+1} = q·X_m + m(q−1)²`). -/
theorem sq_dvd_pow_nat (x : R) (m : ℕ) : (x - 1) ^ 2 ∣ x ^ m - 1 - (m : R) * (x - 1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨x * k + m, ?_⟩
    have : x ^ (m + 1) - 1 - ((m + 1 : ℕ) : R) * (x - 1)
        = x * (x ^ m - 1 - (m : R) * (x - 1)) + (m : R) * (x - 1) ^ 2 := by
      push_cast; ring
    rw [this, hk]; ring

/-- `(q − 1)² ∣ q^e − 1 − e(q − 1)` for every integer exponent `e`, `q` a unit. -/
theorem sq_dvd_zpow (q : Rˣ) (e : ℤ) :
    ((q : R) - 1) ^ 2 ∣ ↑(q ^ e) - 1 - (e : R) * ((q : R) - 1) := by
  obtain ⟨m, rfl | rfl⟩ := Int.eq_nat_or_neg e
  · simpa [zpow_natCast, Units.val_pow_eq_pow_val] using sq_dvd_pow_nat (q : R) m
  · -- multiply by the unit `q^m`
    rw [← Units.dvd_mul_left (u := q ^ m)]
    have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
    have hval : ((q ^ m : Rˣ) : R) * ↑(q ^ (-(m : ℤ)))  = 1 := by
      rw [← Units.val_mul, zpow_neg, zpow_natCast, mul_inv_cancel, Units.val_one]
    have key : ((q ^ m : Rˣ) : R) * (↑(q ^ (-(m : ℤ))) - 1 - ((-(m : ℤ) : ℤ) : R) * ((q : R) - 1))
        = -((q : R) ^ m - 1 - (m : R) * ((q : R) - 1)) + (m : R) * ((q : R) - 1) * ((q : R) ^ m - 1) := by
      rw [mul_sub, mul_sub, hval, Units.val_pow_eq_pow_val]; push_cast; ring
    rw [key]
    refine dvd_add (dvd_neg.2 (sq_dvd_pow_nat _ m)) ?_
    obtain ⟨t, ht⟩ := sub_dvd_pow_sub_pow (q : R) 1 m
    rw [one_pow] at ht
    exact ⟨(m : R) * t, by rw [ht]; ring⟩

/-- **Bar-even of second order for every `n`**: `(q − 1)² ∣ C_n(q) − C_n(1)` in `R`
(for `R = ℤ[q, q⁻¹]` this is `C_n(q) − C_n(1) = O((q − 1)²)`). -/
theorem C_sub_C_one_sq_dvd (n : ℕ) (q : Rˣ) : ((q : R) - 1) ^ 2 ∣ C n q - C n 1 := by
  have hfm : ∑ μ : SizeN n, (numSYT μ.1 : R) * (content μ.1 : R) = 0 := by
    have := congrArg (Int.cast (R := R)) (first_moment_zero n)
    push_cast at this; exact this
  have : C n q - C n 1 = ∑ μ : SizeN n, (numSYT μ.1 : R) *
      (↑(q ^ content μ.1) - 1 - (content μ.1 : R) * ((q : R) - 1)) := by
    have e2 : ∑ μ : SizeN n, (numSYT μ.1 : R) *
        (↑(q ^ content μ.1) - 1 - (content μ.1 : R) * ((q : R) - 1))
        = ∑ μ : SizeN n, ((numSYT μ.1 : R) * ↑(q ^ content μ.1) - (numSYT μ.1 : R) * 1)
          - (∑ μ : SizeN n, (numSYT μ.1 : R) * (content μ.1 : R)) * ((q : R) - 1) := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e2, hfm, zero_mul, sub_zero, Finset.sum_sub_distrib]
    unfold C
    simp only [one_zpow, Units.val_one]
  rw [this]
  exact Finset.dvd_sum fun μ _ => dvd_mul_of_dvd_right (sq_dvd_zpow q _) _


/-! ## Worked example: `n = 4` -/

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

end ContentGenfun
end QOU.Mass

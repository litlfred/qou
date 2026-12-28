import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# Live blocks are the audible blocks

Over a commutative ring `R`, let `A` be an `R`-algebra (only its ring structure is used) with
central, pairwise orthogonal elements `e i` (`i` in a finite index type), indexing the blocks.
Each block carries an additive functional `τ i : A →+ R` (the block character
`χ_i(w) = τ i (e i * w)`), and the trace is the weighted sum

  `t w = ∑ i, y i * τ i (e i * w)`.

Call block `μ` *silent* when `y μ = 0` and *live* when `y μ` is a non-zero-divisor. The
radical of the trace form is `{x | ∀ z, t (x * z) = 0}`.

* `trace_block` — `t (e μ * w) = y μ * τ μ (e μ * w)`: the trace sees a block only
  through its own weight.
* `silent_block_inaudible` — a silent block lies in the radical.
* `live_block_audible` — if block `μ` is live and its character form is non-degenerate,
  every radical element vanishes in block `μ`.
* `radical_iff_live_blocks_vanish` — when every block is silent or live (with non-degenerate
  character form) and the `e i` sum to `1`, an element lies in the radical exactly when it
  vanishes in every live block.
* `live_character_mod_radical` — so a live block character takes the same value on `w` and
  on `w + x` for every radical `x`: a condition on the live block characters (such as the
  confinement constraints `χ_λ ≥ 0` on the live blocks) is a condition on the class of `w`
  in the audible quotient `A / radical`.

No field, no division, no matrices.

-- Ref: [wenzl1988] H. Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92
--   (1988): the Markov trace as a weighted sum of block characters, and its kernel.
-- Ref: [goodman-delaharpe-jones1989] Coxeter graphs and towers of algebras, ch. 2.
-/

namespace QOU.LiveBlocksAudible

open Finset

variable {R A ι : Type*} [CommRing R] [Ring A] [Fintype ι] [DecidableEq ι]

/-- The weighted trace `t w = ∑ i, y i * τ i (e i * w)`. -/
def trace (y : ι → R) (τ : ι → A →+ R) (e : ι → A) (w : A) : R :=
  ∑ i, y i * τ i (e i * w)

/-- The trace sees block `μ` only through its own weight. -/
theorem trace_block (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) (μ : ι) (w : A) :
    trace y τ e (e μ * w) = y μ * τ μ (e μ * w) := by
  unfold trace
  rw [Finset.sum_eq_single μ
      (fun i _ hi => by rw [← mul_assoc, horth i μ hi, zero_mul, map_zero, mul_zero])
      (fun h => absurd (mem_univ μ) h), ← mul_assoc, hidem]

/-- **A silent block is inaudible:** it lies in the radical of the trace form. -/
theorem silent_block_inaudible (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) {μ : ι} (hμ : y μ = 0) (x z : A) :
    trace y τ e (e μ * x * z) = 0 := by
  rw [mul_assoc, trace_block y τ e hidem horth, hμ, zero_mul]

/-- **A live block is audible:** a radical element vanishes in every live block whose
character form is non-degenerate. -/
theorem live_block_audible (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hcent : ∀ i (w : A), e i * w = w * e i) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) {μ : ι}
    (hlive : ∀ r : R, y μ * r = 0 → r = 0)
    (hnd : ∀ x : A, (∀ z : A, τ μ (e μ * (x * z)) = 0) → e μ * x = 0)
    {x : A} (hx : ∀ z : A, trace y τ e (x * z) = 0) :
    e μ * x = 0 := by
  refine hnd x (fun z => hlive _ ?_)
  have h := hx (e μ * z)
  rwa [← mul_assoc, ← hcent μ x, mul_assoc, trace_block y τ e hidem horth] at h

/-- **Radical = vanishing in every live block.** -/
theorem radical_iff_live_blocks_vanish (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hcent : ∀ i (w : A), e i * w = w * e i) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) (hsum : ∑ i, e i = 1)
    (live : ι → Prop)
    (hdich : ∀ i, live i ∨ y i = 0)
    (hlive : ∀ i, live i → ∀ r : R, y i * r = 0 → r = 0)
    (hnd : ∀ i, live i → ∀ x : A, (∀ z : A, τ i (e i * (x * z)) = 0) → e i * x = 0)
    (x : A) :
    (∀ z : A, trace y τ e (x * z) = 0) ↔ ∀ i, live i → e i * x = 0 := by
  constructor
  · intro hx i hi
    exact live_block_audible y τ e hcent hidem horth (hlive i hi) (hnd i hi) hx
  · intro hx z
    have hdecomp : x * z = ∑ i, e i * (x * z) := by
      rw [← Finset.sum_mul, hsum, one_mul]
    rw [hdecomp]
    unfold trace
    refine Finset.sum_eq_zero (fun j _ => ?_)
    rw [Finset.mul_sum, map_sum, Finset.mul_sum]
    refine Finset.sum_eq_zero (fun i _ => ?_)
    rw [← mul_assoc]
    by_cases hij : j = i
    · subst hij
      rcases hdich j with hj | hj
      · rw [mul_assoc, ← mul_assoc (e j) x z, hx j hj, zero_mul, mul_zero, map_zero, mul_zero]
      · rw [hj, zero_mul]
    · rw [horth j i hij, zero_mul, map_zero, mul_zero]

/-- **Live characters only see the audible quotient.** For `x` in the radical and `μ` live with
non-degenerate character form, `χ_μ(w + x) = χ_μ(w)`. -/
theorem live_character_mod_radical (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hcent : ∀ i (w : A), e i * w = w * e i) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) {μ : ι}
    (hlive : ∀ r : R, y μ * r = 0 → r = 0)
    {x : A} (hx : ∀ z : A, trace y τ e (x * z) = 0) (w : A) :
    τ μ (e μ * (w + x)) = τ μ (e μ * w) := by
  have h := hx (e μ)
  rw [← hcent, trace_block y τ e hidem horth] at h
  rw [mul_add, map_add, hlive _ h, add_zero]

/-- **The live blocks are the audible blocks**, every item of `prop:live-blocks-audible`, for the
weighted trace `t(w) = Σ y_λ τ_λ(e_λ w)` of central orthogonal idempotents. A block is silent when its
weight is `0` and live when its weight is a non-zero-divisor; `x` is inaudible when `t(xz) = 0` for
every `z`. -/
theorem live_blocks_audible (y : ι → R) (τ : ι → A →+ R) (e : ι → A)
    (hcent : ∀ i (w : A), e i * w = w * e i) (hidem : ∀ i, e i * e i = e i)
    (horth : ∀ i j, i ≠ j → e i * e j = 0) :
    (∀ μ w, trace y τ e (e μ * w) = y μ * τ μ (e μ * w)) ∧
    (∀ μ, y μ = 0 → ∀ x z, trace y τ e (e μ * x * z) = 0) ∧
    (∀ μ, (∀ r : R, y μ * r = 0 → r = 0) →
      (∀ x, (∀ z, τ μ (e μ * (x * z)) = 0) → e μ * x = 0) →
      ∀ x, (∀ z, trace y τ e (x * z) = 0) →
        e μ * x = 0) ∧
    ((1 : R) ≠ 0 → (∀ i, y i = 0 ∨ ((∀ r : R, y i * r = 0 → r = 0) ∧
        ∀ x, (∀ z, τ i (e i * (x * z)) = 0) → e i * x = 0)) → ∑ i, e i = 1 →
      ∀ x, (∀ z, trace y τ e (x * z) = 0) ↔
        ∀ i, (∀ r : R, y i * r = 0 → r = 0) → e i * x = 0) ∧
    ∀ μ, (∀ r : R, y μ * r = 0 → r = 0) → ∀ x, (∀ z, trace y τ e (x * z) = 0) →
      ∀ w, τ μ (e μ * (w + x)) = τ μ (e μ * w) := by
  refine ⟨trace_block y τ e hidem horth, fun μ hμ => silent_block_inaudible y τ e hidem horth hμ,
    fun μ hl hn x hx => live_block_audible y τ e hcent hidem horth hl hn hx, fun h1 hd hs x => ?_,
    fun μ hl x hx => live_character_mod_radical y τ e hcent hidem horth hl hx⟩
  refine radical_iff_live_blocks_vanish y τ e hcent hidem horth hs
    (fun i => ∀ r : R, y i * r = 0 → r = 0) (fun i => (hd i).symm.imp_left And.left)
    (fun _ h => h) (fun i hl => ?_) x
  rcases hd i with h0 | h
  · exact absurd (hl 1 (by rw [h0, zero_mul])) h1
  · exact h.2

end QOU.LiveBlocksAudible

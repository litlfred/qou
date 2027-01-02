import HeckeTemperleyLieb.OcneanuWeightWenzl

/-!
# QOU.SchurWeyl.WenzlWeightLevelR — the normalised Wenzl weight at a general level `r`

The convention-D chain proved in PR #5575 — vanishing, branching, normalisation, uniqueness —
is stated at Wenzl **level `r = 2`**, because that is where convention D sits
(`wenzlLevel_conventionD`).  Nothing in the *vanishing* half needs `r = 2`:
`QBeta.WenzlWeight.schurPrincipal_eq_zero_iff` is already general in `r`, and it was only the
downstream specialisation that fixed the level.  This file removes that specialisation.

| | |
|---|---|
| `levelBracket r Q` | `1 + Q + ⋯ + Q^{r−1}`, the level-`r` principal specialisation of the one-box Schur function |
| `wenzlWeight r Q μ` | `s_μ(1, Q, …, Q^{r−1}) / [r]_Q^{|μ|}` — the normalised weight at level `r` |
| `wenzlWeight_eq_zero_iff` | **`w_μ = 0 ⟺ ℓ(μ) > r`**, for every `n`, every `μ` and every level `r` |
| `wenzlMarkovParam_eq` | Wenzl's `z_W = Q^r(1−Q)/(1−Q^r)` is `Q^r / [r]_Q` |
| `wenzlWeight_two_eq_ocneanuWeight` | at `r = 2`, `Q = q²` this **is** the convention-D Ocneanu weight |
| `wenzlMarkovParam_conventionD` | and its Markov parameter **is** `q · z_D` |

## Why the last two rows matter

A generalisation that does not contain its own special case is a different object wearing the same
name.  The two convention-D theorems are the evidence that this one does: at `r = 2`, `Q = q²` the
normalised level-`r` weight is *definitionally* the weight the merged chain works with, and its
level-`r` Markov parameter is *definitionally* `q · z_D`.  So every statement proved here at general
`r` specialises back to a statement about the object PR #5575 proved things about, rather than to a
lookalike.

## Branching at general `r` — proved downstream, not here

**Status corrected 2026-08-24 (bean `qou-4a68`).**  This section previously recorded general-`r`
branching as an open item on bean `qou-j7ln`.  It is **proved, sorry-free**, in the files that
import this one:

* `BranchingGenericity.sum_schurPrincipal_addCellOrSelf` — the identity itself,
  `∑_{s addable to μ} s_{μ+s}(1, …, Q^{r−1}) = [r]_Q · s_μ(1, …, Q^{r−1})`;
* `AddableCellIndexing.sum_addable_wenzlWeight` — the same for the normalised weight, in the
  addable-cell subtype indexing the corner exchange hands over;
* `WenzlNormalisation.sum_addable_wenzlWeight_all` — with the row-count hypothesis removed.

The pessimism this section used to record was about a *route*, and the route was avoidable.  That identity is Pieri's rule
at the principal specialisation — Orellana's Lemma 5.1 `[orellana1998]`, proved there by the
Littlewood–Richardson rule on the integer-level lattice `Q = −q^{r₁+m}` followed by rational
continuation — and neither half is in Mathlib.  The proof that landed does not go through either:
it works directly from `schurPrincipal_addCell_eq`'s per-row β-factor form, with the four
non-vanishing side conditions all derived from the single `hgen`.  So "not in Mathlib" was true and
"therefore open here" did not follow.

What remains true is the reading of the two-row case: `OcneanuWeightBranching` rests on
`schurPrincipal_twoRow`, a closed form that exists because the hook-content product *telescopes* for
a two-row diagram, and there is no such telescoping at general `r`.  The general-`r` proof replaces
the telescoping with the β-factor identity rather than recovering it.

## Base ring (§7c)

Generic `[CommRing R]` throughout (with `[IsDomain R]` only for the `= 0 ↔ r < colLen 0` converse
and level uniqueness) — using `Ring.inverse` and explicit `IsUnit` hypotheses. No ordering, no
`Real.sqrt`, no `ℝ`.

LaTeX label: `thm:wenzl-weight-level-r`
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.QBeta.WenzlWeight

/-! ## The level bracket (over any commutative ring) -/

section LevelBracket

variable {R : Type*} [CommRing R]

/-- `[r]_Q = 1 + Q + ⋯ + Q^{r−1}`.

This is `s_{[1]}(1, Q, …, Q^{r−1})`, the principal specialisation of the one-box Schur function —
the factor Wenzl's normalisation divides by, once per cell. -/
noncomputable def levelBracket (r : ℕ) (Q : R) : R := ∑ i ∈ Finset.range r, Q ^ i

theorem levelBracket_two (Q : R) : levelBracket 2 Q = 1 + Q := by
  simp [levelBracket, Finset.sum_range_succ]

/-- `1 − Q^r = (1 − Q)·[r]_Q`. -/
theorem one_sub_pow_eq_mul_levelBracket (r : ℕ) (Q : R) :
    1 - Q ^ r = (1 - Q) * levelBracket r Q := by
  induction r with
  | zero => simp [levelBracket]
  | succ n ih =>
    have hstep : levelBracket (n + 1) Q = levelBracket n Q + Q ^ n := by
      simp [levelBracket, Finset.sum_range_succ]
    rw [hstep, mul_add, ← ih]
    ring

/-- **The normalised Wenzl weight over a commutative ring**:
`s_μ(1, Q, …, Q^{r−1}) · ([r]_Q^{|μ|})⁻¹` with the ring inverse. Over a field it is `wenzlWeight`
(`wenzlWeight_eq_wenzlWeightR`). -/
noncomputable def wenzlWeightR (r : ℕ) (Q : R) (mu : YoungDiagram) : R :=
  schurPrincipal r Q mu * Ring.inverse (levelBracket r Q ^ mu.cells.card)

end LevelBracket

variable {R : Type*} [CommRing R] {r : ℕ}

/-- Over any nontrivial commutative ring, if `1 - Q ^ n` is a unit for every `n > 0` and `Q` is a
unit, then `ringZpow Q k ≠ 1` for every `k ≠ 0`. -/
theorem ringZpow_ne_one_of_isUnit_one_sub_pow [Nontrivial R] {Q : R} (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) :
    ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1 := by
  intro k hk heq
  cases k with
  | ofNat n =>
    have hn : 0 < n := Nat.pos_of_ne_zero (fun h => hk (by rw [h]; rfl))
    change QOU.QInteger.ringZpow Q (n : ℤ) = 1 at heq
    rw [QOU.QInteger.ringZpow_natCast] at heq
    have h0 : (1 : R) - Q ^ n = 0 := by rw [heq, sub_self]
    exact (hgen n hn).ne_zero h0
  | negSucc n =>
    have hn : 0 < n + 1 := Nat.succ_pos n
    have hmul : Q ^ (n + 1) * QOU.QInteger.ringZpow Q (Int.negSucc n) = 1 := by
      rw [QOU.QInteger.ringZpow, Int.negSucc_eq]
      simp only [show ¬(-(↑n + 1 : ℤ) ≥ 0) by omega, ↓reduceIte]
      have htn : (-(-(↑n + 1 : ℤ))).toNat = n + 1 := by omega
      rw [htn, ← mul_pow, Ring.mul_inverse_cancel _ hQ0, one_pow]
    rw [heq, mul_one] at hmul
    have h0 : (1 : R) - Q ^ (n + 1) = 0 := by rw [hmul, sub_self]
    exact (hgen (n + 1) hn).ne_zero h0

/-- If `1 - Q^n` is a unit for every `n > 0`, then `1 - Q` is a unit. -/
theorem isUnit_one_sub_of_gen {Q : R} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) :
    IsUnit ((1 : R) - Q) := by
  simpa only [pow_one] using hgen 1 one_pos

/-- If `1 - Q^n` is a unit for every `n > 0`, then `Q - 1` is a unit. -/
theorem isUnit_sub_one_of_gen {Q : R} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) :
    IsUnit (Q - (1 : R)) := by
  have h := (isUnit_one_sub_of_gen hgen).neg
  rwa [neg_sub] at h

/-- A `Q` with `1 - Q` a unit in a nontrivial ring is not `1`. -/
theorem ne_one_of_gen [Nontrivial R] {Q : R} (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) :
    Q ≠ 1 := by
  intro h
  have h0 : (1 : R) - Q = 0 := by rw [h, sub_self]
  exact (isUnit_one_sub_of_gen hgen).ne_zero h0

/-- **The level bracket is a unit under genericity.**

`1 − Q^r = (1 − Q)·[r]_Q`, so `IsUnit (1 − Q^r)` immediately gives `IsUnit [r]_Q` over any
commutative ring. -/
theorem isUnit_levelBracket_of_gen {Q : R} {r : ℕ}
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (hr : r ≠ 0) : IsUnit (levelBracket r Q) := by
  have h1 : IsUnit ((1 - Q) * levelBracket r Q) := by
    rw [← one_sub_pow_eq_mul_levelBracket r Q]
    exact hgen r (Nat.pos_of_ne_zero hr)
  exact isUnit_of_mul_isUnit_right h1

/-- **The level bracket is nonzero under genericity** (in a nontrivial ring). -/
theorem levelBracket_ne_zero_of_gen [Nontrivial R] {Q : R} {r : ℕ}
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (hr : r ≠ 0) : levelBracket r Q ≠ 0 :=
  (isUnit_levelBracket_of_gen hgen hr).ne_zero

/-! ## The normalised weight -/

/-- **The normalised Wenzl weight at level `r`.**

`w_μ^{(r)}(Q) = s_μ(1, Q, …, Q^{r−1}) · ([r]_Q^{|μ|})⁻¹` (with `Ring.inverse`; over a field this is
`s_μ(1, Q, …, Q^{r−1}) / [r]_Q^{|μ|}`).

The normalisation is the one that makes `∑_{μ ⊢ n} f^μ w_μ = tr(1) = 1`: each of the `n` cells
contributes one factor of `[r]_Q`, which is exactly what the branching identity consumes. -/
noncomputable def wenzlWeight (r : ℕ) (Q : R) (mu : YoungDiagram) : R :=
  schurPrincipal r Q mu * Ring.inverse (levelBracket r Q ^ mu.cells.card)

/-- `wenzlWeight` and `wenzlWeightR` are definitionally equal over every commutative ring. -/
theorem wenzlWeight_eq_wenzlWeightR (r : ℕ) (Q : R) (mu : YoungDiagram) :
    wenzlWeight r Q mu = wenzlWeightR r Q mu := rfl

theorem wenzlWeight_bot (r : ℕ) (Q : R) : wenzlWeight r Q (⊥ : YoungDiagram) = 1 := by
  simp [wenzlWeight, schurPrincipal, nPart]

/-- **Above `r` rows the normalised weight vanishes over any commutative ring** (no domain
hypothesis needed): cell `(r, 0)` contributes the factor `1 - Q^{r + (-r)} = 1 - 1 = 0`. -/
theorem wenzlWeight_eq_zero_of_lt_colLen (Q : R) {mu : YoungDiagram} (h : r < mu.colLen 0) :
    wenzlWeight r Q mu = 0 := by
  have hmem : (r, 0) ∈ mu.cells := (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_colLen.mpr h)
  have hsch : schurPrincipal r Q mu = 0 := by
    unfold schurPrincipal
    rw [Finset.prod_eq_zero hmem]
    · exact mul_zero _
    · have hc : (r : ℤ) + content (r, 0) = 0 := by unfold content; omega
      rw [hc, show (0 : ℤ) = ((0 : ℕ) : ℤ) from rfl, QOU.QInteger.ringZpow_natCast, pow_zero,
        sub_self, zero_mul]
  rw [wenzlWeight, hsch, zero_mul]

/-- **The vanishing criterion at a general level.**

`w_μ^{(r)}(Q) = 0 ⟺ μ has more than `r` rows.`

At `r = 2` this is the Temperley–Lieb row cap; at general `r` it is the `SU(r)` level-`r` cap, and
it is the reason the level-`r` trace factors through the quotient by the `≥ (r+1)`-row blocks. -/
theorem wenzlWeight_eq_zero_iff [IsDomain R] {Q : R} (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (hbr : IsUnit (levelBracket r Q))
    (mu : YoungDiagram) :
    wenzlWeight r Q mu = 0 ↔ r < mu.colLen 0 := by
  have hden : Ring.inverse (levelBracket r Q ^ mu.cells.card) ≠ 0 :=
    (hbr.pow _).ringInverse.ne_zero
  rw [wenzlWeight, mul_eq_zero]
  simp only [hden, or_false]
  exact schurPrincipal_eq_zero_iff hQ0 (ringZpow_ne_one_of_isUnit_one_sub_pow hQ0 hgen) hgen r mu

/-- The surviving side, stated positively: at most `r` rows ⇒ nonzero weight. -/
theorem wenzlWeight_ne_zero_of_le_rows [IsDomain R] {Q : R} (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (hbr : IsUnit (levelBracket r Q))
    (mu : YoungDiagram) (h : mu.colLen 0 ≤ r) : wenzlWeight r Q mu ≠ 0 := by
  rw [Ne, wenzlWeight_eq_zero_iff hQ0 hgen hbr]
  omega

/-! ## Wenzl's Markov parameter at level `r` -/

/-- **Wenzl's level-`r` Markov parameter, in bracket form.**

`z_W = Q^r(1−Q)(1−Q^r)⁻¹ = Q^r · [r]_Q⁻¹`. -/
theorem wenzlMarkovParam_eq (r : ℕ) (Q : R) (_hbr : IsUnit (levelBracket r Q))
    (hQ1 : IsUnit ((1 : R) - Q)) :
    Q ^ r * (1 - Q) * Ring.inverse (1 - Q ^ r) = Q ^ r * Ring.inverse (levelBracket r Q) := by
  rw [one_sub_pow_eq_mul_levelBracket r Q, Ring.mul_inverse_rev]
  have e1 := Ring.mul_inverse_cancel _ hQ1
  linear_combination Q ^ r * Ring.inverse (levelBracket r Q) * e1

/-! ## Recovering the level from the parameter -/

/-- Wenzl's parameter relation holds at `z_W = Q^r · [r]_Q⁻¹`, in the denominator-cleared form
`QBeta.WenzlWeight.level_unique_of_markovParameter` consumes. -/
theorem wenzlMarkovParam_spec {Q : R} {r : ℕ} (hbr : IsUnit (levelBracket r Q)) :
    Q ^ r * Ring.inverse (levelBracket r Q) * (1 - Q ^ r) = Q ^ r * (1 - Q) := by
  rw [one_sub_pow_eq_mul_levelBracket r Q]
  calc Q ^ r * Ring.inverse (levelBracket r Q) * ((1 - Q) * levelBracket r Q)
      = Q ^ r * (1 - Q) * (Ring.inverse (levelBracket r Q) * levelBracket r Q) := by ring
    _ = Q ^ r * (1 - Q) := by rw [Ring.inverse_mul_cancel _ hbr, mul_one]

/-- **Equal level-`r` Markov parameters force equal levels.**

The `q` of `z_r = Q^r · (q·[r]_Q)⁻¹` is the Hecke-normalisation shift; clearing it lands on Wenzl's
`Q^r · [r]_Q⁻¹`, where `level_unique_of_markovParameter` applies. -/
theorem level_unique_of_wenzlMarkovParam_eq [IsDomain R] {q : R} (hq0 : IsUnit q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - (q ^ 2 : R) ^ n)) {r s : ℕ} (hr : r ≠ 0) (hs : s ≠ 0)
    (h : (q ^ 2) ^ r * Ring.inverse (q * levelBracket r (q ^ 2))
        = (q ^ 2) ^ s * Ring.inverse (q * levelBracket s (q ^ 2))) : r = s := by
  have hbr : IsUnit (levelBracket r (q ^ 2)) := isUnit_levelBracket_of_gen hgen hr
  have hbs : IsUnit (levelBracket s (q ^ 2)) := isUnit_levelBracket_of_gen hgen hs
  have key : (q ^ 2) ^ r * Ring.inverse (levelBracket r (q ^ 2))
      = (q ^ 2) ^ s * Ring.inverse (levelBracket s (q ^ 2)) := by
    have h2 := congrArg (fun x : R => x * q) h
    beta_reduce at h2
    rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev] at h2
    have eqq := Ring.inverse_mul_cancel q hq0
    linear_combination h2
      - ((q ^ 2) ^ r * Ring.inverse (levelBracket r (q ^ 2))) * eqq
      + ((q ^ 2) ^ s * Ring.inverse (levelBracket s (q ^ 2))) * eqq
  refine QOU.QBeta.WenzlWeight.level_unique_of_markovParameter (hq0.pow 2)
    (ringZpow_ne_one_of_isUnit_one_sub_pow (hq0.pow 2) hgen)
    (wenzlMarkovParam_spec hbr) ?_
  rw [key]
  exact wenzlMarkovParam_spec hbs

/-! ## Conservativity: at `r = 2`, `Q = q²` this is the convention-D object -/

/-- **The level-2 weight is the convention-D Ocneanu weight**, on the nose.

`wenzlWeight 2 (q²) μ = ocneanuWeight q (q³ · (q²+1)⁻¹) μ` — so every general-`r` statement above
specialises back to a statement about the weight the merged convention-D chain works with. -/
theorem wenzlWeight_two_eq_ocneanuWeight (q : R) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (mu : YoungDiagram) :
    wenzlWeight 2 (q ^ 2) mu = ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) mu := by
  have hbr := ocneanuWeight_conventionD_eq_schurPrincipal q hq hq21 mu
  rw [hbr, wenzlWeight, levelBracket_two, add_comm (1 : R) (q ^ 2)]

/-- **The level-2 Markov parameter is `q · z_D`.**

The factor `q` is the Hecke-normalisation shift between `g² = (Q−1)g + Q` and `σ² = (q − q⁻¹)σ + 1`,
under which `σ = g/q` and `Q = q²` — the same shift `wenzlLevel_conventionD` inverts through. -/
theorem wenzlMarkovParam_conventionD (q : R) :
    (q ^ 2) ^ 2 * Ring.inverse (levelBracket 2 (q ^ 2))
      = q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) := by
  rw [levelBracket_two, add_comm (1 : R) (q ^ 2)]
  ring

/-- The level-2 bracket is a unit under the hypothesis the convention-D chain already carries. -/
theorem isUnit_levelBracket_two {q : R} (hq21 : IsUnit (q ^ 2 + 1)) :
    IsUnit (levelBracket 2 (q ^ 2)) := by
  rw [levelBracket_two, add_comm]
  exact hq21

/-- The level-2 bracket is nonzero under the hypothesis the convention-D chain already carries. -/
theorem levelBracket_two_ne_zero {q : R} (hq21 : q ^ 2 + 1 ≠ 0) :
    levelBracket 2 (q ^ 2) ≠ 0 := by
  rw [levelBracket_two, add_comm]
  exact hq21


/-! ## Ring forms of the field facts (bean `qou-xlwq`)

The same statements over a commutative ring, with `Ring.inverse` and an `IsUnit` hypothesis on the
level bracket in place of `≠ 0`. The field versions above are kept. -/

section RingForm

variable {S : Type*} [CommRing S]

/-- Ring form of `wenzlMarkovParam_spec`: `z_W = Q^r · [r]_Q⁻¹` satisfies
`z_W (1 − Q^r) = Q^r (1 − Q)` whenever the bracket is a unit. -/
theorem wenzlMarkovParam_specR {Q : S} {r : ℕ} (hbr : IsUnit (levelBracket r Q)) :
    Q ^ r * Ring.inverse (levelBracket r Q) * (1 - Q ^ r) = Q ^ r * (1 - Q) := by
  rw [one_sub_pow_eq_mul_levelBracket r Q]
  calc Q ^ r * Ring.inverse (levelBracket r Q) * ((1 - Q) * levelBracket r Q)
      = Q ^ r * (1 - Q) * (Ring.inverse (levelBracket r Q) * levelBracket r Q) := by ring
    _ = Q ^ r * (1 - Q) := by rw [Ring.inverse_mul_cancel _ hbr, mul_one]

end RingForm

end QOU.SchurWeyl

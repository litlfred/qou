/-
# The all-`n` Temperley–Lieb weight-vanishing lemma

`y_λ = 0 ⟺ λ has ≥ 3 rows`, at the convention-D Markov parameter
`z_D = q³/(q²+1)`.

This is the statement PR #5207 named as the step that upgrades the
Temperley–Lieb identification from **measured** (`radical = ⟨E⁽³⁾⟩` as ideals
at `n = 3, 4, 5, 6`, coranks `1, 10, 78, 588 = n! − Catalan(n)`) to **proved
for all `n`**.

## What is proved here, and what is cited

The argument has two halves, and only the first is an external input.

* **Cited** — Wenzl's theorem that the Ocneanu/Markov trace weights on `H_n(Q)` at Markov
  parameter `z_W = Q^r(1−Q)/(1−Q^r)` are the principal specialisations
  `s_λ(1, Q, …, Q^{r−1})`, normalised so that `Σ_λ f^λ y_λ = tr(1) = 1`.  See `-- Ref:` on
  `schurPrincipal`.  It is no longer an external input: it is proved in
  `SchurWeyl.WenzlMarkovTraceInstance` and `SchurWeyl.JimboGLWeyl` (section *The weights
  themselves* below).  The class `IsOcneanuWeightSystem` that carried it as a hypothesis was
  deleted on 2026-11-15 (bean `qou-gld2`).

* **Proved here, sorry-free, for all `n` and all `λ`** — everything else:

  1. `wenzlLevel_conventionD` : convention D *is* Wenzl level `r = 2`. The
     level is recovered from the Markov parameter by
     `Q^r = q·z/(1 − Q + q·z)`; at `z = z_D` and `Q = q²` this is `q⁴ = Q²`.
     An algebraic identity, so it is proved rather than cited.
  2. `schurPrincipal_eq_zero_iff` : the level-`r` principal specialisation
     vanishes **iff** `λ` has more than `r` rows. General `r`, general `λ`.
  3. `conventionD_weight_eq_zero_iff` / `conventionD_weight_eq_zero_iff_rowLens`
     : the `r = 2` corollary — `y_λ = 0 ⟺ λ has ≥ 3 rows` — at the level of
     the normalised weight.

The mechanism is a single cell. The numerator of the hook-content product
carries a factor `1 − Q^{r + c(x)}` per cell `x`, and `r + c(x) = 0` exactly
when `c(x) = −r`. A cell of content `−r` is `(r, 0)` — the first cell of row
`r + 1` — and a Young diagram contains it precisely when it has more than `r`
rows. At `r = 2` that cell is `(2, 0)`, of content `−2`, and "more than 2
rows" is "at least 3 rows": the Temperley–Lieb row cap.

## Cross-check

`computations/probes/wenzl_level_two_vanishing.py` verifies, exactly over
`ℚ(q)`, that the formula stated here reproduces PR #5185's `n = 3` triple
`(q⁴+1)/(q²+1)²`, `q²/(q²+1)²`, `0`; the two-row closed form
`TemperleyLiebTower.yw = [n−2k+1]_q/[2]_q^n` for all `λ` at `n = 2 … 7`; the
vanishing set for `n = 1 … 8`; and PR #5207's coranks `1, 10, 78, 588`.

## Base ring

Generic `[CommRing R]` throughout (with explicit `IsUnit` hypotheses) — no ordering, no `ℝ`, no archimedean
construct (AGENTS.md §7c). The only hypothesis on `Q` is that it is not a
root of unity, which is exactly the genericity under which the Hecke algebra
is semisimple and the weights are defined.
-/
import Mathlib.Combinatorics.Young.YoungDiagram
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.RingZpow

namespace QOU.QBeta.WenzlWeight

open Finset

/-! ## Cell statistics -/

/-- The **content** of a cell, `c(i, j) = j − i`, as an integer (cells are
0-indexed, matching `YoungDiagram`). Contents in the first column are
`0, −1, −2, …`, so a cell of content `−r` exists exactly when the diagram has
more than `r` rows — the fact the whole file turns on. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def content (x : ℕ × ℕ) : ℤ := (x.2 : ℤ) - (x.1 : ℤ)

/-- The **hook length** `h(i, j) = arm + leg + 1` of a cell of `μ`. Matches
`computations/markov/markov_weights_symbolic.hooks_and_contents`. -/
def hook (μ : YoungDiagram) (x : ℕ × ℕ) : ℕ :=
  (μ.rowLen x.1 - x.2) + (μ.colLen x.2 - x.1) - 1

/-- `n(λ) = Σ_i (i−1)·λ_i`, i.e. the sum of the 0-indexed row indices over the
cells. Matches `markov_weights_symbolic.n_partition`. -/
def nPart (μ : YoungDiagram) : ℕ := ∑ x ∈ μ.cells, x.1

/-- Every cell of a diagram has hook length at least `1`: its arm and its leg
are each at least `0`, and the `+1` counts the cell itself. -/
theorem one_le_hook {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    1 ≤ hook μ x := by
  have hx' : (x.1, x.2) ∈ μ := by simpa using (YoungDiagram.mem_cells x).mp hx
  have hrow : x.2 < μ.rowLen x.1 := YoungDiagram.mem_iff_lt_rowLen.mp hx'
  have hcol : x.1 < μ.colLen x.2 := YoungDiagram.mem_iff_lt_colLen.mp hx'
  unfold hook
  omega

/-! ## The Wenzl hook–content weight -/

section RingForm

variable {R : Type*} [CommRing R]

/-- The **level-`r` principal specialisation** of the Schur function, in the
hook-content product form used throughout the corpus:

`s_λ(1, Q, …, Q^{r−1}) = Q^{n(λ)} · ∏_{x ∈ λ} (1 − Q^{r + c(x)}) / (1 − Q^{h(x)})`

This is `markov_weights_symbolic.schur_principal_symbolic` and
`schur_principal_mpmath._schur_principal_with`, transcribed verbatim.

Wenzl's theorem — the external input, and the only one — is that these *are*
the Ocneanu/Markov trace weights on `H_n(Q)` at Markov parameter
`z_W = Q^r(1−Q)/(1−Q^r)`, up to the normalisation `Σ_λ f^λ y_λ = 1`.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
   Wenzl, "Hecke algebras of type $A_n$ and subfactors", Invent. Math. 92
   (1988) 349–383 — the source of the weight formula.
-- Ref: [orellana1998] https://arxiv.org/abs/math/9806163
   Orellana, "Weights of Markov Traces on Hecke Algebras", p. 17, restates
   Wenzl's type-A result in exactly this form: *"In [W1] Wenzl showed that
   the weights of the Markov trace (with parameter `z = q^r(1−q)/(1−q^r)`)
   on the Hecke algebra of type A are given by the symmetric Schur functions
   `s_{λ,r}(q)`."* **Caution:** Orellana's "type D" is the *Coxeter* type
   `D_n` and has nothing to do with this repo's trace convention D. Only the
   type-A statement above is used. -/
noncomputable def schurPrincipal (r : ℕ) (Q : R) (μ : YoungDiagram) : R :=
  Q ^ nPart μ * ∏ x ∈ μ.cells,
    (1 - QOU.QInteger.ringZpow Q ((r : ℤ) + content x)) * Ring.inverse (1 - Q ^ hook μ x)


/-- A cell of `μ` of content `−r` forces `μ` to contain `(r, 0)`, hence to have
more than `r` rows. -/
theorem colLen_gt_of_content_eq_neg {μ : YoungDiagram} {x : ℕ × ℕ} {r : ℕ}
    (hx : x ∈ μ.cells) (hc : (r : ℤ) + content x = 0) : r < μ.colLen 0 := by
  have hx' : (x.1, x.2) ∈ μ := by simpa using (YoungDiagram.mem_cells x).mp hx
  have hxr : x.1 = x.2 + r := by
    unfold content at hc
    omega
  have : (r, 0) ∈ μ := μ.up_left_mem (by omega) (Nat.zero_le _) hx'
  exact YoungDiagram.mem_iff_lt_colLen.mp this

/-- Wenzl's parameter relation, solved for `Q^r`: `Q^r(1 − Q + z) = z`.

Pure algebra — no hypothesis at all, not even `Q ≠ 0`. This is the inversion
`Q^r = z/(1 − Q + z)` quoted in the file header, in the form that avoids
dividing. -/
theorem pow_level_mul_eq_of_markovParameter {Q z : R} {r : ℕ}
    (h : z * (1 - Q ^ r) = Q ^ r * (1 - Q)) :
    Q ^ r * (1 - Q + z) = z := by linear_combination -h

/-- **Golden constraint forced by `z_W = Q/(Q+1)` (`qou-niah`).**
If `z * (Q + 1) = Q` and `z` satisfies Wenzl's level-`r` relation
`z * (1 - Q^r) = Q^r * (1 - Q)`, then `Q^r * (1 + Q - Q^2) = Q`. -/
theorem pow_level_mul_golden_of_inv_two_bracket {Q z : R} {r : ℕ}
    (hz : z * (Q + 1) = Q)
    (h : z * (1 - Q ^ r) = Q ^ r * (1 - Q)) :
    Q ^ r * (1 + Q - Q ^ 2) = Q := by
  have hstep : Q ^ r * (1 + Q - Q ^ 2) - Q =
      (Q + 1) * (Q ^ r * (1 - Q) - z * (1 - Q ^ r))
        + (1 - Q ^ r) * (z * (Q + 1) - Q) := by ring
  have h1 : Q ^ r * (1 - Q) - z * (1 - Q ^ r) = 0 := by linear_combination -h
  have h2 : z * (Q + 1) - Q = 0 := by linear_combination hz
  linear_combination hstep + (Q + 1) * h1 + (1 - Q ^ r) * h2

/-- **All-`r` exclusion of `1/[2]_q` from the Wenzl level family (`qou-niah`).**
In any strict ordered field, whenever `0 < Q` and `1 + Q < Q²` (e.g. `Q = 2`),
`Q^r (1 + Q - Q²) ≤ 0 < Q` for every `r : ℕ`, so `z_W = Q/(Q+1)` satisfies
Wenzl's parameter relation at **no** integer level `r`. -/
theorem inv_two_bracket_no_wenzl_level_of_sq_gt_add_one
    [LinearOrder R] [IsStrictOrderedRing R]
    {Q z : R} (hQpos : 0 < Q) (hgt : 1 + Q < Q ^ 2) (hz : z * (Q + 1) = Q)
    (r : ℕ) :
    z * (1 - Q ^ r) ≠ Q ^ r * (1 - Q) := by
  intro h
  have hgold := pow_level_mul_golden_of_inv_two_bracket hz h
  have hpow : 0 < Q ^ r := pow_pos hQpos r
  have hneg : 1 + Q - Q ^ 2 < 0 := sub_neg.mpr hgt
  have hlhs : Q ^ r * (1 + Q - Q ^ 2) < 0 := mul_neg_of_pos_of_neg hpow hneg
  linarith

/-- **Convention D is Wenzl level `r = 2`, over a commutative ring.** The ring form of
`wenzlLevel_conventionD`, with `q² + 1` a unit and division through `Ring.inverse`. -/
theorem wenzlLevel_conventionD_ring (q : R) (hq2 : IsUnit (q ^ 2 + 1)) :
    q * (q ^ 3 * Ring.inverse (q ^ 2 + 1))
        * Ring.inverse (1 - q ^ 2 + q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
      = (q ^ 2) ^ 2 := by
  have hv : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  have hden : 1 - q ^ 2 + q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) = Ring.inverse (q ^ 2 + 1) := by
    linear_combination (q ^ 2 - 1) * hv
  have hr2 : Ring.inverse (q ^ 2 + 1) * Ring.inverse (Ring.inverse (q ^ 2 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ hq2.ringInverse
  rw [hden]
  linear_combination q ^ 4 * hr2

end RingForm

section DomainForm

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **The vanishing criterion over a domain.** The ring form of `schurPrincipal_eq_zero_iff`:
`Q` a unit that is not a root of unity (in `ringZpow` exponents), with the hook denominators
`1 − Qⁱ` units. -/
theorem schurPrincipal_eq_zero_iff_ring {Q : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hhook : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (r : ℕ) (μ : YoungDiagram) :
    schurPrincipal r Q μ = 0 ↔ r < μ.colLen 0 := by
  have hpow : Q ^ nPart μ ≠ 0 := (hQ0.pow _).ne_zero
  have hden : ∀ x ∈ μ.cells, Ring.inverse (1 - Q ^ hook μ x) ≠ 0 := fun x hx =>
    (hhook _ (one_le_hook hx)).ringInverse.ne_zero
  constructor
  · intro h
    unfold schurPrincipal at h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h hpow
    obtain ⟨x, hx, hfac⟩ := Finset.prod_eq_zero_iff.mp h
    rcases mul_eq_zero.mp hfac with hnum | hbad
    · have hone : QOU.QInteger.ringZpow Q ((r : ℤ) + content x) = 1 := (sub_eq_zero.mp hnum).symm
      by_contra hlt
      exact hlt (colLen_gt_of_content_eq_neg hx (by by_contra hk; exact hQ _ hk hone))
    · exact absurd hbad (hden x hx)
  · intro h
    have hmem : (r, 0) ∈ μ := YoungDiagram.mem_iff_lt_colLen.mpr h
    have hcell : ((r, 0) : ℕ × ℕ) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr hmem
    unfold schurPrincipal
    refine mul_eq_zero_of_right _ (Finset.prod_eq_zero hcell ?_)
    have : ((r : ℤ) + content ((r, 0) : ℕ × ℕ)) = 0 := by unfold content; simp
    rw [this, QOU.QInteger.ringZpow_zero, sub_self, zero_mul]

/-- **`Q^r` is determined by the Markov parameter, over a domain.** The ring form of
`level_unique_of_markovParameter`. -/
theorem level_unique_of_markovParameter_ring {Q z : R} {r s : ℕ} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hr : z * (1 - Q ^ r) = Q ^ r * (1 - Q))
    (hs : z * (1 - Q ^ s) = Q ^ s * (1 - Q)) : r = s := by
  have hQ1 : Q ≠ 1 := fun h => hQ 1 one_ne_zero (by
    rw [show (1 : ℤ) = ((1 : ℕ) : ℤ) from rfl, QOU.QInteger.ringZpow_natCast, h, one_pow])
  have hne : 1 - Q + z ≠ 0 := by
    intro hz0
    have hzv : z = Q - 1 := by linear_combination hz0
    subst hzv
    exact hQ1 (by linear_combination hr)
  have hpow : Q ^ r = Q ^ s :=
    mul_right_cancel₀ hne ((pow_level_mul_eq_of_markovParameter hr).trans
      (pow_level_mul_eq_of_markovParameter hs).symm)
  have key : ∀ a b : ℕ, Q ^ (a + b) = Q ^ a → b = 0 := fun a b hab => by
    have hb : Q ^ b = 1 := mul_left_cancel₀ (hQ0.pow a).ne_zero (by rw [← pow_add, hab, mul_one])
    by_contra hb0
    exact hQ b (by exact_mod_cast hb0) (by rw [QOU.QInteger.ringZpow_natCast]; exact hb)
  rcases le_total s r with hsr | hrs
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hsr
    rw [key s t hpow, add_zero]
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hrs
    rw [key r t hpow.symm, add_zero]

/-- **Convention D pins the level to `r = 2`, over a domain.** The ring form of
`level_eq_two_of_conventionD`. -/
theorem level_eq_two_of_conventionD_ring {q z : R} {r : ℕ} (hq0 : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1))
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow (q ^ 2) k ≠ 1)
    (hz : z = q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
    (h : z * (1 - (q ^ 2) ^ r) = (q ^ 2) ^ r * (1 - q ^ 2)) : r = 2 := by
  subst hz
  have hv : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  refine level_unique_of_markovParameter_ring (hq0.pow 2) hQ h ?_
  linear_combination (-q ^ 4 * (q - 1) * (q + 1)) * hv

/-- **The `1/[2]_q` spelling is not at Wenzl level `r = 1` (`qou-niah`).** -/
theorem inv_two_bracket_not_wenzl_level_one {Q z : R}
    (hQ0 : Q ≠ 0) (hQ1 : Q ≠ 1) (hz : z * (Q + 1) = Q) :
    z * (1 - Q ^ 1) ≠ Q ^ 1 * (1 - Q) := by
  intro h
  have hgold := pow_level_mul_golden_of_inv_two_bracket hz h
  have hfac : Q * (Q - 1) * Q = 0 := by
    calc Q * (Q - 1) * Q = Q - Q ^ 1 * (1 + Q - Q ^ 2) := by ring
      _ = 0 := by linear_combination -hgold
  rcases mul_eq_zero.mp hfac with h12 | h3
  · rcases mul_eq_zero.mp h12 with h1 | h2
    · exact hQ0 h1
    · exact hQ1 (sub_eq_zero.mp h2)
  · exact hQ0 h3

/-- **The `1/[2]_q` spelling is not at Wenzl level `r = 2` (`qou-niah`).** -/
theorem inv_two_bracket_not_wenzl_level_two {Q z : R}
    (hQ0 : Q ≠ 0) (hQ1 : Q ≠ 1) (hQm1 : Q + 1 ≠ 0) (hz : z * (Q + 1) = Q) :
    z * (1 - Q ^ 2) ≠ Q ^ 2 * (1 - Q) := by
  intro h
  have hgold := pow_level_mul_golden_of_inv_two_bracket hz h
  have hfac : Q * (Q - 1) ^ 2 * (Q + 1) = 0 := by
    calc Q * (Q - 1) ^ 2 * (Q + 1) = Q - Q ^ 2 * (1 + Q - Q ^ 2) := by ring
      _ = 0 := by linear_combination -hgold
  rcases mul_eq_zero.mp hfac with h12 | h3
  · rcases mul_eq_zero.mp h12 with h1 | h2
    · exact hQ0 h1
    · exact hQ1 (sub_eq_zero.mp (eq_zero_of_pow_eq_zero h2))
  · exact hQm1 h3

end DomainForm

section RingInverseForm

variable {R : Type*} [CommRing R]

/-- Over any commutative ring with division matching `Ring.inverse`, `schurPrincipal` is the
displayed hook-content quotient (owner card 2026-12-04). -/
theorem schurPrincipal_def [Div R] (hdiv : ∀ a b : R, a / b = a * Ring.inverse b)
    (r : ℕ) (Q : R) (μ : YoungDiagram) :
    schurPrincipal r Q μ
      = Q ^ nPart μ * ∏ x ∈ μ.cells,
          (1 - QOU.QInteger.ringZpow Q ((r : ℤ) + content x)) / (1 - Q ^ hook μ x) := by
  simp only [schurPrincipal, hdiv]

/-- **Convention D is Wenzl level `r = 2`.**

Wenzl's parameter relation `z_W = Q^r(1−Q)/(1−Q^r)` inverts to
`Q^r = z_W/(1 − Q + z_W)`. Convention D sits at `Q = q²` and `z_W = q·z_D`
(the factor `q` is the Hecke-normalisation shift between
`g² = (Q−1)g + Q` and `σ² = (q − q⁻¹)σ + 1`, under which `σ = g/q` and
`Q = q²`). Substituting `z_D = q³·(q²+1)⁻¹` gives `Q^r = q⁴ = Q²`, so `r = 2`
on the nose — the SU(2) level, whose row cap is the Temperley–Lieb one.

Not cited: this is an algebraic identity in `q`, so it is proved. -/
theorem wenzlLevel_conventionD (q : R) (hq2 : IsUnit (q ^ 2 + 1)) :
    q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) *
        Ring.inverse (1 - q ^ 2 + q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
      = (q ^ 2) ^ 2 :=
  wenzlLevel_conventionD_ring q hq2

/-! ## The vanishing criterion -/

/-- **The vanishing criterion, for every `n`, every `λ` and every level `r`.**

The level-`r` principal specialisation vanishes exactly when `λ` has more than
`r` rows:

`s_λ(1, Q, …, Q^{r−1}) = 0 ⟺ ℓ(λ) > r`. -/
theorem schurPrincipal_eq_zero_iff [IsDomain R] {Q : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hden : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (r : ℕ) (μ : YoungDiagram) :
    schurPrincipal r Q μ = 0 ↔ r < μ.colLen 0 :=
  schurPrincipal_eq_zero_iff_ring hQ0 hQ hden r μ

/-! ## The Temperley–Lieb corollary -/

/-- **The all-`n` Temperley–Lieb weight-vanishing lemma, at the level of the
formula.**

At convention D — equivalently, by `wenzlLevel_conventionD`, at Wenzl level
`r = 2` — the normalised level-2 principal specialisation of `λ` vanishes
**iff** `λ` has at least three rows. `Z` is the normaliser `Σ_μ f^μ s_μ`
enforcing `Σ_λ f^λ y_λ = tr(1) = 1`; only `IsUnit Z` is used. -/
theorem conventionD_weight_eq_zero_iff [IsDomain R] {Q Z : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hden : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (hZ : IsUnit Z) (μ : YoungDiagram) :
    schurPrincipal 2 Q μ * Ring.inverse Z = 0 ↔ 2 < μ.colLen 0 := by
  have hZi : Ring.inverse Z ≠ 0 := by
    intro h
    have e := Ring.mul_inverse_cancel Z hZ
    rw [h, mul_zero] at e
    exact zero_ne_one e
  rw [mul_eq_zero]
  simp only [hZi, or_false]
  exact schurPrincipal_eq_zero_iff hQ0 hQ hden 2 μ

/-- The same statement with "at least three rows" spelled as the length of the
row-length list, which is how `λ`'s number of rows is usually written. -/
theorem conventionD_weight_eq_zero_iff_rowLens [IsDomain R] {Q Z : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hden : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (hZ : IsUnit Z) (μ : YoungDiagram) :
    schurPrincipal 2 Q μ * Ring.inverse Z = 0 ↔ 3 ≤ μ.rowLens.length := by
  rw [conventionD_weight_eq_zero_iff hQ0 hQ hden hZ, YoungDiagram.length_rowLens]
  omega

/-- The surviving side, stated positively: a diagram with at most two rows has
nonzero weight. -/
theorem conventionD_weight_ne_zero_of_two_rows [IsDomain R] {Q Z : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hden : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (hZ : IsUnit Z) (μ : YoungDiagram)
    (h : μ.rowLens.length ≤ 2) : schurPrincipal 2 Q μ * Ring.inverse Z ≠ 0 := by
  rw [Ne, conventionD_weight_eq_zero_iff_rowLens hQ0 hQ hden hZ]
  omega

/-! ## The hypothesis is satisfiable, and the criterion is not vacuous -/

/-- **The genericity hypothesis holds at every positive unit `Q ≠ 1`** over any strictly ordered
commutative ring `R`. -/
theorem not_root_of_unity_of_pos_ne_one [LinearOrder R]
    [IsStrictOrderedRing R] {Q : R} (hpos : 0 < Q) (hQ0 : IsUnit Q) (hne : Q ≠ 1) :
    ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1 := by
  have hpow : ∀ n : ℕ, 0 < n → Q ^ n ≠ 1 := fun n hn => by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (pow_lt_one₀ hpos.le hlt hn.ne').ne
    · exact (one_lt_pow₀ hgt hn.ne').ne'
  intro k hk hcon
  cases k with
  | ofNat n =>
    have hn : 0 < n := Nat.pos_of_ne_zero (fun h0 => hk (by simp [h0]))
    rw [Int.ofNat_eq_natCast, QOU.QInteger.ringZpow_natCast] at hcon
    exact hpow n hn hcon
  | negSucc n =>
    simp only [QOU.QInteger.ringZpow] at hcon
    rw [if_neg (by omega)] at hcon
    have htn : (-Int.negSucc n).toNat = n + 1 := rfl
    rw [htn] at hcon
    have hmul : Q ^ (n + 1) * Ring.inverse Q ^ (n + 1) = 1 := by
      rw [← mul_pow, Ring.mul_inverse_cancel Q hQ0, one_pow]
    rw [hcon, mul_one] at hmul
    exact hpow (n + 1) (Nat.succ_pos n) hmul

/-- `(1,1,1)` — three rows — has `colLen 0 = 3`. -/
theorem colLen_ofRowLens_one_one_one :
    (YoungDiagram.ofRowLens [1, 1, 1] (by decide)).colLen 0 = 3 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- `(2,1)` — two rows — has `colLen 0 = 2`. -/
theorem colLen_ofRowLens_two_one :
    (YoungDiagram.ofRowLens [2, 1] (by decide)).colLen 0 = 2 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- **The criterion discriminates.** At `n = 3` over `ℚ` with `Q = 2`, the
three-row diagram `(1³)` has weight zero and the two-row diagram `(2,1)` does
not. -/
theorem discriminates_at_n_three :
    schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) / 1 = 0
      ∧ schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [2, 1] (by decide)) / 1 ≠ 0 := by
  have hQ0 : IsUnit (2 : ℚ) := (by norm_num : (2 : ℚ) ≠ 0).isUnit
  have hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow (2 : ℚ) k ≠ 1 :=
    not_root_of_unity_of_pos_ne_one (by norm_num) hQ0 (by norm_num)
  have hden : ∀ i : ℕ, 0 < i → IsUnit (1 - (2 : ℚ) ^ i) := fun i hi =>
    (sub_ne_zero.mpr (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hi.ne').ne).isUnit
  simp only [div_eq_mul_inv, ← Ring.inverse_eq_inv']
  constructor
  · rw [conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_one_one_one]
    norm_num
  · rw [Ne, conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_two_one]
    norm_num

/-! ### Recovering the level from the Markov parameter (unconditional) -/

/-- **`Q^r` is determined by the Markov parameter, and hence so is `r`.** -/
theorem level_unique_of_markovParameter [IsDomain R] {Q z : R} {r s : ℕ} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hr : z * (1 - Q ^ r) = Q ^ r * (1 - Q))
    (hs : z * (1 - Q ^ s) = Q ^ s * (1 - Q)) : r = s :=
  level_unique_of_markovParameter_ring hQ0 hQ hr hs

/-- **Convention D pins the level to the integer `r = 2`.** -/
theorem level_eq_two_of_conventionD [IsDomain R] {q z : R} {r : ℕ} (hq0 : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1))
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow (q ^ 2) k ≠ 1)
    (hz : z = q * (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
    (h : z * (1 - (q ^ 2) ^ r) = (q ^ 2) ^ r * (1 - q ^ 2)) : r = 2 :=
  level_eq_two_of_conventionD_ring hq0 hq2 hQ hz h

/-! ### Conjugate-pair survival at level 2: `n = 2` vs `n = 6` (`qou-8zjc`) -/

/-- `(2)` — one row — has `colLen 0 = 1`. -/
theorem colLen_ofRowLens_two :
    (YoungDiagram.ofRowLens [2] (by decide)).colLen 0 = 1 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- `(1,1)` — two rows — has `colLen 0 = 2`. -/
theorem colLen_ofRowLens_one_one :
    (YoungDiagram.ofRowLens [1, 1] (by decide)).colLen 0 = 2 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- **At `n = 2`, both members of the conjugate pair `(2)` and `(1,1)` survive
Wenzl level 2 (`qou-8zjc`).** -/
theorem conjugate_pair_survives_at_n_two :
    schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [2] (by decide)) / 1 ≠ 0
      ∧ schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [1, 1] (by decide)) / 1 ≠ 0 := by
  have hQ0 : IsUnit (2 : ℚ) := (by norm_num : (2 : ℚ) ≠ 0).isUnit
  have hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow (2 : ℚ) k ≠ 1 :=
    not_root_of_unity_of_pos_ne_one (by norm_num) hQ0 (by norm_num)
  have hden : ∀ i : ℕ, 0 < i → IsUnit (1 - (2 : ℚ) ^ i) := fun i hi =>
    (sub_ne_zero.mpr (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hi.ne').ne).isUnit
  simp only [div_eq_mul_inv, ← Ring.inverse_eq_inv']
  constructor
  · rw [Ne, conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_two]
    norm_num
  · rw [Ne, conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_one_one]
    norm_num

/-- **Pigeonhole on two-row partitions for `n ≥ 5` (`qou-8zjc`).**
Every two-row partition `r₀ + r₁ = n` (`r₁ ≤ r₀`) of `n ≥ 5` has first row
`r₀ ≥ 3`, so its conjugate has at least `3` rows. -/
theorem three_le_first_row_of_two_rows_of_five_le {r₀ r₁ n : ℕ}
    (hsum : r₀ + r₁ = n) (hord : r₁ ≤ r₀) (hn : 5 ≤ n) : 3 ≤ r₀ := by
  omega

/-- **General conjugate-annihilation lemma at level 2 (`qou-8zjc`).**
Whenever `μ.transpose` has at least `3` rows (`2 < μ.transpose.colLen 0`), its
convention-D weight vanishes, so `(μ, μ.transpose)` cannot survive as a live
conjugate pair. -/
theorem conjugate_weight_eq_zero_of_two_lt_colLen_transpose [IsDomain R]
    {Q Z : R} (hQ0 : IsUnit Q)
    (hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow Q k ≠ 1)
    (hden : ∀ i : ℕ, 0 < i → IsUnit (1 - Q ^ i)) (hZ : IsUnit Z)
    (μ : YoungDiagram) (ht : 2 < μ.transpose.colLen 0) :
    schurPrincipal 2 Q μ.transpose * Ring.inverse Z = 0 :=
  (conventionD_weight_eq_zero_iff hQ0 hQ hden hZ μ.transpose).mpr ht

/-- `(3,3)` — the minimal-width two-row diagram at `n = 6` — has `colLen 0 = 2`. -/
theorem colLen_ofRowLens_three_three :
    (YoungDiagram.ofRowLens [3, 3] (by decide)).colLen 0 = 2 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- `(2,2,2)` — the conjugate of `(3,3)` at `n = 6` — has `colLen 0 = 3`. -/
theorem colLen_ofRowLens_two_two_two :
    (YoungDiagram.ofRowLens [2, 2, 2] (by decide)).colLen 0 = 3 := by
  rw [← YoungDiagram.length_rowLens,
    YoungDiagram.rowLens_ofRowLens_eq_self (by decide)]
  rfl

/-- **At `n = 6`, the rectangular two-row survivor `(3,3)` carries non-zero
weight while its conjugate `(2,2,2)` is annihilated (`qou-8zjc`).** -/
theorem n_six_three_three_survives_but_conjugate_dies :
    schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [3, 3] (by decide)) / 1 ≠ 0
      ∧ schurPrincipal 2 (2 : ℚ) (YoungDiagram.ofRowLens [2, 2, 2] (by decide)) / 1 = 0 := by
  have hQ0 : IsUnit (2 : ℚ) := (by norm_num : (2 : ℚ) ≠ 0).isUnit
  have hQ : ∀ k : ℤ, k ≠ 0 → QOU.QInteger.ringZpow (2 : ℚ) k ≠ 1 :=
    not_root_of_unity_of_pos_ne_one (by norm_num) hQ0 (by norm_num)
  have hden : ∀ i : ℕ, 0 < i → IsUnit (1 - (2 : ℚ) ^ i) := fun i hi =>
    (sub_ne_zero.mpr (one_lt_pow₀ (by norm_num : (1 : ℚ) < 2) hi.ne').ne).isUnit
  simp only [div_eq_mul_inv, ← Ring.inverse_eq_inv']
  constructor
  · rw [Ne, conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_three_three]
    norm_num
  · rw [conventionD_weight_eq_zero_iff hQ0 hQ hden isUnit_one,
      colLen_ofRowLens_two_two_two]
    norm_num

end RingInverseForm

end QOU.QBeta.WenzlWeight

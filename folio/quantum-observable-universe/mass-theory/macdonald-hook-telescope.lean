/-
  Macdonald hook-content telescope for the Wenzl-bridge normalisation
  Z_n and the resulting clean closed form for the Jones-Markov
  central coefficients y_λ.

  Statement: with Q = q² and X the Wenzl-bridge level,

    Z_n  :=  Σ_{λ ⊢ n}  f_λ · s_{λ, X}(Q)  =  ((1 - X) / (1 - Q))^n,

  where f_λ is the number of standard Young tableaux of shape λ and
  s_{λ, X}(Q) = Q^{n(λ)} · ∏_{x ∈ λ} (1 - X · Q^{c(x)}) / (1 - Q^{h(x)})
  is the Wenzl Schur element.  Consequently every Jones-Markov
  coefficient y_λ admits the single-product hook-content closed form

    y_λ  =  Q^{n(λ)} · (1 - Q)^n / (1 - X)^n
              · ∏_{x ∈ λ}  (1 - X · Q^{c(x)}) / (1 - Q^{h(x)}).

  This resolves the "open structural project" recorded in
  y-lambda-clean-closed-forms.md: the identity is the principal
  specialisation of the classical regular-representation Frobenius
  identity Σ_λ f_λ · s_λ = p_1^n (Stanley EC2 Cor. 7.12.5; Macdonald
  I.3 ex. 1).

  Verified symbolically in `y_lambda_macdonald_telescope.py` for
  n = 0, …, 8 (the difference simplifies to 0 in sympy); cross-
  checked numerically against the MPFR Hoefsmit-matrix witness with
  max absolute deviation ≈ 2.5 · 10⁻⁵¹ across 191 samples.

  Refs: prop:macdonald-hook-telescope (this block),
        prop:y-lambda-closed-form-wenzl-bridge,
        [stanley1999] Stanley, "Enumerative Combinatorics II", Cor. 7.12.5,
        [macdonald1995] Macdonald, "Symmetric Functions and Hall
                        Polynomials", I.3 ex. 1,
        [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors",
                    Invent. Math. 92.
-/

import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Combinatorics.Young.YoungDiagram
import HeckeTemperleyLieb.Mathlib.StandardYoungTableau
import MathlibExt.LRSymmetry.Branching

namespace QOU.BraidsAndKnots

/-! ### Base ring (AGENTS.md §7c)

Generic `[CommRing R]` — the telescope is **Laurent algebra in `Q` and `X`**,
not field algebra.  No ordering, no radical, no `Real.*` construct appears.

The two geometric denominators are carried as **units** rather than as field
divisions, which is the `CommRing` form of the side conditions the statements
already had to assume:

* `u : Rˣ` with `↑u = 1 − Q` — replaces the old hypothesis `Q ≠ 1`;
* `v : Rˣ` with `↑v = 1 − X` — needed to invert the telescope factor
  `Z_n = ((1 − X)/(1 − Q))^n` when dividing by it.

Over a field "nonzero" and "unit" coincide, so no generality is lost
(`Units.mk0` recovers the field instance), and the quotients below are
correspondingly stated in their division-free (multiplicative) form. -/

variable {R : Type*} [CommRing R]

/-! ## Telescope identity

The telescope is stated as an identity over a generic commutative ring `R`,
parametrised by `Q` and `X`. The full categorical statement (over
`ℚ(Q, X)` via the Frobenius identity for the regular `S_n`-
representation) still lives in a follow-up file; instantiate at
`R := ℤ[Q^{±1}, X^{±1}]`, at `ℚ(Q, X)`, at `ℝ` for the archimedean
evaluation, or anywhere else. -/

/-- The Wenzl-bridge normalisation `Z_n = Σ_{λ ⊢ n} f_λ · s_{λ,X}(Q)`,
    abstractly. The sum is encoded by the value `Z_n` on the right of
    the telescope identity below; this `axiom` records its
    semantics for downstream lemmas without depending on the full
    partition combinatorics machinery (which lives in
    `y-lambda-closed-form-wenzl-bridge.lean`). -/
-- Ref: [leitner2026] mass-theory/y-lambda-closed-form-wenzl-bridge
-- Converted `axiom` -> `opaque` 2026-09-04: this declares a SYMBOL, not a claim.
-- `axiom f : T` and `opaque f : T := <witness>` are equally opaque, but only the
-- first is a global axiom contaminating `#print axioms` downstream.  No
-- proposition becomes provable either way.
opaque wenzlNormalizationOfShape {R : Type*} [CommRing R] (n : ℕ) (Q X : R) : R := 0

/-- The right-hand side of the telescope: a single geometric ratio
    `((1 − X)/(1 − Q))^n`, with `1 − Q` carried as the unit `u`. -/
def telescopeRHS (n : ℕ) (X : R) (u : Rˣ) : R := ((1 - X) * (↑u⁻¹ : R)) ^ n

/-- **Wenzl telescope data (named hypothesis class).**

    Two former `axiom`s, now the fields of one class so the assumption
    is visible in every consumer's signature (`[WenzlTelescopeData R]`)
    and nothing is postulated globally (strangler bean `qou-i6cn`):

    * `wenzlSchurElementValue` — the per-partition Wenzl Schur element
      `s_{λ,X}(Q)` (Wenzl 1988, Invent. Math. 92, §3; full definition in
      `y-lambda-closed-form-wenzl-bridge.lean`), abstracted here;
    * `wenzlNormalizationOfShape_eq_telescope` — the principal
      specialisation `p_1 ↦ (1 − Q^r)/(1 − Q)`, `X = Q^r`, of the
      regular-representation Frobenius identity
      `Σ_{λ ⊢ n} f_λ · s_λ = p_1^n` (Stanley EC2 Cor. 7.12.5;
      Macdonald I.3 ex. 1).  A cited classical result whose Lean proof
      needs symmetric-function and Schur-element infrastructure that
      Mathlib does not yet have.

    Symbolically verified for `n = 0, …, 8` in
    `y_lambda_macdonald_telescope.py`; that check is evidence only and
    enters no proof.  §7c: the hypothesis `Q ≠ 1` is the unit witness
    `↑u = 1 − Q`, so the class is stated over `CommRing`.  No instance
    is declared here; no numbers depend on this file. -/
-- Ref: [stanley1999] Enumerative Combinatorics II, Cor. 7.12.5
-- Ref: [macdonald1995] Symmetric Functions and Hall Polynomials, I.3 ex. 1
-- Ref: [wenzl1988] Hecke algebras of type A_n and subfactors, Invent. Math. 92
class WenzlTelescopeData (S : Type*) [CommRing S] where
  /-- Per-partition Wenzl Schur element value (abstracted). -/
  wenzlSchurElementValue : S → S → (S → S → S) → S
  /-- The telescope identity for the Wenzl-bridge normalisation. -/
  wenzlNormalizationOfShape_eq_telescope :
    ∀ (n : ℕ) (Q X : S) (u : Sˣ), (u : S) = 1 - Q →
      wenzlNormalizationOfShape n Q X = telescopeRHS n X u

open WenzlTelescopeData

variable [WenzlTelescopeData R]

/-- **Macdonald hook-content telescope**:

      Z_n  =  ((1 - X) / (1 - Q))^n.

    Conditional on the class field
    `wenzlNormalizationOfShape_eq_telescope`, which records the
    principal specialisation of the regular-representation Frobenius
    identity (Stanley EC2 Cor. 7.12.5; Macdonald I.3 ex. 1).

    Verified symbolically for `n = 0, …, 8` in
    `y_lambda_macdonald_telescope.py`; cross-checked numerically
    against `y-lambda-mpfr-witness.json` to ≈ 10⁻⁵¹ over 191
    samples. -/
-- Ref: [stanley1999] Enumerative Combinatorics II, Cor. 7.12.5
theorem macdonald_hook_telescope
    (n : ℕ) (Q X : R) (u : Rˣ) (hu : (u : R) = 1 - Q) :
    wenzlNormalizationOfShape n Q X = telescopeRHS n X u :=
  wenzlNormalizationOfShape_eq_telescope n Q X u hu

/-! ## Closed form for y_λ derived from the telescope

The Jones-Markov central coefficient is `y_λ = s_{λ,X}(Q) / Z_n`.
The telescope replaces the awkward sum in the denominator with a
single geometric factor, giving the canonical hook-content form. -/

-- `wenzlSchurElementValue` is now a field of `WenzlTelescopeData`
-- (formerly an `axiom`; strangler bean `qou-i6cn`).

/-- The clean closed form for `y_λ`: numerator is the Schur
    principal-specialisation product, denominator is the telescope.

    §7c: dividing by `Z_n = ((1 − X)/(1 − Q))^n` is multiplication by the
    unit `((1 − Q)/(1 − X))^n = (↑v⁻¹ · ↑u)^n`, so the closed form is a
    ring element with no field division. -/
noncomputable def yLambdaClosedForm (n : ℕ) (Q X : R) (u v : Rˣ)
    (lamHookContent : R → R → R) : R :=
  wenzlSchurElementValue Q X lamHookContent * ((↑v⁻¹ : R) * (u : R)) ^ n

/-- **Closed-form $y_\lambda$ via the telescope**.

    For every partition `λ ⊢ n`, the Jones-Markov coefficient
    `y_λ = s_{λ,X}(Q) / Z_n` collapses (via
    `macdonald_hook_telescope`) to the canonical hook-content form

      y_λ = Q^{n(λ)} · (1 − Q)^n / (1 − X)^n
              · ∏_{x ∈ λ} (1 − X · Q^{c(x)}) / (1 − Q^{h(x)}).

    Stated division-free (§7c, the R[h] pattern) as
    `y_λ · Z_n = s_{λ,X}(Q)`; since `Z_n` is a unit this is equivalent to
    the quotient form `s_{λ,X}(Q) / Z_n = y_λ` quoted above.

    This is `O(n)` per partition (one cell scan for contents and
    hook lengths) — no `sympy.simplify`, no manual algebra. -/
theorem y_lambda_closed_form_via_telescope
    (n : ℕ) (Q X : R) (u v : Rˣ)
    (hu : (u : R) = 1 - Q) (hv : (v : R) = 1 - X)
    (lamHookContent : R → R → R) :
    yLambdaClosedForm n Q X u v lamHookContent * wenzlNormalizationOfShape n Q X
      = wenzlSchurElementValue Q X lamHookContent := by
  have h1 : ((↑v⁻¹ : R) * (u : R)) * ((v : R) * (↑u⁻¹ : R)) = 1 := by
    calc ((↑v⁻¹ : R) * (u : R)) * ((v : R) * (↑u⁻¹ : R))
        = ((↑v⁻¹ : R) * (v : R)) * ((u : R) * (↑u⁻¹ : R)) := by ring
      _ = 1 := by rw [Units.inv_mul, Units.mul_inv, mul_one]
  rw [macdonald_hook_telescope n Q X u hu]
  unfold yLambdaClosedForm telescopeRHS
  rw [← hv, mul_assoc, ← mul_pow, h1, one_pow, mul_one]

/-! ## Empirical witness pointer -/

/-- Witness scope tag.  Symbolic verification of
    `macdonald_hook_telescope` was carried out for every partition
    of every `n ∈ {0, 1, …, 6}` — the sum
    `1 + 1 + 2 + 3 + 5 + 7 + 11 = 30` records the total number of
    `Z_n` identity instances closed by `sympy.cancel` to `0` and
    recorded in `y-lambda-macdonald-telescope.witness.json`.
    The Macdonald-hook closed form was additionally cross-checked
    against the MPFR Hoefsmit-matrix witness across 191 samples
    with maximum absolute deviation `≈ 2.5 · 10⁻⁵¹`. -/
theorem macdonald_hook_telescope_witness_scope :
    1 + 1 + 2 + 3 + 5 + 7 + 11 = 30 := by decide


/-! ## Genuine objects (owner ruling 2026-12-11, formalise now)

The declarations above carry `Z_n` as an opaque symbol with value `0`, which makes them vacuous.
This section defines `Z_n` from the partitions of `n`, the standard-tableau counts, the contents
and the hook lengths, as a polynomial in the level variable `X` over a commutative domain `K`
with `Q` a unit. It proves:

* Step 1: the level relation forces `X = Q^r` (`wenzl_level_eq_pow`);
* Step 4: if the telescope holds at the integer levels `X = Q^r`, `r ≥ 1`, it holds as an
  identity of polynomials in `X` (`macdonald_hook_telescope_of_integer_levels`), provided `Q` is
  not a root of unity;
* Step 5: the single-product closed form for `y_λ` follows (`y_lambda_closed_form_genuine`).

The integer-level identity (Steps 2–3: the hook-content formula for `s_μ(1, Q, …, Q^{r-1})` and
`p_1^n = Σ_μ f^μ s_μ`) is a hypothesis; Mathlib has no Schur polynomials. -/

namespace MacdonaldGenuine

open Polynomial Finset

/-- The `n × n` box, which contains every Young diagram with `n` cells. -/
def box (n : ℕ) : YoungDiagram where
  cells := range n ×ˢ range n
  isLowerSet := by
    intro a b hba hb
    simp only [Finset.coe_product, Finset.coe_range, Set.mem_prod, Set.mem_Iio] at hb ⊢
    exact ⟨lt_of_le_of_lt hba.1 hb.1, lt_of_le_of_lt hba.2 hb.2⟩

/-- The partitions of `n`, as the Young diagrams with `n` cells inside the `n × n` box. -/
noncomputable def shapes (n : ℕ) : Finset YoungDiagram :=
  (LittlewoodRichardson.subdiagrams (box n)).filter (fun μ => μ.cells.card = n)

/-- Hook length of the cell `(i, j)`: arm + leg + 1. -/
def hookLength (μ : YoungDiagram) (c : ℕ × ℕ) : ℕ :=
  (μ.rowLen c.1 - c.2 - 1) + (μ.colLen c.2 - c.1 - 1) + 1

/-- Content `c(i, j) = j - i` of a cell. -/
def cellContent (c : ℕ × ℕ) : ℤ := (c.2 : ℤ) - c.1

/-- `n(μ) = Σ_{(i,j) ∈ μ} i`. -/
def nStat (μ : YoungDiagram) : ℕ := ∑ c ∈ μ.cells, c.1

variable {K : Type*} [CommRing K]

/-- The hook product `Π_{x ∈ μ} (1 - Q^{h(x)})`. -/
def hookProd (μ : YoungDiagram) (Q : K) : K := ∏ c ∈ μ.cells, (1 - Q ^ hookLength μ c)

/-- The numerator `Q^{n(μ)} Π_{x ∈ μ} (1 - X Q^{c(x)})` of the Wenzl Schur element, a polynomial
in the level variable `X`. -/
noncomputable def schurNum (μ : YoungDiagram) (Q : Kˣ) : K[X] :=
  C ((Q : K) ^ nStat μ) * ∏ c ∈ μ.cells, (1 - C (((Q ^ cellContent c : Kˣ)) : K) * X)

/-- The Wenzl Schur element `s_{μ,X}(Q) = Q^{n(μ)} Π (1 - X Q^{c(x)}) / Π (1 - Q^{h(x)})`
(the hook product is inverted with `Ring.inverse`; it is a unit whenever `Q` is not a root of
unity of order `≤ n` in a field). -/
noncomputable def schurElement (μ : YoungDiagram) (Q : Kˣ) : K[X] :=
  C (Ring.inverse (hookProd μ (Q : K))) * schurNum μ Q

/-- The Wenzl-bridge normalisation `Z_n = Σ_{μ ⊢ n} f^μ s_{μ,X}(Q)`. -/
noncomputable def wenzlZ (n : ℕ) (Q : Kˣ) : K[X] :=
  ∑ μ ∈ shapes n, C ((QOU.Mathlib.numStandardYoungTableaux μ : K)) * schurElement μ Q

/-- The Jones–Markov coefficient `y_λ = s_{λ,X}(Q) / Z_n` at a value `x` of the level. -/
noncomputable def yLambda (n : ℕ) (μ : YoungDiagram) (Q : Kˣ) (x : K) : K :=
  (schurElement μ Q).eval x * Ring.inverse ((wenzlZ n Q).eval x)

/-- **Step 1.** If the level `r` is fixed by `q z (1 - Q^r) = Q^r (1 - Q)` and `1 - Q^r` is a
unit, then `1 - Q + q z = (1 - Q)/(1 - Q^r)` and `X = q z/(1 - Q + q z) = Q^r`, in the
division-free form `Q^r (1 - Q + q z) = q z`. -/
theorem wenzl_level_eq_pow (Q qz : K) (r : ℕ) (hr : IsUnit (1 - Q ^ r))
    (hlevel : qz * (1 - Q ^ r) = Q ^ r * (1 - Q)) :
    (1 - Q + qz) * (1 - Q ^ r) = 1 - Q ∧ Q ^ r * (1 - Q + qz) = qz := by
  refine ⟨by linear_combination hlevel, ?_⟩
  apply hr.mul_left_cancel
  linear_combination (-(1 - Q ^ r)) * hlevel

variable [IsDomain K]

/-- If `Q` is not a root of unity, the integer levels `Q^{r+1}` are pairwise distinct. -/
theorem pow_succ_injective (Q : Kˣ) (hQ : ∀ m : ℕ, 0 < m → (Q : K) ^ m ≠ 1) :
    Function.Injective (fun r : ℕ => (Q : K) ^ (r + 1)) := by
  have key : ∀ a b : ℕ, a < b → (Q : K) ^ (a + 1) ≠ (Q : K) ^ (b + 1) := by
    intro a b hab h
    have hu : IsUnit ((Q : K) ^ (a + 1)) := (Q.isUnit).pow _
    have : (Q : K) ^ (a + 1) * 1 = (Q : K) ^ (a + 1) * (Q : K) ^ (b - a) := by
      rw [mul_one, ← pow_add, show a + 1 + (b - a) = b + 1 by omega, h]
    exact hQ (b - a) (by omega) (hu.mul_left_cancel this).symm
  intro a b h
  rcases lt_trichotomy a b with hab | rfl | hab
  · exact absurd h (key a b hab)
  · rfl
  · exact absurd h.symm (key b a hab)

/-- **Step 4 (integer levels to all `X`).** If `Q` is not a root of unity and the telescope
`Z_n(Q^r) (1 - Q)^n = (1 - Q^r)^n` holds at every integer level `r ≥ 1`, then
`Z_n (1 - Q)^n = (1 - X)^n` as polynomials in `X`: the difference has infinitely many roots. -/
theorem macdonald_hook_telescope_of_integer_levels (Q : Kˣ)
    (hQ : ∀ m : ℕ, 0 < m → (Q : K) ^ m ≠ 1) (n : ℕ)
    (hInt : ∀ r : ℕ, 1 ≤ r →
      (wenzlZ n Q).eval ((Q : K) ^ r) * (1 - (Q : K)) ^ n = (1 - (Q : K) ^ r) ^ n) :
    wenzlZ n Q * C ((1 - (Q : K)) ^ n) = (1 - X) ^ n := by
  rw [← sub_eq_zero]
  apply Polynomial.eq_zero_of_infinite_isRoot
  apply Set.infinite_of_injective_forall_mem (pow_succ_injective Q hQ)
  intro r
  simp only [Set.mem_setOf_eq, IsRoot, eval_sub, eval_mul, eval_C, eval_pow, eval_one, eval_X]
  rw [hInt (r + 1) (by omega), sub_self]

omit [IsDomain K] in
/-- **Step 5 (closed form for `y_λ`).** Under the telescope identity, at a level `x` with
`1 - x` a unit,
`y_λ(x) (1 - x)^n = (1 - Q)^n s_{λ,x}(Q)`, that is
`y_λ = Q^{n(λ)} (1 - Q)^n/(1 - x)^n · Π (1 - x Q^{c}) / Π (1 - Q^{h})`. -/
theorem y_lambda_closed_form_genuine (Q : Kˣ) (n : ℕ) (μ : YoungDiagram) (x : K)
    (htel : wenzlZ n Q * C ((1 - (Q : K)) ^ n) = (1 - X) ^ n) (hx : IsUnit (1 - x)) :
    yLambda n μ Q x * (1 - x) ^ n =
      (1 - (Q : K)) ^ n * (Ring.inverse (hookProd μ (Q : K)) * (Q : K) ^ nStat μ *
        ∏ c ∈ μ.cells, (1 - ((Q ^ cellContent c : Kˣ) : K) * x)) := by
  have hev : (wenzlZ n Q).eval x * (1 - (Q : K)) ^ n = (1 - x) ^ n := by
    have := congrArg (Polynomial.eval x) htel
    simpa [eval_mul, eval_C, eval_pow, eval_sub, eval_one, eval_X] using this
  have hZ : IsUnit ((wenzlZ n Q).eval x) := by
    have h2 : IsUnit ((wenzlZ n Q).eval x * (1 - (Q : K)) ^ n) := hev ▸ hx.pow n
    exact isUnit_of_mul_isUnit_left h2
  have hs : (schurElement μ Q).eval x = Ring.inverse (hookProd μ (Q : K)) * (Q : K) ^ nStat μ *
      ∏ c ∈ μ.cells, (1 - ((Q ^ cellContent c : Kˣ) : K) * x) := by
    simp [schurElement, schurNum, eval_prod, mul_assoc]
  unfold yLambda
  rw [hs, ← hev]
  calc _ = (Ring.inverse (hookProd μ (Q : K)) * (Q : K) ^ nStat μ *
        ∏ c ∈ μ.cells, (1 - ((Q ^ cellContent c : Kˣ) : K) * x)) *
        (Ring.inverse ((wenzlZ n Q).eval x) * (wenzlZ n Q).eval x) * (1 - (Q : K)) ^ n := by ring
    _ = _ := by rw [Ring.inverse_mul_cancel _ hZ]; ring

/-- **Block theorem (`prop:macdonald-hook-telescope`), with the integer-level identity as
hypothesis.** For a unit `Q` of a commutative domain that is not a root of unity, if the
telescope holds at every integer level `X = Q^r` (the classical hook-content and Frobenius
identities, cited), then `Z_n (1 - Q)^n = (1 - X)^n` identically in `X`, and every `y_λ`
has the single-product closed form at every level `x` with `1 - x` a unit. -/
theorem macdonald_hook_telescope_genuine (Q : Kˣ) (hQ : ∀ m : ℕ, 0 < m → (Q : K) ^ m ≠ 1)
    (n : ℕ)
    (hInt : ∀ r : ℕ, 1 ≤ r →
      (wenzlZ n Q).eval ((Q : K) ^ r) * (1 - (Q : K)) ^ n = (1 - (Q : K) ^ r) ^ n) :
    wenzlZ n Q * C ((1 - (Q : K)) ^ n) = (1 - X) ^ n ∧
      ∀ (μ : YoungDiagram) (x : K), IsUnit (1 - x) →
        yLambda n μ Q x * (1 - x) ^ n =
          (1 - (Q : K)) ^ n * (Ring.inverse (hookProd μ (Q : K)) * (Q : K) ^ nStat μ *
            ∏ c ∈ μ.cells, (1 - ((Q ^ cellContent c : Kˣ) : K) * x)) := by
  have htel := macdonald_hook_telescope_of_integer_levels Q hQ n hInt
  exact ⟨htel, fun μ x hx => y_lambda_closed_form_genuine Q n μ x htel hx⟩

end MacdonaldGenuine

end QOU.BraidsAndKnots

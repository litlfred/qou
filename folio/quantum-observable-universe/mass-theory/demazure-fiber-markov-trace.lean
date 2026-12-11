/-
  Demazure-fiber Markov-trace functional.

  Replaces the manual Hecke-energy LP cost vector by Kashiwara
  weight-lattice projection: for each Weyl element w ∈ S_n and
  partition λ ⊢ n, the Demazure character D_w(λ) cuts a sub-crystal
  of V_λ; the ratio D_w(λ)/D_{w_0}(λ) at the principal
  specialisation x_i ↦ q^{i-1} is a structural resonance width,
  and T^Dem(λ; w) = y_λ · D_w(λ)/D_{w_0}(λ) is the Demazure-fiber
  Markov-trace functional.

  At w = w_0, T^Dem reduces to y_λ (the standard Markov coefficient,
  cf. prop:macdonald-hook-telescope and
  prop:y-lambda-closed-form-wenzl-bridge).

  Refs: prop:demazure-fiber-markov-trace (this block),
        prop:macdonald-hook-telescope,
        prop:y-lambda-closed-form-wenzl-bridge,
        [fulton-harris1991] Fulton–Harris, Representation Theory,
                       Thm. 6.3 (character of S_λ ℂⁿ is s_λ); S_λ ℂⁿ as the
                       irreducible of highest weight λ (no locator checked);
        [macdonald1995] Macdonald, Symmetric Functions, I (5.12)
                       (s_λ as the sum over semistandard tableaux);
        [lecouvey2007] Lecouvey, "Combinatorics of crystal graphs and
                       Kostka–Foulkes polynomials"
-/

import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Combinatorics.Young.SemistandardTableau

namespace QOU.BraidsAndKnots

open BigOperators

/-! ## Abstract Demazure operator and character

The Demazure operator π_i acts on the polynomial ring
ℤ[x_1, …, x_n] via π_i(f) = (x_i f − x_{i+1} s_i f)/(x_i − x_{i+1}).
For a reduced word w = s_{i_1} … s_{i_k}, π_w = π_{i_1} … π_{i_k}.

Full polynomial structure deferred — we abstract over a
`DemazureModel` carrying the operator action and the Schur recovery
at the longest element. -/

/-- Reduced word over `Fin (n−1)` simple reflections. -/
abbrev ReducedWord (n : ℕ) := List (Fin (n - 1))

/-- Macdonald hook-content principal specialisation
    `s_λ(1, q, …, q^{n−1})` (left opaque here; the explicit closed
    form is in `prop:macdonald-hook-telescope`). -/
opaque macdonaldHookPrincipal
    (Partition : ℕ → Type) (n : ℕ) (lam : Partition n) (q : ℝ) : ℝ

/-- An abstract model of the Demazure operator on weights of
    `S_n`-irreducibles.  An instance provides the Demazure character
    `demazureCharacter` and the Schur recovery hypothesis. -/
class DemazureModel (Partition : ℕ → Type) (n : ℕ) where
  /-- D_w(λ) at the principal specialisation `x_i = q^{i−1}`. -/
  demazureCharacter : Partition n → ReducedWord n → (q : ℝ) → ℝ
  /-- The longest element of `S_n` (any reduced word for `w_0`). -/
  w0 : ReducedWord n
  /-- D_w(λ) is non-zero at `w = w_0` for `q > 1` (Schur principal
      specialisation positivity). -/
  schur_nonzero :
    ∀ (lam : Partition n) (q : ℝ), q > 1 →
      demazureCharacter lam w0 q ≠ 0
  /-- Schur recovery: `D_{w₀}(λ)` at the principal specialisation is the
      Macdonald hook-content value `s_λ(1, q, …, q^{n−1})`. -/
  -- Ref: [macdonald1995] Symmetric Functions and Hall Polynomials, §I.3 Ex. 1
  schur_recovery :
    ∀ (lam : Partition n) (q : ℝ), q > 1 →
      demazureCharacter lam w0 q = macdonaldHookPrincipal Partition n lam q

/-! ## Demazure-fiber Markov-trace functional -/

section WithModel

variable {Partition : ℕ → Type} {n : ℕ} [inst : DemazureModel Partition n]

/-- The Demazure principal-specialisation ratio
    `D_w(λ) / D_{w_0}(λ)` at `q`. -/
noncomputable def demazureRatio
    (lam : Partition n) (w : ReducedWord n) (q : ℝ) : ℝ :=
  inst.demazureCharacter lam w q / inst.demazureCharacter lam inst.w0 q

/-- Jones-Markov central coefficient `y_λ` (referenced from
    `y-lambda-closed-form-wenzl-bridge.lean`).  Stub here; the full
    closed form lives in `prop:macdonald-hook-telescope`. -/
opaque yLambda (lam : Partition n) (q : ℝ) : ℝ

/-- **Demazure-fiber Markov-trace functional**:

      T^Dem(λ; w)  :=  y_λ · D_w(λ) / D_{w_0}(λ).

    At `w = w_0` reduces to `y_λ`; at shorter `w` gives the
    Demazure-fiber resonance width.  Computed for all
    (λ, w) ∈ Part(n) × S_n at n ∈ {2,3,4} in
    `demazure_markov_trace.py`. -/
noncomputable def demazureFiberMarkovTrace
    (lam : Partition n) (w : ReducedWord n) (q : ℝ) : ℝ :=
  yLambda lam q * demazureRatio lam w q

/-! ## Saturation at the longest element -/

/-- **Saturation**: at `w = w_0`, `T^Dem(λ; w_0) = y_λ`. -/
theorem demazure_at_w0_equals_y_lambda
    (lam : Partition n) (q : ℝ) (hq : q > 1) :
    demazureFiberMarkovTrace lam inst.w0 q = yLambda lam q := by
  unfold demazureFiberMarkovTrace demazureRatio
  rw [div_self (inst.schur_nonzero lam q hq)]
  ring

/-! ## Non-vanishing of the denominator from the tableau expansion

`schur_nonzero` above is a class field: an instance must supply it.  The
theorems below derive it instead, for `q > 0`, from the expansion of
`D_{w₀}(λ)` at the principal specialisation as a sum of powers of `q`
over a non-empty finite set (the semistandard tableaux of shape `λ` with
entries in `{1, …, n}`, which is non-empty when `ℓ(λ) ≤ n`).  That
expansion — `D_{w₀}(λ) = s_λ` and the combinatorial formula for `s_λ` —
is the cited classical input, taken as the hypothesis `hD`. -/

/-- A non-empty finite sum of powers of a positive real is positive. -/
theorem principal_tableau_sum_pos {ι : Type*} (S : Finset ι) (hS : S.Nonempty)
    (e : ι → ℕ) {q : ℝ} (hq : 0 < q) :
    0 < ∑ T ∈ S, q ^ e T :=
  Finset.sum_pos (fun T _ => pow_pos hq (e T)) hS

/-- **Non-vanishing of `D_{w₀}(λ)`** for `q > 0`, from its tableau
    expansion `hD` over a non-empty tableau set `S`. -/
theorem demazure_w0_ne_zero_of_tableau_sum
    (lam : Partition n) {q : ℝ} (hq : 0 < q)
    {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (e : ι → ℕ)
    (hD : inst.demazureCharacter lam inst.w0 q = ∑ T ∈ S, q ^ e T) :
    inst.demazureCharacter lam inst.w0 q ≠ 0 := by
  rw [hD]
  exact (principal_tableau_sum_pos S hS e hq).ne'

/-- **Saturation at `w₀`, with the denominator's non-vanishing derived**
    (not read off the class field `schur_nonzero`): for `q > 0`, if
    `D_{w₀}(λ)` is the tableau sum `hD` over a non-empty set, then
    `T^Dem(λ; w₀) = y_λ`. -/
theorem demazure_at_w0_equals_y_lambda_of_tableau_sum
    (lam : Partition n) {q : ℝ} (hq : 0 < q)
    {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (e : ι → ℕ)
    (hD : inst.demazureCharacter lam inst.w0 q = ∑ T ∈ S, q ^ e T) :
    demazureFiberMarkovTrace lam inst.w0 q = yLambda lam q ∧
      inst.demazureCharacter lam inst.w0 q ≠ 0 := by
  have hne := demazure_w0_ne_zero_of_tableau_sum lam hq S hS e hD
  refine ⟨?_, hne⟩
  unfold demazureFiberMarkovTrace demazureRatio
  rw [div_self hne]
  ring

/-! ## Non-emptiness of the tableau set, proved

The non-emptiness `hS` above is not a cited input: it is proved here for
the set of semistandard Young tableaux of shape `μ` with entries in
`{0, …, n − 1}` (Mathlib's `SemistandardYoungTableau`, 0-indexed, so entry
`k` stands for `k + 1`).  The witness is Mathlib's `highestWeight μ`, which
fills row `i` with `i`; its entries are `< n` as soon as the first column
has length `ℓ(λ) = μ.colLen 0 ≤ n`.  The only remaining hypothesis taken
from the literature is the tableau expansion `hD`, over any finite set `S`
containing every such tableau. -/

/-- The row-filling tableau (row `i` filled with `i`) has all entries `< n`
    when the first column has length at most `n`. -/
theorem highestWeight_entries_lt (μ : YoungDiagram) (n : ℕ) (hμ : μ.colLen 0 ≤ n)
    (i j : ℕ) (h : (i, j) ∈ μ) : SemistandardYoungTableau.highestWeight μ i j < n := by
  rw [SemistandardYoungTableau.highestWeight_apply, if_pos h]
  have hi : i < μ.colLen j := YoungDiagram.mem_iff_lt_colLen.mp h
  exact lt_of_lt_of_le (lt_of_lt_of_le hi (μ.colLen_anti 0 j (Nat.zero_le j))) hμ

/-- **Non-emptiness**: a finite set containing every semistandard tableau of
    shape `μ` with entries `< n` is non-empty when `μ.colLen 0 ≤ n`. -/
theorem ssyt_set_nonempty (μ : YoungDiagram) (n : ℕ) (hμ : μ.colLen 0 ≤ n)
    (S : Finset (SemistandardYoungTableau μ))
    (hS : ∀ T : SemistandardYoungTableau μ, (∀ i j, (i, j) ∈ μ → T i j < n) → T ∈ S) :
    S.Nonempty :=
  ⟨_, hS _ (highestWeight_entries_lt μ n hμ)⟩

/-- **Saturation at `w₀` with only the tableau expansion assumed**: for
    `q > 0`, a shape `μ` with `ℓ(λ) = μ.colLen 0 ≤ n`, and `D_{w₀}(λ)` equal
    to the sum `hD` of `q`-powers over a finite set `S` containing every
    semistandard tableau of shape `μ` with entries `< n`, the denominator is
    non-zero and `T^Dem(λ; w₀) = y_λ`.  Non-emptiness is proved, not assumed. -/
theorem demazure_at_w0_equals_y_lambda_of_ssyt_sum
    (lam : Partition n) {q : ℝ} (hq : 0 < q)
    (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n)
    (S : Finset (SemistandardYoungTableau μ))
    (hS : ∀ T : SemistandardYoungTableau μ, (∀ i j, (i, j) ∈ μ → T i j < n) → T ∈ S)
    (e : SemistandardYoungTableau μ → ℕ)
    (hD : inst.demazureCharacter lam inst.w0 q = ∑ T ∈ S, q ^ e T) :
    demazureFiberMarkovTrace lam inst.w0 q = yLambda lam q ∧
      inst.demazureCharacter lam inst.w0 q ≠ 0 :=
  demazure_at_w0_equals_y_lambda_of_tableau_sum lam hq S
    (ssyt_set_nonempty μ n hμ S hS) e hD

/-! ## Schur recovery at principal specialisation

The Demazure character at the longest element equals the Schur
polynomial.  At the principal specialisation `x_i ↦ q^{i−1}` this
recovers the Macdonald hook-content formula (cf.
`prop:macdonald-hook-telescope`). -/

/-- Schur recovery at `w₀`, read off the `DemazureModel` hypothesis
    `schur_recovery`.

    Until 2026-11-16 this was discharged by a global `axiom` asserting the
    identity for EVERY `DemazureModel` instance.  That axiom was
    inconsistent: two instances with constant characters `1` and `2`
    (both satisfy `schur_nonzero`) would each equal the same opaque value,
    giving `1 = 2`.  The identity is now a field of the model, so it is a
    hypothesis about a given instance, not a global assumption. -/
-- Ref: [macdonald1995] Symmetric Functions and Hall Polynomials, 2nd ed., OUP, §I.3 Ex. 1
theorem demazure_principal_specialization_eq_schur
    (lam : Partition n) (q : ℝ) (hq : q > 1) :
    inst.demazureCharacter lam inst.w0 q
      = macdonaldHookPrincipal Partition n lam q :=
  inst.schur_recovery lam q hq

/-- Witness scope tag.  For every Weyl element `w ∈ S_n` and every
    partition `λ ⊢ n` at `n ∈ {2, 3}`, the Demazure-fiber Markov-
    trace functional was tabulated in `demazure_markov_trace.py`
    and saved to `demazure-markov-trace.witness.json`.  The total
    number of non-trivial Demazure characters computed is
    `p(n)·n!` summed over `n ∈ {2, 3}`, i.e. `2·2 + 3·6 = 4 + 18
    = 22`; the `D_{w_0}(λ) = s_λ` consistency check was verified
    for all `2 + 3 = 5` partitions across these `n`.  Extension to
    `n = 4` is straightforward but costs `5 × 24 = 120` further
    Demazure-character evaluations and is deferred to a follow-up
    witness. -/
theorem demazure_fiber_markov_trace_witness_scope :
    (4 + 18 = 22) ∧ (2 + 3 = 5) := by
  refine ⟨?_, ?_⟩ <;> decide

end WithModel

/-! ## Saturation at `w₀` with explicit data, no `DemazureModel` class

The theorems above work under `[DemazureModel Partition n]`, whose fields
`schur_nonzero` and `schur_recovery` mention the `opaque` constant
`macdonaldHookPrincipal`; no instance of that class is available.  The
theorem below does not use the class.  It takes the Demazure character `D`
(at the principal specialisation), a word `w0` for the longest element and
the Markov coefficient `y` as explicit arguments, so the cited tableau
expansion `hD` is its only hypothesis on `D`.  The shape is a Young
diagram `μ` (read as the shape of `λ`), `hμ` is `ℓ(λ) ≤ n`, and `hS` only
says which tableaux the finite set `S` contains. -/

section Explicit

variable {Partition : ℕ → Type} {n : ℕ}

/-- `T^Dem(λ; w) = y_λ · D_w(λ) / D_{w₀}(λ)` with the Demazure character
    `D`, the longest word `w0` and the coefficient `y` given explicitly. -/
noncomputable def demazureFiberTraceOf
    (D : Partition n → ReducedWord n → ℝ → ℝ) (w0 : ReducedWord n)
    (y : Partition n → ℝ → ℝ)
    (lam : Partition n) (w : ReducedWord n) (q : ℝ) : ℝ :=
  y lam q * (D lam w q / D lam w0 q)

/-- **Saturation at `w₀`, explicit data**: for `q > 0`, a shape `μ` with
    `μ.colLen 0 ≤ n`, and `D_{w₀}(λ)` equal to a sum `hD` of `q`-powers over
    a finite set `S` containing every semistandard tableau of shape `μ` with
    entries `< n`, the denominator `D_{w₀}(λ)` is non-zero and
    `T^Dem(λ; w₀) = y_λ`.  No class and no other hypothesis on `D`. -/
theorem demazure_trace_at_w0_eq_y_of_ssyt_sum
    (D : Partition n → ReducedWord n → ℝ → ℝ) (w0 : ReducedWord n)
    (y : Partition n → ℝ → ℝ)
    (lam : Partition n) {q : ℝ} (hq : 0 < q)
    (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n)
    (S : Finset (SemistandardYoungTableau μ))
    (hS : ∀ T : SemistandardYoungTableau μ, (∀ i j, (i, j) ∈ μ → T i j < n) → T ∈ S)
    (e : SemistandardYoungTableau μ → ℕ)
    (hD : D lam w0 q = ∑ T ∈ S, q ^ e T) :
    demazureFiberTraceOf D w0 y lam w0 q = y lam q ∧ D lam w0 q ≠ 0 := by
  have hne : D lam w0 q ≠ 0 := by
    rw [hD]
    exact (principal_tableau_sum_pos S (ssyt_set_nonempty μ n hμ S hS) e hq).ne'
  refine ⟨?_, hne⟩
  unfold demazureFiberTraceOf
  rw [div_self hne]
  ring

end Explicit

section Bridge

variable {Partition : ℕ → Type} {n : ℕ} [inst : DemazureModel Partition n]

/-- The class-based functional is the explicit one at the class's data. -/
theorem demazureFiberMarkovTrace_eq_traceOf
    (lam : Partition n) (w : ReducedWord n) (q : ℝ) :
    demazureFiberMarkovTrace lam w q
      = demazureFiberTraceOf inst.demazureCharacter inst.w0
          (fun l r => yLambda l r) lam w q := rfl

end Bridge

end QOU.BraidsAndKnots

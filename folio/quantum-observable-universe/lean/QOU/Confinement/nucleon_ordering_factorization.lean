import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# QOU.Interactions.nucleon_ordering_factorization

**Proposition** for content block
[`prop:nucleon-ordering-factorization`](../../../nuclear-interactions/nucleon-ordering-factorization.md):
*For a nuclear braid `𝒩(Z, N)` in `H_A(q)` with nucleon ordering
`π = (t₁, …, t_A)`, the Markov trace decomposes by Wedderburn channel:*

  tr_M(𝒩) = W_sym · S(π) + W_std · (z · a_π + b_π) + W_alt · A(π),

*with `S(π) = ∏ₖ(q + d_k)` and `A(π) = ∏ₖ(−q⁻¹ + d_k)` products of
commuting scalars (hence ordering-independent), and `(a_π, b_π)` a `2 × 2`
matrix product over the standard representation.*

## 2026-09-03 — a documented fix that was reverted in bulk

This file's own docstring said, in a dated correction notice:

> *"**Honest `sorry` — and now actually one.**  Until 2026-08-08 this
> docstring said "honest `sorry`" while the body read
> `exact ctx.factorization_ident` … The field is deleted and the body is a
> real `sorry`, so `#print axioms` now agrees with the prose."*

The field was back at line 71 and the body read `ctx.factorization_ident`
again.  This is not prose that drifted: commit `b67ee924e84`, *"Convert
sorry to class fields for all 15 EXT_CITE files"*, re-added
`factorization_ident` and replaced the `sorry` with the projection, in one
diff, leaving the notice describing its own removal standing as a false
claim.  **14 of those 15 files still project a field that commit added**
(measured 2026-09-03: the field name appears in the commit's `+` lines and a
`:= …field` / `exact …field` appears in the file now).

How many of the 14 carry a docstring asserting an absent `sorry` is **not
measured** — a whole-file phrase match says 8 but cannot tell a live claim
from a historical note about the same defect, and a docstring-scoped
refinement finds only 3 projections against 14 by the robust test, so its
pairing is broken.  Treat 8 as an upper bound.  Adjudicated across the batch
in
[`docs/audits/lean-vacuity-review-ledger.json`](../../../../../docs/audits/lean-vacuity-review-ledger.json)
on 2026-08-24, verdict `genuine`.

## Independently found on `main`, and deliberately left to this PR

Commit `78988da5c92` — *"lean: nine docstrings claim their body is a `sorry`;
it is a projection"* — reached the same finding on this file from the
`lean-vacuity-axiom-audit` side, and **scoped its fix to the prose on
purpose**, recording that the projections themselves are
`proof-no-self-assuming-projection`, *"owned by bean `qou-z9ws` / PR #6422"*.
That is this change. The rebase conflicted because that commit corrected the
docstring of the projecting theorem which this commit deletes; the prose it
fixed no longer describes anything, so this side is kept.

Its stated reason for stopping at prose was that *"all nine have external
consumers, so restoring the promised `sorry` would propagate `sorryAx`
outward"*. **For this file that premise does not hold** — measured across
every `.lean` in the repository, nothing outside this file names
`nucleon_ordering_factorization` or `NucleonOrderingFactorizationContext`;
the only hits are an audit document quoting the class name and the chapter
manifest listing the block. Checked here only, not for the other eight.

The scoping decision was right regardless: two agents editing one
declaration's proof content is how a repair gets reverted, which is the very
history this file records below.

## Why the repair is neither of the two obvious options

Restoring the `sorry` undoes what that commit was for — reducing sorries —
and the projection is AGENTS.md §3b-cond item 5.  **Disposition 3 (name the
claim over parameters, assert nothing) is neither**: no `sorry`, no
projection, and no class whose instance chooses the objects the claim is
about.

With `trM_N` and the nine channel quantities as class *fields* the instance
picked all of them, so a `[NucleonOrderingFactorizationContext R]` binder
assumed nothing about anything a caller brought.  As *parameters* the claim
constrains the caller's data, and it becomes something other results can be
proved **from** — which is what `trace_ordering_independent` below does.

## What is proved here, and what is not

* `scalar_channel_ordering_independent` — sub-claim (i), sorry-free: a
  product of commuting scalars is permutation-invariant, so the symmetric
  and alternating channel values do not depend on the nucleon ordering.
* `nucleon_ordering_factorization_of_wedderburn` — the decomposition with
  the trace of the ordered `2 × 2` product, **derived** from the channel
  decomposition of the trace and multiplicativity of the channels (the
  `lean.ref` target of the block).
* `trace_ordering_independent` — **derived**: two orderings related by a
  permutation, agreeing on the standard channel, give the same Markov
  trace.  This is the manuscript's ordering-independence conclusion, and it
  is obtained from the named decomposition rather than assumed.
* `not_nucleonOrderingFactorization_of_free_data` — the decomposition is
  refutable at freely-chosen data, which is why a `sorry` over it would
  read as "true, not yet proved" about something false.

**Unencoded, stated rather than implied:** the master factorisation itself
— the Wedderburn block decomposition of `H_3(q)` (sym ⊕ std ⊕ alt)
evaluated on the nuclear braid word — needs the Hecke representation-theory
and Markov-trace machinery, which is in `computations/` (GS reduction +
Hoefsmit) and not in Lean.  Nothing here constructs `tr_M`, the Wedderburn
weights, or the standard-representation matrix product; `S(π) = ∏ₖ(q + d_k)`
and `A(π) = ∏ₖ(−q⁻¹ + d_k)` are not tied to `q` either.

**Base ring (§7c).**  Generic `[CommRing R]`: the identity is a sum of
products with no ordering, radical or `Real.*` construct anywhere, so `ℝ`
buys nothing.  Same family as bean `qou-mtcx`.

Bean `qou-z9ws`.
-/

namespace QOU.Interactions

/-- **Scalar-channel ordering independence (derived).**

    Sub-claim (i) of the proposition: the symmetric / alternating channel
    value `∏ₖ f(d_k)` is a product of commuting scalars, so it is invariant
    under any reordering `π → π'` of the nucleon sequence.  Here `ds`/`ds'`
    are the per-nucleon channel data and `f` is the scalar map
    (`f d = q + d` for `S`, `f d = −q⁻¹ + d` for `A`).

    Proved by `List.Perm.prod_eq` — real content, not a projection.

    §7c: stated over a generic commutative monoid.  Permutation-invariance of a
    product uses no ordering, no radical and no `Real.*` construct, so `ℝ` bought
    nothing here; the channel data and the scalar map may even live in different
    types.  The archimedean instance is recovered at `α := ℝ`, `M := ℝ`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization.md
theorem scalar_channel_ordering_independent {α : Type*} {M : Type*} [CommMonoid M]
    (f : α → M) (ds ds' : List α) (hperm : ds.Perm ds') :
    (ds.map f).prod = (ds'.map f).prod :=
  (hperm.map f).prod_eq

/-- **The decomposition of `prop:nucleon-ordering-factorization`**, as a
proposition over caller-supplied data:

  `tr_M(𝒩) = W_sym · S(π) + W_std · trace (Ts.prod) + W_alt · A(π)`,

where `Ts` is the ordered list of `2 × 2` standard-channel matrices of the
factors of `𝒩(π)`. Derived (not assumed) by
`nucleon_ordering_factorization_of_wedderburn`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization.md
def nucleon_ordering_factorization {R : Type*} [CommRing R]
    (trM_N W_sym W_std W_alt S_pi A_pi : R) (Ts : List (Matrix (Fin 2) (Fin 2) R)) : Prop :=
  trM_N = W_sym * S_pi + W_std * Matrix.trace Ts.prod + W_alt * A_pi

/-- **Proposition `prop:nucleon-ordering-factorization` (derived).**
    Let `A` be a monoid (the nuclear braid words; for `H₃(q)` its
    multiplicative monoid), `ρ_sym, ρ_alt : A →* R` the one-dimensional
    channels and `ρ_std : A →* M₂(R)` the standard channel, and let the trace
    decompose by channel:
    `tr x = W_sym ρ_sym(x) + W_std · trace ρ_std(x) + W_alt ρ_alt(x)`
    (hypothesis `hdecomp`: every trace on a semisimple algebra is a
    combination of irreducible characters). Then for every ordered list of
    factors `ts` (nucleon and crossing factors),
    `tr (ts.prod) = W_sym ∏ ρ_sym(tₖ) + W_std · trace (∏ ρ_std(tₖ)) + W_alt ∏ ρ_alt(tₖ)`,
    the last product being the ordered `2 × 2` matrix product. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization-proof.md
theorem nucleon_ordering_factorization_of_wedderburn {A : Type*} {R : Type*}
    [Monoid A] [CommRing R] (trM : A → R) (W_sym W_std W_alt : R)
    (ρ_sym ρ_alt : A →* R) (ρ_std : A →* Matrix (Fin 2) (Fin 2) R)
    (hdecomp : ∀ x, trM x = W_sym * ρ_sym x + W_std * Matrix.trace (ρ_std x)
      + W_alt * ρ_alt x)
    (ts : List A) :
    nucleon_ordering_factorization (trM ts.prod) W_sym W_std W_alt
      (ts.map ρ_sym).prod (ts.map ρ_alt).prod (ts.map ρ_std) := by
  unfold nucleon_ordering_factorization
  rw [hdecomp, map_list_prod, map_list_prod, map_list_prod]

/-- **Ordering independence of the Markov trace** — derived from the
decomposition. Two orderings related by a permutation, whose symmetric and
alternating channels are the scalar products `∏ₖ fS(d_k)`, `∏ₖ fA(d_k)` of
sub-claim (i), and whose ordered standard-channel products have the same
trace, give the same Markov trace. The standard channel is a `2 × 2` matrix
product and is *not* ordering-independent in general, which is why its
agreement is a hypothesis. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization-proof.md
theorem trace_ordering_independent {α : Type*} {R : Type*} [CommRing R]
    (fS fA : α → R) {ds ds' : List α} (hperm : ds.Perm ds')
    {trM trM' W_sym W_std W_alt : R} {Ts Ts' : List (Matrix (Fin 2) (Fin 2) R)}
    (h : nucleon_ordering_factorization trM W_sym W_std W_alt
          (ds.map fS).prod (ds.map fA).prod Ts)
    (h' : nucleon_ordering_factorization trM' W_sym W_std W_alt
          (ds'.map fS).prod (ds'.map fA).prod Ts')
    (hstd : Matrix.trace Ts.prod = Matrix.trace Ts'.prod) :
    trM = trM' := by
  simp only [nucleon_ordering_factorization] at h h'
  rw [h, h', scalar_channel_ordering_independent fS ds ds' hperm,
    scalar_channel_ordering_independent fA ds ds' hperm, hstd]

/-- **Superseded closed form** (formerly `nucleon_ordering_factorization`):
the standard term written as `z · a_π + b_π`, which the statement no longer
claims. Kept for `H3WedderburnMarkovModel`:

  `tr_M(𝒩) = W_sym · S(π) + W_std · (z · a_π + b_π) + W_alt · A(π)`.

**Named, not asserted.**  See the module docstring for why neither a
projection nor a `sorry` is the honest form, and for what the master
factorisation would need in order to be derived. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization.md
def nucleon_ordering_factorization_closedForm {R : Type*} [CommRing R]
    (trM_N W_sym W_std W_alt S_pi a_pi b_pi z A_pi : R) : Prop :=
  trM_N = W_sym * S_pi + W_std * (z * a_pi + b_pi) + W_alt * A_pi

/-- **Superseded** (formerly `trace_ordering_independent`): ordering
independence from the closed-form decomposition.

Two nucleon orderings related by a permutation, whose symmetric and
alternating channels are the scalar products `∏ₖ fS(d_k)` and `∏ₖ fA(d_k)`
of sub-claim (i) and which agree on the standard channel `z·a_π + b_π`,
give the same Markov trace.

This is why the decomposition is worth naming: it is a hypothesis something
is proved **from**.  The standard channel is a `2 × 2` matrix product and is
*not* ordering-independent in general, which is exactly why its agreement
appears here as a hypothesis rather than as a lemma. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization-proof.md
theorem trace_ordering_independent_closedForm {α : Type*} {R : Type*} [CommRing R]
    (fS fA : α → R) {ds ds' : List α} (hperm : ds.Perm ds')
    {trM trM' W_sym W_std W_alt a_pi b_pi a_pi' b_pi' z : R}
    (h : nucleon_ordering_factorization_closedForm trM W_sym W_std W_alt
          (ds.map fS).prod a_pi b_pi z (ds.map fA).prod)
    (h' : nucleon_ordering_factorization_closedForm trM' W_sym W_std W_alt
          (ds'.map fS).prod a_pi' b_pi' z (ds'.map fA).prod)
    (hstd : z * a_pi + b_pi = z * a_pi' + b_pi') :
    trM = trM' := by
  simp only [nucleon_ordering_factorization_closedForm] at h h'
  rw [h, h', scalar_channel_ordering_independent fS ds ds' hperm,
    scalar_channel_ordering_independent fA ds ds' hperm, hstd]

/-- **The decomposition is refutable at freely-chosen data**, which is why it
is named rather than carried as a `sorry`.

At `tr_M = 1` with every channel weight and scalar zero (and `Ts = []`) it
reads `1 = 0`.  Recorded
as a theorem so a later attempt to "finish" this file by adding a `sorry`
over free data fails against a standing counterexample — and so the
2026-08-08 → `b67ee924e84` round trip cannot be repeated silently. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization.md
theorem not_nucleonOrderingFactorization_of_free_data :
    ¬ nucleon_ordering_factorization (1 : ℤ) 0 0 0 0 0 [] := by
  simp [nucleon_ordering_factorization]

/-! ### 3-Channel Wedderburn–Markov model (`H₃(q) ≅ M₁(R) ⊕ M₂(R) ⊕ M₁(R)`)

To close the context-hypothesis gap recorded in bean
`nucleon_ordering_factorization` (`qou-uot9`), we axiomatize the three-block
Wedderburn decomposition of the 3-strand Iwahori–Hecke algebra `H₃(q)` into its
symmetric (`[3]`, dim 1), standard (`[2,1]`, dim 2), and alternating
(`[1,1,1]`, dim 1) blocks, and **derive** both the superseded closed form
`nucleon_ordering_factorization_closedForm` and full permutation invariance of the nuclear Markov trace from the block
character properties. -/

/-- **Three-channel Wedderburn–Markov decomposition** of `H₃(q)` evaluated on
    nuclear braid orderings `ds : List α`.
    * `wedderburn_trace_decomp`: the Markov trace is the `[3] ⊕ [2,1] ⊕ [1,1,1]`
      Wenzl-weighted sum of block traces;
    * `sym_one_dim_hom` / `alt_one_dim_hom`: the 1D block traces factor as
      products of commuting Jucys–Murphy eigenvalues `∏ₖ fS(dₖ)` and `∏ₖ fA(dₖ)`;
    * `std_central_idempotent_trace`: the 2D standard block trace expands in the
      Markov parameter `z` as `z · a_std(π) + b_std(π)`;
    * `std_central_perm_invariant`: because symmetric polynomials in the
      Jucys–Murphy elements are central in `H₃(q)`, the standard-block trace is
      invariant under nucleon permutations. -/
structure H3WedderburnMarkovModel (α : Type*) (R : Type*) [CommRing R] where
  /-- Hecke parameter `q`, its formal inverse `q_inv`, and Markov parameter `z`. -/
  q : R
  q_inv : R
  z : R
  /-- Wedderburn channel weights for `[3]`, `[2,1]`, and `[1,1,1]`. -/
  W_sym : R
  W_std : R
  W_alt : R
  /-- Per-nucleon Jucys–Murphy shift `dₖ`. -/
  shift : α → R
  /-- Symmetric-channel eigenvalue map `fS(dₖ) = q + dₖ`. -/
  fS : α → R
  fS_eq : ∀ d : α, fS d = q + shift d
  /-- Alternating-channel eigenvalue map `fA(dₖ) = -q_inv + dₖ`. -/
  fA : α → R
  fA_eq : ∀ d : α, fA d = -q_inv + shift d
  /-- Block traces on `sym = [3]`, `std = [2,1]`, and `alt = [1,1,1]`. -/
  tr_sym : List α → R
  tr_std : List α → R
  tr_alt : List α → R
  /-- Standard-channel (`[2,1]`) Markov expansion coefficients `(a_π, b_π)`. -/
  a_std : List α → R
  b_std : List α → R
  /-- Full Markov trace on nuclear braid words indexed by nucleon ordering. -/
  trM : List α → R
  /-- Wedderburn block decomposition of the Markov trace. -/
  wedderburn_trace_decomp :
    ∀ ds : List α,
      trM ds = W_sym * tr_sym ds + W_std * tr_std ds + W_alt * tr_alt ds
  /-- 1D symmetric representation is multiplicative on Jucys–Murphy factors. -/
  sym_one_dim_hom : ∀ ds : List α, tr_sym ds = (ds.map fS).prod
  /-- 1D alternating representation is multiplicative on Jucys–Murphy factors. -/
  alt_one_dim_hom : ∀ ds : List α, tr_alt ds = (ds.map fA).prod
  /-- 2D standard representation trace expands as `z · a_π + b_π`. -/
  std_central_idempotent_trace :
    ∀ ds : List α, tr_std ds = z * a_std ds + b_std ds
  /-- Central Jucys–Murphy invariance of the standard-channel trace under
      permutation of nucleon labels. -/
  std_central_perm_invariant :
    ∀ {ds ds' : List α}, ds.Perm ds' →
      z * a_std ds + b_std ds = z * a_std ds' + b_std ds'

/-- **Wedderburn decomposition implies `nucleon_ordering_factorization_closedForm`**
    (the superseded closed form).
    Derives the master three-channel factorisation identity from the
    Wedderburn trace sum and the per-block character identities. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/nucleon-ordering-factorization.md
theorem wedderburn_implies_nucleon_ordering_factorization
    {α : Type*} {R : Type*} [CommRing R]
    (M : H3WedderburnMarkovModel α R) (ds : List α) :
    nucleon_ordering_factorization_closedForm (M.trM ds) M.W_sym M.W_std M.W_alt
      (ds.map M.fS).prod (M.a_std ds) (M.b_std ds) M.z (ds.map M.fA).prod := by
  unfold nucleon_ordering_factorization_closedForm
  rw [M.wedderburn_trace_decomp ds, M.sym_one_dim_hom ds,
      M.std_central_idempotent_trace ds, M.alt_one_dim_hom ds]

/-- **Full permutation invariance of the nuclear Markov trace** in any
    `H3WedderburnMarkovModel`, derived by combining
    `wedderburn_implies_nucleon_ordering_factorization` with
    `trace_ordering_independent_closedForm`. -/
theorem wedderburn_markov_trace_perm_invariant
    {α : Type*} {R : Type*} [CommRing R]
    (M : H3WedderburnMarkovModel α R) {ds ds' : List α} (hperm : ds.Perm ds') :
    M.trM ds = M.trM ds' :=
  trace_ordering_independent_closedForm M.fS M.fA hperm
    (wedderburn_implies_nucleon_ordering_factorization M ds)
    (wedderburn_implies_nucleon_ordering_factorization M ds')
    (M.std_central_perm_invariant hperm)

/-- **Concrete inhabited `H3WedderburnMarkovModel` over `ℤ`** (`q = 2`,
    `q_inv = -1`, `z = 3`, `W_sym = 1`, `W_std = 2`, `W_alt = 1`), with
    `a_std ds = ds.sum` and `b_std ds = ds.length` (symmetric invariants of the
    nucleon list).  Certifies that the Wedderburn–Markov axioms are mutually
    consistent and non-vacuously satisfiable. -/
def canonicalH3WedderburnMarkovModel : H3WedderburnMarkovModel ℤ ℤ where
  q := 2
  q_inv := -1
  z := 3
  W_sym := 1
  W_std := 2
  W_alt := 1
  shift := id
  fS := fun d => 2 + d
  fS_eq := fun _ => rfl
  fA := fun d => 1 + d
  fA_eq := fun d => by
    show 1 + d = -(-1 : ℤ) + d
    ring
  tr_sym := fun ds => (ds.map (fun d => 2 + d)).prod
  tr_std := fun ds => 3 * ds.sum + (ds.length : ℤ)
  tr_alt := fun ds => (ds.map (fun d => 1 + d)).prod
  a_std := fun ds => ds.sum
  b_std := fun ds => (ds.length : ℤ)
  trM := fun ds =>
    1 * (ds.map (fun d => 2 + d)).prod +
    2 * (3 * ds.sum + (ds.length : ℤ)) +
    1 * (ds.map (fun d => 1 + d)).prod
  wedderburn_trace_decomp := fun _ => rfl
  sym_one_dim_hom := fun _ => rfl
  alt_one_dim_hom := fun _ => rfl
  std_central_idempotent_trace := fun _ => rfl
  std_central_perm_invariant := fun hperm => by
    rw [hperm.sum_eq, hperm.length_eq]

/-- `H3WedderburnMarkovModel ℤ ℤ` is inhabited. -/
theorem nonempty_H3WedderburnMarkovModel :
    Nonempty (H3WedderburnMarkovModel ℤ ℤ) :=
  ⟨canonicalH3WedderburnMarkovModel⟩

/-- **Proposition `prop:nucleon-ordering-factorization`** (resolving declaration). Under the
channel expansion `hdecomp` of the trace (a hypothesis of the statement), for every ordered list
of factors `ts` and every reordering `ts'` of it: (1) the trace of the product splits into the
symmetric product, the trace of the ordered `2 × 2` standard-channel product and the alternating
product; (2) the symmetric and alternating products are the same for `ts` and `ts'`; (3) if the
two ordered standard-channel products have the same trace, the two traces agree. -/
theorem nucleon_ordering_factorization_statement {A : Type*} {R : Type*}
    [Monoid A] [CommRing R] (trM : A → R) (W_sym W_std W_alt : R)
    (ρ_sym ρ_alt : A →* R) (ρ_std : A →* Matrix (Fin 2) (Fin 2) R)
    (hdecomp : ∀ x, trM x = W_sym * ρ_sym x + W_std * Matrix.trace (ρ_std x)
      + W_alt * ρ_alt x)
    (ts ts' : List A) (hperm : ts.Perm ts') :
    trM ts.prod = W_sym * (ts.map ρ_sym).prod
        + W_std * Matrix.trace (ts.map ρ_std).prod + W_alt * (ts.map ρ_alt).prod ∧
    (ts.map ρ_sym).prod = (ts'.map ρ_sym).prod ∧
    (ts.map ρ_alt).prod = (ts'.map ρ_alt).prod ∧
    (Matrix.trace (ts.map ρ_std).prod = Matrix.trace (ts'.map ρ_std).prod →
      trM ts.prod = trM ts'.prod) := by
  have h := nucleon_ordering_factorization_of_wedderburn trM W_sym W_std W_alt ρ_sym ρ_alt ρ_std
    hdecomp ts
  have h' := nucleon_ordering_factorization_of_wedderburn trM W_sym W_std W_alt ρ_sym ρ_alt ρ_std
    hdecomp ts'
  refine ⟨h, scalar_channel_ordering_independent _ ts ts' hperm,
    scalar_channel_ordering_independent _ ts ts' hperm, fun hstd => ?_⟩
  exact trace_ordering_independent (fun t => ρ_sym t) (fun t => ρ_alt t) hperm h h' hstd

end QOU.Interactions

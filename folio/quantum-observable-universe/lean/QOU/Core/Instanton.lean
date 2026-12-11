import QOU.Core.Structures
import MathlibExt.GroundRingCore
import Mathlib.CategoryTheory.Linear.Basic

/-!
# §1¾  Categorical Instanton, d_q², Jet, Transport

The q-deformed exterior derivative `d_q`, categorical instantons,
jet objects, jet prolongation, and the categorical transport equation.
-/


open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-! ## §1¾  Categorical Instanton, d_q², Jet, Transport -/

/-- **Categorical q-deformed exterior derivative**.

    On a quantum observable universe with a vertical projection `π_V`
    (any idempotent; the contact projection `θ_A ∧ ι_ξ` is the transcribed instance), `π_H = id − π_V` and substrate parameter `q`, the q-deformed exterior derivative is
    `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`.

    LaTeX: `\label{def:categorical-q-ext-deriv}` -/
structure CategoricalQExtDeriv (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  /-- The Frobenius–Hopf object `A` in `C`. -/
  frobHopf : @FrobeniusHopfData C _ _ _
  /-- The classical differential `d : Ωᵏ(A) → Ωᵏ⁺¹(A)`. -/
  d_classical : frobHopf.obj ⟶ frobHopf.obj
  /-- The vertical projection `π_V` (any idempotent; e.g. the contact projection `θ_A ∧ ι_ξ`). -/
  proj_V : frobHopf.obj ⟶ frobHopf.obj
  /-- The deformation parameter `q`, over the formal ground ring.

      Was `q : ℝ`. `def:aether-parameter` puts the deformation parameter in
      `End(𝟙) ≅ R_q`, not in `ℝ`, and the co-located sibling had already made
      the move (bean `qou-u87j`); this copy is the one that had not. -/
  q : GroundRing.R_q
  /-- A two-sided inverse for `q`, carried as **data**.

      `R_q = ℤ[q, q⁻¹]` is a ring, not a field: it has no `Inv` instance, so
      `q⁻¹` cannot be *written* even though the indeterminate is invertible in
      it. Carrying the inverse explicitly, with its defining relation below, is
      **strictly stronger** than the `q_ne_zero` it replaces — over a ring,
      invertible is not implied by nonzero. And the block needs the stronger
      form: `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d` requires `q⁻¹` to *exist*, which
      `q ≠ 0` does not give. -/
  qinv : GroundRing.R_q
  /-- `qinv` is the inverse of `q`. Replaces the former `q_ne_zero`. -/
  q_mul_qinv : q * qinv = 1
  /-- Idempotency of the vertical projection: `π_V ∘ π_V = π_V`. -/
  proj_V_idem : proj_V ≫ proj_V = proj_V

/-- The horizontal projection `π_H = id − π_V`. -/
def proj_H {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C]
    (cqd : CategoricalQExtDeriv C) : cqd.frobHopf.obj ⟶ cqd.frobHopf.obj :=
  𝟙 _ - cqd.proj_V

/-- The q-deformed derivative `d_q` as a morphism, in the paper's order:
    `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`, written diagrammatically as
    `qinv • d + (1 − qinv) • (d ≫ π_V)` — `π_V` projects the *output* of `d`.

    Until 2026-12-07 this read `(1 − qinv) • (π_V ≫ d)`, i.e. the paper's
    `d ∘ π_V` (projection of the *input*), which is a different morphism in
    general (`QOU.QExtDeriv.dqSource_ne_dq_example`). Flipped to the paper's
    order by owner decision (card 2026-12-07, "Flip order and repoint both");
    `QOU.QExtDeriv.dq_universal` proves this is the unique morphism with the
    paper's horizontal/vertical conditions. -/
noncomputable def CategoricalQExtDeriv.dq {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear GroundRing.R_q C]
    (cqd : CategoricalQExtDeriv C) : cqd.frobHopf.obj ⟶ cqd.frobHopf.obj :=
  -- `q⁻¹` supplied by `qinv`; `R_q` has no `Inv` instance to write it with.
  cqd.qinv • cqd.d_classical + (1 - cqd.qinv) • (cqd.d_classical ≫ cqd.proj_V)

/-- When `q = 1`, `d_q` reduces to `d`. -/
theorem CategoricalQExtDeriv.dq_classical {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear GroundRing.R_q C]
    (cqd : CategoricalQExtDeriv C) (hq : cqd.q = 1) :
    cqd.dq = cqd.d_classical := by
  -- `q = 1` forces `qinv = 1` through the defining relation, rather than
  -- through `inv_one` (which needs an `Inv` instance `R_q` does not have).
  have hqinv : cqd.qinv = 1 := by
    have h := cqd.q_mul_qinv
    rw [hq, one_mul] at h
    exact h
  unfold CategoricalQExtDeriv.dq
  simp [hqinv, sub_self, zero_smul, one_smul, add_zero]

/-- **Categorical instanton**: a connection whose curvature is self-dual
    with respect to the q-Hodge star `⋆_q`.

    LaTeX: `\label{def:categorical-instanton}` -/
structure CategoricalInstanton {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : @FrobeniusHopfData C _ _ _) where
  /-- The connection morphism `∇ : A → A ⊗ Ω¹(A)` (represented as endo). -/
  connection : fh.obj ⟶ fh.obj
  /-- The curvature `F_∇ = ∇² : A → Ω²(A)` (represented as endo). -/
  curvature : fh.obj ⟶ fh.obj
  /-- The q-Hodge star involution on `Ω²(A)`. -/
  hodge : CatHodgeInvolution fh.obj
  /-- **Self-duality**: `⋆_q(F_∇) = F_∇`. -/
  self_dual : hodge.IsSelfDual curvature

/-!
**Lemma (Irreducibility from observability).**
LaTeX: `\label{lem:categorical-irreducible}`

A categorical instanton forces the adjoint hom-space `Hom(𝟙, Ad(A)) = 0`:
any anti-self-dual connection must be the zero connection, so there are no
non-trivial adjoint-valued observables.

**Axiom justification**: requires encoding the adjoint representation
`Ad(A) = A ⊗ A^∨` as a categorical construction and deriving
`Hom(𝟙, Ad(A)) = 0` from self-duality of the curvature. The adjoint-rep
functor (internal End) is not yet in Mathlib for general monoidal categories.

Classical counterpart: Donaldson–Kronheimer, *The Geometry of Four-Manifolds*,
§4.2 (irreducibility of anti-self-dual connections).

References:
- [leitner2026] §1-quantum-observable-universe
- [donaldson1990] https://doi.org/10.1093/oso/9780198535539.001.0001
-/

/-- **Categorical irreducibility — hypotheses of the manuscript proof.**

    Carries the two *inputs* of the argument in
    [`prf:categorical-irreducible`], parameterised by the inclusion
    `ι : Ad(A) ↪ A` of the adjoint object (`A` is self-dual, so
    `A ⊗ A^∨ ≃ A ⊗ A`; `ι` is the trace-free part sitting inside it):

    * **trace-freeness** — `∫_A` vanishes on `Ad(A)`, so it cannot
      separate two morphisms `𝟙 → Ad(A)`;
    * **non-degeneracy** — the observability axiom, stated as
      `Mono (ι ≫ ∫_A)`.

    Neither field is the conclusion `Subsingleton (𝟙 ⟶ Ad(A))`; the
    conclusion is *derived* from them in `categorical_irreducible` by
    cancelling the mono. They are of course jointly **equivalent** to it —
    that is what it means for the manuscript proof to be correct — but the
    equivalence runs through the cancellation step, which is the argument.
    Compare the field this class used to carry, which *was* the conclusion
    verbatim (see the removal note below).

    Stated in zero-free form (`s ≫ f = t ≫ f` rather than `s ≫ f = 0`)
    because `C` is not assumed to have zero morphisms. -/
class HasCategoricalIrreducibility {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    {frobHopf : FrobeniusHopfData C}
    (adjointObj : C)
    (adjointInclusion : adjointObj ⟶ frobHopf.obj)
    (_inst : CategoricalInstanton frobHopf) : Prop where
  /-- **Trace-freeness of `Ad(A)`.** `Ad(A)` is the trace-free part of
      `A ⊗ A^∨`, so the Frobenius form `∫_A` restricted along `ι` does not
      distinguish morphisms out of the unit: `∫_A ∘ ι ∘ s = ∫_A ∘ ι ∘ t`
      for all `s, t : 𝟙 → Ad(A)`. -/
  form_indistinguishes :
    ∀ s t : (𝟙_ C) ⟶ adjointObj,
      s ≫ adjointInclusion ≫ frobHopf.frobeniusForm
        = t ≫ adjointInclusion ≫ frobHopf.frobeniusForm
  /-- **Non-degeneracy of `∫_A` (observability axiom).** The restricted
      form `ι ≫ ∫_A` is a monomorphism. -/
  form_mono : CategoryTheory.Mono (adjointInclusion ≫ frobHopf.frobeniusForm)

/-! ### `hasCategoricalIrreducibility_of_subsingleton` — REMOVED 2026-08-23

    It read

        instance hasCategoricalIrreducibility_of_subsingleton …
            [hsub : Subsingleton ((𝟙_ C) ⟶ adjointObj)] :
            HasCategoricalIrreducibility adjointObj inst := ⟨hsub⟩

    and its hypothesis `Subsingleton ((𝟙_ C) ⟶ adjointObj)` is the
    conclusion of `categorical_irreducible` **verbatim**.  So the class was
    obtainable only by already holding what it asserts, and the accessor
    then handed it straight back — a caller who could synthesise the
    instance never needed the theorem.

    That circularity is what makes the §3b-cond carrier degenerate: the
    class is supposed to hold the *open* content, so an instance route that
    starts from the conclusion defeats it.  Removing the instance leaves
    `HasCategoricalIrreducibility` as an honest open carrier with no
    inhabitation route, which is the correct state for an unproved claim.
    Nothing synthesised it (0 references outside this file).

    Vacuity ledger, `proof-no-self-assuming-projection`.  The ledger's
    earlier evidence recorded this as an "UNINHABITED carrier … no instance
    exists"; that was wrong — the instance existed, and the defect is its
    circularity, not its absence. -/

/-! ### `HasCategoricalIrreducibility.subsingleton` — REPLACED 2026-08-23

    Removing the circular instance (above) left the class honest about
    *inhabitation* but not about *content*: its single field read

        subsingleton : Subsingleton ((𝟙_ C) ⟶ adjointObj)

    which is the conclusion of `categorical_irreducible` verbatim, and the
    theorem was `h.subsingleton`.  That is the §3b-cond item-5 degenerate
    shape — the class carried the conclusion, so the theorem derived
    nothing — and it is this file's `proof-no-self-assuming-projection`
    entry in the vacuity ledger.

    The block's own proof (`prf:categorical-irreducible`) states the
    argument: *"Since `Ad(A)` is the trace-free part of `A ⊗ A^*`, the
    Frobenius form `∫_A` vanishes on it … But `∫_A` is non-degenerate by
    the observability axiom, so `s = 0`."*  Neither of those is the
    conclusion, so the class now carries **them**, and the theorem
    performs the step the manuscript performs: cancel the mono. -/

/-- **Categorical irreducibility** (per-instance form,
    [`lem:categorical-irreducible`]).

    In a quantum observable universe, the adjoint-rep hom-space vanishes:
    `Hom(𝟙, Ad(A))` is a subsingleton.  Derived from the two hypotheses of
    `HasCategoricalIrreducibility` — trace-freeness of `Ad(A)` and
    non-degeneracy of `∫_A` — by cancelling the monomorphism, which is the
    manuscript proof of `prf:categorical-irreducible`. -/
theorem categorical_irreducible {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    {frobHopf : FrobeniusHopfData C}
    {adjointObj : C}
    {adjointInclusion : adjointObj ⟶ frobHopf.obj}
    (inst : CategoricalInstanton frobHopf)
    [h : HasCategoricalIrreducibility adjointObj adjointInclusion inst] :
    Subsingleton ((𝟙_ C) ⟶ adjointObj) := by
  haveI := h.form_mono
  exact ⟨fun s t => (CategoryTheory.cancel_mono _).mp (h.form_indistinguishes s t)⟩

/-- **Proposition (Categorical self-duality).**
    LaTeX: `\label{prop:categorical-self-duality}`

    Any `CategoricalInstanton` is self-dual by construction: self-duality
    is encoded as the `self_dual` field of the structure.  This is a
    structural accessor theorem and derives nothing.

    The pointer this docstring carried until 2026-09-07 — "for the
    derivation of self-duality from the variational principle see
    `variational_einstein`" — went to the wrong place.
    `QOU.variational_einstein` states `ca.gravity = einsteinTensor +
    stressTensor`, the Einstein equation, and is itself a projection of
    `HasCategoricalEOM.einstein`; `variational_yang_mills` states the
    gauge equation of motion.  Neither is the self-duality step.

    The derivation the block claims — that every critical point of the
    categorical Yang-Mills functional is an instanton — is the Bogomolny
    decomposition, and it lives in the manuscript proof
    `prf:categorical-self-duality`, not in Lean.  Formalising it needs the
    dagger-category decomposition `∫(F* · F) = 2∫(F⁻* · F⁻) + ∫(F ∧_q F)`
    and the topological invariance of the second term; the structure here
    carries no variational data at all, so the implication cannot be
    stated against it. -/
-- Ref: [leitner2026] §1-quantum-observable-universe
theorem categorical_self_duality {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : @FrobeniusHopfData C _ _ _)
    (inst : @CategoricalInstanton C _ _ _ fh) :
    inst.hodge.IsSelfDual inst.curvature :=
  inst.self_dual

/-- **Classical limit of d_q².**
    LaTeX: `\label{prop:categorical-dq-squared}`

    When `q = 1`, `d_q²` vanishes whenever the classical `d²` vanishes.
    This is the classical-limit direction; for the non-vanishing direction
    (`d_q² ≠ 0` when `q ≠ 1`) see `categorical_dq_squared_nonvanishing`. -/
-- Ref: [leitner2026] §1-quantum-observable-universe
theorem categorical_dq_squared_classical_limit {C : Type u}
    [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear GroundRing.R_q C]
    (cqd : CategoricalQExtDeriv C)
    (hq : cqd.q = 1)
    (hd_sq : cqd.d_classical ≫ cqd.d_classical = 0) :
    cqd.dq ≫ cqd.dq = 0 := by
  rw [cqd.dq_classical hq]
  exact hd_sq

/-!
**Non-vanishing of d_q²** (the quantum correction).
LaTeX: `\label{prop:categorical-dq-squared-nonvanishing}`

When `q ≠ 1` and the classical `d² = 0`, the q-deformed `d_q²` is
non-zero: the deformation introduces a genuine curvature term.

**Axiom justification**: requires analysis of the scalar coefficient
`qinv²(1 − q)² ≠ 0` for the cross-term `π_V ∘ d ∘ π_V ∘ d`. The proof
is a direct computation once `Linear R_q C` provides scalar expansion,
but the cross-term non-vanishing hypothesis `hcross` is already hoisted.

The coefficient is written with the carried `qinv`, not `q⁻¹`: over
`R_q = ℤ[q, q⁻¹]` the notation `q⁻¹` does not exist (no `Inv` instance),
so the argument has to run off `q_mul_qinv` (bean `qou-u87j`).  `R_q` is
an integral domain and `qinv` is a unit, so `qinv² (1 − q)² ≠ 0` reduces
to `1 − q ≠ 0` — exactly the `q ≠ 1` hypothesis.  The former `ℝ` version
additionally needed `q ≠ 0` to write `q⁻¹` at all.

The hypothesis `hcross` represents the geometric content: the vertical
projection `π_V` does not commute with the classical differential `d`,
so the cross-term is generically non-zero.

`hcross` is written in the paper's order, `π_V ∘ d ∘ π_V ∘ d` read
diagrammatically as `d ≫ π_V ≫ d ≫ π_V`; it used to read
`π_V ≫ d ≫ π_V ≫ d`, the input-projection order, and was flipped together
with `CategoricalQExtDeriv.dq` (owner card 2026-12-07). For the exact
criterion see `QOU.QExtDeriv.dq_sq_eq_zero_iff`: given `d² = 0`,
`d_q² = 0 ↔ (1 − q⁻¹) • (d ≫ π_V ≫ d) = 0`.

Ref: Connes, *Noncommutative Geometry*, Ch IV (spectral deformations).

References:
- [leitner2026] §1-quantum-observable-universe
- [connes1994] https://doi.org/10.1016/0022-4049(94)90126-0
-/

/-- **`d_q²` non-vanishing — typeclass.**
    Per-instance witness that the `q`-deformed curvature is
    non-zero for a specific `(C, cqd)` choice with the
    classical-vanishing and cross-term hypotheses already in
    scope. Replaces the universal axiom over all monoidal `C`. -/
class HasDqSquaredNonvanishing {C : Type u}
    [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear GroundRing.R_q C]
    (cqd : CategoricalQExtDeriv C)
    (hq : cqd.q ≠ 1)
    (hd_sq : cqd.d_classical ≫ cqd.d_classical = 0)
    (hcross : cqd.d_classical ≫ cqd.proj_V ≫ cqd.d_classical ≫ cqd.proj_V ≠ 0) : Prop where
  /-- The non-vanishing conclusion. -/
  nonvanishing : cqd.dq ≫ cqd.dq ≠ 0

/-! ### `hasDqSquaredNonvanishing_of_fact` — REMOVED 2026-08-23

    It read `… [hf : Fact (cqd.dq ≫ cqd.dq ≠ 0)] : HasDqSquaredNonvanishing
    cqd hq hd_sq hcross := ⟨hf.out⟩` — the same circularity as above, since
    the `Fact` is the conclusion itself.

    It also made the three hypotheses decorative.  `HasDqSquaredNonvanishing`
    is parameterised by `hq : cqd.q ≠ 1`, `hd_sq : d_classical ≫ d_classical
    = 0` and `hcross : … ≠ 0`, and `categorical_dq_squared_nonvanishing`
    binds all three — so the statement reads as a substantive conditional.
    But this instance **ignored all three** and produced the class from the
    `Fact`, so on the only available inhabitation route none of them was
    ever load-bearing.

    Removed (0 references outside this file), leaving the class as an honest
    open carrier. Whether `hq`/`hd_sq`/`hcross` actually imply the
    non-vanishing is the open question the file should answer; until it
    does, no instance should be derivable from the conclusion.

    Vacuity ledger, `proof-no-self-assuming-projection`. -/

/-- **`d_q²` non-vanishing** (per-instance form) — **this restates its own
    hypothesis.**

    The conclusion is the class field `nonvanishing` verbatim, so the
    declaration derives nothing.  That is deliberate rather than an oversight:
    as the removal note above records, *whether* `hq` / `hd_sq` / `hcross`
    imply the non-vanishing is the open question, and until it is answered no
    instance should be derivable from the conclusion.  The carrier is
    parametrised on `(cqd, hq, hd_sq, hcross)` and is honestly uninhabited.
    Disclosure added 2026-09-05 per bean `qou-pqmw`. -/
theorem categorical_dq_squared_nonvanishing {C : Type u}
    [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear GroundRing.R_q C]
    (cqd : CategoricalQExtDeriv C)
    (hq : cqd.q ≠ 1)
    (hd_sq : cqd.d_classical ≫ cqd.d_classical = 0)
    (hcross : cqd.d_classical ≫ cqd.proj_V ≫ cqd.d_classical ≫ cqd.proj_V ≠ 0)
    [h : HasDqSquaredNonvanishing cqd hq hd_sq hcross] :
    cqd.dq ≫ cqd.dq ≠ 0 :=
  h.nonvanishing

/-- **Categorical jet object**: `J¹(A) = (A ⊗ A)/I²`, `I = ker m`, a split extension
    of `A` by `Ω¹(A) = I/I²` (owner ruling 2026-11-22; the commutative case is
    `JetModuleSplitting.jetRetract_comp_jetSection`).
    LaTeX: `\label{def:categorical-jet}` -/
structure CategoricalJet (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] where
  /-- The Frobenius–Hopf object `A` in `C`. -/
  frobHopf : @FrobeniusHopfData C _ _ _
  /-- The jet object `J¹(A)` in `C`. -/
  jetObj : C
  /-- The differentials `Ω¹(A) = I/I²` in `C`. -/
  differentials : C
  /-- Jet evaluation `j¹ : J¹(A) → A` (the retraction induced by `m`). -/
  jetEval : jetObj ⟶ frobHopf.obj
  /-- The section `ℓ : A → J¹(A)`, `a ↦ [a ⊗ 1]`. -/
  unitSection : frobHopf.obj ⟶ jetObj
  /-- **Splitting**: `ℓ ≫ j¹ = 𝟙_A`. -/
  section_retract : unitSection ≫ jetEval = 𝟙 frobHopf.obj
  /-- The kernel inclusion `Ω¹(A) ↪ J¹(A)`. -/
  kernelIncl : differentials ⟶ jetObj
  /-- **Exactness**: `kernelIncl ≫ jetEval = 0`. -/
  exact : kernelIncl ≫ jetEval = 0

/-- Not derived here: this returns the structure field
    `CategoricalJet.exact` as it is, so the content is carried by that
    structure argument. A derivation is pending (§3b placeholder). -/
theorem kernelIncl_exact {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C]
    (cj : CategoricalJet C) :
    cj.kernelIncl ≫ cj.jetEval = 0 :=
  cj.exact

/-- **Proposition (Jet prolongation).**
    LaTeX: `\label{prop:categorical-jet-prolongation}` -/
structure CategoricalJetProlongation {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C]
    (cj : CategoricalJet C) where
  /-- The prolonged connection `∇' : J¹(A) → J¹(A)`. -/
  prolonged_connection : cj.jetObj ⟶ cj.jetObj
  /-- The original connection `∇ : A → A`. -/
  connection : cj.frobHopf.obj ⟶ cj.frobHopf.obj
  /-- **Prolongation compatibility**: `j¹ ≫ ∇ = ∇' ≫ j¹`. -/
  commutes : cj.jetEval ≫ connection = prolonged_connection ≫ cj.jetEval

/-- Not derived here: this returns the structure field
    `CategoricalJetProlongation.commutes` as it is, so the content is
    carried by that structure argument. A derivation is pending (§3b
    placeholder). -/
theorem categorical_jet_prolongation {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C]
    (cj : CategoricalJet C) (jp : CategoricalJetProlongation cj) :
    cj.jetEval ≫ jp.connection = jp.prolonged_connection ≫ cj.jetEval :=
  jp.commutes

/-- **Categorical transport equation**: `ℏ_q π_V(∇ψ) = Ĥ_q(ψ)`.
    (In LaTeX: `\hat{H}_q`; distinct from the q-shuffle Hopf algebra
    `\mathcal{H}_q` of Ch 2 and the hook-length product `H_q(λ)` of
    the knot chapter.)
    LaTeX: `\label{def:categorical-transport}` -/
structure CategoricalTransport (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] where
  /-- The categorical jet data. -/
  jet : CategoricalJet C
  /-- The instanton connection. -/
  instanton : @CategoricalInstanton C _ _ _ jet.frobHopf
  /-- The vertical projection of the covariant derivative `π_V(∇ψ)`. -/
  proj_V_nabla : jet.jetObj ⟶ jet.jetObj
  /-- The q-Hamiltonian `Ĥ_q` (LaTeX `\hat{H}_q`). -/
  hamiltonian : jet.jetObj ⟶ jet.jetObj
  /-- **Transport equation**: `π_V(∇ψ) = Ĥ_q`. -/
  transport_eq : proj_V_nabla = hamiltonian

/-- The transport equation implies `Ĥ_q − π_V ∇ = 0`. -/
theorem kernel_condition {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C]
    (ct : CategoricalTransport C) :
    ct.hamiltonian - ct.proj_V_nabla = 0 := by
  rw [ct.transport_eq]
  simp [sub_self]

end QOU

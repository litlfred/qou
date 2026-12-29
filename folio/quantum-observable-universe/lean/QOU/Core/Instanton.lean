import QOU.Core.Structures
import MathlibExt.GroundRingCore
import Mathlib.CategoryTheory.Linear.Basic

/-!
# §1¾  d_q² and Jet

The q-deformed exterior derivative `d_q`, jet objects and jet prolongation. Categorical
instantons, and the transport equation that uses them, are in `QOU.Core.CategoricalInstanton`,
because an instanton carries a connection with its Leibniz rule and its curvature.
-/


open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-! ## §1¾  d_q², Jet -/

/-- **Categorical q-deformed exterior derivative**.

    On a quantum observable universe with contact projections
    `π_V = θ_A ∧ ι_ξ`, `π_H = id − π_V` and substrate parameter `q`, the q-deformed exterior derivative is
    `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`.

    LaTeX: `\label{def:categorical-q-ext-deriv}` -/
structure CategoricalQExtDeriv (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  /-- The Frobenius–Hopf object `A` in `C`. -/
  frobHopf : @FrobeniusHopfData C _ _ _
  /-- The classical differential `d : Ωᵏ(A) → Ωᵏ⁺¹(A)`. -/
  d_classical : frobHopf.obj ⟶ frobHopf.obj
  /-- The vertical contact projection `π_V = θ_A ∧ ι_ξ`. -/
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

/-- The horizontal projection `π_H = id − π_V`, complementary to `π_V`.
    Moved here 2026-12-27 from the content-block copy
    `dynamics-of-the-vacuum/categorical-q-ext-deriv.lean` (owner card
    2026-12-27, one definition per name). -/
def CategoricalQExtDeriv.proj_H {C : Type u}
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

-- `kernelIncl_exact` restated the hypothesis `CategoricalJet.exact` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch2/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `CategoricalJet.exact`.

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

-- `categorical_jet_prolongation` restated the hypothesis `CategoricalJetProlongation.commutes` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch3/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `CategoricalJetProlongation.commutes`.

end QOU

import QOU.Core.LeibnizConnectionCurvature

/-!
# Categorical instantons

A **categorical instanton** (`def:categorical-instanton`) on a Frobenius–Hopf object `A` is a
connection `∇ : A ⟶ A ⊗ Ω¹` with its Leibniz rule whose curvature `F_∇ = ∇²` is fixed by the
Hodge star of the two-forms: `F_∇ ≫ (A ◁ ⋆) = F_∇`.

The curvature is not a free field. It is `QOU.LeibnizConnection.curvature`, the composite of `∇`
with its extension `∇₁(a ⊗ ω) = ∇(a) ∧ ω + a ⊗ δω` to one-forms, and `curvature_formula` writes
it out. The two-forms `Ω²`, the wedge `Ω¹ ⊗ Ω¹ ⟶ Ω²`, antisymmetric for the braiding, and the
differential `δ : Ω¹ ⟶ Ω²` of the constant one-forms are part of the data, as they are for
`QOU.LeibnizConnection.curvature`.

* `CategoricalInstanton.ofFlat`: every flat connection is an instanton for every Hodge star.
* `zeroConnection`: the zero connection. It satisfies the Leibniz rule and is flat.
* `CategoricalInstanton.exists`: so for every choice of forms and every Hodge star there is an
  instanton, with zero curvature. On `A = 𝟙` there is no other: the zero connection is the only one
  when the unit of `A` is an epimorphism (`LeibnizConnection.nabla_eq_zero_of_epi_unit`).

An instanton with non-zero curvature is `QOU.QuaternionInstanton.instanton`, in
`QOU.Core.QuaternionInstanton`.

Until bean qou-vqbn the structure held the connection and the curvature as two unrelated
endomorphisms of `A`.
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Categorical instanton**: a connection whose curvature is self-dual
    with respect to the q-Hodge star `⋆_q`.

    LaTeX: `\label{def:categorical-instanton}` -/
structure CategoricalInstanton {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.Preadditive C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) where
  /-- The connection `∇ : A ⟶ A ⊗ Ω¹`, with its Leibniz rule. -/
  connection : LeibnizConnection fh
  /-- The object of two-forms `Ω²`. -/
  Omega2 : C
  /-- The wedge product of constant one-forms. -/
  wedge : connection.Omega1 ⊗ connection.Omega1 ⟶ Omega2
  /-- The wedge product is antisymmetric for the braiding. -/
  wedge_antisymm : (β_ connection.Omega1 connection.Omega1).hom ≫ wedge = -wedge
  /-- The differential of a constant one-form. -/
  dOmega : connection.Omega1 ⟶ Omega2
  /-- The q-Hodge star on two-forms, an involution. -/
  hodge : CatHodgeInvolution Omega2
  /-- **Self-duality**: `⋆_q(F_∇) = F_∇`, for the curvature `F_∇ = ∇²`. -/
  self_dual : connection.curvature wedge dOmega ≫ fh.obj ◁ hodge.star =
    connection.curvature wedge dOmega

section Existence

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C] {fh : FrobeniusHopfData C}

namespace CategoricalInstanton

/-- The **curvature** `F_∇ = ∇² : A ⟶ A ⊗ Ω²` of an instanton. -/
def curvature (I : CategoricalInstanton fh) : fh.obj ⟶ fh.obj ⊗ I.Omega2 :=
  I.connection.curvature I.wedge I.dOmega

/-- The curvature is the square of the connection: `F(a) = ∇₁(∇ a)`, with
`∇₁(a ⊗ ω) = ∇(a) ∧ ω + a ⊗ δω`. -/
theorem curvature_formula (I : CategoricalInstanton fh) :
    I.curvature = I.connection.nabla ≫
      (I.connection.nabla ▷ I.connection.Omega1 ≫ (α_ _ _ _).hom ≫ fh.obj ◁ I.wedge +
        fh.obj ◁ I.dOmega) :=
  rfl

/-- The Hodge star on `A`-valued two-forms. -/
def formHodge (I : CategoricalInstanton fh) : CatHodgeInvolution (fh.obj ⊗ I.Omega2) where
  star := fh.obj ◁ I.hodge.star
  star_sq := by rw [← whiskerLeft_comp, I.hodge.star_sq, whiskerLeft_id]

theorem isSelfDual (I : CategoricalInstanton fh) : I.formHodge.IsSelfDual I.curvature :=
  I.self_dual

/-- **A flat connection is an instanton**, for every Hodge star. -/
def ofFlat (D : LeibnizConnection fh) {Ω₂ : C} (w : D.Omega1 ⊗ D.Omega1 ⟶ Ω₂)
    (hw : (β_ D.Omega1 D.Omega1).hom ≫ w = -w) (δ : D.Omega1 ⟶ Ω₂)
    (hodge : CatHodgeInvolution Ω₂) (hflat : D.IsFlat w δ) : CategoricalInstanton fh where
  connection := D
  Omega2 := Ω₂
  wedge := w
  wedge_antisymm := hw
  dOmega := δ
  hodge := hodge
  self_dual := by rw [show D.curvature w δ = 0 from hflat, Limits.zero_comp]

theorem ofFlat_curvature (D : LeibnizConnection fh) {Ω₂ : C} (w : D.Omega1 ⊗ D.Omega1 ⟶ Ω₂)
    (hw : (β_ D.Omega1 D.Omega1).hom ≫ w = -w) (δ : D.Omega1 ⟶ Ω₂)
    (hodge : CatHodgeInvolution Ω₂) (hflat : D.IsFlat w δ) :
    (ofFlat D w hw δ hodge hflat).curvature = 0 :=
  hflat

end CategoricalInstanton

/-- The zero connection with one-forms `Ω`. Both sides of its Leibniz rule are zero. -/
def zeroConnection (fh : FrobeniusHopfData C) (Ω : C) : LeibnizConnection fh where
  Omega1 := Ω
  nabla := 0
  leibniz_rhs := 0
  leibniz := Limits.comp_zero
  isLeibniz := by
    rw [CategoricalConnection.IsLeibniz, CategoricalConnection.leibnizSum_eq]
    simp

theorem zeroConnection_isFlat (fh : FrobeniusHopfData C) {Ω Ω₂ : C} (w : Ω ⊗ Ω ⟶ Ω₂)
    (δ : Ω ⟶ Ω₂) : (zeroConnection fh Ω).IsFlat w δ :=
  Limits.zero_comp

/-- **Existence of categorical instantons.** For all one-forms, two-forms, antisymmetric wedge
products, differentials of constant one-forms and Hodge stars there is an instanton with these
data. Its curvature, the square of its connection, is zero. -/
-- Ref: [atiyah1978]
theorem CategoricalInstanton.exists (fh : FrobeniusHopfData C) {Ω Ω₂ : C} (w : Ω ⊗ Ω ⟶ Ω₂)
    (hw : (β_ Ω Ω).hom ≫ w = -w) (δ : Ω ⟶ Ω₂) (hodge : CatHodgeInvolution Ω₂) :
    ∃ I : CategoricalInstanton fh,
      (I.connection.Omega1 = Ω ∧ I.Omega2 = Ω₂ ∧ HEq I.wedge w ∧ HEq I.dOmega δ ∧
        HEq I.hodge hodge) ∧ I.curvature = 0 :=
  ⟨.ofFlat (zeroConnection fh Ω) w hw δ hodge (zeroConnection_isFlat fh w δ),
    ⟨rfl, rfl, HEq.rfl, HEq.rfl, HEq.rfl⟩, zeroConnection_isFlat fh w δ⟩

/-- If the unit `𝟙 ⟶ A` is an epimorphism, for example when `A = 𝟙`, the zero connection is the
only one: a derivation kills the unit. -/
theorem LeibnizConnection.nabla_eq_zero_of_epi_unit (D : LeibnizConnection fh) [Epi fh.unit] :
    D.nabla = 0 := by
  rw [← cancel_epi fh.unit, Limits.comp_zero]
  exact MathlibExt.ModuleConnection.unit_comp_eq_zero_of_isDerivation D.isDerivation

end Existence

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

    Stated as `s ≫ f = t ≫ f` rather than `s ≫ f = 0`. -/
class HasCategoricalIrreducibility {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.Preadditive C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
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
    [CategoryTheory.Preadditive C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
    {frobHopf : FrobeniusHopfData C}
    {adjointObj : C}
    {adjointInclusion : adjointObj ⟶ frobHopf.obj}
    (inst : CategoricalInstanton frobHopf)
    [h : HasCategoricalIrreducibility adjointObj adjointInclusion inst] :
    Subsingleton ((𝟙_ C) ⟶ adjointObj) := by
  haveI := h.form_mono
  exact ⟨fun s t => (CategoryTheory.cancel_mono _).mp (h.form_indistinguishes s t)⟩

-- `categorical_self_duality` restated the hypothesis `CategoricalInstanton.self_dual` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch4/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `CategoricalInstanton.self_dual`.


/-- **Categorical transport equation**: `ℏ_q π_V(∇ψ) = Ĥ_q(ψ)`.
    (In LaTeX: `\hat{H}_q`; distinct from the q-shuffle Hopf algebra
    `\mathcal{H}_q` of Ch 2 and the hook-length product `H_q(λ)` of
    the knot chapter.)
    LaTeX: `\label{def:categorical-transport}` -/
structure CategoricalTransport (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.Preadditive C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.MonoidalPreadditive C] [CategoryTheory.BraidedCategory C] where
  /-- The categorical jet data. -/
  jet : CategoricalJet C
  /-- The instanton connection. -/
  instanton : CategoricalInstanton jet.frobHopf
  /-- The vertical projection of the covariant derivative `π_V(∇ψ)`. -/
  proj_V_nabla : jet.jetObj ⟶ jet.jetObj
  /-- The q-Hamiltonian `Ĥ_q` (LaTeX `\hat{H}_q`). -/
  hamiltonian : jet.jetObj ⟶ jet.jetObj
  /-- **Transport equation**: `π_V(∇ψ) = Ĥ_q`. -/
  transport_eq : proj_V_nabla = hamiltonian

/-- The transport equation implies `Ĥ_q − π_V ∇ = 0`. -/
theorem kernel_condition {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.Preadditive C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
    (ct : CategoricalTransport C) :
    ct.hamiltonian - ct.proj_V_nabla = 0 := by
  rw [ct.transport_eq]
  simp [sub_self]

end QOU

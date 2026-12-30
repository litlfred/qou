import QOU.Core.Basic
import QOU.Core.Glossary
import MathlibExt.VacuumAlgebra
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import BraidKnotOctonion.KeystoneBalancedRibbon
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.Types.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Basic
import Mathlib.CategoryTheory.NatTrans
import Mathlib.CategoryTheory.Monoidal.NaturalTransformation
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic

/-!
# §1  Categorical Foundations

Core categorical structures for the Quantum Observable Universe:
`FrobeniusHopfData`, `QuantumUniverse`, `QuantumObservableUniverse`,
and the Tannaka–Krein gauge group.

LaTeX source: `chapters/quantum-observable-universe.tex`, §1.

## References

- [lusztig1993] G. Lusztig, *Introduction to Quantum Groups*, Birkhäuser 1993.
- [kock2004] J. Kock, *Frobenius Algebras and 2D TQFTs*, CUP 2004.
-/


open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU
open _root_.MathlibExt

/-! ## §1  Categorical Foundations -/

universe u v w

-- The category structure on `Type w` is Mathlib's `CategoryTheory.types`
-- (`Mathlib.CategoryTheory.Types.Basic`). A local duplicate instance used to sit here,
-- justified as "`Mathlib.CategoryTheory.Types` does not exist at f897ebcf"; it did exist
-- (`Mathlib/CategoryTheory/Types.lean`). The duplicate was definitionally equal to
-- Mathlib's only while Mathlib's morphisms were bare functions; from v4.35 they are
-- `TypeCat.Hom`, so the duplicate split `Type` into two categories.

/-- **Frobenius–Hopf data** in a monoidal category.

    An object `A` equipped with a Hopf algebra structure `(μ, η, Δ, ε, S)` and
    a Frobenius form `λ : A → 𝟙` such that the pairing `A ⊗ A → μ → A → λ → 𝟙`
    is non-degenerate and the Frobenius relation holds.

    LaTeX: used in `\label{def:quantum-universe}`, item (ii).
    Ref: [kock2004] -/
structure FrobeniusHopfData (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  /-- The underlying object in `C`. -/
  obj : C
  /-- Multiplication morphism `μ : A ⊗ A → A`. -/
  mul : (obj ⊗ obj) ⟶ obj
  /-- Unit morphism `η : 𝟙 → A`. -/
  unit : (𝟙_ C) ⟶ obj
  /-- Comultiplication morphism `Δ : A → A ⊗ A`. -/
  comul : obj ⟶ (obj ⊗ obj)
  /-- Counit morphism `ε : A → 𝟙`. -/
  counit : obj ⟶ (𝟙_ C)
  /-- Antipode morphism `S : A → A`. -/
  antipode : obj ⟶ obj
  /-- Frobenius form `λ : A → 𝟙`. -/
  frobeniusForm : obj ⟶ (𝟙_ C)
  /-- Coevaluation morphism `η̃ : 𝟙 → A ⊗ A`, the dual datum to the
      evaluation `ev = μ ≫ λ : A ⊗ A → 𝟙`.  Together with `ev`, this
      exhibits `A` as self-dual in the monoidal category `C`. -/
  coevaluation : (𝟙_ C) ⟶ (obj ⊗ obj)
  /-- **Snake identity (left).**  The composite
      `A →[ρ⁻¹] A ⊗ 𝟙 →[A ◁ coev] A ⊗ (A ⊗ A) →[α⁻¹] (A ⊗ A) ⊗ A
       →[ev ▷ A] 𝟙 ⊗ A →[λ_] A`
      equals `id_A`, where `ev = μ ≫ λ`.  This is one half of the exact
      self-pairing making `A` self-dual. -/
  pairing_snake_left :
    (ρ_ obj).inv ≫ (obj ◁ coevaluation) ≫ (α_ obj obj obj).inv ≫
      ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
  /-- **Snake identity (right).**  The composite
      `A →[λ_⁻¹] 𝟙 ⊗ A →[coev ▷ A] (A ⊗ A) ⊗ A →[α] A ⊗ (A ⊗ A)
       →[A ◁ ev] A ⊗ 𝟙 →[ρ_] A`
      equals `id_A`. -/
  pairing_snake_right :
    (λ_ obj).inv ≫ (coevaluation ▷ obj) ≫ (α_ obj obj obj).hom ≫
      (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom = 𝟙 obj
  /-- **Frobenius relation**: `μ ≫ Δ = (Δ ▷ A) ≫ α ≫ (A ◁ μ)`.
      Comultiplication is a map of right `A`-modules. Axiom 3 of
      `def:frobenius-hopf-aether` also states the left-module form
      `μ ≫ Δ = (A ◁ Δ) ≫ α⁻¹ ≫ (μ ▷ A)`, which is not a field here. -/
  frobenius_relation :
    mul ≫ comul = (comul ▷ obj) ≫ (α_ obj obj obj).hom ≫ (obj ◁ mul)
  /-- **Left unit law.**  `η ▷ A ≫ μ = λ_A`.  Axiom 1 of
      `def:frobenius-hopf-aether` says `(μ, η)` make `A` an *associative
      unital* algebra object; this is half of "unital".

      Field shape matches `CategoryTheory.MonObj.one_mul` exactly, so
      `toMonObj` is a field-for-field transport. -/
  one_mul : unit ▷ obj ≫ mul = (λ_ obj).hom
  /-- **Right unit law.**  `A ◁ η ≫ μ = ρ_A`.  The other half of "unital". -/
  mul_one : obj ◁ unit ≫ mul = (ρ_ obj).hom
  /-- **Associativity.**  `(μ ▷ A) ≫ μ = α ≫ (A ◁ μ) ≫ μ` — the "associative"
      of axiom 1.  Matches `CategoryTheory.MonObj.mul_assoc`. -/
  mul_assoc : (mul ▷ obj) ≫ mul = (α_ obj obj obj).hom ≫ (obj ◁ mul) ≫ mul
  /-- **Left counit law.**  `Δ ≫ ε ▷ A = λ_A⁻¹`.  Axiom 2 says `(Δ, ε)` make
      `A` a *coassociative counital* coalgebra object; this is half of
      "counital".  Matches `CategoryTheory.ComonObj.counit_comul`. -/
  counit_comul : comul ≫ counit ▷ obj = (λ_ obj).inv
  /-- **Right counit law.**  `Δ ≫ A ◁ ε = ρ_A⁻¹`. -/
  comul_counit : comul ≫ obj ◁ counit = (ρ_ obj).inv
  /-- **Coassociativity.**  The "coassociative" of axiom 2.  Matches
      `CategoryTheory.ComonObj.comul_assoc`. -/
  comul_assoc :
    comul ≫ obj ◁ comul = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom
  /-- **Antipode axiom 1 — `S` reverses multiplication.**
      `μ ≫ S = (S ⊗ S) ≫ β ≫ μ`, in elements `S(ab) = S(b)S(a)`.

      This is the braiding-carrying half of the antipode package and is why
      the structure now requires `[BraidedCategory C]`: "reverses" is not
      statable without a way to exchange the two tensor factors.  That is no
      new demand on the framework — `def:frobenius-hopf-aether` already
      says the substrate is available at the level of a *quantum universe*,
      and `def:quantum-universe` is braided monoidal.

      **This axiom family REPLACED the convolution condition on 2026-09-15**
      (owner decision, beans `qou-c64q` / `qou-aawz`).  See the module
      docstring of `QOU.QuantumObservableUniverse.FrobeniusHopfModelDichotomy`
      for why: the convolution condition
      `Δ ≫ (S ▷ A) ≫ μ = ε ≫ η` — which is Mathlib's
      `HopfObj.antipode_left`, and which this structure carried from
      2026-09-14 to 2026-09-15 — has **no non-trivial model over a field**.
      It is not merely unsatisfied by the natural candidates; it forces
      `dim A ≤ 1`.

      The three theorems recording that are **not** deleted.  They are
      restated to take the convolution condition as an explicit hypothesis
      rather than to read it off a field, which is strictly stronger: they
      now constrain *any* morphism satisfying it, not only a structure that
      declares it. -/
  antipode_anti_mul :
    mul ≫ antipode =
      (antipode ⊗ₘ antipode) ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ mul
  /-- **Antipode axiom 2 — `S` reverses comultiplication.**
      `S ≫ Δ = Δ ≫ β ≫ (S ⊗ S)`, in elements
      `Δ(S x) = Σ S(x₂) ⊗ S(x₁)`. -/
  antipode_anti_comul :
    antipode ≫ comul =
      comul ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ (antipode ⊗ₘ antipode)
  /-- **Antipode axiom 3 — `S` fixes the unit.**  `η ≫ S = η`. -/
  antipode_unit : unit ≫ antipode = unit
  /-- **Antipode axiom 4 — `S` preserves the counit.**  `S ≫ ε = ε`. -/
  antipode_counit : antipode ≫ counit = counit
  /-- **Antipode axiom 5 — `S` preserves the Frobenius form (unimodular specialization).**

      (Until 2026-12-05 this was axiom 6; the old axiom 5, `S ≫ S = 𝟙_A`, was dropped by the
      owner on that date: it fails on Taft `H₄` and on `O_q(SU(2))`, `u_q(𝔰𝔩₂)` at `q ≠ ±1`, and no
      result needed it beyond the two embeddings `toTwistedPivotal` and
      `fiber_adjoint_involution_exists`, which now take it, or its weakening, as a hypothesis.
      See `FrobeniusHopfData.AntipodeInvolutive`.)
      `S ≫ λ = λ`, so the pairing `⟨a, b⟩ = λ(ab)` is `S`-invariant.

      **Scope (`TN-1`):** holds when the Radford distinguished grouplike modulus
      is trivial (`g = 1`, e.g. `k[G]` and compact `O_q(G)` Haar states where
      `h_q ∘ S = h_q`), and fails on non-unimodular Hopf algebras such as `H_4`
      (`λ(GX) = 1 ≠ 0 = λ(S(GX))`), which satisfy the modular-shifted law in
      `TwistedPivotalFrobeniusHopfData`. -/
  antipode_frobeniusForm : antipode ≫ frobeniusForm = frobeniusForm

namespace FrobeniusHopfData

variable {C : Type u} [CategoryTheory.Category.{v} C]
  [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
  (F : FrobeniusHopfData C)

/-- **Evaluation** `ev = μ ≫ ∫_A : A ⊗ A → 𝟙`.  Together with `coevaluation`
    and the two snake identities, this exhibits `A` as self-dual. -/
def ev : (F.obj ⊗ F.obj) ⟶ (𝟙_ C) := F.mul ≫ F.frobeniusForm

/-- **Left categorical trace** of `f : A → A`, obtained by closing the loop on
    the left: `𝟙 →[coev] A ⊗ A →[f ▷ A] A ⊗ A →[ev] 𝟙`. -/
def leftTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (f ▷ F.obj) ≫ F.ev

/-- **Right categorical trace** of `f : A → A`, closing the loop on the right:
    `𝟙 →[coev] A ⊗ A →[A ◁ f] A ⊗ A →[ev] 𝟙`. -/
def rightTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (F.obj ◁ f) ≫ F.ev

end FrobeniusHopfData

/-- **Quantum Universe** over a commutative ring `R`.

    A triple `(C, A, τ)` where `C` is a `k`-linear **braided** monoidal
    category, `A` is a Frobenius–Hopf object in `C`, and `τ` is a fibre
    functor.  The deformation parameter `q` is not part of the base
    definition; it enters via the substrate parameter
    (Definition 1.x, `ArchimedeanAetherField`).

    **Rigidity is deliberately absent here.**  A quantum universe is
    braided but need not have duals; duals are imposed one level up, on
    `QuantumObservableUniverse`, where they carry the antiparticles and
    permit a strand to close into a knot.  Do not add a `RigidCategory`
    instance to this structure.

    LaTeX: `\label{def:quantum-universe}` -/
structure QuantumUniverse (R : Type w) [CommRing R] where
  /-- The monoidal category `C`. Represented as an opaque type with
      `Category` and `MonoidalCategory` instances. -/
  C : Type u
  [catInst : CategoryTheory.Category.{v} C]
  [monInst : CategoryTheory.MonoidalCategory C]
  /-- **Hom-sets are abelian groups.**  Carried because the paper's
      `R`-linearity (below) presupposes it, and because universal 1-forms
      `Ω¹(A) = ker μ` and semisimple block data (`SemisimpleBlockData` below)
      use zero morphisms and finite sums.

      Note this REPLACES a bare `HasZeroMorphisms` field.  `Preadditive`
      supplies zero morphisms already, so carrying both would put two
      `HasZeroMorphisms` instances on `C` and make `p_b ≫ p_b' = 0`
      ambiguous. -/
  [preInst : @CategoryTheory.Preadditive C catInst]
  /-- **`C` is `R`-linear.**  Every hom-set is an `R`-module and composition
      is `R`-bilinear — verbatim `def:rigid-monoidal-category`, and what
      `def:quantum-universe` means by "an `R`-linear braided monoidal
      category".

      This is `CategoryTheory.Linear`, which takes `Preadditive` as a
      prerequisite; the two are a stack, not alternatives. -/
  [linInst : @CategoryTheory.Linear R _ C catInst preInst]
  /-- **Temporal braiding.**  The exchange of two adjacent systems is a
      process with a direction: `c_{V,W} : V ⊗ W ≅ W ⊗ V`, not required to
      be symmetric.  The hexagon identities are part of the class, and are
      what make an interaction independent of the order in which its
      pairwise crossings are written. -/
  [braidedInst : @CategoryTheory.BraidedCategory C catInst monInst]
  /-- **The balancing twist** `θ_X : X ⟶ X` (axiom 1, categorical half).

      This is what makes the substrate parameter `q` *derivable rather than
      carried*.  On the defining representation the twist axiom forces
      `θ_V = q^{1/2} · id_V` (`rem:sqrt-q-ribbon-structure`), so `q` is read
      off the structure; there is deliberately **no `q` field**, since a
      distinguished element would smuggle in as data the thing the framework
      claims to derive.

      Three further things it supplies, none of which the previous
      `[BraidedCategory]` alone gave:

      1. **Framing.**  Without a twist a braid closure is only a *framed* link
         invariant — `tr_M(β)` depends on the writhe of the braid word rather
         than on the knot.  Since masses are read off knots, that dependence
         would be fatal.
      2. **Sphericality on all of `C`.**  Axiom 3 gives left-trace =
         right-trace on `End(A)` only, but the Markov trace closes strands of
         `V^{⊗n}`, not of `A`.  Ribbon = braided + spherical extends it to the
         objects the knot theory actually uses.
      3. **A legible classical boundary.**  `BalancedCategory.ofSymmetric`
         proves every symmetric category is balanced with `θ = 𝟙`, so the
         classical case is `θ = 𝟙`, i.e. `q = 1` — a *describable member*, not
         an excluded one.  This is why the fix is "add the twist", not "forbid
         symmetric": `q → 1` must stay inside the category it is a limit of.

      Uses the in-repo `BalancedCategory` (bean `rtrb`, sorry-free) since
      Mathlib has no ribbon layer. -/
  [balancedInst : @QOU.BraidKnot.Balanced.BalancedCategory C catInst monInst braidedInst]
  /-- The Frobenius–Hopf object `A` in `C`. -/
  frobHopf : @FrobeniusHopfData C catInst monInst braidedInst
  /-- The **transcription functor** (fibre functor) `τ : C ⥤ R-Mod` of
      `def:quantum-universe` item 3.  It lands in `ModuleCat R` (not `Type`), and
      the paper's requirements are carried as the instance fields below:
      monoidal (`fibreMonoidal`), faithful (`fibreFaithful`), additive and
      `R`-linear (`fibreAdditive`, `fibreLinear`).  Exactness is not carried:
      `C` is not assumed abelian.  Its monoidal automorphisms form the gauge
      group `QuantumUniverse.gaugeGroup = Aut⊗(τ)`. -/
  fibreFunctor : @CategoryTheory.Functor C catInst (ModuleCat.{w} R) inferInstance
  /-- `τ` is (strong) monoidal: `τ(X ⊗ Y) ≅ τX ⊗_R τY`, `τ𝟙 ≅ R`, coherently. -/
  [fibreMonoidal : @CategoryTheory.Functor.Monoidal C catInst monInst (ModuleCat.{w} R) inferInstance
    inferInstance fibreFunctor]
  /-- `τ` is faithful. -/
  [fibreFaithful : @CategoryTheory.Functor.Faithful C catInst (ModuleCat.{w} R) inferInstance
    fibreFunctor]
  /-- `τ` is additive. -/
  [fibreAdditive : @CategoryTheory.Functor.Additive C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance fibreFunctor]
  /-- `τ` is `R`-linear. -/
  [fibreLinear : @CategoryTheory.Functor.Linear R _ C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance linInst inferInstance fibreFunctor]
  /-- **Symmetric Frobenius** (axiom 3 — untwisted / centralizer specialization).
      Closing a loop on the left and closing it on the right compute the same
      endomorphism of the unit. This is the equality of the two traces and no
      more: it does not by itself say that the Frobenius form `∫_A` is symmetric
      or that the Nakayama automorphism `ν` is the identity.

      **Scope (`TN-2`):** holds at `q = 1` (`O(G)`) and on the Cartan weight
      centralizer `[K^{⊗n}, -] = 0` (`QOU.IwahoriHecke.QTraceCyclic`, hence on
      `H_n(q)` and ribbon traces in `Rep(SU_q(2))`). On full `O_q(SU(2))` at
      `q ≠ ±1`, Woronowicz's Haar state `h_q` has non-trivial modular Nakayama
      automorphism `ν` (`h_q(ab) = h_q(b ν(a))`, `h_q([α, δ]) = (q² - 1)/(q² + 1) ≠ 0`),
      which is captured by `TwistedQuantumUniverse` below. -/
  frobenius_symmetric : ∀ f : frobHopf.obj ⟶ frobHopf.obj,
    frobHopf.leftTrace f = frobHopf.rightTrace f
  /-- **The ground ring is `End(𝟙_C)`.**  Scalar invariants of morphisms and
      objects (categorical traces, ribbon twist scalars, and `SemisimpleBlockData`
      weights) land in `R` rather than in `End(𝟙_C)` via this isomorphism.
      That is a genuine extra assumption, NOT a consequence of `R`-linearity:
      `Linear R C` supplies only a ring map `R → End(𝟙_C)`, `r ↦ r • 𝟙`,
      and its being bijective needs `𝟙` simple.  Carried explicitly so the
      assumption is visible instead of hiding in a docstring.

      Surfaced on the paper side in `def:quantum-universe`. -/
  unitEndEquiv : R ≃+* CategoryTheory.End (𝟙_ C)
  /-- **`A` admits a universal first-order calculus.**  `Ω¹(A)` is a
      kernel of the multiplication `μ : A ⊗ A ⟶ A` in `C`: an object with a
      morphism `ι : Ω¹(A) ⟶ A ⊗ A` such that `ι ≫ μ = 0`.

      This is the noncommutative universal calculus, not Mathlib's
      `KaehlerDifferential` (which needs a commutative algebra and is the
      quotient `I/I²` of this kernel).  In `ModuleCat R`, for an algebra
      `A`, it is realised by `QOU.MathlibExt.UniversalDifferentials.Ω1`.

      Carried as a fork plus its universal property rather than as a
      `HasKernels C` instance: the paper needs this one kernel, not every
      kernel in `C`.  It replaces a bare `differentialForms : Type*`, which
      any type satisfied. -/
  differentialForms : CategoryTheory.Limits.KernelFork frobHopf.mul
  /-- The fork `differentialForms` is a limit: `Ω¹(A)` *is* the kernel of
      `μ`, not merely some object mapping into `A ⊗ A` and killed by `μ`. -/
  differentialForms_isLimit : CategoryTheory.Limits.IsLimit differentialForms

section SemisimpleBlocks

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- **Finite Wedderburn Semisimple Block Data** (`qou-ig2d`, Owner Ruling `2026-11-19`).

    Factored out of `QuantumUniverse` and `QuantumObservableUniverse` so that infinite
    Peter–Weyl coordinate algebras (such as `O(SU(2))` and `O_q(SU(2))`) and nilpotent jet
    thickenings satisfy the 3-axiom `QuantumUniverse` / `QuantumObservableUniverse` definitions
    directly, while finite semisimple substrates and `n`-strand Iwahori–Hecke quotients `H_n(q)`
    (away from roots of unity, `[n]_q! ∈ Rˣ`) carry their orthogonal central idempotents and
    invertible Frobenius weights / quantum dimensions explicitly via `SemisimpleBlockData U`. -/
structure SemisimpleBlockData {R : Type w} [CommRing R]
    (U : QuantumUniverse.{u, v, w} R) where
  /-- Finite index type of non-negligible Wedderburn blocks. -/
  blocks : Type v
  [blocksFintype : Fintype blocks]
  /-- The central idempotent `p_λ` of each block. -/
  centralIdem : blocks → (U.frobHopf.obj ⟶ U.frobHopf.obj)
  /-- Each `p_λ` is idempotent. -/
  centralIdem_idem : ∀ b, centralIdem b ≫ centralIdem b = centralIdem b
  /-- **Blocks do not mix:** distinct central idempotents are orthogonal. -/
  centralIdem_orthogonal : ∀ b b', b ≠ b' → centralIdem b ≫ centralIdem b' = 0
  /-- **The blocks span:** `∑_λ p_λ = 𝟙_A`. -/
  centralIdem_complete : ∑ b, centralIdem b = 𝟙 U.frobHopf.obj
  /-- The Frobenius weight `∫_A p_λ` of each block in `R`. -/
  frobWeight : blocks → R
  /-- Every block's Frobenius weight is invertible in `R`. -/
  frobWeight_isUnit : ∀ b, IsUnit (frobWeight b)
  /-- The quantum dimension `dim_q(λ)` of each block in `R`. -/
  dimQ : blocks → R
  /-- Every block's quantum dimension is invertible in `R`. -/
  dimQ_isUnit : ∀ b, IsUnit (dimQ b)

end SemisimpleBlocks

/-- **Quantum Observable Universe** over a commutative ring `R`.

    A quantum universe that satisfies the Noether axioms N0 and N1 and the Wigner axioms W0–W2.
    In the older numbering used below, (0) = W0, (i) = W1, (ii) = N1, (iii) = W2, and
    `vacuumNoetherian` = N0. W3 (two-strand chirality) is a field of `QOUModel`, not of this one:
    (0)   rigidity: every object has a dual.  This is the antiparticle
          condition — a dual is a worldline read backwards, `ev` and `coev`
          are pair annihilation and creation — and it is what lets a strand
          bend back on itself, hence what lets a braid close into a knot.
          It is imposed here rather than on `QuantumUniverse`.
    (i)   the Frobenius form on `A` is non-degenerate — an exact self-pairing,
          already enforced structurally by the snake identities in
          `FrobeniusHopfData`.
    (ii)  `Hom_C(𝟙, Ad(A))` is trivial — no non-trivial invariant adjoint
          morphisms.
    (iii) categorical volume constraint: the fundamental object `V` of
          categorical dimension 2 admits a non-degenerate epimorphism
          `ε : Λ²V → 𝟙` preserved by the rigid dualities.  Formalised
          below under the **strong (iso) reading** — see the fields.

    LaTeX: `\label{def:quantum-observable-universe}` -/
structure QuantumObservableUniverse (R : Type w) [CommRing R]
    extends QuantumUniverse.{u, v} R where
  /-- **Rigidity** (condition 0): every object of `C` has left and right
      duals, with `ev`/`coev` satisfying the snake identities. -/
  [rigidInst : @CategoryTheory.RigidCategory C catInst monInst]
  /-- The adjoint object `Ad(A)` in `C`, carrying the adjoint action of the
      Hopf algebra `A` on itself.  In a braided monoidal category it is
      constructed from `(A, μ, Δ, S)` and the braiding; that construction is
      not available here, so the object is provided together with the three
      fields below, which pin down enough of its relationship to `A` that a
      degenerate choice cannot satisfy them.

      **This was previously a free field**, with nothing linking it to
      `frobHopf`.  That made `adjoint_vanishing` satisfiable by taking
      `adjointObj := 0` — the zero object has `Hom(𝟙, 0) = 0` trivially — so
      an instance could satisfy "no hidden global symmetries" by having no
      adjoint object at all.  See bean `qou-fav8`. -/
  adjointObj : C
  /-- `Ad(A)` sits inside `A`.  The adjoint action is an action of `A` on
      itself, so its carrier is part of `A` rather than an unrelated object. -/
  adjointIncl : adjointObj ⟶ frobHopf.obj
  /-- The inclusion is a subobject inclusion. -/
  adjoint_mono : CategoryTheory.Mono adjointIncl
  /-- **`Ad(A)` carries no trivial summand**: it lands in `ker ε`.

      This is what makes condition (ii) a statement with content.  The full
      `A` always contains the unit `η : 𝟙 → A`, so `Hom(𝟙, A) = 0` is false
      for any nontrivial `A` and cannot be what the axiom means.  The corpus
      is explicit that the trivial part is excluded: `Ad(A)` decomposes "with
      no spin-0 summand" (`brings-qou-axiom-map.md`) and is `≅ V₂`, the
      3-dimensional traceless part, for `SU_q(2)` (`brings-is-qou.lean`).
      That reduced adjoint is taken to land in `ker ε`; this field is part of
      the data and is not derived from a property of `ε`.  (An earlier
      justification read "the adjoint action preserves `ker ε` because `ε` is
      an algebra map".  A multiplicative counit is not available: it forces
      `x = ε(x) • 1` for every `x`, see
      `MultiplicativeCounitCollapse.eq_counit_smul_one`, bean `qou-aj49`.) -/
  adjoint_augmented : adjointIncl ≫ frobHopf.counit = 0
  /-- `Ad(A)` is not the zero object.  Together with the two fields above this
      is what `adjointObj := 0` fails: the only morphism out of the zero
      object is zero. -/
  adjoint_nontrivial : adjointIncl ≠ 0
  /-- **Adjoint vanishing** (condition ii): all morphisms `𝟙 → Ad(A)` in
      `C` are equal.  In an `R`-linear category this is equivalent to
      `Hom_C(𝟙, Ad(A)) = 0`, since the zero morphism is always present
      and all others must equal it.

      Read with the three fields above, this now says what the paper says:
      the *reduced* adjoint has no invariants. -/
  adjoint_vanishing : Subsingleton ((𝟙_ C) ⟶ adjointObj)
  /-- The fundamental object `V` of categorical dimension 2. -/
  fundamentalObj : C
  /-- The exterior square `Λ²V` as an object of `C`.

      **This was previously a free field**, with nothing tying it to
      `fundamentalObj` — so condition (iii) said nothing about `V` at all.  The
      two fields below present it as a *quotient of* `V ⊗ V`, which is the
      weakest true statement that makes it `Λ²` of something rather than an
      arbitrary object.  Same defect and same repair as `adjointObj` above; see
      bean `qou-n1dj` item 3. -/
  exteriorSquare : C
  /-- The antisymmetrisation `π : V ⊗ V ↠ Λ²V`.  The corpus writes this arrow
      with a two-headed `↠` in `VolumeFromRigidity.projection` and in
      `lem:volume-from-rigidity`; the next field is that `↠`. -/
  exteriorSquareProj : (fundamentalObj ⊗ fundamentalObj) ⟶ exteriorSquare
  /-- `Λ²V` is a **quotient** of `V ⊗ V`.

      Deliberately no eigenvalue condition on the braiding.  In a braided
      category the braiding acts on the `q`-exterior square by `-q⁻¹`, not by
      `-1`, so demanding `β ≫ π = -π` would silently impose `q = 1` and rule
      out the quantum group the framework is about. -/
  exteriorSquare_epi : CategoryTheory.Epi exteriorSquareProj
  /-- **Volume constraint** (condition iii), under the **strong (iso)
      reading**: `ε : Λ²V ≅ 𝟙`.

      `def:quantum-observable-universe` writes "non-degenerate epimorphism",
      which admits two readings of unequal strength
      (`VolumeConstraintForcesFibreTwo.lean`):

      | reading | dimension statement | forces |
      |---|---|---|
      | epi onto `𝟙` | `C(N,2) ≠ 0` | `N ≥ 2` — admits the colour fibre `N = 3` |
      | **iso** `Λ²V ≅ 𝟙` | `C(N,2) = 1` | **`N = 2`** |

      The iso is taken because it is the reading under which the axiom does the
      job the corpus proof asks of it: `det(g)` is the scalar by which `g` acts
      on the **top** exterior power, so a constraint on `Λ²V` is a determinant
      constraint exactly when `2 = N`.  Under the weak reading `ε` constrains
      the second elementary symmetric function of the eigenvalues and the step
      to `det(g_V) = 1` does not go through.

      This also removes the vacuity: the previous field was a bare morphism,
      and `QuantumUniverse` supplies `Preadditive C`, so `volumeForm := 0`
      inhabited it for *any* `exteriorSquare`.  An iso cannot be zero unless
      the base ring is trivial — `volumeForm_ne_zero` below.

      LaTeX: `\label{eq:categorical-volume-constraint}` -/
  volumeIso : exteriorSquare ≅ (𝟙_ C)

  /-- **Twist scalar on `V`.**  `θ_V = s • 𝟙_V` with `s` a unit.  This names the scalar the
      twist already carries; `q` is not added as a field.  Paired with the pin below it fixes
      the normalisation of the braiding on `Λ²V`. -/
  twistScalar : R
  /-- Inverse of `twistScalar`. -/
  twistScalarInv : R
  twistScalar_mul_inv : twistScalar * twistScalarInv = 1
  /-- `θ_V = s • 𝟙_V`. -/
  twist_fundamental :
    _root_.MathlibExt.BalancedCategory.twist fundamentalObj = twistScalar • 𝟙 fundamentalObj
  /-- **`Λ²V` is the antisymmetric quotient** (adopted 2026-11-27, proposal
      `docs/audits/2026-11-27-pin-exterior-quotients-proposal.md`): the braiding acts on it by
      `-s⁻¹`.  Without this field `exteriorSquare` could be any quotient of `V ⊗ V`, and
      `V = 𝟙` met condition (iii).

      The scalar is `-s⁻¹`, **not** the Hecke `-q⁻¹` with `θ_V = q^{1/2}`: balancing forces
      `s²c² = 1` on `Λ²V ≅ 𝟙` (`ExteriorQuotientNormalisation.exteriorSquare_balancing`), and
      the pair `θ_V = q^{1/2}`, `c = -q⁻¹` forces `q = 1`
      (`ExteriorQuotientNormalisation.hecke_halfTwist_forces_q_one`).  The sign picks the
      antisymmetric root of `c² = s⁻²`. -/
  exteriorSquare_antisym :
    (β_ fundamentalObj fundamentalObj).hom ≫ exteriorSquareProj
      = (-twistScalarInv) • exteriorSquareProj
  /-- **The coform** `η : 𝟙 ⟶ V ⊗ V`, adjoint to the volume form
      `ε = exteriorSquareProj ≫ volumeIso.hom : V ⊗ V ⟶ 𝟙` (`def:fundamental-object`).
      It generates the relation of the vacuum algebra `Vac(V) = T(V)/(η)`. -/
  coform : 𝟙_ C ⟶ fundamentalObj ⊗ fundamentalObj
  /-- Left snake identity for `(ε, η)`. -/
  coform_snake_left :
    (λ_ fundamentalObj).inv ≫ coform ▷ fundamentalObj ≫ (α_ _ _ _).hom ≫
      fundamentalObj ◁ (exteriorSquareProj ≫ volumeIso.hom) ≫ (ρ_ fundamentalObj).hom
      = 𝟙 fundamentalObj
  /-- Right snake identity for `(ε, η)`. -/
  coform_snake_right :
    (ρ_ fundamentalObj).inv ≫ fundamentalObj ◁ coform ≫ (α_ _ _ _).inv ≫
      (exteriorSquareProj ≫ volumeIso.hom) ▷ fundamentalObj ≫ (λ_ fundamentalObj).hom
      = 𝟙 fundamentalObj
  /-- **N0 (Noether): the transcribed vacuum algebra is Noetherian**
      (owner ruling 2026-12-18; name "vacuum algebra" by owner card 2026-12-18).
      `R⟨τ(V)⟩/(τ(η))`, the tensor algebra of `τ(V)` modulo the two-sided ideal generated by the
      transcribed coform, is left and right Noetherian. Since `R` is its degree-zero quotient,
      this forces `R` Noetherian. -/
  vacuumNoetherian :
    MathlibExt.VacuumAlgebra.IsNoetherianAlg
      (MathlibExt.VacuumAlgebra.Vac R (MathlibExt.VacuumAlgebra.transcribedCoform fibreFunctor coform))

/-! ### What the iso reading of condition (iii) buys

Three consequences, stated generically so they can be checked without a
`QuantumObservableUniverse` — of which this tree still has none.  Bean
`qou-n1dj` item 2 (which reading) and item 3 (the formalised condition was
vacuous).
-/

/-- **The volume form cannot be zero.**

This is the vacuity that bean `qou-n1dj` item 3 records.  With `volumeForm` a
bare morphism `Λ²V ⟶ 𝟙` and `Preadditive C` in scope, `volumeForm := 0`
inhabited condition (iii) for *any* `exteriorSquare`, so the formalised axiom
constrained nothing whatever.

Under the iso reading it cannot: `e.inv ≫ e.hom = 𝟙` collapses to `0` the
moment `e.hom = 0`, so a zero volume form forces `End (𝟙_ C)` to be trivial.
`QuantumUniverse.unitEndEquiv : R ≃+* End (𝟙_ C)` then carries that back to
`R`, which is why `volumeForm_ne_zero_of_nontrivial` below can state it as a
condition on the base ring rather than on the category. -/
theorem iso_unit_hom_ne_zero {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.Preadditive C] {X : C}
    (e : X ≅ (𝟙_ C)) (h : (CategoryTheory.CategoryStruct.id (𝟙_ C)) ≠ 0) :
    e.hom ≠ 0 := by
  intro he
  exact h (by simpa [he] using e.inv_hom_id.symm)

/-- **The volume form is epi, for free.**

The co-located sibling of `def:quantum-observable-universe` carries
`volumeForm_epi` as a *field* — "if two morphisms agree after precomposition
with `volumeForm`, they are equal" — and `su2-emergence.lean` takes the same
statement as an explicit hypothesis.  Under the iso reading neither is needed:
an isomorphism is epi. -/
theorem epi_of_iso_unit {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] {X : C} (e : X ≅ (𝟙_ C)) :
    CategoryTheory.Epi e.hom :=
  inferInstance

/-- **`V ⊗ V` surjects onto the unit.**

The composite of the antisymmetrisation `π : V ⊗ V ↠ Λ²V` with the volume
isomorphism.  This is the whole point of pairing the iso with the two new
`exteriorSquare` fields: the iso alone says `Λ²V ≅ 𝟙` for an object with no
stated relation to `V`, and `π` alone lets `Λ²V` be any quotient.  Together
they are a statement about the fundamental object.

It is the categorical shadow of `exteriorSquareDim_eq_one_iff`
(`VolumeConstraintForcesFibreTwo.lean`) and **not** a proof of it: getting from
here to `C(N,2) = 1` needs the fibre functor to be monoidal and to send
`exteriorSquare` to `Λ²(τ V)`, neither of which is available.  See the bean. -/
theorem epi_proj_comp_volume {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] {V X : C}
    (π : (V ⊗ V) ⟶ X) [CategoryTheory.Epi π] (e : X ≅ (𝟙_ C)) :
    CategoryTheory.Epi (π ≫ e.hom) :=
  CategoryTheory.epi_comp π e.hom

/-- The **quantum gauge group** `Aut⊗(τ)`: the monoidal natural automorphisms of
    the fibre functor `τ : C ⥤ R-Mod`, as a subgroup of all natural automorphisms
    `Aut(τ)`.  A natural automorphism `e` belongs to it iff `e.hom` is a monoidal
    natural transformation (`NatTrans.IsMonoidal`): compatible with the tensorator
    and the unitor of `τ`.  (Until 2026-11-27 this was the bare type `τ ≅ τ`, i.e.
    `Aut(τ)` without the monoidal constraint.)

    For `C = Rep(SU_q(2))` with `q² − 1` invertible, the points of `Aut⊗(τ)` are the
    characters of the coend `O_q(SU(2))`, which form only the maximal torus `Rˣ`
    (`QOU.AlgebraicSubstrate.OqSU2.charEquivUnits`); `Aut⊗(τ) ≅ SU(2)` is classical
    Tannaka duality at `q = 1`.

    LaTeX: `\label{def:quantum-gauge-group}` (categorical version)
    Ref: [lusztig1993] -/
def QuantumUniverse.gaugeGroup {R : Type w} [CommRing R]
    (QU : QuantumUniverse.{u, v, w} R) :
    letI := QU.catInst
    Subgroup (CategoryTheory.Aut QU.fibreFunctor) :=
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.fibreMonoidal
  { carrier := {e | CategoryTheory.NatTrans.IsMonoidal e.asIso.hom}
    mul_mem' := by
      intro a b ha hb
      simp only [Set.mem_setOf_eq] at ha hb ⊢
      change CategoryTheory.NatTrans.IsMonoidal (b.asIso.hom ≫ a.asIso.hom)
      infer_instance
    one_mem' := by
      change CategoryTheory.NatTrans.IsMonoidal (𝟙 QU.fibreFunctor)
      infer_instance
    inv_mem' := by
      intro a ha
      simp only [Set.mem_setOf_eq] at ha ⊢
      change CategoryTheory.NatTrans.IsMonoidal a.asIso.inv
      infer_instance }

/-! ### Nakayama-twisted & pivotal Frobenius–Hopf generalizations (`TN-1`, `TN-2`)

Away from `q = 1`, quantum coordinate rings (`O_q(SU(2))`) and finite-dimensional
non-semisimple Hopf algebras (Taft `H_4`) have `S² = pivotalAut ≠ id`, modular
shift `S ≫ λ = modulusShift ≫ λ`, and non-trivial Nakayama automorphism `ν`
intertwining `leftTrace` and `rightTrace`. The structures below formalize this
general `q ≠ 1` regime and embed the classical `FrobeniusHopfData` /
`QuantumUniverse` via `Iso.refl`. -/

/-- **Pivotal & Nakayama-twisted Frobenius–Hopf data** (`TN-1`), valid at general `q`
    (including `O_q(SU(2))` where `S² = Ad_K ≠ id` and Taft `H_4` where `S²(X) = -X`
    and `λ ∘ S ≠ λ`). -/
-- Ref: [woronowicz1987-twisted-su2], [brown-zhang-2008]
structure TwistedPivotalFrobeniusHopfData (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  obj : C
  mul : (obj ⊗ obj) ⟶ obj
  unit : (𝟙_ C) ⟶ obj
  comul : obj ⟶ (obj ⊗ obj)
  counit : obj ⟶ (𝟙_ C)
  antipode : obj ⟶ obj
  frobeniusForm : obj ⟶ (𝟙_ C)
  coevaluation : (𝟙_ C) ⟶ (obj ⊗ obj)
  /-- Pivotal inner/modular automorphism `γ_A : A ≅ A` with `S² = γ_A`. -/
  pivotalAut : obj ≅ obj
  /-- Radford modular shift `μ_mod : A ⟶ A` satisfying `S ≫ λ = μ_mod ≫ λ`. -/
  modulusShift : obj ⟶ obj
  /-- Nakayama automorphism `ν : A ≅ A` governing twisted trace symmetry. -/
  nakayama : obj ≅ obj
  pairing_snake_left :
    (ρ_ obj).inv ≫ (obj ◁ coevaluation) ≫ (α_ obj obj obj).inv ≫
      ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
  pairing_snake_right :
    (λ_ obj).inv ≫ (coevaluation ▷ obj) ≫ (α_ obj obj obj).hom ≫
      (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom = 𝟙 obj
  frobenius_relation :
    mul ≫ comul = (comul ▷ obj) ≫ (α_ obj obj obj).hom ≫ (obj ◁ mul)
  one_mul : unit ▷ obj ≫ mul = (λ_ obj).hom
  mul_one : obj ◁ unit ≫ mul = (ρ_ obj).hom
  mul_assoc : (mul ▷ obj) ≫ mul = (α_ obj obj obj).hom ≫ (obj ◁ mul) ≫ mul
  counit_comul : comul ≫ counit ▷ obj = (λ_ obj).inv
  comul_counit : comul ≫ obj ◁ counit = (ρ_ obj).inv
  comul_assoc :
    comul ≫ obj ◁ comul = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom
  antipode_anti_mul :
    mul ≫ antipode =
      (antipode ⊗ₘ antipode) ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ mul
  antipode_anti_comul :
    antipode ≫ comul =
      comul ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ (antipode ⊗ₘ antipode)
  antipode_unit : unit ≫ antipode = unit
  antipode_counit : antipode ≫ counit = counit
  /-- Pivotal square law `S ≫ S = pivotalAut.hom` (replaces `S² = id`). -/
  antipode_sq_eq_pivotal : antipode ≫ antipode = pivotalAut.hom
  /-- Modular Frobenius-form law `S ≫ λ = modulusShift ≫ λ` (replaces `S ≫ λ = λ`). -/
  antipode_frobeniusForm_twisted : antipode ≫ frobeniusForm = modulusShift ≫ frobeniusForm

namespace TwistedPivotalFrobeniusHopfData

variable {C : Type u} [CategoryTheory.Category.{v} C]
  [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
  (F : TwistedPivotalFrobeniusHopfData C)

/-- Evaluation `ev = μ ≫ λ : A ⊗ A → 𝟙`. -/
def ev : (F.obj ⊗ F.obj) ⟶ (𝟙_ C) := F.mul ≫ F.frobeniusForm

/-- Left categorical trace of `f : A → A`. -/
def leftTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (f ▷ F.obj) ≫ F.ev

/-- Right categorical trace of `f : A → A`. -/
def rightTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (F.obj ◁ f) ≫ F.ev

end TwistedPivotalFrobeniusHopfData

/-- `S ∘ S = 𝟙_A`: the old antipode axiom 5 of `def:frobenius-hopf-aether`, dropped from
    the structure on 2026-12-05 (owner).  It is now a property a model may have: it holds on
    `k[G]`, on commutative or cocommutative models and on every witness in `QOU.Core`
    (each proves it as a theorem), and fails on Taft `H₄` (`S²(X) = -X`) and on `O_q(SU(2))`
    at `q ≠ ±1` (`S² = Ad_K`). -/
def FrobeniusHopfData.AntipodeInvolutive {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (F : FrobeniusHopfData C) : Prop :=
  F.antipode ≫ F.antipode = 𝟙 F.obj

/-- `S ∘ S` is invertible.  The weakening of `AntipodeInvolutive` that the pivotal
    embedding `toTwistedPivotal` needs: there the pivotal automorphism is `S²` itself. -/
def FrobeniusHopfData.AntipodeSqIso {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (F : FrobeniusHopfData C) : Prop :=
  CategoryTheory.IsIso (F.antipode ≫ F.antipode)

theorem FrobeniusHopfData.AntipodeInvolutive.sqIso {C : Type u}
    [CategoryTheory.Category.{v} C] [CategoryTheory.MonoidalCategory C]
    [CategoryTheory.BraidedCategory C] {F : FrobeniusHopfData C}
    (h : F.AntipodeInvolutive) : F.AntipodeSqIso := by
  unfold FrobeniusHopfData.AntipodeSqIso
  rw [h]
  infer_instance

/-- Every unimodular `FrobeniusHopfData` whose `S²` is invertible embeds into
    `TwistedPivotalFrobeniusHopfData` with pivotal automorphism `S²` and trivial modular and
    Nakayama twists (`pivotalAut = S²`, `modulusShift = 𝟙`, `nakayama = Iso.refl`).  For an
    involutive antipode the pivotal automorphism is `𝟙` (`AntipodeInvolutive.sqIso`). -/
noncomputable def FrobeniusHopfData.toTwistedPivotal {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (F : FrobeniusHopfData C) (hS : F.AntipodeSqIso) : TwistedPivotalFrobeniusHopfData C :=
  haveI : CategoryTheory.IsIso (F.antipode ≫ F.antipode) := hS
  { obj := F.obj
    mul := F.mul
    unit := F.unit
    comul := F.comul
    counit := F.counit
    antipode := F.antipode
    frobeniusForm := F.frobeniusForm
    coevaluation := F.coevaluation
    pivotalAut := CategoryTheory.asIso (F.antipode ≫ F.antipode)
    modulusShift := 𝟙 F.obj
    nakayama := CategoryTheory.Iso.refl F.obj
    pairing_snake_left := F.pairing_snake_left
    pairing_snake_right := F.pairing_snake_right
    frobenius_relation := F.frobenius_relation
    one_mul := F.one_mul
    mul_one := F.mul_one
    mul_assoc := F.mul_assoc
    counit_comul := F.counit_comul
    comul_counit := F.comul_counit
    comul_assoc := F.comul_assoc
    antipode_anti_mul := F.antipode_anti_mul
    antipode_anti_comul := F.antipode_anti_comul
    antipode_unit := F.antipode_unit
    antipode_counit := F.antipode_counit
    antipode_sq_eq_pivotal := rfl
    antipode_frobeniusForm_twisted := by simp [F.antipode_frobeniusForm] }

/-- **Nakayama-twisted Quantum Universe** (`TN-2`), replacing untwisted
    `leftTrace f = rightTrace f` with the KMS / Nakayama law
    `leftTrace f = rightTrace (ν ≫ f)` that holds on `O_q(SU(2))` at general `q`. -/
structure TwistedQuantumUniverse (R : Type w) [CommRing R] where
  C : Type u
  [catInst : CategoryTheory.Category.{v} C]
  [monInst : CategoryTheory.MonoidalCategory C]
  [preInst : @CategoryTheory.Preadditive C catInst]
  [linInst : @CategoryTheory.Linear R _ C catInst preInst]
  [braidedInst : @CategoryTheory.BraidedCategory C catInst monInst]
  [balancedInst : @QOU.BraidKnot.Balanced.BalancedCategory C catInst monInst braidedInst]
  frobHopf : @TwistedPivotalFrobeniusHopfData C catInst monInst braidedInst
  fibreFunctor : @CategoryTheory.Functor C catInst (ModuleCat.{w} R) inferInstance
  [fibreMonoidal : @CategoryTheory.Functor.Monoidal C catInst monInst (ModuleCat.{w} R) inferInstance
    inferInstance fibreFunctor]
  [fibreFaithful : @CategoryTheory.Functor.Faithful C catInst (ModuleCat.{w} R) inferInstance
    fibreFunctor]
  [fibreAdditive : @CategoryTheory.Functor.Additive C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance fibreFunctor]
  [fibreLinear : @CategoryTheory.Functor.Linear R _ C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance linInst inferInstance fibreFunctor]
  /-- **Nakayama-twisted Frobenius trace law:** `leftTrace f = rightTrace (ν ≫ f)`. -/
  frobenius_nakayama_twisted : ∀ f : frobHopf.obj ⟶ frobHopf.obj,
    frobHopf.leftTrace f = frobHopf.rightTrace (frobHopf.nakayama.hom ≫ f)
  unitEndEquiv : R ≃+* CategoryTheory.End (𝟙_ C)
  differentialForms : CategoryTheory.Limits.KernelFork frobHopf.mul
  differentialForms_isLimit : CategoryTheory.Limits.IsLimit differentialForms

section TwistedSemisimpleBlocks

attribute [local instance] TwistedQuantumUniverse.catInst TwistedQuantumUniverse.monInst
  TwistedQuantumUniverse.preInst TwistedQuantumUniverse.linInst
  TwistedQuantumUniverse.braidedInst TwistedQuantumUniverse.balancedInst

/-- Finite Wedderburn semisimple block data on a `TwistedQuantumUniverse` (`qou-ig2d`). -/
structure TwistedSemisimpleBlockData {R : Type w} [CommRing R]
    (U : TwistedQuantumUniverse.{u, v, w} R) where
  blocks : Type v
  [blocksFintype : Fintype blocks]
  centralIdem : blocks → (U.frobHopf.obj ⟶ U.frobHopf.obj)
  centralIdem_idem : ∀ b, centralIdem b ≫ centralIdem b = centralIdem b
  centralIdem_orthogonal : ∀ b b', b ≠ b' → centralIdem b ≫ centralIdem b' = 0
  centralIdem_complete : ∑ b, centralIdem b = 𝟙 U.frobHopf.obj
  frobWeight : blocks → R
  frobWeight_isUnit : ∀ b, IsUnit (frobWeight b)
  dimQ : blocks → R
  dimQ_isUnit : ∀ b, IsUnit (dimQ b)

end TwistedSemisimpleBlocks

/-- Every symmetric `QuantumUniverse` (`ν = id`) whose antipode has invertible square
    canonically embeds into `TwistedQuantumUniverse`. -/
noncomputable def QuantumUniverse.toTwisted {R : Type*} [CommRing R]
    (QU : QuantumUniverse.{u, v} R)
    (hS : @FrobeniusHopfData.AntipodeSqIso _ QU.catInst QU.monInst QU.braidedInst QU.frobHopf) :
    TwistedQuantumUniverse.{u, v} R :=
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.preInst
  letI := QU.linInst
  letI := QU.braidedInst
  letI := QU.balancedInst
  { C := QU.C
    frobHopf := QU.frobHopf.toTwistedPivotal hS
    fibreFunctor := QU.fibreFunctor
    fibreMonoidal := QU.fibreMonoidal
    fibreFaithful := QU.fibreFaithful
    fibreAdditive := QU.fibreAdditive
    fibreLinear := QU.fibreLinear
    frobenius_nakayama_twisted := fun f => by
      change QU.frobHopf.leftTrace f = QU.frobHopf.rightTrace (𝟙 QU.frobHopf.obj ≫ f)
      erw [CategoryTheory.Category.id_comp]
      exact QU.frobenius_symmetric f
    unitEndEquiv := QU.unitEndEquiv
    differentialForms := QU.differentialForms
    differentialForms_isLimit := QU.differentialForms_isLimit }

/-- Canonical pushforward of `SemisimpleBlockData` along `QuantumUniverse.toTwisted`. -/
noncomputable def SemisimpleBlockData.toTwisted {R : Type*} [CommRing R]
    {QU : QuantumUniverse.{u, v} R}
    (W : SemisimpleBlockData QU)
    (hS : @FrobeniusHopfData.AntipodeSqIso _ QU.catInst QU.monInst QU.braidedInst QU.frobHopf) :
    TwistedSemisimpleBlockData (QU.toTwisted hS) :=
  letI := QU.catInst
  letI := QU.preInst
  { blocks := W.blocks
    blocksFintype := W.blocksFintype
    centralIdem := W.centralIdem
    centralIdem_idem := W.centralIdem_idem
    centralIdem_orthogonal := W.centralIdem_orthogonal
    centralIdem_complete := W.centralIdem_complete
    frobWeight := W.frobWeight
    frobWeight_isUnit := W.frobWeight_isUnit
    dimQ := W.dimQ
    dimQ_isUnit := W.dimQ_isUnit }

end QOU

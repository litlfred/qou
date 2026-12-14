import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.NatTrans
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Limits.Preserves.Finite
import MathlibExt.TannakaCoendOneObject


/-!
# QOU.tannaka_krein_reconstruction — Tannaka–Krein reconstruction

Given a rigid braided monoidal category C with a faithful exact
monoidal functor τ : C → R-Mod, the coend End⊗(τ) carries a
canonical Hopf algebra structure H such that C ≃ Rep(H).

This file proves the one-object, finite-free case: for a fibre functor
sending the fundamental object to `Rⁿ`, the coend `End⊗(τ)` is an
`R`-bialgebra whose points in any `R`-algebra `B` are the intertwining
matrices over `B` (`tannaka_krein_reconstruction`, from
`MathlibExt/TannakaCoendOneObject.lean`). The general rigid braided case,
with antipode and `C ≃ Rep(H)` as monoidal categories, is the external
result of the references and is not stated as a theorem here; the
structure `TannakaKreinReconstruction` is its vocabulary.

LaTeX label: `prop:tannaka-krein-reconstruction`

## What Mathlib provides (used here)
- `HopfAlgebra R A` — Hopf algebra typeclass (comul, counit, antipode)
- `RigidCategory C` — left + right duals with zig-zag identities
- `BraidedCategory C` — braiding natural iso + hexagon axioms
- `MonoidalFunctor C D` — strong monoidal functor (tensorator + unitor isos)
- `Functor.Faithful` — faithful functor typeclass

## What the general case still needs
1. **Coend construction** for a general `C`: End⊗(τ) = ∫^{X∈C} τ(X)∨ ⊗ τ(X)
   as a k-algebra (the one-object finite-free case is constructed).
2. **Antipode on End⊗(τ)**: the Hopf structure beyond the bialgebra.
3. **Monoidal equivalence C ≃ Rep(H)**: requires `Rep` infrastructure
   that is only partially in Mathlib (Rep k G exists for groups G,
   but not for general Hopf algebras H).

## References
- [woronowicz1988] https://doi.org/10.1007/BF01219077
- [deligne1990] https://doi.org/10.1007/978-0-8176-4575-5_3
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-/

open CategoryTheory MonoidalCategory Limits

namespace QOU

universe u v w

/-! ## Reconstruction data

We bundle the output of Tannaka–Krein reconstruction:
a Hopf algebra H (using Mathlib's typeclass) together with
the monoidal equivalence C ≃ Rep(H).

`Rep H` for a general Hopf algebra H is not a Mathlib category
(only `Rep k G` for a group G exists), so the representation category
is carried as a field and the universal property stays a `Prop`. -/

/-- The output of Tannaka–Krein reconstruction: a k-algebra A
    carrying a `HopfAlgebra k A` structure, together with the
    monoidal equivalence C ≃ Rep(A) and the universal property.

    The carrier `A` and its `HopfAlgebra` instance are concrete
    Mathlib structures.  `Rep(A)` is carried as a field, since Mathlib
    has no `Rep` of a Hopf algebra, and the equivalence is one of
    categories. -/
-- Ref: [woronowicz1988] Woronowicz, "Tannaka-Krein duality for compact matrix pseudogroups. Twisted SU(N) groups," Invent. Math. 93 (1988)
structure TannakaKreinReconstruction
    (C : Type u) [Category.{v} C] [MonoidalCategory C]
    (k : Type w) [CommRing k] where
  /-- Carrier of the reconstructed Hopf algebra End⊗(τ). -/
  carrier : Type w
  /-- Ring structure on the carrier. -/
  [instRing : Ring carrier]
  /-- k-algebra structure. -/
  [instAlgebra : Algebra k carrier]
  /-- Coalgebra structure (comul Δ, counit ε). -/
  [instCoalgebra : Coalgebra k carrier]
  /-- Bialgebra compatibility (Δ and ε are algebra maps). -/
  [instBialgebra : Bialgebra k carrier]
  /-- Hopf algebra structure (adds antipode S). -/
  [instHopfAlgebra : HopfAlgebra k carrier]
  /-- The representation category `Rep(carrier)`.

      A field, not a reference: Mathlib has `Rep k G` for a group `G` and
      **not** `Rep k H` for a Hopf algebra `H`, so there is nothing to point
      at.  Carrying it is what lets the equivalence below be stated. -/
  RepCat : Type u
  /-- Category structure on `Rep(carrier)`. -/
  [instRepCat : Category.{v} RepCat]
  /-- **The equivalence `C ≃ Rep(carrier)`.**

      An equivalence is data, so the field is a `CategoryTheory.Equivalence`.

      **Scope, and it is a real weakening of the name**: this is an
      equivalence of CATEGORIES, not of *monoidal* categories.  Stating the
      monoidal upgrade needs a monoidal structure on `RepCat`, which is
      downstream of the `Rep`-for-Hopf-algebras gap above.  The field is
      named `equiv` rather than `monoidal_equiv` so the type and the name
      agree; the monoidal half is what remains open. -/
  equiv : C ≌ RepCat
  /-- `@marker` — Universal property: `carrier` is terminal among
      factorisations of `τ` through Hopf-algebra representations.

      **Still a `Prop`-universe field, and knowingly so** — hence the
      `@marker` opt-out of AGENTS.md §3b-tax, which is the corpus's
      vocabulary for a genuinely-open opaque field ("honestly framed;
      tracked not counted").  The justification: Mathlib's
      `RepresentationTheory.Rep` is `abbrev Rep (k G : Type u) [Ring k]
      [Monoid G]`, so it is defined for a **monoid**, and there is no
      `Rep k H` for a Hopf algebra `H` to quantify over.  That is also why
      `RepCat` above has to be carried as a field rather than referenced.  Terminality
      quantifies over all such factorisations, and a factorisation is a
      functor into `Rep` of another Hopf algebra — the same missing
      infrastructure, one level up.  Every other field in this structure was
      encodable once the vocabulary was carried; this one is not, because
      what would have to be carried is the whole 2-category of
      Hopf-algebra representation categories.  Left as the honest gap
      rather than dressed up. -/
  universal_property : Prop

/-! ## Hypotheses of the general case

Stated in Mathlib typeclasses, the general case would take:
- `[RigidCategory C]` — full rigidity (left + right duals, zig-zag)
- `[BraidedCategory C]` — braiding + hexagon axioms
- a fibre functor `τ : C ⥤ ModuleCat k` with `[τ.Faithful]`, `[τ.Monoidal]`,
  `[PreservesFiniteLimits τ]` and `[PreservesFiniteColimits τ]`

and conclude a `TannakaKreinReconstruction C k`. That conclusion is not
stated as a theorem: the structure carries `RepCat`, `equiv` and
`universal_property : Prop` as fields, so `RepCat := C`, `equiv := 𝟭`, carrier
`k` and `universal_property := True` would inhabit it whatever `C` is. The
declaration below states the case that is proved, over a generic commutative
ring and with no axiom. -/

/-- **Tannaka–Krein reconstruction, one-object finite-free case (proved).** Let the
    fibre functor send `V` to `Rⁿ`, and let `D` be any family of matrices by which
    morphisms `V^{⊗a} ⟶ V^{⊗b}` act. The coend `End⊗(τ)` (`Coproduct.Coend D`) is an
    `R`-bialgebra, its coproduct derived rather than assumed, and its points in any
    `R`-algebra `B` are exactly the matrices over `B` that intertwine `D`, i.e. the
    tensor-natural endomorphisms of `τ ⊗ B`.

    Proved in `MathlibExt/TannakaCoendOneObject.lean` (`instBialgebraCoend`,
    `pointEquiv`). The natural and monoidal coaction is in
    `MathlibExt/TannakaFibreFunctor.lean`, and the `O_q(SU(2))` instance is in
    `QOU/LiftingDescent/OqSU2FRTCoend.lean`. -/
-- Ref: [woronowicz1988] https://doi.org/10.1007/BF01219077  Theorem 1.1
-- Ref: [deligne1990] https://doi.org/10.1007/978-0-8176-4575-5_3  Théorème 7.1
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2  Theorem XI.4.1
theorem tannaka_krein_reconstruction
    {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (D : Coproduct.IntertwinerData.{u} R n) (B : Type*) [Semiring B] [Algebra R B] :
    Nonempty (Bialgebra R (Coproduct.Coend D)) ∧
      Nonempty ((Coproduct.Coend D →ₐ[R] B) ≃ {M : Matrix n n B // Coproduct.Intertwines D M}) :=
  ⟨⟨Coproduct.instBialgebraCoend D⟩, ⟨Coproduct.pointEquiv D B⟩⟩

end QOU

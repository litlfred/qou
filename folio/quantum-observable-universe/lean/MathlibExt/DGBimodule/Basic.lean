import Mathlib.Algebra.DirectSum.Module
import Mathlib.Algebra.Module.Submodule.Pointwise
import Mathlib.Algebra.Ring.NegOnePow
import Mathlib.Logic.Relation
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Graded complexes of bimodules, by elements

`S` and `T` are algebras over a commutative ring `R`, graded by an abelian group `G`. Nothing is commutative except `R`.

* `GrMod 𝒮`: a graded left `S`-module.
* `BiCpx 𝒮 𝒯`: a complex of graded modules with commuting actions of `S` and `T`. The whole complex is one module `X`,
  graded by pairs (cohomological degree, internal degree), with a differential of degree `(1, 0)`. A bimodule over `L` is
  the case `S = L`, `T = Lᵐᵒᵖ`. The ungraded case is the grading by a group with one element.
* `QIso`: isomorphism in the derived category, as a chain of quasi-isomorphisms in either direction.
-/

set_option autoImplicit false

open TensorProduct

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G] [DecidableEq G]

/-- A graded left module over `S`, graded by the submodules `𝒮 g`. -/
structure GrMod (𝒮 : G → Submodule R S) where
  /-- the module -/
  X : Type u
  [grp : AddCommGroup X]
  [modR : Module R X]
  [modS : Module S X]
  [tower : IsScalarTower R S X]
  /-- the homogeneous parts -/
  gr : G → Submodule R X
  internal : DirectSum.IsInternal gr
  smul_mem : ∀ {g h : G} {a : S} {x : X}, a ∈ 𝒮 g → x ∈ gr h → a • x ∈ gr (g + h)

attribute [instance] GrMod.grp GrMod.modR GrMod.modS GrMod.tower

/-- A complex of graded modules with commuting actions of `S` and `T`. The part of cohomological degree `p` and internal
degree `g` is `gr (p, g)`. -/
structure BiCpx (𝒮 : G → Submodule R S) (𝒯 : G → Submodule R T) where
  /-- the sum of all terms of the complex -/
  X : Type u
  [grp : AddCommGroup X]
  [modR : Module R X]
  [modS : Module S X]
  [modT : Module T X]
  [towerS : IsScalarTower R S X]
  [towerT : IsScalarTower R T X]
  [comm : SMulCommClass S T X]
  /-- the homogeneous parts -/
  gr : ℤ × G → Submodule R X
  internal : DirectSum.IsInternal gr
  left_mem : ∀ {p : ℤ} {g h : G} {a : S} {x : X}, a ∈ 𝒮 g → x ∈ gr (p, h) → a • x ∈ gr (p, g + h)
  right_mem : ∀ {p : ℤ} {g h : G} {b : T} {x : X}, b ∈ 𝒯 g → x ∈ gr (p, h) → b • x ∈ gr (p, g + h)
  /-- the differential -/
  d : X →ₗ[R] X
  d_left : ∀ (a : S) (x : X), d (a • x) = a • d x
  d_right : ∀ (b : T) (x : X), d (b • x) = b • d x
  d_mem : ∀ {p : ℤ} {g : G} {x : X}, x ∈ gr (p, g) → d x ∈ gr (p + 1, g)
  d_d : ∀ x : X, d (d x) = 0

attribute [instance] BiCpx.grp BiCpx.modR BiCpx.modS BiCpx.modT BiCpx.towerS BiCpx.towerT BiCpx.comm

variable {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

namespace BiCpx

variable (X Y I : BiCpx 𝒮 𝒯)

/-- The same complex with the two actions exchanged. -/
@[simps] def swap : BiCpx 𝒯 𝒮 :=
  haveI : SMulCommClass T S X.X := SMulCommClass.symm S T X.X
  { X := X.X, gr := X.gr, internal := X.internal, left_mem := X.right_mem, right_mem := X.left_mem, d := X.d
    d_left := X.d_right, d_right := X.d_left, d_mem := X.d_mem, d_d := X.d_d }

/-- A map of complexes: linear for both actions, of degree zero, commuting with the differentials. -/
structure Hom where
  /-- the map -/
  f : X.X →ₗ[R] Y.X
  left : ∀ (a : S) (x : X.X), f (a • x) = a • f x
  right : ∀ (b : T) (x : X.X), f (b • x) = b • f x
  mem : ∀ {i : ℤ × G} {x : X.X}, x ∈ X.gr i → f x ∈ Y.gr i
  comm : ∀ x : X.X, f (X.d x) = Y.d (f x)

variable {X Y} in
/-- The map is bijective on cohomology. -/
structure Hom.IsQuasiIso (φ : Hom X Y) : Prop where
  surj : ∀ y, Y.d y = 0 → ∃ x, X.d x = 0 ∧ ∃ z, y = φ.f x + Y.d z
  inj : ∀ x, X.d x = 0 → (∃ z, φ.f x = Y.d z) → ∃ w, x = X.d w

/-- Isomorphic in the derived category: joined by a chain of quasi-isomorphisms, in either direction. -/
def QIso (X Y : BiCpx 𝒮 𝒯) : Prop :=
  Relation.EqvGen (fun X Y : BiCpx 𝒮 𝒯 => ∃ φ : Hom X Y, φ.IsQuasiIso) X Y

/-- Bounded: zero outside a finite range of cohomological degrees. -/
def Bounded : Prop := ∃ n : ℤ, ∀ (p : ℤ) (g : G), n < |p| → X.gr (p, g) = ⊥

/-- The cohomology is finitely generated for the action of `S`: finitely many cocycles generate all cocycles up to
coboundaries. -/
def FGLeft : Prop := ∃ s : Finset X.X, (∀ x ∈ s, X.d x = 0) ∧
  ∀ z, X.d z = 0 → ∃ y ∈ Submodule.span S (s : Set X.X), ∃ w, z = y + X.d w

/-- Every term is injective in the category of graded `S`-modules: an `S`-linear map `M → X^p` of degree zero extends
along every injective `S`-linear map `M → N` of degree zero. -/
def InjectiveLeft : Prop := ∀ (p : ℤ) (M N : GrMod 𝒮) (i : M.X →ₗ[S] N.X), Function.Injective i →
  (∀ g, ∀ m ∈ M.gr g, i m ∈ N.gr g) → ∀ φ : M.X →ₗ[S] X.X, (∀ g, ∀ m ∈ M.gr g, φ m ∈ X.gr (p, g)) →
    ∃ ψ : N.X →ₗ[S] X.X, (∀ g, ∀ n ∈ N.gr g, ψ n ∈ X.gr (p, g)) ∧ ∀ m, ψ (i m) = φ m

/-- An `S`-linear endomorphism has cohomological degree `m` and internal degree `g`. -/
def HasDegree (φ : I.X →ₗ[S] I.X) (m : ℤ) (g : G) : Prop :=
  ∀ (p : ℤ) (h : G), ∀ x ∈ I.gr (p, h), φ x ∈ I.gr (p + m, h + g)

/-- The action of `T` gives an isomorphism from `T` to `RHom_S (I, I)`, for `I` with injective terms. The complex
`Hom_S (I, I)` has the differential `φ ↦ d φ - (-1)^m φ d` in degree `m`. Every cocycle of degree `(m, g)` is, up to a
coboundary, the action of an element of `T` of degree `g`, which is zero if `m ≠ 0`; and an element of `T` whose action is
a coboundary is zero. -/
structure DualLeft : Prop where
  surj : ∀ (m : ℤ) (g : G) (φ : I.X →ₗ[S] I.X), I.HasDegree φ m g → (∀ x, I.d (φ x) = m.negOnePow • φ (I.d x)) →
    ∃ b ∈ 𝒯 g, (m ≠ 0 → b = 0) ∧ ∃ ψ : I.X →ₗ[S] I.X, I.HasDegree ψ (m - 1) g ∧
      ∀ x, φ x = b • x + (I.d (ψ x) + m.negOnePow • ψ (I.d x))
  inj : ∀ (g : G), ∀ b ∈ 𝒯 g, (∃ ψ : I.X →ₗ[S] I.X, I.HasDegree ψ (-1) g ∧ ∀ x, b • x = I.d (ψ x) + ψ (I.d x)) → b = 0

/-- `I` is isomorphic to `X` in the derived category, and is a bounded complex whose terms are injective over `S` and over
`T`. -/
structure IsInjectiveResolution : Prop where
  qiso : QIso X I
  bounded : I.Bounded
  left : I.InjectiveLeft
  right : I.swap.InjectiveLeft

/-- **Dualizing complex** (Yekutieli–Zhang, Definition 1.1): finite injective dimension over `S` and over `T`, finitely
generated cohomology over `S` and over `T`, and `T = RHom_S (X, X)`, `S = RHom_T (X, X)`. -/
def IsDualizing : Prop :=
  X.FGLeft ∧ X.swap.FGLeft ∧ ∃ I, X.IsInjectiveResolution I ∧ I.DualLeft ∧ I.swap.DualLeft

end BiCpx

section Ext

variable (M : GrMod 𝒮) (I : BiCpx 𝒮 𝒯)

/-- An `S`-linear map from a graded module to a complex has cohomological degree `q` and internal degree `g`. -/
def MapDegree (φ : M.X →ₗ[S] I.X) (q : ℤ) (g : G) : Prop := ∀ h, ∀ m ∈ M.gr h, φ m ∈ I.gr (q, h + g)

/-- `Ext^q_S (M, I) = 0`, for `I` with injective terms: every cocycle of `Hom_S (M, I)` of cohomological degree `q` is a
coboundary. -/
def ExtZero (q : ℤ) : Prop := ∀ (g : G) (φ : M.X →ₗ[S] I.X), MapDegree M I φ q g → (∀ m, I.d (φ m) = 0) →
  ∃ ψ : M.X →ₗ[S] I.X, MapDegree M I ψ (q - 1) g ∧ ∀ m, φ m = I.d (ψ m)

/-- `W` is the inverse image in the cocycles of `Hom_S (M, I^q)` of a graded `T`-submodule of `Ext^q_S (M, I)`: it is spanned
by homogeneous cocycles of cohomological degree `q` and contains the coboundaries. -/
structure IsExtSubmodule (q : ℤ) (W : Submodule T (M.X →ₗ[S] I.X)) : Prop where
  cocycle : ∀ φ ∈ W, ∀ m, I.d (φ m) = 0
  graded : W ≤ Submodule.span T {φ | φ ∈ W ∧ ∃ g, MapDegree M I φ q g}
  coboundary : ∀ (g : G) (ψ : M.X →ₗ[S] I.X), MapDegree M I ψ (q - 1) g →
    ∀ φ : M.X →ₗ[S] I.X, (∀ m, φ m = I.d (ψ m)) → φ ∈ W

/-- `Ext^p_T (W / B, I) = 0`, where `B` is the submodule of coboundaries: a `T`-linear map `W → I^p`, homogeneous, zero on
`B` and with values in the cocycles, is the differential of a `T`-linear map `W → I^(p-1)`, homogeneous and zero on `B`. -/
def ExtSubmoduleZero (q p : ℤ) (W : Submodule T (M.X →ₗ[S] I.X)) : Prop :=
  let Deg (θ : W →ₗ[T] I.X) (p : ℤ) (g : G) : Prop :=
    ∀ (h : G) (φ : W), MapDegree M I φ.1 q h → θ φ ∈ I.gr (p, h + g)
  let KillsB (θ : W →ₗ[T] I.X) : Prop := ∀ (h : G) (ψ : M.X →ₗ[S] I.X), MapDegree M I ψ (q - 1) h →
    ∀ φ : W, (∀ m, φ.1 m = I.d (ψ m)) → θ φ = 0
  ∀ (g : G) (θ : W →ₗ[T] I.X), Deg θ p g → KillsB θ → (∀ φ, I.d (θ φ) = 0) →
    ∃ η : W →ₗ[T] I.X, Deg η (p - 1) g ∧ KillsB η ∧ ∀ φ, θ φ = I.d (η φ)

/-- One half of the Auslander condition: for every finitely generated graded `S`-module `M`, every integer `q` and every
graded `T`-submodule `N` of `Ext^q_S (M, I)`, one has `Ext^p_T (N, I) = 0` for `p < q`. -/
def AuslanderLeft : Prop := ∀ (M : GrMod 𝒮), Module.Finite S M.X → ∀ (q : ℤ) (W : Submodule T (M.X →ₗ[S] I.X)),
  IsExtSubmodule M I q W → ∀ p < q, ExtSubmoduleZero M I q p W

/-- **Auslander condition** (Yekutieli–Zhang, Definition 2.1), on both sides. -/
def BiCpx.IsAuslander (X : BiCpx 𝒮 𝒯) : Prop :=
  ∃ I, X.IsInjectiveResolution I ∧ AuslanderLeft I ∧ AuslanderLeft I.swap

end Ext

end MathlibExt.DGBimodule

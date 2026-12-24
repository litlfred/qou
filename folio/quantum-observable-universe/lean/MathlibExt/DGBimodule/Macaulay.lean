import MathlibExt.DGBimodule.Basic
import MathlibExt.DGBimodule.Rate
import Mathlib.Algebra.Algebra.Operations
import Mathlib.RingTheory.Length

/-!
# Gelfand–Kirillov dimension and the Macaulay condition

The base `R` is any commutative ring. The size of an `R`-module is its length, which over a field is the dimension. The
Gelfand–Kirillov dimension is compared with natural numbers `d` only, and this needs no logarithm.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

/-- `V^n W`. -/
abbrev span₂ {R S M : Type u} [CommRing R] [Ring S] [Algebra R S] [AddCommGroup M] [Module R M] [Module S M]
    [IsScalarTower R S M] (V : Submodule R S) (W : Submodule R M) : Submodule R M :=
  Submodule.map₂ (Algebra.lsmul R R M).toLinearMap V W

/-- The length of `V^n W`, for submodules `V` of an algebra `S` and `W` of an `S`-module `M`. -/
def growth {R S M : Type u} [CommRing R] [Ring S] [Algebra R S] [AddCommGroup M] [Module R M] [Module S M]
    [IsScalarTower R S M] (V : Submodule R S) (W : Submodule R M) (n : ℕ) : ℕ∞ :=
  Module.length R (span₂ (V ^ n) W)

/-- **The Gelfand–Kirillov dimension of the `S`-module `M` is `d`**: the supremum, over finitely generated submodules `V` of
`S` containing `1` and `W` of `M`, of `limsup log (length V^n W) / log n`, is `d`. -/
def HasGKdim (R S M : Type u) [CommRing R] [Ring S] [Algebra R S] [AddCommGroup M] [Module R M] [Module S M]
    [IsScalarTower R S M] (d : ℕ) : Prop :=
  (∀ (V : Submodule R S) (W : Submodule R M), 1 ∈ V → V.FG → W.FG → UpperRate (growth V W) d) ∧
    ∀ m : ℕ, ∃ (V : Submodule R S) (W : Submodule R M), 1 ∈ V ∧ V.FG ∧ W.FG ∧ LowerAt (growth V W) d m

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- **Macaulay condition for Gelfand–Kirillov dimension** (Yekutieli–Zhang, Definition 2.24), for modules over `S`: there is
an integer `c` with `GKdim M = c - j (M)` for every nonzero finitely generated graded module `M`, where `j (M)` is the
least `q` with `Ext^q_S (M, X) ≠ 0`. -/
def BiCpx.IsMacaulayLeft (X : BiCpx 𝒮 𝒯) : Prop :=
  ∃ I, X.IsInjectiveResolution I ∧ ∃ c : ℤ, ∀ M : GrMod 𝒮, Module.Finite S M.X → Nontrivial M.X →
    ∃ j : ℤ, IsLeast {q | ¬ ExtZero M I q} j ∧ ∃ d : ℕ, (d : ℤ) = c - j ∧ HasGKdim R S M.X d

end MathlibExt.DGBimodule

import MathlibExt.DGBimodule.Basic
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Order.LiminfLimsup
import Mathlib.Topology.Instances.EReal.Lemmas

/-!
# Gelfand–Kirillov dimension and the Macaulay condition

`k` is a field here, since the dimension of a vector space is used.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

/-- The dimension of `V^n W`, for subspaces `V` of an algebra `S` and `W` of an `S`-module `M`. -/
def growth {k S M : Type u} [Field k] [Ring S] [Algebra k S] [AddCommGroup M] [Module k M] [Module S M]
    [IsScalarTower k S M] (V : Submodule k S) (W : Submodule k M) (n : ℕ) : ℕ :=
  Module.finrank k (Submodule.map₂ (Algebra.lsmul k k M).toLinearMap (V ^ n) W)

/-- **Gelfand–Kirillov dimension** of an `S`-module: the supremum, over finite-dimensional subspaces `V` of `S` containing
`1` and `W` of `M`, of `limsup log (dim V^n W) / log n`. -/
def GKdim (k S M : Type u) [Field k] [Ring S] [Algebra k S] [AddCommGroup M] [Module k M] [Module S M]
    [IsScalarTower k S M] : EReal :=
  ⨆ (V : Submodule k S) (W : Submodule k M) (_ : 1 ∈ V) (_ : Module.Finite k V) (_ : Module.Finite k W),
    Filter.limsup (fun n : ℕ => ((Real.log (growth V W n) / Real.log n : ℝ) : EReal)) Filter.atTop

variable {k S T : Type u} {G : Type v} [Field k] [Ring S] [Algebra k S] [Ring T] [Algebra k T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule k S} {𝒯 : G → Submodule k T}

/-- **Macaulay condition for Gelfand–Kirillov dimension** (Yekutieli–Zhang, Definition 2.24), for modules over `S`: there is
an integer `c` with `GKdim M = c - j (M)` for every nonzero finitely generated graded module `M`, where `j (M)` is the
least `q` with `Ext^q_S (M, X) ≠ 0`. -/
def BiCpx.IsMacaulayLeft (X : BiCpx 𝒮 𝒯) : Prop :=
  ∃ I, X.IsInjectiveResolution I ∧ ∃ c : ℤ, ∀ M : GrMod 𝒮, Module.Finite S M.X → Nontrivial M.X →
    ∃ j : ℤ, IsLeast {q | ¬ ExtZero M I q} j ∧ GKdim k S M.X = (((c - j : ℤ) : ℝ) : EReal)

end MathlibExt.DGBimodule

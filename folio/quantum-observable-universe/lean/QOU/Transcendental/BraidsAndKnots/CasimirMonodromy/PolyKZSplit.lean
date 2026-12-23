import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnMap
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.PolynomialKZ
import BraidKnotOctonion.MatrixDegrees

/-!
# The KZ monodromy on polynomials: the exchange times an operator that keeps the degrees

`polyKZ_split`: the KZ monodromy of `σ_j` on polynomials at `m+1` points is the exchange of the points `j`, `j+1` after the transport along the
half-turn, and the transport commutes with every function of the degree at a point.

Archimedean step: T3 `polyKZ_split`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.KZ.AssociatorLaws KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl.MatrixFock QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyR
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {n k D m : ℕ}

theorem isGl_poly (mon : Num n (k + 1) D) : IsGl (polyX (R := ℂ) mon) :=
  isGl_polyX (R := ℂ) mon fun m => isUnit_iff_ne_zero.2 (by exact_mod_cast Nat.succ_ne_zero m)

theorem polyKZ_split (mon : Num n (k + 1) D) (κ : ℂ) (j : Fin m) :
    endOf ℂ D (m + 1) (polyKZ mon κ m (σ j) : (MatN D m)ˣ) =
        permE ℂ D (Equiv.swap j.castSucc j.succ) * halfTurnEnd (glR_fourT (n := m + 1) (isGl_poly mon)) κ j ∧
      ∀ a g, Commute (halfTurnEnd (glR_fourT (n := m + 1) (isGl_poly mon)) κ j) (degS mon a g) := by
  have h4 := glR_fourT (n := m + 1) (isGl_poly mon)
  refine ⟨?_, fun a g => (genFundOf_intertwine h4 h4 (L := degS mon a g) (fun b c _ => (commute_glR_degS mon b c a g).symm.eq) κ j).symm⟩
  rw [polyKZ, kzBraidRepOf_σ, map_mul, endOf_perm]
  exact congrArg _ (halfTurnEnd_map (endOf ℂ D (m + 1) : MatN D m →ₐ[ℂ] Module.End ℂ (Tensor ℂ D (m + 1)))
    (fun a b => ((endOf ℂ D (m + 1)).apply_symm_apply _).symm) (glRes_fourT (isGl_poly mon)) h4 κ j).symm

end KZHolonomy

import BraidKnotOctonion.GhostStrands
import QOU.BraidsAndKnots.CasimirMonodromyData
import MathlibExt.KZHolonomy.AlgebraicCurvatureAndBraidPerm

/-!
# The exchanges of two factors as braided residues

On `V^{⊗(n+1)}`, `V = R^d`, let `P_π` permute the factors. The exchanges `P_{ab}` satisfy the infinitesimal braid relations, and `P_π P_{ab} = P_{πa,πb} P_π`.
`strandResidues` collects these data: they are the residues of the Knizhnik–Zamolodchikov equation, with the lifts `P_{s_j}` of the adjacent transpositions.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.GhostStrands

open QOU.SchurWeyl.QuantumGLRing QOU.BraidsAndKnots.CasimirFlatness KZHolonomy

variable (R : Type*) [CommRing R] (d n : ℕ)

/-- The exchanges of two factors, with the adjacent exchanges as lifts. -/
noncomputable def strandResidues : BraidedResidues n (Module.End R (Tensor R d (n + 1))) where
  Ω a b := permHom R d (n + 1) (Equiv.swap a b) - algebraMap R _ 0
  fourT := KZHolonomy.kzResidue_fourT (permHom R d (n + 1)) (0 : R)
  S j := (permHom R d (n + 1)).toHomUnits (adjSwap j)
  comm i j h := by rw [← map_mul, ← map_mul]; exact congrArg _ (adjSwapPerm_comm i j h)
  braid i k h := by rw [← map_mul, ← map_mul, ← map_mul, ← map_mul]; exact congrArg _ (adjSwapPerm_braid i k h)
  carries j := (General.permResid_equivariant (permHom R d (n + 1)) (0 : R)).comm (adjSwap j)

end QOU.SchurWeyl.GhostStrands

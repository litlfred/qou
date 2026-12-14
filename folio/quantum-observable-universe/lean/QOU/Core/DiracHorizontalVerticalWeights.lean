import Mathlib.Algebra.Module.Basic
import Mathlib.Tactic.Module
import QOU.PreTranscription.T2BraidedPreFibre

/-!
# The categorical Dirac operator fixes the horizontal and vertical weights

Bean `qou-l4t2`. Carl (2026-12-04 2:55 PM): "Dirac / Lagrangian give horiz/vert". The
corpus Dirac operator (`def:categorical-dirac-operator`, `reeb-coefficient-is-hbar-q`) is

  `D_∇ = q⁻¹ ∇ + ħ_q ι_ξ∇`,  `ħ_q = 1 − q⁻¹`.

Split `∇ = ∇_H + ∇_V` into its horizontal part and its vertical (Reeb, `ι_ξ`) part. Then
`D_∇ = q⁻¹ ∇_H + 1·∇_V` (`dirac_split`): the Reeb direction has weight exactly `1`, because
`q⁻¹ + ħ_q = 1` (`convex_pair`), and every other direction has weight `q⁻¹`. In the
Lagrangian / Laplacian (`D²`, no cross terms between the split parts) the weights square
to `q⁻²` (horizontal) and `1` (vertical) (`squared_weights`). These are exactly the corpus
Peter–Weyl weights: the spatial part contributes `q⁻²|k|²`, and the Reeb part has weight `1`.

So the Dirac operator **derives** the weights. It does not say which axis of the per-loop
plane is horizontal. Any direction other than `ξ` gets `q⁻¹`, including the radial direction
`r∂_r` of the cone, even though the complex structure pairs `r∂_r` with `ξ`
(`J(r∂_r) = ξ`). `D_∇` treats `ξ` and `Jξ` differently, so it is not `J`-invariant on the
fibre line, and the gap is exactly `ħ_q` (`dirac_breaks_J`).

**But the corpus `D_∇` has no radial direction.** It is defined on `A` with one Reeb
derivation. So the radial weight is set by how `D` is extended to the cone, not by `D`
itself. The two extensions `coneDiracH` (radial weight `q⁻¹`) and `coneDiracJ` (radial weight
`1`, `J`-symmetric) both restrict to the corpus `D_∇` (`cone_extensions_restrict`), and they
differ by `ħ_q ∇_R` (`cone_extensions_diff`). Choosing `coneDiracJ` is a new definition on the
cone. It is not a change to `def:categorical-dirac-operator`. No `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.DiracHorizontalVerticalWeights

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- `ħ_q = 1 − q⁻¹`, written with `qi` standing for `q⁻¹`. -/
def hbarQ (qi : R) : R := 1 - qi

/-- **Convex pair.** `q⁻¹ + ħ_q = 1`. -/
theorem convex_pair (qi : R) : qi + hbarQ qi = 1 := by unfold hbarQ; ring

/-- **The Dirac split.** `q⁻¹(∇_H + ∇_V) + ħ_q ∇_V = q⁻¹ ∇_H + ∇_V`. -/
theorem dirac_split (qi : R) (gH gV : M) :
    qi • (gH + gV) + hbarQ qi • gV = qi • gH + gV := by
  unfold hbarQ; module

/-- **Squared weights.** Horizontal `(q⁻¹)²`, vertical `(q⁻¹ + ħ_q)² = 1`. -/
theorem squared_weights (qi : R) : (qi + hbarQ qi) ^ 2 = 1 := by
  rw [convex_pair]; ring

/-- **`D` breaks `J` on the fibre line by exactly `ħ_q`.** The weight of `ξ` minus the weight
of its `J`-partner `r∂_r` (a non-Reeb direction, so weight `q⁻¹`) is `ħ_q`. -/
theorem dirac_breaks_J (qi : R) : (qi + hbarQ qi) - qi = hbarQ qi := by ring

/-! ## Two extensions of `D_∇` to the cone

`def:categorical-dirac-operator` is defined on `A` with one Reeb derivation `ξ`. It has no
radial direction, so it does not say how `D` acts on `r∂_r` of the cone `C(Bring)`. Write
`∇ = ∇_H + ∇_V + ∇_R` on the cone, with `∇_R` the radial component. Two extensions: -/

/-- Radial grouped with the horizontal directions (weight `q⁻¹`). -/
def coneDiracH (qi : R) (gH gV gR : M) : M := qi • (gH + gV + gR) + hbarQ qi • gV

/-- **`J`-symmetric:** radial grouped with its `J`-partner `ξ` (weight `1`). -/
def coneDiracJ (qi : R) (gH gV gR : M) : M := qi • (gH + gV + gR) + hbarQ qi • (gV + gR)

/-- **Both extensions restrict to the corpus `D_∇` on the link** (radial component `0`). -/
theorem cone_extensions_restrict (qi : R) (gH gV : M) :
    coneDiracH qi gH gV 0 = qi • (gH + gV) + hbarQ qi • gV ∧
      coneDiracJ qi gH gV 0 = qi • (gH + gV) + hbarQ qi • gV := by
  unfold coneDiracH coneDiracJ; constructor <;> simp

/-- The `J`-symmetric extension gives the radial direction weight exactly `1`. -/
theorem coneDiracJ_split (qi : R) (gH gV gR : M) :
    coneDiracJ qi gH gV gR = qi • gH + gV + gR := by
  unfold coneDiracJ hbarQ; module

/-- The horizontal-grouped extension gives it weight `q⁻¹`. -/
theorem coneDiracH_split (qi : R) (gH gV gR : M) :
    coneDiracH qi gH gV gR = qi • gH + gV + qi • gR := by
  unfold coneDiracH hbarQ; module

/-- The two extensions differ by exactly `ħ_q ∇_R`. -/
theorem cone_extensions_diff (qi : R) (gH gV gR : M) :
    coneDiracJ qi gH gV gR - coneDiracH qi gH gV gR = hbarQ qi • gR := by
  unfold coneDiracJ coneDiracH; module

export QOU.PreTranscription.T2BraidedPreFibre
  (hom_dirac_split homConeDiracH homConeDiracJ hom_cone_extensions_restrict
   homConeDiracJ_split homConeDiracH_split hom_cone_extensions_diff)

end QOU.Core.DiracHorizontalVerticalWeights

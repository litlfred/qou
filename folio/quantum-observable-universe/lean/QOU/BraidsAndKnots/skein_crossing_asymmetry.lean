import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Braiding.skein_crossing_asymmetry — crossing asymmetry ⇒ Coulomb repulsion

**Proposition** ([`prop:skein-crossing-asymmetry`](../../../quantum-observable-universe/knots-particles-confinement/skein-crossing-asymmetry-prop.md)).

In the Skein relation

    L₊ − L₋ = (q − q⁻¹) · L₀,    L₊ = σᵢ,  L₋ = σᵢ⁻¹,

the coefficients of `L₊` and `L₋` are `1` and `−1`; the asymmetry comes
from the `R`-matrix braiding.  On the symmetric channel `σᵢ` acts by its
eigenvalue `q` and `σᵢ⁻¹` by `q⁻¹`, so a positive crossing carries the
weight `q` and a negative crossing the weight `q⁻¹`, and the relation,
read on that channel, says that the two weights differ by the bridge
`q − q⁻¹`.  The physical content the
manuscript extracts is the *per-crossing Coulomb correction*

    δ_Coulomb = q − ½(q + q⁻¹) = ½(q − q⁻¹),

which is `> 0` for `q > 1` (repulsion) and vanishes at `q = 1`.  Both
the correction identity and its positivity are **derived sorry-free**.

The development is over `ℝ` (the correction is a physical real quantity
and the positivity is archimedean — uses `1 < q`; §7c).  The
development takes the two crossing weights `q` and `q⁻¹` (the
symmetric-channel eigenvalues of `σᵢ` and `σᵢ⁻¹`) as its input and
carries no hypothesis besides `1 < q`; the asymmetry and the positivity
are *derived* from that single premise.

NOTE: the content block `prop:skein-crossing-asymmetry` resolves to its
sibling `knots-particles-confinement/skein-crossing-asymmetry-prop.lean`, which
carries the same (sorry-free) development; this library copy is kept in
sync.
-/

namespace QOU.Braiding

open Real

/-- The per-crossing Coulomb correction `δ = ½(q − q⁻¹)`. -/
noncomputable def coulombCorrection (q : ℝ) : ℝ := (1 / 2) * (q - q⁻¹)

/-- **Coulomb-correction identity.**  The repulsive correction
`q − ½(q + q⁻¹)` relative to the mixed-charge baseline equals the
antisymmetric Skein weight `½(q − q⁻¹)`.  Pure `ring`. -/
theorem coulombCorrection_eq (q : ℝ) :
    q - (1 / 2) * (q + q⁻¹) = coulombCorrection q := by
  unfold coulombCorrection; ring

/-- **Coulomb repulsion at `q > 1`.**  The per-crossing correction is
strictly positive for the substrate regime `q > 1`. -/
theorem coulombCorrection_pos (q : ℝ) (hq : 1 < q) : 0 < coulombCorrection q := by
  unfold coulombCorrection
  have hq0 : 0 < q := lt_trans one_pos hq
  have hinv : q⁻¹ < 1 := by
    rw [inv_lt_one_iff₀]; right; exact hq
  have hdiff : 0 < q - q⁻¹ := by linarith
  positivity

/-- **Skein crossing asymmetry ⇒ Coulomb repulsion.**

In the substrate regime `q > 1` the `R`-matrix weights the positive
crossing (`q`) strictly more than the negative crossing (`q⁻¹`):
`q⁻¹ < q`.  This crossing-weight asymmetry is exactly the per-crossing
Coulomb correction `δ = ½(q − q⁻¹) > 0` (relative to the mixed-charge
baseline `½(q + q⁻¹)`).  All three conjuncts are *derived* from `q > 1`
(no unused hypothesis: the weight asymmetry, the correction identity,
and the positivity each follow from the single premise). -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-- Ref: [leitner2026] quantum-observable-universe/knots-particles-confinement/skein-crossing-asymmetry-prop.md
theorem skein_crossing_asymmetry (q : ℝ) (hq : 1 < q) :
    q⁻¹ < q ∧
    q - (1 / 2) * (q + q⁻¹) = coulombCorrection q ∧
    0 < coulombCorrection q := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have hinv : q⁻¹ < 1 := by rw [inv_lt_one_iff₀]; right; exact hq
  exact ⟨lt_trans hinv hq, coulombCorrection_eq q, coulombCorrection_pos q hq⟩

end QOU.Braiding

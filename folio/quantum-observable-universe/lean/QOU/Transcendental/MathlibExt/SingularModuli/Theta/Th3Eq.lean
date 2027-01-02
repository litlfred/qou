import QOU.Transcendental.MathlibExt.SingularModuli.Theta.ConvergesToSerXSerU

/-!
# Theta nullvalues: `th3_eq`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th3_eq`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem th3_eq {τ : ℂ} (h : 0 < τ.im) : th3 τ = ser3 (nome τ) := by
  have h1 := (hasSum_nat_jacobiTheta h).tsum_eq
  rw [th3, ← jacobiTheta_eq_jacobiTheta₂, ser3]
  have e : serX (nome τ) = (jacobiTheta τ - 1) / 2 := by
    rw [← h1]
    refine tsum_congr fun n => ?_
    rw [nome, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [e]; ring

end

end MathlibExt.SingularModuli

import QOU.MassTheory.BraidPullbackHecke
import QOU.Transcendental.MassTheory.RootHalfTurn.TranspShift

/-!
# The KZ monodromy of a half turn of two points is a conjugate of the braid generator

Let `ρ : S₃ → A` be a representation and `ω = kzForm ρ κ c` the Knizhnik-Zamolodchikov form on
configurations of three points. `monodromy ρ κ c π γ = ρ(π) · T(γ)` is the action of a path `γ` of
configurations from `x` to `x ∘ π`, with `T(γ)` the parallel transport; on unordered configurations
such a path is a loop.

`monodromy_conj`: if the path is `cfg ∘ r` with `r` a path in the parameters from `p` to `p + πi`,
its monodromy is `g · θ(σ₀) · g⁻¹`, where `θ = kzBraidRep ρ κ c` is the KZ representation of `B₃`.
The unit `g` is the transport from the base configuration to the start of the path.

Archimedean step: T1 monodromy_conj
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **The monodromy of a half turn of two points is a conjugate of `θ(σ₀)`.** -/
theorem monodromy_conj {p : Near} (r : Path p (shift p)) :
    permU ρ (Equiv.swap 0 1) * transp ρ κ c (r.map continuous_cfgC) =
      transp ρ κ c ((seg p).map continuous_cfgC) * kzBraidRep ρ κ c (σ (0 : Fin 2)) *
        (transp ρ κ c ((seg p).map continuous_cfgC))⁻¹ := by
  set a := transp ρ κ c ((seg p).map continuous_cfgC)
  have hT : (transp ρ κ c ((turn base).map continuous_cfgC) : A) = genFund ρ κ c (0 : Fin 2) 1 :=
    transport_flatCocycle_eq (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)
      (fun t _ => (hasDerivAt_genPath (0 : Fin 2) t).hasDerivWithinAt)
      (continuous_genPath' (0 : Fin 2)).continuousOn (genFund_spec ρ κ c (0 : Fin 2))
      ((turn base).map continuous_cfgC) turn_base
  have h := congrArg Units.val (transp_homotopic ρ κ c (turn_homotopic r (seg p)))
  rw [transp_trans, transp_trans, Units.val_mul, Units.val_mul, transp_shift, hT] at h
  have hρ : ρ (Equiv.swap 0 1) * ρ (Equiv.swap 0 1)⁻¹ = 1 := by
    rw [← map_mul, mul_inv_cancel, map_one]
  refine Units.ext ?_
  change ρ (Equiv.swap 0 1) * (transp ρ κ c (r.map continuous_cfgC) : A) =
    a * (kzBraidRep ρ κ c (σ (0 : Fin 2)) : A) * (a⁻¹ : Aˣ)
  rw [Units.eq_mul_inv_iff_mul_eq, mul_assoc, h, kzBraidRep_σ, ← mul_assoc, ← mul_assoc,
    ← mul_assoc, hρ, one_mul, mul_assoc]
  rfl

end QOU.Mass.RootHalfTurn

import QOU.Transcendental.MassTheory.KohnoThm128.Conjugator

/-!
# The conjugator is invertible at zero coupling

A step of `KohnoTypeAAll`, which has the overview.

Archimedean step: T2 conjugator_zero
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Complex Set Filter Topology
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.SiteReversal
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeIntertwiner
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly (qC qC_ne_zero qC_zero)

variable {d : ℕ}

/-- At `κ = 0` it is `(N+1)!` times the reversal. -/
theorem conjugator_zero (d N : ℕ) : IsUnit (conjugator d N 0) := by
  have h1 : ∀ j, kzHeckeN (d := d) N (1 / (d : ℂ)) 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ N j)
      = permRepN (adjT j) := fun j => by
    rw [kzHeckeN_σ, kzBraidRep_zero_σ, mul_zero, zero_mul, zero_mul, Complex.exp_zero, one_smul]
    rfl
  have h2 := average_of_perm (permRepN (R := ℂ) (d := d) (k := N + 1)) h1
    fun j => (kzHeckeN_zero_σ (1 / (d : ℂ)) j).symm.trans (h1 j)
  rw [conjugator, h2]
  refine (isUnit_revOp _ d).mul ?_
  rw [← map_natCast (algebraMap ℂ (MatN d N))]
  exact (isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))).map _

end QOU.Mass.KohnoThm128

import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitSubOfNotRoot
import BraidKnotOctonion.GhostArrays

/-!
# The collision of the clusters is non-resonant if `e^{2πiκ}` is not a root of unity

Archimedean step: T3 `nonResonant_pairRes`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ} (c : ℂ)

variable {c} in
/-- The collision of the clusters is non-resonant. -/
theorem nonResonant_pairRes {κ : ℂ} (hc : ∃ r : ℚ, (r : ℂ) = c) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    QOU.KZ.FuchsianFormal.NonResonant (κ • clusterSum Prod.fst (pairRes d m k c)) := by
  obtain ⟨c, rfl⟩ := hc
  refine sites_realPair.sRes_nonResonant Prod.fst κ (c : ℂ)
    ((AddMonoidHom.mulLeft κ).comp (algebraMap ℚ ℂ).toAddMonoidHom).range ⟨1, by simp⟩ ⟨c, rfl⟩ ?_
  rintro n _ ⟨r, rfl⟩ hn
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have h1 : (n : ℂ) = κ * r := sub_eq_zero.1 h0
  have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
  have hu := isUnit_sub_of_notRoot hκ (n * r.den) r.num (Nat.mul_pos hn r.den_pos)
  refine hu.ne_zero ?_
  rw [Nat.cast_mul, h1, mul_assoc, ← Rat.cast_natCast (α := ℂ) r.den, ← Rat.cast_mul, Rat.mul_den_eq_num, Rat.cast_intCast,
    mul_comm, sub_self]

end KZHolonomy.Cabling

import MathlibExt.OneLoopTorsion.Reduction
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Algebra.Field.ZMod
import Mathlib.RingTheory.Int.Basic

/-!
# An integral system that is injective modulo every prime is unimodular

If an endomorphism of `ℤ^ι` stays injective over `ZMod q` for every prime `q`, its determinant is
`± 1`. This is how one reads off from uniqueness of solutions, over every commutative ring, that an
elimination of variables changes a determinant only by a sign.
-/

set_option autoImplicit false

namespace OneLoopTorsion

/-- **Integral and injective over every field `ZMod q` implies unimodular.** -/
theorem isUnit_det_of_injective_mod {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : (ι → ℤ) →ₗ[ℤ] ι → ℤ)
    (g : ∀ q : ℕ, (ι → ZMod q) →ₗ[ZMod q] ι → ZMod q)
    (hg : ∀ q i j, ((f (Pi.single j 1) i : ℤ) : ZMod q) = g q (Pi.single j 1) i)
    (hinj : ∀ q, q.Prime → Function.Injective (g q)) : IsUnit (LinearMap.det f) := by
  by_contra hu
  obtain ⟨q, hq, hdvd⟩ := Nat.exists_prime_and_dvd (n := (LinearMap.det f).natAbs)
    (fun h => hu (Int.isUnit_iff_natAbs_eq.2 h))
  haveI : Fact q.Prime := ⟨hq⟩
  have h0 : LinearMap.det (g q) = 0 := by
    rw [← map_det_eq_of_single (Int.castRingHom (ZMod q)) f (g q) (hg q)]
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ q).2 (Int.natCast_dvd.2 hdvd)
  have hk := LinearMap.bot_lt_ker_of_det_eq_zero h0
  rw [LinearMap.ker_eq_bot.2 (hinj q hq)] at hk
  exact lt_irrefl _ hk

end OneLoopTorsion

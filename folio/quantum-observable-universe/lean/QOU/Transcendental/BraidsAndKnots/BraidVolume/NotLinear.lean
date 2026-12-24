import HeckeTemperleyLieb.ClosedBraidLinearInvariant
import QOU.BraidsAndKnots.LinkCarrierHomfly
import QOU.Transcendental.BraidsAndKnots.BraidVolume.TwoStrands
import QOU.Transcendental.BraidsAndKnots.BraidVolume.Values

/-!
# When the volume of closed braids is linear on the Hecke algebra

A linear map on the Hecke algebra that takes at each braid the volume of its closure exists **exactly
when there are at most two strands** (`volume_linear_iff`), and then the zero map is one. The Hecke
algebra may be over any commutative ring in which `q` is a unit, and the linear map may take values in
any module: the volumes enter through a map `ι` from the reals that is zero at `0` and nowhere else.

For three or more strands, a linear map of this kind would make the volume zero on every closed
three-braid (`closed_three_eq_zero`), but the volume of the Borromean rings is positive
(`volume_values`). For two strands the closures are the `(2, k)` torus links, whose volume is zero
(`braidVol_two_strands`).

The volume is the simplicial volume of the closure, in the normalisation in which the regular ideal
tetrahedron has volume one. No theorem on hyperbolic structures is cited.

Archimedean step: T3 volume_linear_iff

LaTeX label: `lem:hyperbolic-volume-not-linear`
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.SchurWeyl

/-- **The volume is linear on the Hecke algebra exactly for at most two strands.** `Hecke R q qi m` is
the algebra on `m + 1` strands. -/
theorem volume_linear_iff {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {q qi : R}
    (hq : q * qi = 1) (m : ℕ) {ι : ℝ → M} (hι : ∀ x, ι x = 0 ↔ x = 0) :
    (∃ f : Hecke R q qi m →ₗ[R] M, ∀ β : Braid m,
      f (heckeRep q qi hq m β : Hecke R q qi m) = ι (volume (close ⟨m, β⟩))) ↔ m ≤ 1 := by
  constructor
  · rintro ⟨f, hf⟩
    by_contra hm
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (show 2 ≤ m by omega)
    refine volume_values.2.2.2.ne' ((hι _).1 (closed_three_eq_zero (ι ∘ volume)
      (fun m => (hι _).2 (volume_values.2.1 m)) k (heckeRep q qi hq (2 + k)) (fun i => ?_) f hf _))
    refine ⟨q - qi, 1, ?_⟩
    rw [heckeRep_σ, Units.val_one, Hecke.σ_quadratic_qou R q qi _ hq i, one_smul]
  · intro hm
    refine ⟨0, fun β => ?_⟩
    rw [LinearMap.zero_apply, eq_comm, hι]
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · have h : close ⟨1, stab 0 β * σlast 0⟩ = close ⟨0, β⟩ := close_stab_mul_last β
      rw [← h]
      exact braidVol_two_strands _
    · exact braidVol_two_strands β

end QOU.LinkCarrier

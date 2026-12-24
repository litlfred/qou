import QOU.BraidsAndKnots.BraidVolume.NotLinear
import QOU.BraidsAndKnots.LinkCarrierHomfly
import QOU.Transcendental.BraidsAndKnots.BraidVolume.Values

/-!
# The volume of closed braids is not linear on the Hecke algebra

For `n ≥ 3` strands no linear map on `H_n(q)` takes at each braid the volume of its closure
(`volume_not_linear`). The Hecke algebra may be over any commutative ring in which `q` is a unit, and
the linear map may take values in any module: the volumes enter through a map `ι` from the reals that
is zero at `0` and nowhere else.

A linear map of this kind would make the volume zero on every closed three-braid
(`closed_three_eq_zero`), but the volume of the Borromean rings is positive (`volume_values`).

The volume is the simplicial volume of the closure, in the normalisation in which the regular ideal
tetrahedron has volume one. No theorem on hyperbolic structures is cited.

Archimedean step: T3 volume_not_linear

LaTeX label: `lem:hyperbolic-volume-not-linear`
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.SchurWeyl

/-- **The volume is not linear on the Hecke algebra on `k + 3` strands.** -/
theorem volume_not_linear {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {q qi : R}
    (hq : q * qi = 1) (k : ℕ) {ι : ℝ → M} (hι : ∀ x, ι x = 0 ↔ x = 0) :
    ¬ ∃ f : Hecke R q qi (2 + k) →ₗ[R] M, ∀ β : Braid (2 + k),
      f (heckeRep q qi hq (2 + k) β : Hecke R q qi (2 + k)) = ι (volume (close ⟨2 + k, β⟩)) := by
  rintro ⟨f, hf⟩
  refine volume_values.2.2.2.ne' ((hι _).1 (closed_three_eq_zero (ι ∘ volume)
    (fun m => (hι _).2 (volume_values.2.1 m)) k (heckeRep q qi hq (2 + k)) (fun i => ?_) f hf _))
  refine ⟨q - qi, 1, ?_⟩
  rw [heckeRep_σ, Units.val_one, Hecke.σ_quadratic_qou R q qi _ hq i, one_smul]

end QOU.LinkCarrier

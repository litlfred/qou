import QOU.Core.ChargeForm
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.LiftOfFlat

/-!
# The Rogers dilogarithm of a charge form is its potential

The **potential** of a charge form, with constants `c_a`, is the function of the logarithms `u_k`

  `V(u) = ∑_a s_a (Li₂(z_a) − c_a log z_a − π²/6) + ½ ∑_{k,j} B_kj u_k u_j`,  `log z_a = ∑_k l_ak u_k`.

The constant `c_a` is the branch of the second logarithm: `f_a = log (1 − z_a) + c_a`, and `c = 0` for the
principal branch. At a point of the charge form, the value of the extended class in `ℂ/π²ℤ` is `V(u)`. The
critical points of `V` are the equations of the charge form: see `ChargePeak`.

Archimedean step: T3 value_eq_potential

-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing QOU.Core.ChargeForm QOU.MathlibExt

/-- **The potential** of a charge form, with constants `c`. -/
noncomputable def potential {ι κ : Type*} [Fintype ι] [Fintype κ] (Q : ChargeForm ι κ) (c : ι → ℂ)
    (u : κ → ℂ) : ℂ :=
  ∑ a, (Q.s a : ℂ) * (cLiTwoExt (exp (Q.tileLog u a)) - c a * Q.tileLog u a - (Real.pi : ℂ) ^ 2 / 6) +
    (∑ k, ∑ j, (Q.B k j : ℂ) * (u k * u j)) / 2

/-- **The Rogers value of a charge form is its potential**, modulo `π²`. -/
theorem value_eq_potential {ι κ : Type*} [Fintype ι] [Fintype κ] {Q : ChargeForm ι κ}
    (p : Point complexLog Q) (hc : ∀ a, p.z a ∈ notCut) (he : ∀ a, exp (Q.tileLog p.u a) = p.z a) :
    ringRogers p.extClass = cls (potential Q (fun a => p.f a - log (1 - p.z a)) p.u) := by
  have h1 : ∀ a, ringRogers (ExtPre.of (p.flat a)) = cls (cLiTwoExt (p.z a) +
      Q.tileLog p.u a * log (1 - p.z a) - (Real.pi : ℂ) ^ 2 / 6 - Q.tileLog p.u a * p.f a / 2) :=
    fun a => by
      refine (ExtPre.lift_of _ _ _).trans ((rog_of_notCut (isLift_flat (p.flat a)) (hc a) (he a)).trans ?_)
      change cls (cLiTwoExt (p.z a) + (Q.tileLog p.u a * log (1 - p.z a) + -p.f a * Q.tileLog p.u a +
        Q.tileLog p.u a * log (1 - p.z a)) / 2 - (Real.pi : ℂ) ^ 2 / 6) = _
      congr 1
      ring
  have h2 : ∑ a, (Q.s a : ℂ) * (Q.tileLog p.u a * p.f a) = ∑ k, ∑ j, (Q.B k j : ℂ) * (p.u k * p.u j) := by
    have h3 : ∀ k, p.u k * ∑ a, (Q.s a * Q.l a k) • p.f a = ∑ j, (Q.B k j : ℂ) * (p.u k * p.u j) :=
      fun k => by
        rw [p.rows k, Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by rw [zsmul_eq_mul]; ring
    simp only [← h3, Finset.mul_sum, ChargeForm.tileLog, Finset.sum_mul, zsmul_eq_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun a _ => by push_cast; ring
  rw [Point.extClass, map_sum, potential, ← h2, Finset.sum_div, ← Finset.sum_add_distrib, map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_zsmul, h1, ← map_zsmul, he]
  congr 1
  rw [zsmul_eq_mul]
  ring

end ExtendedBloch

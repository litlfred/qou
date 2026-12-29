import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame

/-!
# The rotation from the linear frame at `0` to the linear frame at `∞`

The linear frame at `0` is `S · pointFrame (S⁻¹ • q)` with `S = (0, -1; 1, 0)`. Its rotation to `pointFrame q` is
`|q|⁻¹ (-ζ̄, t; -t, -ζ)` for `q = (ζ, t)`. So it depends on the direction of `q` only.

Archimedean step: T3 turnFrame_entries
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.MobiusDivisionRing QOU.Core.UnitSphereInversion QOU.Core.SlTwoEntries
open QOU.Core.QuaternionPoincare (cqEmb reflX real_pos_isUnit)

attribute [local instance] mobiusAction

/-- The element `(0, -1; 1, 0)` of `SL(2, ℂ)`, which exchanges `0` and `∞`. -/
def swap : SL2C := slMk 0 (-1) 1 0 (by ring)

/-- The rotation from the linear frame at `0` to the linear frame at `∞`. -/
noncomputable def turnFrame (q : Fin 3 → ℝ) : SL2C := (swap * pointFrame (swap⁻¹ • q))⁻¹ * pointFrame q

/-- **The entries of the rotation.** -/
theorem turnFrame_entries {q : Fin 3 → ℝ} (hq : q ∈ upperHalfSpace) :
    turnFrame q 0 0 = (-(q 0 : ℂ) + q 1 * Complex.I) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧
      turnFrame q 0 1 = (q 2 : ℂ) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧ turnFrame q 1 0 = -(q 2 : ℂ) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧
      turnFrame q 1 1 = (-(q 0 : ℂ) - q 1 * Complex.I) * ((Real.sqrt (nsq q))⁻¹ : ℝ) := by
  have ht : (0 : ℝ) < q 2 := hq
  have hN : 0 < nsq q := nsq_pos_of_mem (x := q) ht
  have hS : ∀ {p : Fin 3 → ℝ}, 0 < p 2 → swap • p = reflX (inversion p) := fun hp =>
    (QOU.Core.QuaternionPoincare.mobiusSMul_of_mem hp).trans (cqEmb.poincareExt_matS (real_pos_isUnit _ (nsq_pos_of_mem hp)))
  let q' : Fin 3 → ℝ := ![-((nsq q)⁻¹ * q 0), (nsq q)⁻¹ * q 1, (nsq q)⁻¹ * q 2]
  have hq' : reflX (inversion q) = q' := by
    simp only [reflX, inversion_apply, Ring.inverse_eq_inv', q']
  have hN' : nsq q' = (nsq q)⁻¹ := by
    have : nsq q' = (nsq q)⁻¹ ^ 2 * nsq q := by
      show (-((nsq q)⁻¹ * q 0)) ^ 2 + ((nsq q)⁻¹ * q 1) ^ 2 + ((nsq q)⁻¹ * q 2) ^ 2 = _
      generalize (nsq q)⁻¹ = c
      rw [nsq]; ring
    rw [this]; field_simp
  have hq2 : swap⁻¹ • q = q' := by
    rw [inv_smul_eq_iff, hS (show 0 < q' 2 from mul_pos (inv_pos.2 hN) ht)]
    funext i
    fin_cases i <;> simp [reflX, inversion_apply, hN', q', hN.ne']
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = (Real.sqrt (nsq q))⁻¹ := ⟨_, rfl⟩
  have hρ0 : 0 < ρ := hρ ▸ inv_pos.2 (Real.sqrt_pos.2 hN)
  have hρ2 : ρ * ρ = (nsq q)⁻¹ := by rw [hρ, ← mul_inv, Real.mul_self_sqrt hN.le]
  obtain ⟨u, hu⟩ : ∃ u, u = Real.exp (Real.log (q 2) / 2) := ⟨_, rfl⟩
  have hu0 : 0 < u := hu ▸ Real.exp_pos _
  have hw : Real.exp (-(Real.log (q 2) / 2)) = u⁻¹ := by rw [Real.exp_neg, hu]
  have huu : u * u = q 2 := by rw [hu, ← Real.exp_add, add_halves, Real.exp_log ht]
  have hu' : Real.exp (Real.log (q' 2) / 2) = ρ * u := by
    have h1 : Real.exp (Real.log (q' 2) / 2) * Real.exp (Real.log (q' 2) / 2) = (ρ * u) * (ρ * u) := by
      rw [← Real.exp_add, add_halves, Real.exp_log (show 0 < q' 2 from mul_pos (inv_pos.2 hN) ht)]
      show (nsq q)⁻¹ * q 2 = _
      rw [← hρ2, ← huu]; ring
    exact (mul_self_inj (Real.exp_pos _).le (by positivity)).1 h1
  have hw' : Real.exp (-(Real.log (q' 2) / 2)) = (ρ * u)⁻¹ := by rw [Real.exp_neg, hu']
  obtain ⟨a1, a2, a3, a4⟩ := pointFrame_entries q
  obtain ⟨b1, b2, b3, b4⟩ := pointFrame_entries q'
  obtain ⟨s1, s2, s3, s4⟩ := slMk_entries (0 : ℂ) (-1) 1 0 (by ring)
  obtain ⟨c1, c2, c3, c4⟩ := inv_entries (swap * pointFrame q')
  have hρc : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
  have huc : (u : ℂ) ≠ 0 := by exact_mod_cast hu0.ne'
  have h2 : (q 2 : ℂ) = u * u := by exact_mod_cast huu.symm
  have hNc : (ρ : ℂ) * ρ * ((q 0 : ℂ) ^ 2 + (q 1 : ℂ) ^ 2 + ((u : ℂ) * u) ^ 2) = 1 := by
    have h : ρ * ρ * (q 0 ^ 2 + q 1 ^ 2 + (u * u) ^ 2) = 1 := by
      rw [hρ2, huu]; exact inv_mul_cancel₀ hN.ne'
    exact_mod_cast h
  have hi : (((nsq q)⁻¹ : ℝ) : ℂ) = ρ * ρ := by exact_mod_cast hρ2.symm
  rw [turnFrame, hq2, ← hρ]
  rw [← hu] at a1
  rw [hw] at a2 a4
  rw [hu'] at b1
  rw [hw'] at b2 b4
  have b2' : pointFrame q' 0 1 = (-(ρ * ρ * q 0 : ℂ) + ρ * ρ * q 1 * Complex.I) * ((ρ * u)⁻¹ : ℝ) := by
    rw [b2, ← hi]; simp [q']
  have s : ∀ j, (swap * pointFrame q') 0 j = -pointFrame q' 1 j ∧ (swap * pointFrame q') 1 j = pointFrame q' 0 j := fun j =>
    ⟨by rw [mul_entry, show swap 0 0 = _ from s1, show swap 0 1 = _ from s2]; ring,
     by rw [mul_entry, show swap 1 0 = _ from s3, show swap 1 1 = _ from s4]; ring⟩
  have hI := Complex.I_sq
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    rw [mul_entry] <;> simp only [c1, c2, c3, c4, (s _).1, (s _).2, a1, a2, a3, a4, b1, b2', b3, b4, h2] <;> push_cast <;> field_simp
  · ring
  · linear_combination -hNc + (ρ : ℂ) ^ 2 * (q 1 : ℂ) ^ 2 * hI
  · ring
  · ring

end QOU.HyperbolicVolume.Neumann

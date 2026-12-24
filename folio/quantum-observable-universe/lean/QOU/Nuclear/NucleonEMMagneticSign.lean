import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The magnetic EM term opposes the Coulomb term in `m_n − m_p`

Issue #11053; probe `computations/probes/np_em_unit_magnetic/`.

On a nucleon whose three strands share one spatial `0s` state, the two EM channels are

* Coulomb: `H_C = α · Σ_{a<b} Q_a Q_b / r_ab`,
* magnetic (QED contact term): `H_M = −k · Σ_{a<b} Q_a Q_b (σ_a·σ_b) δ(r_ab) / (m_a m_b)`, `k > 0`.

The operator forms and the spin values (like pair in spin 1, so `σ·σ = 1`; the two unlike
pairs summing to `−4`, from total spin `1/2`) are premises taken as hypotheses; nothing
measured enters. For any charges `a` (the doubled flavour of the proton) and `b`, both
channels change by the same charge factor `b² − a²` from proton to neutron. When `b² < a²`
(SM charges: `1/9 < 4/9`) the Coulomb change is negative and the magnetic change positive,
for every strand mass, contact density and inverse distance. So the magnetic term can only
reduce `|EM(n − p)|`.
-/

namespace QOU.Nuclear.NucleonEMMagneticSign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Coulomb pair-charge sum of a nucleon with doubled charge `x` and odd charge `y`. -/
def coulombFactor (x y : R) : R := x * x + 2 * (x * y)

/-- Magnetic pair sum `Σ Q_aQ_b σ_a·σ_b`: like pair at `σ·σ = 1`, unlike pairs summing to `−4`. -/
def magneticFactor (x y : R) : R := x * x * 1 + x * y * (-4)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Proton (doubled charge `a`, odd `b`) to neutron (doubled `b`, odd `a`): Coulomb change. -/
theorem coulomb_change (a b : R) :
    coulombFactor b a - coulombFactor a b = b ^ 2 - a ^ 2 := by
  unfold coulombFactor; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The magnetic change has the same charge factor. -/
theorem magnetic_change (a b : R) :
    magneticFactor b a - magneticFactor a b = b ^ 2 - a ^ 2 := by
  unfold magneticFactor; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- SM charges `2/3, −1/3`: both changes are `−1/3`; proton `0, 4/3`, neutron `−1/3, 1`.
Stated in every `ℚ`-algebra `R` (the charges are the images of rationals). -/
theorem sm_factors [Algebra ℚ R] :
    coulombFactor (algebraMap ℚ R (2/3)) (algebraMap ℚ R (-1/3)) = 0 ∧
    coulombFactor (algebraMap ℚ R (-1/3)) (algebraMap ℚ R (2/3)) = algebraMap ℚ R (-1/3) ∧
    magneticFactor (algebraMap ℚ R (2/3)) (algebraMap ℚ R (-1/3)) = algebraMap ℚ R (4/3) ∧
    magneticFactor (algebraMap ℚ R (-1/3)) (algebraMap ℚ R (2/3)) = 1 := by
  have hc : ∀ x y : ℚ, coulombFactor (algebraMap ℚ R x) (algebraMap ℚ R y) =
      algebraMap ℚ R (coulombFactor x y) := by
    intro x y; unfold coulombFactor; simp [map_add, map_mul, map_ofNat]
  have hm : ∀ x y : ℚ, magneticFactor (algebraMap ℚ R x) (algebraMap ℚ R y) =
      algebraMap ℚ R (magneticFactor x y) := by
    intro x y; unfold magneticFactor; simp [map_add, map_mul, map_ofNat, map_neg]
  rw [hc, hc, hm, hm, ← map_one (algebraMap ℚ R)]
  unfold coulombFactor magneticFactor
  refine ⟨?_, ?_, ?_, ?_⟩ <;> congr 1 <;> norm_num

/-- **Sign theorem.** If `b² < a²`, then for every `α, k, m, I, D > 0` the Coulomb change
`α (Δ factor) I` is negative, the magnetic change `−k (Δ factor) D / m²` is positive, and the
total EM change lies strictly above the Coulomb change. -/
theorem magnetic_opposes_coulomb (a b α k m I D : R) (hab : b ^ 2 < a ^ 2)
    (hα : 0 < α) (hk : 0 < k) (hm : 0 < m) (hmu : IsUnit m) (hI : 0 < I) (hD : 0 < D) :
    α * (coulombFactor b a - coulombFactor a b) * I < 0 ∧
    0 < -k * (magneticFactor b a - magneticFactor a b) * D * Ring.inverse (m ^ 2) ∧
    α * (coulombFactor b a - coulombFactor a b) * I <
      α * (coulombFactor b a - coulombFactor a b) * I +
        -k * (magneticFactor b a - magneticFactor a b) * D * Ring.inverse (m ^ 2) := by
  rw [coulomb_change, magnetic_change]
  have hneg : b ^ 2 - a ^ 2 < 0 := by linarith
  have h1 : α * (b ^ 2 - a ^ 2) * I < 0 := by
    have : α * (b ^ 2 - a ^ 2) < 0 := mul_neg_of_pos_of_neg hα hneg
    exact mul_neg_of_neg_of_pos this hI
  have h2 : 0 < -k * (b ^ 2 - a ^ 2) * D * Ring.inverse (m ^ 2) := by
    have : 0 < -k * (b ^ 2 - a ^ 2) := by nlinarith
    have hm2 : 0 < m ^ 2 := pow_pos hm 2
    have hinv : 0 < Ring.inverse (m ^ 2) := by
      have h1 := Ring.mul_inverse_cancel _ (hmu.pow 2)
      exact pos_of_mul_pos_right (by rw [h1]; exact one_pos) hm2.le
    exact mul_pos (mul_pos this hD) hinv
  exact ⟨h1, h2, by linarith⟩

end QOU.Nuclear.NucleonEMMagneticSign

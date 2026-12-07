import Mathlib.Tactic

/-!
# M_tower front F10l: the k = 1 stabilisation factors and the unitary-dagger obstruction

Probe-side Lean for `computations/probes/mtower/f10l_probe.py` (epic `qou-mfx2`).

* `stab_factor_plus`, `stab_factor_minus`: with the def's per-letter unframing (`σ ↦ q⁻²σ`, `σ⁻¹ ↦ q²σ⁻¹`) and the
  convention-D Markov parameter `z = q³/(q²+1)`, the k = 1 fidelity of a single stabilising crossing is
  `c(+) = [2]² q⁻⁴ (h z + 1) = (q²+1)(q⁴+1)/q⁶` and `c(−) = [2]² q⁴ (1 + h² − h z) = (q²+1)(q⁴+1)`
  (`τ(σ²) = h z + 1`, `τ(σ⁻²) = 1 + h² − h z`). The probe measures these to 10 digits on five words.
* `unitary_dagger_obstruction`: a LINEAR map with `σ† = σ⁻¹` and `(σ⁻¹)† = σ`, where `σ⁻¹ = σ − h·1`, forces
  `h = 0`. So at real `q > 1` (`h ≠ 0`) the unitary dagger needs the bar involution on scalars (`q ↦ q⁻¹`) and is not a
  real-`q` *-structure. Candidate (b) is not available at real `q`.
-/

namespace QOU.MTowerF10l

theorem stab_factor_plus {q : ℝ} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1); let h := q - q⁻¹
    (q + q⁻¹) ^ 2 * q⁻¹ ^ 4 * (h * z + 1) = (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 6 := by
  intro z h
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  simp only [z, h]
  field_simp
  ring

theorem stab_factor_minus {q : ℝ} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1); let h := q - q⁻¹
    (q + q⁻¹) ^ 2 * q ^ 4 * (1 + h ^ 2 - h * z) = (q ^ 2 + 1) * (q ^ 4 + 1) := by
  intro z h
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  simp only [z, h]
  field_simp
  ring

/-- A linear dagger `d` on an `ℝ`-module with `d σ = σ⁻¹`, `d σ⁻¹ = σ`, `σ⁻¹ = σ − h • 1` and `d 1 = 1` forces
`h • 1 = 0`, hence `h = 0` when `1 ≠ 0`. -/
theorem unitary_dagger_obstruction {A : Type*} [AddCommGroup A] [Module ℝ A] (d : A →ₗ[ℝ] A)
    (s si one : A) (h : ℝ) (hsi : si = s - h • one) (hd1 : d one = one) (hds : d s = si) (hdsi : d si = s) :
    (2 * h) • one = 0 := by
  have : d si = d s - h • d one := by rw [hsi, map_sub, map_smul]
  rw [hdsi, hds, hd1, hsi] at this
  have h2 : (2 * h) • one = (s - h • one - h • one) - s + (2 * h) • one - (s - h • one - h • one - s) := by
    abel
  rw [two_mul, add_smul]
  have h3 : s - h • one - h • one = s := this.symm
  calc h • one + h • one = s - (s - h • one - h • one) := by abel
    _ = 0 := by rw [h3]; abel

end QOU.MTowerF10l

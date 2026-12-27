import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.Core.UnitSphereInversion
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# A primitive of the 2-form between the linear frames at two ideal points

The 2-form `tan φ dφ ∧ (d log r + 2 i dθ)` of `mixedField_turnFrame` is the derivative of `-log cos φ · (d log r + 2 i dθ)`, away from the
geodesic from `0` to `∞`. This module gives the real parts `-log cos φ · d log r` and `-log cos φ · dθ` in the coordinates `(x, y, t)`,
where `-log cos φ = log |p| - log t`.

Archimedean step: T3 curl_turnPotential
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Core.UnitSphereInversion

/-- The function `-log cos φ = log |p| - log t`. -/
noncomputable def logSec (p : Fin 3 → ℝ) : ℝ := Real.log (nsq p) / 2 - Real.log (p 2)

/-- The 1-form `-log cos φ · d log r`. -/
noncomputable def radialPotential (p : Fin 3 → ℝ) (i : Fin 3) : ℝ := logSec p * (p i * (nsq p)⁻¹)

/-- The 1-form `-log cos φ · dθ`. -/
noncomputable def anglePotential (p : Fin 3 → ℝ) (i : Fin 3) : ℝ := logSec p * ((![-p 1, p 0, 0] : Fin 3 → ℝ) i * (p 0 ^ 2 + p 1 ^ 2)⁻¹)

/-- The rotation of a real 1-form. -/
noncomputable def curl (A : (Fin 3 → ℝ) → Fin 3 → ℝ) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  let d : Fin 3 → Fin 3 → ℝ := fun k i => fderiv ℝ (fun q => A q i) p (Pi.single k 1)
  ![d 1 2 - d 2 1, d 2 0 - d 0 2, d 0 1 - d 1 0]

/-- **The derivatives of the two 1-forms.** Together they give `mixedField_turnFrame`. -/
theorem curl_turnPotential {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (h : p 0 ^ 2 + p 1 ^ 2 ≠ 0) :
    curl radialPotential p = (fun i => (p 2 * nsq p)⁻¹ * ![p 1, -p 0, 0] i) ∧
      curl anglePotential p = fun i => (p 2 * nsq p)⁻¹ * p i := by
  have ht : (0 : ℝ) < p 2 := hp
  have hN : 0 < nsq p := nsq_pos_of_mem (x := p) ht
  let P : Fin 3 → (Fin 3 → ℝ) →L[ℝ] ℝ := fun k => ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) k
  have hX : ∀ k, HasFDerivAt (fun q : Fin 3 → ℝ => q k) (P k) p := fun k => hasFDerivAt_apply k p
  have hPs : ∀ k j, P k (Pi.single j 1) = if k = j then 1 else 0 := fun k j => Pi.single_apply _ _ _
  -- a function with known partial derivatives
  let Q : ((Fin 3 → ℝ) → ℝ) → (Fin 3 → ℝ) → Prop := fun f c => ∃ T : (Fin 3 → ℝ) →L[ℝ] ℝ, HasFDerivAt f T p ∧ ∀ k, T (Pi.single k 1) = c k
  have hQ : ∀ {f c}, Q f c → ∀ k, fderiv ℝ f p (Pi.single k 1) = c k := fun ⟨T, h1, h2⟩ k => by rw [h1.fderiv, h2]
  have qmul : ∀ {f g c d}, Q f c → Q g d → Q (fun q => f q * g q) fun k => f p * d k + g p * c k := fun ⟨T, h1, h2⟩ ⟨S, h3, h4⟩ =>
    ⟨_, h1.mul h3, fun k => by simp [h2, h4]⟩
  have qX : ∀ i, Q (fun q => q i) fun k => if i = k then 1 else 0 := fun i => ⟨_, hX i, hPs i⟩
  have qN : Q nsq fun k => 2 * p k := ⟨_, (((hX 0).pow 2).add ((hX 1).pow 2)).add ((hX 2).pow 2), fun k => by
    fin_cases k <;> simp [hPs]⟩
  have qD : Q (fun q => q 0 ^ 2 + q 1 ^ 2) ![2 * p 0, 2 * p 1, 0] := ⟨_, ((hX 0).pow 2).add ((hX 1).pow 2), fun k => by
    fin_cases k <;> simp [hPs]⟩
  have qinv : ∀ {f c}, Q f c → f p ≠ 0 → Q (fun q => (f q)⁻¹) fun k => -(f p ^ 2)⁻¹ * c k := fun ⟨T, h1, h2⟩ h0 =>
    ⟨_, (hasDerivAt_inv h0).comp_hasFDerivAt p h1, fun k => by simp [h2]⟩
  have qL : Q logSec fun k => p k * (nsq p)⁻¹ - if 2 = k then (p 2)⁻¹ else 0 := by
    obtain ⟨T, h1, h2⟩ := qN
    refine ⟨_, ((h1.log hN.ne').mul_const (2 : ℝ)⁻¹).sub ((hX 2).log ht.ne'), fun k => ?_⟩
    simp [h2, hPs]; ring
  have q1 : ∀ i, Q (fun q => radialPotential q i) _ := fun i => qmul qL (qmul (qX i) (qinv qN hN.ne'))
  have qv : ∀ i, Q (fun q => (![-q 1, q 0, 0] : Fin 3 → ℝ) i) (![fun k => -if 1 = k then 1 else 0, fun k => if 0 = k then 1 else 0, 0] i) := fun i => by
    fin_cases i
    · exact ⟨_, (hX 1).neg, fun k => by simp [hPs]⟩
    · exact qX 0
    · exact ⟨0, hasFDerivAt_const 0 p, fun k => rfl⟩
  have q2 : ∀ i, Q (fun q => anglePotential q i) _ := fun i => qmul qL (qmul (qv i) (qinv qD h))
  generalize hl : logSec p = l at *
  constructor
  · funext i
    simp only [curl, fun i => hQ (q1 i)]
    generalize hM : nsq p = M at *
    fin_cases i <;> simp <;> field_simp <;> ring
  · funext i
    simp only [curl, fun i => hQ (q2 i)]
    have hM : nsq p = (p 0 ^ 2 + p 1 ^ 2) + p 2 ^ 2 := rfl
    generalize hM' : nsq p = M at *
    generalize hD : p 0 ^ 2 + p 1 ^ 2 = D at *
    fin_cases i <;> simp <;> field_simp
    · linear_combination p 0 * hM
    · linear_combination p 1 * hM
    · linear_combination (-2 * l * M + D) * hD

end QOU.HyperbolicVolume.Neumann

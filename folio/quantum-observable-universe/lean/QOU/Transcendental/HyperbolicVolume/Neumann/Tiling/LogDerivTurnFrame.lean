import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.Core.UnitSphereInversion
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.LogDerivOfEntries

/-!
# The rotation between the linear frames at `∞` and at `0`

`turnFrame q = |q|⁻¹ (-ζ̄, t; -t, -ζ)` for `q = (ζ, t)`. It is the element of `SU(2)` that turns the linear frame at `0` into the linear
frame at `∞`.

Archimedean step: T3 logDeriv_turnFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Core.UnitSphereInversion QOU.Core.QuaternionPoincare

/-- **The logarithmic derivative of the rotation** between the linear frames at `∞` and at `0`. -/
theorem logDeriv_turnFrame {v : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hp : 0 < nsq p)
    (h : ∀ᶠ q in nhds p, v q 0 0 = (-(q 0 : ℂ) + q 1 * Complex.I) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧
      v q 0 1 = (q 2 : ℂ) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧ v q 1 0 = -(q 2 : ℂ) * ((Real.sqrt (nsq q))⁻¹ : ℝ) ∧
      v q 1 1 = (-(q 0 : ℂ) - q 1 * Complex.I) * ((Real.sqrt (nsq q))⁻¹ : ℝ)) :
    logDeriv v p = fun k => ((nsq p : ℝ) : ℂ)⁻¹ • ![![Complex.I * p 1, p 2, -p 2], ![-(Complex.I * p 0), Complex.I * p 2, Complex.I * p 2],
      ![0, -(p 0 + p 1 * Complex.I), p 0 - p 1 * Complex.I]] k := by
  let P : Fin 3 → (Fin 3 → ℝ) →L[ℝ] ℂ := fun k => Complex.ofRealCLM.comp (ContinuousLinearMap.proj k)
  have hP : ∀ k, HasFDerivAt (fun q : Fin 3 → ℝ => (q k : ℂ)) (P k) p := fun k => (P k).hasFDerivAt
  have hX : ∀ k, HasFDerivAt (fun q : Fin 3 → ℝ => q k) (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) k) p := fun k =>
    hasFDerivAt_apply k p
  have hN : HasFDerivAt (nsq : (Fin 3 → ℝ) → ℝ) _ p := (((hX 0).pow 2).add ((hX 1).pow 2)).add ((hX 2).pow 2)
  obtain ⟨r, hr⟩ : ∃ r, r = (Real.sqrt (nsq p))⁻¹ := ⟨_, rfl⟩
  have hs : Real.sqrt (nsq p) ≠ 0 := (Real.sqrt_pos.2 hp).ne'
  have hd : HasFDerivAt (fun q : Fin 3 → ℝ => (((Real.sqrt (nsq q))⁻¹ : ℝ) : ℂ))
      ((-((r : ℂ) * ((nsq p : ℝ) : ℂ)⁻¹)) • ((p 0 : ℂ) • P 0 + (p 1 : ℂ) • P 1 + (p 2 : ℂ) • P 2)) p :=
    (Complex.ofRealCLM.hasFDerivAt.comp p ((hasDerivAt_inv hs).comp_hasFDerivAt p (hN.sqrt hp.ne'))).congr_fderiv (by
      ext x
      have h2 : Real.sqrt (nsq p) ^ 2 = nsq p := Real.sq_sqrt hp.le
      simp only [P, hr]
      simp [h2]
      ring)
  have h0 := h.self_of_nhds
  have hPs : ∀ k j, P k (Pi.single j 1) = if k = j then 1 else 0 := fun k j => by
    show ((Pi.single j (1 : ℝ) : Fin 3 → ℝ) k : ℂ) = _
    rw [Pi.single_apply]; split_ifs <;> simp
  have hdk : ∀ k, ((-((r : ℂ) * ((nsq p : ℝ) : ℂ)⁻¹)) • ((p 0 : ℂ) • P 0 + (p 1 : ℂ) • P 1 + (p 2 : ℂ) • P 2)) (Pi.single k 1) =
      -(r * ((nsq p : ℝ) : ℂ)⁻¹) * p k := fun k => by
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.add_apply, hPs, smul_eq_mul]
    fin_cases k <;> simp
  have key : ∀ (i j : Fin 2) (m : (Fin 3 → ℝ) → ℂ) (T : (Fin 3 → ℝ) →L[ℝ] ℂ), HasFDerivAt m T p →
      (∀ᶠ q in nhds p, v q i j = m q * ((Real.sqrt (nsq q))⁻¹ : ℝ)) → ∀ k, partialDeriv v p k i j =
        m p * (-(r * ((nsq p : ℝ) : ℂ)⁻¹) * p k) + r * T (Pi.single k 1) := fun i j m T hT he k => by
    have h1 := (hT.mul hd).congr_of_eventuallyEq he
    rw [partialDeriv, h1.fderiv, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply (c := m p),
      ContinuousLinearMap.smul_apply (x := Pi.single k 1) (f := T), hdk, ← hr]
    rfl
  have k1 := key 0 0 _ _ ((hP 0).neg.add ((hP 1).mul_const Complex.I)) (h.mono fun q hq => hq.1)
  have k2 := key 0 1 _ _ (hP 2) (h.mono fun q hq => hq.2.1)
  have k3 := key 1 0 _ _ (hP 2).neg (h.mono fun q hq => hq.2.2.1)
  have k4 := key 1 1 _ _ ((hP 0).neg.sub ((hP 1).mul_const Complex.I)) (h.mono fun q hq => hq.2.2.2)
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply, ContinuousLinearMap.neg_apply, ContinuousLinearMap.smul_apply,
    hPs, smul_eq_mul, Pi.neg_apply] at k1 k2 k3 k4
  obtain ⟨e1, e2, e3, e4⟩ := h0
  rw [← hr] at e1 e2 e3 e4
  have hn : ((nsq p : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hp.ne'
  have hrr : (r : ℂ) * r * (nsq p : ℝ) = 1 := by
    have : r * r * nsq p = 1 := by
      rw [hr, ← mul_inv, Real.mul_self_sqrt hp.le, inv_mul_cancel₀ hp.ne']
    exact_mod_cast this
  have hNc : ((nsq p : ℝ) : ℂ) = (p 0 : ℂ) ^ 2 + (p 1 : ℂ) ^ 2 + (p 2 : ℂ) ^ 2 := by rw [nsq]; push_cast; rfl
  have hMi : ((nsq p : ℝ) : ℂ)⁻¹ = r * r := inv_eq_of_mul_eq_one_left hrr
  rw [hNc] at hrr
  have hI := Complex.I_sq
  rw [hMi] at k1 k2 k3 k4 ⊢
  funext k i
  simp only [Pi.smul_apply, smul_eq_mul]
  fin_cases k <;> fin_cases i <;> simp [logDeriv, formH, formE, formF, e1, e2, e3, e4, k1, k2, k3, k4]
  · linear_combination -(r : ℂ) ^ 2 * p 0 * hrr + (r : ℂ) ^ 4 * p 0 * (p 1 : ℂ) ^ 2 * hI
  · ring
  · ring
  · linear_combination -(r : ℂ) ^ 2 * p 1 * hrr + ((r : ℂ) ^ 4 * p 1 * (p 1 : ℂ) ^ 2 - (r : ℂ) ^ 2 * p 1) * hI
  · ring
  · ring
  · linear_combination -(r : ℂ) ^ 2 * p 2 * hrr + (r : ℂ) ^ 4 * p 2 * (p 1 : ℂ) ^ 2 * hI
  · ring
  · ring

end QOU.HyperbolicVolume.Neumann

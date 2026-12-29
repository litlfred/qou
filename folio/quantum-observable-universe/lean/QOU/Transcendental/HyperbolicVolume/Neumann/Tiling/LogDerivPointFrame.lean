import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiling.LogDerivOfEntries

/-!
# The logarithmic derivative of the linear frame

Archimedean step: T3 logDeriv_pointFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Core.MobiusDivisionRing

/-- **The linear frame**: `h = dt / 2t`, `e = (dx + i dy) / t`, `f = 0`. -/
theorem logDeriv_pointFrame {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    logDeriv pointFrame p = ![![0, (p 2 : ℂ)⁻¹, 0], ![0, Complex.I * (p 2 : ℂ)⁻¹, 0], ![(2 * (p 2 : ℂ))⁻¹, 0, 0]] := by
  have hp' : (0 : ℝ) < p 2 := hp
  have hc : (p 2 : ℂ) ≠ 0 := by exact_mod_cast hp'.ne'
  let P : Fin 3 → (Fin 3 → ℝ) →L[ℝ] ℂ := fun k => Complex.ofRealCLM.comp (ContinuousLinearMap.proj k)
  have hP : ∀ k, HasFDerivAt (fun q : Fin 3 → ℝ => (q k : ℂ)) (P k) p := fun k => (P k).hasFDerivAt
  obtain ⟨u, hu⟩ : ∃ u, u = Real.exp (Real.log (p 2) / 2) := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = Real.exp (-(Real.log (p 2) / 2)) := ⟨_, rfl⟩
  have hl : HasFDerivAt (fun q : Fin 3 → ℝ => Real.log (q 2) / 2) ((2 : ℝ)⁻¹ • (p 2)⁻¹ • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2) p :=
    (((hasFDerivAt_apply (𝕜 := ℝ) (2 : Fin 3) p).log hp'.ne').const_mul 2⁻¹).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun q => by show Real.log (q 2) / 2 = 2⁻¹ * Real.log (q 2); ring)
  have hl' : HasFDerivAt (fun q : Fin 3 → ℝ => -(Real.log (q 2) / 2)) (-((2 : ℝ)⁻¹ • (p 2)⁻¹ • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2)) p := hl.neg
  have ha : HasFDerivAt (fun q : Fin 3 → ℝ => ((Real.exp (Real.log (q 2) / 2) : ℝ) : ℂ)) ((u / (2 * p 2) : ℂ) • P 2) p :=
    (Complex.ofRealCLM.hasFDerivAt.comp p hl.exp).congr_fderiv (by
      ext v; simp [P, ← hu]; ring)
  have hd : HasFDerivAt (fun q : Fin 3 → ℝ => ((Real.exp (-(Real.log (q 2) / 2)) : ℝ) : ℂ)) ((-w / (2 * p 2) : ℂ) • P 2) p :=
    (Complex.ofRealCLM.hasFDerivAt.comp p hl'.exp).congr_fderiv (by
      ext v; simp [P, ← hw]; ring)
  have hb := ((hP 0).add ((hP 1).mul_const Complex.I)).mul hd
  have e := fun q => pointFrame_entries q
  have E := logDeriv_of_entries (β := pointFrame) (p := p) (T := ![![_, _], ![0, _]]) (fun i j => by
    fin_cases i <;> fin_cases j
    · exact ha.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).1)
    · exact hb.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.1)
    · exact (hasFDerivAt_const (0 : ℂ) p).congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.1)
    · exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.2))
  obtain ⟨e1, e2, e3, e4⟩ := e p
  rw [← hu] at e1
  rw [← hw] at e2 e4
  have huw : (u : ℂ) * w = 1 := by
    rw [hu, hw, ← Complex.ofReal_mul, ← Real.exp_add, add_neg_cancel, Real.exp_zero, Complex.ofReal_one]
  have hww : (w : ℂ) * w = (p 2 : ℂ)⁻¹ := by
    rw [hw, ← Complex.ofReal_mul, ← Real.exp_add, ← Complex.ofReal_inv]
    congr 1
    rw [show -(Real.log (p 2) / 2) + -(Real.log (p 2) / 2) = -Real.log (p 2) by ring, Real.exp_neg, Real.exp_log hp']
  have hPs : ∀ k j, P k (Pi.single j 1) = if k = j then 1 else 0 := fun k j => by
    show ((Pi.single j (1 : ℝ) : Fin 3 → ℝ) k : ℂ) = _
    rw [Pi.single_apply]; split_ifs <;> simp
  funext k
  rw [E k]
  simp only [formH, formE, formF, e1, e2, e3, e4]
  have hww' : (w : ℂ) * w * p 2 = 1 := by rw [hww, inv_mul_cancel₀ hc]
  funext i
  have hw' : Complex.exp (-(((Real.log (p 2) : ℝ) : ℂ) / 2)) = w := by rw [hw]; push_cast; rfl
  fin_cases k <;> fin_cases i <;> simp [hPs, hw'] <;> field_simp
  · linear_combination hww'
  · linear_combination hww'
  · linear_combination huw
  · ring

end QOU.HyperbolicVolume.Neumann

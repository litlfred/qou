import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst

/-!
# The 2-form that compares two frame fields changes the sign with the order

Archimedean step: T3 poleField_swap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The conjugate of a unitary element, in coordinates. -/
theorem quat_conj {k w : SL2C} (hk : IsUnitary k) (hw : IsUnitary w) :
    quat (k⁻¹ * (w * k)) 0 = (quat k 0 ^ 2 + quat k 1 ^ 2 + quat k 2 ^ 2 + quat k 3 ^ 2) * quat w 0 ∧
      tail (quat (k⁻¹ * (w * k))) = rotVec (quat k) (quat w) := by
  obtain ⟨h1, h2, h3, h4⟩ := inv_entries k
  have e0 : (k⁻¹ * (w * k)) 0 0 = star (k 0 0) * (w 0 0 * k 0 0 - w 0 1 * star (k 0 1)) + k 0 1 * (star (w 0 1) * k 0 0 + star (w 0 0) * star (k 0 1)) := by
    rw [mul_entry, mul_entry, mul_entry, h1, h2, hk.1, hk.2, hw.1, hw.2]; ring
  have e1 : (k⁻¹ * (w * k)) 0 1 = star (k 0 0) * (w 0 0 * k 0 1 + w 0 1 * star (k 0 0)) - k 0 1 * (-(star (w 0 1) * k 0 1) + star (w 0 0) * star (k 0 0)) := by
    rw [mul_entry, mul_entry, mul_entry, h1, h2, hk.2, hw.1, hw.2]; ring
  constructor
  · show ((k⁻¹ * (w * k)) 0 0).re = _
    rw [e0]; simp [quat]; ring
  · funext i
    fin_cases i
    · show ((k⁻¹ * (w * k)) 0 0).im = _
      rw [e0]; simp [quat, rotVec]; ring
    · show ((k⁻¹ * (w * k)) 0 1).re = _
      rw [e1]; simp [quat, rotVec]; ring
    · show ((k⁻¹ * (w * k)) 0 1).im = _
      rw [e1]; simp [quat, rotVec]; ring

/-- The radial form of the conjugate of the inverse. -/
theorem sphereCoeff_conj_inv {ψ : ℝ → ℝ} {k : SL2C} (hk : IsUnitary k) {v : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hv : ∀ i j, DifferentiableAt ℝ (fun q => v q i j) p) (hu : ∀ᶠ q in 𝓝 p, IsUnitary (v q)) (m l : Fin 3) :
    sphereCoeff ψ (fun q => quat (k⁻¹ * ((v q)⁻¹ * k))) m l p = -sphereCoeff ψ (fun q => quat (v q)) m l p := by
  have hdot := hk.dot_quat
  have hX : ∀ i, DifferentiableAt ℝ (fun q => quat (v q) i) p := fun i => by
    fin_cases i
    exacts [Complex.reCLM.differentiableAt.comp p (hv 0 0), Complex.imCLM.differentiableAt.comp p (hv 0 0),
      Complex.reCLM.differentiableAt.comp p (hv 0 1), Complex.imCLM.differentiableAt.comp p (hv 0 1)]
  have h1 : ∀ᶠ q in 𝓝 p, quat (k⁻¹ * ((v q)⁻¹ * k)) 0 = quat (v q) 0 ∧
      tail (quat (k⁻¹ * ((v q)⁻¹ * k))) = fun i => -rotVec (quat k) (quat (v q)) i := hu.mono fun q hq => by
    obtain ⟨a, b⟩ := quat_conj hk hq.inv
    obtain ⟨c1, c2, -, -⟩ := inv_entries (v q)
    have d0 : quat (v q)⁻¹ 0 = quat (v q) 0 := by show ((v q)⁻¹ 0 0).re = _; rw [c1, hq.2]; simp [quat]
    have d1 : quat (v q)⁻¹ 1 = -quat (v q) 1 := by show ((v q)⁻¹ 0 0).im = _; rw [c1, hq.2]; simp [quat]
    have d2 : quat (v q)⁻¹ 2 = -quat (v q) 2 := by show ((v q)⁻¹ 0 1).re = _; rw [c2]; simp [quat]
    have d3 : quat (v q)⁻¹ 3 = -quat (v q) 3 := by show ((v q)⁻¹ 0 1).im = _; rw [c2]; simp [quat]
    refine ⟨?_, ?_⟩
    · rw [a, d0]; simp only [dot] at hdot; linear_combination quat (v q) 0 * hdot
    · rw [b]; funext i
      fin_cases i <;> simp only [rotVec, d1, d2, d3] <;> simp <;> ring
  have h2 : ∀ n, tail (dX (fun q => quat (k⁻¹ * ((v q)⁻¹ * k))) p n) = fun i => -rotVec (quat k) (dX (fun q => quat (v q)) p n) i := fun n => by
    have h3 : ∀ i : Fin 3, ∀ c d e : ℝ, (∀ x, rotVec (quat k) x i = c * x 1 + d * x 2 + e * x 3) →
        fderiv ℝ (fun q => tail (quat (k⁻¹ * ((v q)⁻¹ * k))) i) p (Pi.single n 1) = -rotVec (quat k) (dX (fun q => quat (v q)) p n) i := fun i c d e hc => by
      have h4 := ((((hX 1).hasFDerivAt.const_mul c).add ((hX 2).hasFDerivAt.const_mul d)).add ((hX 3).hasFDerivAt.const_mul e)).neg
      have h5 : (fun q => tail (quat (k⁻¹ * ((v q)⁻¹ * k))) i) =ᶠ[𝓝 p] fun q => -(c * quat (v q) 1 + d * quat (v q) 2 + e * quat (v q) 3) :=
        h1.mono fun q hq => by simp only [hq.2, hc]
      rw [h5.fderiv_eq, hc]
      refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single n 1)) h4.fderiv).trans ?_
      simp [dX]
    have h7 := fun i => h3 i _ _ _ fun x => rotVec_linear _ x i
    funext i
    fin_cases i
    exacts [h7 0, h7 1, h7 2]
  simp only [sphereCoeff, h1.self_of_nhds.1, h1.self_of_nhds.2, h2]
  have h6 : ∀ a b c : Fin 3 → ℝ, tri (fun i => -a i) (fun i => -b i) (fun i => -c i) = -tri a b c := fun a b c => by simp only [tri]; ring
  rw [h6, tri_rotVec hdot]; ring

theorem tr_conj {R : Type*} [CommRing R] {a b c d : R} (h : a * d - b * c = 1) (x y : Fin 3 → R) :
    tr (conj a b c d x) (conj a b c d y) = tr x y := by
  have e : tr (conj a b c d x) (conj a b c d y) = (a * d - b * c) ^ 2 * tr x y := by
    simp only [tr, conj, vec_zero, vec_one, vec_two]; ring
  rw [e, h, one_pow, one_mul]

/-- The mixed form in the other order. -/
theorem mixed_swap {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : IsLift s p β) (hσ : IsLift s' p σ) (i j : Fin 3) :
    mixed σ (fun q => (β q)⁻¹ * σ q) i j p = -mixed β (fun q => (σ q)⁻¹ * β q) i j p := by
  have hu := (hβ.inv_mul hσ).contDiffAt
  have h1 : (fun q => β q * ((σ q)⁻¹ * β q)⁻¹) = σ := funext fun q => by group
  have h2 : (fun q => (1 : SL2C) * ((σ q)⁻¹ * β q)⁻¹) = fun q => (β q)⁻¹ * σ q := funext fun q => by group
  have e1 := logDeriv_mul_inv hβ.contDiffAt hu
  have e2 := logDeriv_mul_inv (β := fun _ => 1) (p := p) (fun i j => contDiffAt_const) hu
  rw [h1] at e1
  rw [h2, logDeriv_const] at e2
  have hdet := sl_det ((σ p)⁻¹ * β p)
  have ht := fun x y => tr_conj (x := x) (y := y) (a := ((σ p)⁻¹ * β p) 1 1) (b := -((σ p)⁻¹ * β p) 0 1) (c := -((σ p)⁻¹ * β p) 1 0)
    (d := ((σ p)⁻¹ * β p) 0 0) (by linear_combination hdet)
  simp only [mixed, e1, e2, ht]
  simp only [tr, Pi.sub_apply, Pi.zero_apply]
  ring

/-- **The other order gives the other sign.** -/
theorem poleField_swap {ψ : ℝ → ℝ} {k : SL2C} (hk : IsUnitary k) {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hσ : IsLift s' p σ) (hu : ∀ᶠ q in 𝓝 p, IsUnitary ((σ q)⁻¹ * β q)) (i : Fin 3) :
    poleField ψ k⁻¹ σ β p i = -poleField ψ k β σ p i := by
  have h1 : (fun q => k⁻¹ * ((β q)⁻¹ * σ q)) = fun q => k⁻¹ * ((k * ((σ q)⁻¹ * β q))⁻¹ * k) := funext fun q => by group
  have h2 := sphereCoeff_conj_inv (ψ := ψ) hk (v := fun q => k * ((σ q)⁻¹ * β q)) (p := p)
    (fun i j => (((hβ.inv_mul hσ).mul_left k).contDiffAt i j).differentiableAt (by norm_num)) (hu.mono fun q hq => hk.mul hq)
  have h3 : (fun q => quat (k⁻¹ * ((β q)⁻¹ * σ q))) = fun q => quat (k⁻¹ * ((k * ((σ q)⁻¹ * β q))⁻¹ * k)) := funext fun q => congrArg quat (congrFun h1 q)
  have h4 : mixedField σ (fun q => (β q)⁻¹ * σ q) p i = -mixedField β (fun q => (σ q)⁻¹ * β q) p i := by
    fin_cases i
    exacts [mixed_swap hβ hσ _ _, mixed_swap hβ hσ _ _, mixed_swap hβ hσ _ _]
  have h5 : sphereField ψ (fun q => quat (k⁻¹ * ((β q)⁻¹ * σ q))) p i = -sphereField ψ (fun q => quat (k * ((σ q)⁻¹ * β q))) p i := by
    rw [h3]
    fin_cases i
    exacts [(congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _), (congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _),
      (congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _)]
  simp only [poleField, h4, h5]
  ring

end QOU.HyperbolicVolume.Neumann

import QOU.BraidsAndKnots.NeumannFrames.Lin
import QOU.BraidsAndKnots.NeumannFrames.Tilt
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin

/-!
# The closed curve in a cusp

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_cusp_curve
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The closed curve in a cusp.** The horizontal line of the direction `x` at the height `t` in the coordinates `g⁻¹`, with the horizontal frame,
is closed by the translation by `1`. -/
theorem exists_cusp_curve {Γ : Subgroup SL2C} {g : SL2C} (hg : g * transl 1 * g⁻¹ ∈ Γ) {t : ℝ} (ht : 0 < t) : ∃ K : ClosedCurve Γ,
    K.deck = g * transl 1 * g⁻¹ ∧ ∀ x, K.frame x = g * linearFrame x 0 t ht * flat ∧ K.point x = g • ![x, 0, t] := by
  let A : SL2C := linearFrame 0 0 t ht * flat
  obtain ⟨r, hr, hr2, l0, l1, l2, l3⟩ := exists_linearFrame_entries 0 0 ht
  obtain ⟨f0, f1, f2, f3⟩ := flat_entries
  have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have a2 : A 1 0 = (1 + Complex.I) / 2 * (r⁻¹ : ℝ) := by
    show (linearFrame 0 0 t ht * flat) 1 0 = _
    rw [mul_entry, l2, l3, f0, f2]; push_cast; field_simp; ring
  have a3 : A 1 1 = (1 - Complex.I) / 2 * (r⁻¹ : ℝ) := by
    show (linearFrame 0 0 t ht * flat) 1 1 = _
    rw [mul_entry, l2, l3, f1, f3]; push_cast; field_simp; ring
  have hframe : ∀ x : ℝ, g * linearFrame x 0 t ht * flat = g * transl x * A := fun x => by
    have h1 := lin_transl (x : ℂ) (p := ![0, 0, t]) (show 0 < t from ht)
    rw [transl_smul _ (show 0 < t from ht), lin_mk ht] at h1
    have h2 : (![(![0, 0, t] : Fin 3 → ℝ) 0 + (x : ℂ).re, (![0, 0, t] : Fin 3 → ℝ) 1 + (x : ℂ).im, (![0, 0, t] : Fin 3 → ℝ) 2] : Fin 3 → ℝ) = ![x, 0, t] := by
      funext i; fin_cases i <;> simp
    rw [h2, lin_mk ht] at h1
    rw [h1]; simp only [A, mul_assoc]
  have hent : ∀ (x : ℝ) i j, (g * transl x * A) i j = g i 0 * A 0 j + (g i 0 * x + g i 1) * A 1 j := fun x i j => by
    obtain ⟨t0, t1, t2, t3⟩ := transl_entries (x : ℂ)
    rw [mul_entry (g * transl x) A, mul_entry g (transl x) i 0, mul_entry g (transl x) i 1, t0, t1, t2, t3]; ring
  have hder : ∀ x i j, pathDeriv (fun x : ℝ => g * transl x * A) x i j = g i 0 * A 1 j := fun x i j => by
    have h1 : HasDerivAt (fun x : ℝ => (x : ℂ)) 1 x := Complex.ofRealCLM.hasDerivAt
    have h2 := (((h1.const_mul (g i 0)).add_const (g i 1)).mul_const (A 1 j)).const_add (g i 0 * A 0 j)
    have h3 : (fun x : ℝ => (g * transl x * A) i j) = fun x : ℝ => g i 0 * A 0 j + (g i 0 * x + g i 1) * A 1 j := funext fun x => hent x i j
    show deriv (fun x : ℝ => (g * transl x * A) i j) x = _
    rw [h3, h2.deriv, mul_one]
  have hd := sl_det g
  have hdA := sl_det A
  refine ⟨{
    frame := fun x => g * transl x * A, deck := g * transl 1 * g⁻¹, deck_mem := hg, smooth := fun i j => ?_, closed := fun x => Or.inl ?_,
    tangent := fun x => ?_ }, rfl, fun x => ⟨(hframe x).symm, ?_⟩⟩
  · have hx : ContDiff ℝ (⊤ : ℕ∞) fun x : ℝ => (x : ℂ) := Complex.ofRealCLM.contDiff
    simp only [hent]
    exact contDiff_const.add (((contDiff_const.mul hx).add contDiff_const).mul contDiff_const)
  · show g * transl ((x + 1 : ℝ) : ℂ) * A = g * transl 1 * g⁻¹ * (g * transl x * A)
    rw [Complex.ofReal_add, Complex.ofReal_one, add_comm, transl_add]; group
  · have eH : formH (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x) = A 1 0 * A 1 1 := by
      rw [formH, hder, hder, hent, hent]; linear_combination A 1 0 * A 1 1 * hd
    have eE : formE (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x) = A 1 1 ^ 2 := by
      rw [formE, hder, hder, hent, hent]; linear_combination A 1 1 ^ 2 * hd
    have eF : formF (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x) = -A 1 0 ^ 2 := by
      rw [formF, hder, hder, hent, hent]; linear_combination (-A 1 0 ^ 2) * hd
    show 0 < (formH (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x)).re ∧ formE (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x) +
      star (formF (g * transl x * A) (pathDeriv (fun x : ℝ => g * transl x * A) x)) = 0
    rw [eH, eE, eF, a2, a3]
    constructor
    · have h1 : (1 + Complex.I) / 2 * ((r⁻¹ : ℝ) : ℂ) * ((1 - Complex.I) / 2 * ((r⁻¹ : ℝ) : ℂ)) = ((r⁻¹ ^ 2 / 2 : ℝ) : ℂ) := by
        push_cast; linear_combination (-(r : ℂ)⁻¹ ^ 2 / 4) * Complex.I_sq
      rw [h1, Complex.ofReal_re]; positivity
    · have h2 : star ((1 + Complex.I) / 2 * ((r⁻¹ : ℝ) : ℂ)) = (1 - Complex.I) / 2 * ((r⁻¹ : ℝ) : ℂ) := by
        simp [Complex.conj_ofReal]; left; ring
      rw [star_neg, star_pow, h2, add_neg_cancel]
  · show (g * transl x * A) • origin = _
    rw [← hframe, mul_smul, mul_smul, flat_origin, linearFrame_origin]

end QOU.HyperbolicVolume.Neumann

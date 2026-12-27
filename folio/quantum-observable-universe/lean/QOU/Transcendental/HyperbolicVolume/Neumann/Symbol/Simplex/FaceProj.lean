import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FaceIntProj
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-!
# The term of a face, for a projective change of the parameters

Archimedean step: T3 faceTerm_proj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- **The term of a face does not change** when the parameters change by a projective map. -/
theorem faceTerm_proj {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i) {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {B : (Fin 2 → ℝ) → SL2C}
    {l : A → (Fin 2 → ℝ) → ℂ} {a b d : A}
    (hB : ∀ r ∈ corner ℝ 2 \ {0}, (∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) ∧ DifferentiableAt ℝ (l a) r)
    {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hS : ∀ t ∈ Icc (0 : ℝ) 1, ![1 - t, t] ∈ V) (ha : ContDiffOn ℝ 1 (l a) V) (hb : ContDiffOn ℝ 1 (l b) V) :
    faceTerm x c (fun r => B (proj w r)) (fun i r => l i (proj w r)) a b d = faceTerm x c B l a b d := by
  have h1 : proj w ![0, 1] = ![0, 1] := by
    funext j; fin_cases j
    · simp [proj]
    · simp [proj, projDen, (hw 2).ne']
  let D : ℝ → ℝ := fun t => w 1 * (1 - t) + w 2 * t
  have hD : ∀ t ∈ Icc (0 : ℝ) 1, 0 < D t := fun t ht => by
    rcases ht.1.lt_or_eq with h | h
    · have := mul_pos (hw 2) h
      have := mul_nonneg (hw 1).le (sub_nonneg.2 ht.2)
      show 0 < w 1 * (1 - t) + w 2 * t; linarith
    · rw [← h]; simpa [D] using hw 1
  let τ : ℝ → ℝ := fun t => w 2 * t / D t
  let τ' : ℝ → ℝ := fun t => w 1 * w 2 / D t ^ 2
  have hpτ : ∀ t ∈ Icc (0 : ℝ) 1, proj w ![1 - t, t] = ![1 - τ t, τ t] := fun t ht => by
    have h := (hD t ht).ne'
    have e : projDen w ![1 - t, t] = D t := by simp [projDen, D]
    funext j; fin_cases j
    · show w 1 * (1 - t) / projDen w ![1 - t, t] = 1 - w 2 * t / D t
      rw [e]; field_simp; simp only [D]; ring
    · show w 2 * t / projDen w ![1 - t, t] = w 2 * t / D t
      rw [e]
  have hτ : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt τ (τ' t) t := fun t ht => by
    have h := (hD t ht).ne'
    have a1 : HasDerivAt D (w 1 * (0 - 1) + w 2 * 1) t :=
      (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).const_mul (w 1)).add ((hasDerivAt_id t).const_mul (w 2))
    refine (((hasDerivAt_id t).const_mul (w 2)).div a1 h).congr_deriv ?_
    simp only [τ', id]
    congr 1
    simp only [D]; ring
  have hDc : Continuous D := by fun_prop
  have hτc : ContinuousOn τ' (Icc 0 1) := continuousOn_const.div (hDc.pow 2).continuousOn fun t ht => (pow_pos (hD t ht) 2).ne'
  have hτm : ∀ t ∈ Icc (0 : ℝ) 1, τ t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨div_nonneg (mul_nonneg (hw 2).le ht.1) (hD t ht).le, by
      rw [div_le_one (hD t ht)]; show w 2 * t ≤ w 1 * (1 - t) + w 2 * t
      linarith [mul_nonneg (hw 1).le (sub_nonneg.2 ht.2)]⟩
  let φ : ℝ → Fin 2 → ℝ := fun t => ![1 - t, t]
  have hφ : ContDiff ℝ 1 φ := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_const.sub contDiff_id, contDiff_id]
  have hW : IsOpen (φ ⁻¹' V) := hV.preimage hφ.continuous
  have hc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContDiffOn ℝ 1 (fun t => k (φ t)) (φ ⁻¹' V) := fun hk => hk.comp hφ.contDiffOn fun t ht => ht
  have hd : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (fun t => k (φ t)) (deriv (fun t => k (φ t)) t) t :=
    fun hk t ht => (((hc hk).contDiffAt (hW.mem_nhds (hS t ht))).differentiableAt le_rfl).hasDerivAt
  have hdc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → ContinuousOn (deriv fun t => k (φ t)) (Icc 0 1) := fun hk =>
    ((hc hk).continuousOn_deriv_of_isOpen hW le_rfl).mono hS
  let g : ℝ → ℂ := theta (fun t => l a (φ t)) fun t => l b (φ t)
  have hg : ContinuousOn g (Icc 0 1) :=
    ((((hc ha).continuousOn.mono hS).mul (hdc hb)).sub (((hc hb).continuousOn.mono hS).mul (hdc ha))).div_const 2
  have h2 : edgeInt (fun r => l a (proj w r)) (fun r => l b (proj w r)) = edgeInt (l a) (l b) := by
    have e1 : ∀ t ∈ Ioo (0 : ℝ) 1, theta (fun t => l a (proj w ![1 - t, t])) (fun t => l b (proj w ![1 - t, t])) t = τ' t • g (τ t) := fun t ht => by
      have hev : ∀ k : (Fin 2 → ℝ) → ℂ, (fun t => k (proj w ![1 - t, t])) =ᶠ[nhds t] fun t => k (φ (τ t)) := fun k =>
        Filter.eventually_of_mem (Icc_mem_nhds ht.1 ht.2) fun s hs => congrArg k (hpτ s hs)
      have ht' := Ioo_subset_Icc_self ht
      have e2 : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 1 k V → deriv (fun t => k (proj w ![1 - t, t])) t = τ' t • deriv (fun t => k (φ t)) (τ t) :=
        fun hk => by rw [(hev _).deriv_eq]; exact ((hd hk _ (hτm t ht')).scomp t (hτ t ht')).deriv
      simp only [theta, g, e2 ha, e2 hb, (hev (l a)).eq_of_nhds, (hev (l b)).eq_of_nhds, Complex.real_smul]
      ring
    have e3 : ∫ t in (0 : ℝ)..1, τ' t • (g ∘ τ) t = ∫ t in τ 0..τ 1, g t :=
      intervalIntegral.integral_comp_smul_deriv' (by rwa [uIcc_of_le zero_le_one]) (by rwa [uIcc_of_le zero_le_one])
        (hg.mono (by rw [uIcc_of_le zero_le_one]; exact image_subset_iff.2 hτm))
    have t0 : τ 0 = 0 := by simp [τ]
    have t1 : τ 1 = 1 := by simp [τ, D, (hw 2).ne']
    rw [t0, t1] at e3
    refine Eq.trans ?_ e3
    show ∫ t in (0 : ℝ)..1, theta (fun t => l a (proj w ![1 - t, t])) (fun t => l b (proj w ![1 - t, t])) t = _
    rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo,
      integral_Ioc_eq_integral_Ioo]
    exact setIntegral_congr_fun measurableSet_Ioo e1
  simp only [faceTerm, faceInt_proj hw hB, h1, h2]

end QOU.HyperbolicVolume.Neumann

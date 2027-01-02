import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The term of a face when the frame turns

Let the frame `B` be the frame `B'` turned by a function: its diagonal form is `h' + dφ`, its second column is a multiple of that of `B'`, and the
logarithms of the linear forms are `l - φ`. Then the term of a face changes by the integral of `dφ ∧ h'` over the face, and by an integral over
each edge, which only depends on the edge and on the label of its first end.

Archimedean step: T3 faceTerm_gauge
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- The integral of `μ ∧ h` over a face, for a 1-form `μ` and the diagonal form `h` of a frame. -/
noncomputable def gaugeInt (μ : (Fin 2 → ℝ) → (Fin 2 → ℝ) → ℂ) (B : (Fin 2 → ℝ) → SL2C) : ℂ :=
  ∫ r in corner ℝ 2, (μ r (Pi.single 0 1) * diagAt B r (Pi.single 1 1) - μ r (Pi.single 1 1) * diagAt B r (Pi.single 0 1))

/-- The integral of `½ (f dg - g df)` over the segment from `P` to `Q`. -/
noncomputable def segInt (f g : (Fin 2 → ℝ) → ℂ) (P Q : Fin 2 → ℝ) : ℂ :=
  ∫ t in (0 : ℝ)..1, theta (fun t => f ((1 - t) • P + t • Q)) (fun t => g ((1 - t) • P + t • Q)) t

/-- **The change of the term of a face when the frame turns.** -/
theorem faceTerm_gauge {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {B B' : (Fin 2 → ℝ) → SL2C} {l : A → (Fin 2 → ℝ) → ℂ} {φ : (Fin 2 → ℝ) → ℂ} {a b d : A}
    {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hS : corner ℝ 2 ⊆ V) (hB' : ∀ i j, ContDiffOn ℝ 2 (fun q => B' q i j) V)
    (ha : ContDiffOn ℝ 2 (l a) V) (hb : ContDiffOn ℝ 2 (l b) V) (hφ : ContDiffOn ℝ 2 φ V)
    (hd : ∀ r ∈ corner ℝ 2, ∀ v, diagAt B r v = diagAt B' r v + fderiv ℝ φ r v) {m : ℂ} (hm : m ≠ 0)
    (hcol : ∀ i, col (B ![0, 1]) i = m * col (B' ![0, 1]) i) :
    faceTerm x c B (fun i r => l i r - φ r) a b d = faceTerm x c B' l a b d + cls (gaugeInt (fun r v => fderiv ℝ φ r v) B') +
      (cls (segInt φ (l b) ![1, 0] ![0, 1]) - cls (segInt φ (l a) 0 ![0, 1]) + cls (segInt φ (l a) 0 ![1, 0])) := by
  have hdc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k V → ∀ v, ContinuousOn (fun r => fderiv ℝ k r v) V := fun hk v =>
    (hk.continuousOn_fderiv_of_isOpen hV (by norm_num)).clm_apply continuousOn_const
  have hi : ∀ {f : (Fin 2 → ℝ) → ℂ}, ContinuousOn f V → IntegrableOn f (corner ℝ 2) := fun hf =>
    (hf.mono hS).integrableOn_compact (isCompact_corner 2)
  have hda := continuousOn_diagAt hV hB'
  -- the cone term does not change
  have h1 : ∀ i j, coneP x (col (B ![0, 1])) none (some i) * coneP x (col (B' ![0, 1])) none (some j) =
      coneP x (col (B' ![0, 1])) none (some i) * coneP x (col (B ![0, 1])) none (some j) := fun i j => by
    simp only [coneP, hcol]; ring
  have hz : coneZ x (col (B ![0, 1])) a b d = coneZ x (col (B' ![0, 1])) a b d := by
    simp only [coneZ, coneP, hcol]
    rw [show x d 0 * (m * col (B' ![0, 1]) 0) + x d 1 * (m * col (B' ![0, 1]) 1) = m * (x d 0 * col (B' ![0, 1]) 0 + x d 1 * col (B' ![0, 1]) 1) by ring,
      show x b 0 * (m * col (B' ![0, 1]) 0) + x b 1 * (m * col (B' ![0, 1]) 1) = m * (x b 0 * col (B' ![0, 1]) 0 + x b 1 * col (B' ![0, 1]) 1) by ring,
      mul_assoc, mul_assoc, mul_div_mul_left _ _ hm]
  have e : ∀ (e : Fin 2 → ℂ) (L : A → ℂ), coneTerm x c e L a b d = rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) :=
    fun _ _ => rfl
  have h2 : coneTerm x c (col (B ![0, 1])) (fun i => l i ![0, 1] - φ ![0, 1]) a b d = coneTerm x c (col (B' ![0, 1])) (fun i => l i ![0, 1]) a b d := by
    rw [e, e, hz]
    congr 2
    · refine Prod.ext rfl (Prod.ext ?_ ?_) <;> simp only [coneA, coneB] <;> ring
    · simp only [pairSum]; ring
  -- the integral over the face
  have h3 : faceInt B (fun r => l a r - φ r) = faceInt B' (l a) + gaugeInt (fun r v => fderiv ℝ φ r v) B' +
      ∫ r in corner ℝ 2, (fderiv ℝ φ r (Pi.single 0 1) * fderiv ℝ (l a) r (Pi.single 1 1) - fderiv ℝ φ r (Pi.single 1 1) * fderiv ℝ (l a) r (Pi.single 0 1)) := by
    let f₁ : (Fin 2 → ℝ) → ℂ := fun r => diagAt B' r (Pi.single 0 1) * fderiv ℝ (l a) r (Pi.single 1 1) - diagAt B' r (Pi.single 1 1) * fderiv ℝ (l a) r (Pi.single 0 1)
    let f₂ : (Fin 2 → ℝ) → ℂ := fun r => fderiv ℝ φ r (Pi.single 0 1) * diagAt B' r (Pi.single 1 1) - fderiv ℝ φ r (Pi.single 1 1) * diagAt B' r (Pi.single 0 1)
    let f₃ : (Fin 2 → ℝ) → ℂ := fun r => fderiv ℝ φ r (Pi.single 0 1) * fderiv ℝ (l a) r (Pi.single 1 1) - fderiv ℝ φ r (Pi.single 1 1) * fderiv ℝ (l a) r (Pi.single 0 1)
    have i1 : IntegrableOn f₁ (corner ℝ 2) := hi (((hda _).mul (hdc ha _)).sub ((hda _).mul (hdc ha _)))
    have i2 : IntegrableOn f₂ (corner ℝ 2) := hi (((hdc hφ _).mul (hda _)).sub ((hdc hφ _).mul (hda _)))
    have i3 : IntegrableOn f₃ (corner ℝ 2) := hi (((hdc hφ _).mul (hdc ha _)).sub ((hdc hφ _).mul (hdc ha _)))
    have e1 : ∫ r in corner ℝ 2, (f₁ r + f₂ r + f₃ r) = (∫ r in corner ℝ 2, f₁ r) + (∫ r in corner ℝ 2, f₂ r) + ∫ r in corner ℝ 2, f₃ r := by
      rw [integral_add (f := fun r => f₁ r + f₂ r) (i1.add i2) i3, integral_add i1 i2]
    refine Eq.trans ?_ e1
    refine setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r hr => ?_
    have hn := hV.mem_nhds (hS hr)
    have : ∀ v, fderiv ℝ (fun r => l a r - φ r) r v = fderiv ℝ (l a) r v - fderiv ℝ φ r v := fun v => by
      rw [fderiv_fun_sub ((ha.contDiffAt hn).differentiableAt (by norm_num)) ((hφ.contDiffAt hn).differentiableAt (by norm_num))]; rfl
    simp only [hd r hr, this, f₁, f₂, f₃]
    ring
  have s0 : ∀ t : ℝ, (1 - t) • (![1, 0] : Fin 2 → ℝ) + t • ![0, 1] = ![1 - t, t] := fun t => by funext j; fin_cases j <;> simp
  have s1 : ∀ t : ℝ, (1 - t) • (0 : Fin 2 → ℝ) + t • ![0, 1] = ![0, t] := fun t => by funext j; fin_cases j <;> simp
  have s2 : ∀ t : ℝ, (1 - t) • (0 : Fin 2 → ℝ) + t • ![1, 0] = ![t, 0] := fun t => by funext j; fin_cases j <;> simp
  have h4 := integral_symbol_corner hV hS hφ ha
  -- the integral over the edge
  let γ : ℝ → Fin 2 → ℝ := fun t => ![1 - t, t]
  have hγ : ContDiff ℝ 2 γ := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_const.sub contDiff_id, contDiff_id]
  have hγS : ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ V := fun t ht => hS
    ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [γ, Fin.sum_univ_two]⟩
  have hW : IsOpen (γ ⁻¹' V) := hV.preimage hγ.continuous
  have hc : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k V → ContDiffOn ℝ 2 (fun t => k (γ t)) (γ ⁻¹' V) := fun hk => hk.comp hγ.contDiffOn fun t ht => ht
  have hdd : ∀ {k : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 k V → ∀ t ∈ Icc (0 : ℝ) 1, DifferentiableAt ℝ (fun t => k (γ t)) t := fun hk t ht =>
    ((hc hk).contDiffAt (hW.mem_nhds (hγS t ht))).differentiableAt (by norm_num)
  have hθ : ∀ {f g : (Fin 2 → ℝ) → ℂ}, ContDiffOn ℝ 2 f V → ContDiffOn ℝ 2 g V →
      IntervalIntegrable (theta (fun t => f (γ t)) fun t => g (γ t)) volume 0 1 := fun hf hg => by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact (((((hc hf).continuousOn.mono hγS).mul (((hc hg).continuousOn_deriv_of_isOpen hW (by norm_num)).mono hγS)).sub
      (((hc hg).continuousOn.mono hγS).mul (((hc hf).continuousOn_deriv_of_isOpen hW (by norm_num)).mono hγS))).div_const 2)
  have h5 : edgeInt (fun r => l a r - φ r) (fun r => l b r - φ r) = edgeInt (l a) (l b) + (∫ t in (0 : ℝ)..1, theta (fun t => φ (γ t)) (fun t => l a (γ t)) t) -
      ∫ t in (0 : ℝ)..1, theta (fun t => φ (γ t)) (fun t => l b (γ t)) t := by
    show ∫ t in (0 : ℝ)..1, theta (fun t => l a (γ t) - φ (γ t)) (fun t => l b (γ t) - φ (γ t)) t =
      (∫ t in (0 : ℝ)..1, theta (fun t => l a (γ t)) (fun t => l b (γ t)) t) + _ - _
    rw [← intervalIntegral.integral_add (hθ ha hb) (hθ hφ ha), ← intervalIntegral.integral_sub ((hθ ha hb).add (hθ hφ ha)) (hθ hφ hb)]
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le zero_le_one] at ht
    simp only [theta]
    rw [deriv_fun_sub (hdd ha t ht) (hdd hφ t ht), deriv_fun_sub (hdd hb t ht) (hdd hφ t ht)]
    ring
  have h6 : faceTerm x c B (fun i r => l i r - φ r) a b d = cls (faceInt B (fun r => l a r - φ r) - edgeInt (fun r => l a r - φ r) (fun r => l b r - φ r)) +
      coneTerm x c (col (B ![0, 1])) (fun i => l i ![0, 1] - φ ![0, 1]) a b d := rfl
  rw [h6, h2, h3, h5, faceTerm, h4]
  simp only [segInt, s0, s1, s2, γ, ← map_add, ← map_sub]
  have h7 : ∀ (u v w : ℂ) (T : CModPiSq), u = v + w → cls u + T = cls v + T + cls w := fun u v w T h => by rw [h, map_add]; abel
  rw [add_assoc (cls _ + _), ← map_add]
  exact h7 _ _ _ _ (by ring)

end QOU.HyperbolicVolume.Neumann

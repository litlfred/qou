import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsPair

/-!
# The isometries of H³: `isometry_classification`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `isometry_classification`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The isometries of hyperbolic 3-space** are the Möbius maps of `SL₂(ℂ)` and their compositions with the
reflection `(z, t) ↦ (z̄, t)`. -/
theorem isometry_classification {φ : H3 → H3} (hφ : Isometry φ) :
    ∃ g : SL2, (∀ p, φ p = smulH g p) ∨ ∀ p, φ p = smulH g (conjH p) := by
  have hinv : ∀ (g : SL2) (p : H3), smulH g (smulH g⁻¹ p) = p := fun g p => by
    rw [← smulH_mul, mul_inv_cancel, smulH_one]
  have hinv' : ∀ (g : SL2) (p : H3), smulH g⁻¹ (smulH g p) = p := fun g p => by
    rw [← smulH_mul, inv_mul_cancel, smulH_one]
  obtain ⟨h, h1, h2⟩ := exists_pair (hφ.dist_eq pO pQ)
  let ψ : H3 → H3 := fun p => smulH h⁻¹ (φ p)
  have hψ : ∀ p q, dist (ψ p) (ψ q) = dist p q := fun p q => by rw [dist_smulH, hφ.dist_eq]
  have hO : ψ pO = pO := by change smulH h⁻¹ (φ pO) = pO; rw [← h1, hinv']
  have hQ : ψ pQ = pQ := by change smulH h⁻¹ (φ pQ) = pQ; rw [← h2, hinv']
  have hu : ‖(ψ pR).z‖ = 1 := by rw [(fix_t hψ hO hQ pR).2]; exact norm_one
  have hu0 : (ψ pR).z ≠ 0 := norm_ne_zero_iff.1 (by rw [hu]; exact one_ne_zero)
  obtain ⟨l, hl⟩ := IsAlgClosed.exists_pow_nat_eq ((ψ pR).z)⁻¹ two_pos
  have hl1 : ‖l‖ ^ 2 = 1 := by rw [← norm_pow, hl, norm_inv, hu, inv_one]
  have hl0 : l ≠ 0 := fun h0 => by rw [h0, norm_zero] at hl1; norm_num at hl1
  let χ : H3 → H3 := fun p => smulH (Dm l hl0) (ψ p)
  have hχ : ∀ p q, dist (χ p) (χ q) = dist p q := fun p q => by rw [dist_smulH, hψ]
  have cO : χ pO = pO := by
    change smulH _ (ψ pO) = _; rw [hO, smulH_Dm']
    exact H3.ext (mul_zero _) (by change ‖l‖ ^ 2 * 1 = 1; rw [hl1, one_mul])
  have cQ : χ pQ = pQ := by
    change smulH _ (ψ pQ) = _; rw [hQ, smulH_Dm']
    exact H3.ext (mul_zero _) (by change ‖l‖ ^ 2 * 2 = 2; rw [hl1, one_mul])
  have cR : χ pR = pR := by
    change smulH _ (ψ pR) = _; rw [smulH_Dm']
    refine H3.ext (by change l ^ 2 * (ψ pR).z = 1; rw [hl, inv_mul_cancel₀ hu0]) ?_
    change ‖l‖ ^ 2 * (ψ pR).t = 1
    rw [hl1, one_mul, (fix_t hψ hO hQ pR).1]; rfl
  have hφχ : ∀ p, φ p = smulH (h * (Dm l hl0)⁻¹) (χ p) := fun p => by
    rw [smulH_mul]; change _ = smulH h (smulH _ (smulH _ (ψ p))); rw [hinv']; exact (hinv h _).symm
  refine ⟨h * (Dm l hl0)⁻¹, ?_⟩
  have hI : (χ pI).z = Complex.I ∨ (χ pI).z = -Complex.I := by
    have e : ∀ {a b : ℂ}, ‖a‖ = ‖b‖ → a.re ^ 2 + a.im ^ 2 = b.re ^ 2 + b.im ^ 2 := fun {a b} h => by
      rw [← sq_norm_eq, ← sq_norm_eq, h]
    have k1 : ‖(χ pI).z‖ = ‖Complex.I‖ := (fix_t hχ cO cQ pI).2
    have k2 : ‖(χ pI).z - (χ pR).z‖ = ‖Complex.I - 1‖ := fix_dist hχ cO cQ pI pR
    rw [cR] at k2
    generalize (χ pI).z = w at k1 k2 ⊢
    have k1 := e k1
    have k2 := e k2
    simp only [pR, Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im] at k1 k2
    have k3 : w.re = 0 := by linarith
    have k4 : (w.im - 1) * (w.im + 1) = 0 := by rw [k3] at k1; linarith
    rcases mul_eq_zero.1 k4 with k5 | k5
    · left; exact Complex.ext (by simpa using k3) (by rw [Complex.I_im]; linarith)
    · right; exact Complex.ext (by simpa using k3) (by rw [Complex.neg_im, Complex.I_im]; linarith)
  have htI : (χ pI).t = 1 := (fix_t hχ cO cQ pI).1
  rcases hI with hI | hI
  · left; intro p
    rw [hφχ, fix_all hχ cO cQ cR (H3.ext hI htI)]
  · right; intro p
    have h3 := fix_all (ψ := fun p => conjH (χ p)) (fun p q => by rw [dist_conjH, hχ])
      (by change conjH (χ pO) = pO; rw [cO]; exact H3.ext (map_zero _) rfl) (by change conjH (χ pQ) = pQ; rw [cQ]; exact H3.ext (map_zero _) rfl)
      (by change conjH (χ pR) = pR; rw [cR]; exact H3.ext (map_one _) rfl)
      (H3.ext (by change conj (χ pI).z = _; rw [hI, map_neg, Complex.conj_I, neg_neg]; rfl) htI) p
    rw [hφχ]
    congr 1
    rw [← conjH_conjH (χ p)]; exact congrArg conjH h3

end QOU.HyperbolicVolume

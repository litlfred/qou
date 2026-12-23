import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitPsiAt
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.LinearEqOnOfHasDerivWithinAt

/-!
# The KZ transport on a corner

Let `f : B → A` be a continuous linear map with `f(xy) = f(x) f(y)`, not necessarily unital, and let `ι` be an increasing
map of `r` points into `N` points. Suppose that the residues on `N` points satisfy `Ω_{ab} f(1) = f(Ω'_{st})` if
`a = ι(s)`, `b = ι(t)`, and `Ω_{ab} f(1) = 0` if one of the points is not in the image of `ι`. Then, on the corner
`f(1)`, the KZ transport on `N` points is the transport on the `r` points `z ∘ ι`:

`Φ_N(z) f(Φ_r(c ∘ ι)) = f(Φ_r(z ∘ ι))`, with `c` the centre of the region of `N` points.

*Proof.* Along the segment from `c` to `z` both `U(t) f(1)` and `f(V(t))` solve the same linear equation, where `U` and
`V` are the transports on `N` and on `r` points. The transport `V(1)` compares the values of `Φ_r` at the end points. ∎

Archimedean step: T3 `corner_radialTransport`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set

variable {N r : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

theorem kzRegion_comp {ι : Fin r → Fin N} (hι : StrictMono ι) {z : Fin N → ℂ} (hz : z ∈ kzRegion N) :
    z ∘ ι ∈ kzRegion r := fun a b hab => hz (ι a) (ι b) (hι hab)

omit [CompleteSpace A] [CompleteSpace B] in
theorem corner_kzFormOf (f : B →ₗ[ℂ] A) {ι : Fin r → Fin N} (hι : StrictMono ι) {Ω : Fin N → Fin N → A}
    {Ω' : Fin r → Fin r → B} (h1 : ∀ s t, Ω (ι s) (ι t) * f 1 = f (Ω' s t))
    (h0 : ∀ a b, (a ∉ range ι ∨ b ∉ range ι) → Ω a b * f 1 = 0) (κ : ℂ) (z u : Fin N → ℂ) :
    kzFormOf Ω κ z u * f 1 = f (kzFormOf Ω' κ (z ∘ ι) (u ∘ ι)) := by
  rw [kzFormOf_apply, kzFormOf_apply, map_smul, smul_mul_assoc]
  refine congrArg (κ • ·) ?_
  simp only [General.kzOpOf, map_sum, map_smul, Finset.sum_mul, smul_mul_assoc]
  refine (Fintype.sum_of_injective ι hι.injective _ _ (fun a ha => ?_) fun s => ?_).symm
  · exact Finset.sum_eq_zero fun b _ => by rw [h0 a b (Or.inl ha), smul_zero]
  · refine Fintype.sum_of_injective ι hι.injective _ _ (fun b hb => ?_) fun t => ?_
    · rw [h0 _ b (Or.inr hb), smul_zero]
    · rw [h1]; rfl

/-- **The KZ transport on a corner** is the transport on fewer points. -/
theorem corner_radialTransport (f : B →ₗ[ℂ] A) (hf : Continuous f) (hmul : ∀ x y, f (x * y) = f x * f y)
    {ι : Fin r → Fin N} (hι : StrictMono ι) {Ω : Fin N → Fin N → A} (hΩ : General.FourT Ω)
    {Ω' : Fin r → Fin r → B} (hΩ' : General.FourT Ω') (h1 : ∀ s t, Ω (ι s) (ι t) * f 1 = f (Ω' s t))
    (h0 : ∀ a b, (a ∉ range ι ∨ b ∉ range ι) → Ω a b * f 1 = 0) (κ : ℂ) {z : Fin N → ℂ} (hz : z ∈ kzRegion N) :
    radialTransport (kzFormOf Ω κ) (kzCenter N) z *
        f (radialTransport (kzFormOf Ω' κ) (kzCenter r) (kzCenter N ∘ ι)) =
      f (radialTransport (kzFormOf Ω' κ) (kzCenter r) (z ∘ ι)) := by
  have hflat := (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)
  have hflat' := (kzFormOf_isFlatOn hΩ' κ).mono (kzRegion_subset_injective r)
  set c := kzCenter N with hc
  set γ : ℝ → Fin N → ℂ := fun t => c + t • (z - c) with hγ
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ kzRegion N := fun t ht =>
    seg_mem_of_starConvex (starConvex_kzRegion N) hz ht
  have hd : ∀ t, HasDerivAt γ (z - c) t := fun t =>
    (((hasDerivAt_id t).smul_const (z - c)).const_add c).congr_deriv (one_smul _ _)
  have hd' : ∀ t, HasDerivAt (fun t => γ t ∘ ι) ((z - c) ∘ ι) t := fun t =>
    hasDerivAt_pi.2 fun x => hasDerivAt_pi.1 (hd t) (ι x)
  have hX : ContinuousOn (radialX (kzFormOf Ω κ) c z) (Icc 0 1) := continuousOn_radialX fun t ht =>
    (hflat.hasFDerivAt _ (hmem t ht)).continuousAt
  have hX' : ContinuousOn (fun t => kzFormOf Ω' κ (γ t ∘ ι) ((z - c) ∘ ι)) (Icc 0 1) :=
    continuousOn_transportCoeff (γ' := fun _ => (z - c) ∘ ι)
      (fun t ht => (hflat'.hasFDerivAt _ (kzRegion_comp hι (hmem t ht))).continuousAt)
      (fun t _ => (hd' t).continuousAt.continuousWithinAt) continuousOn_const
  obtain ⟨U, hU⟩ := exists_isFundSol hX
  obtain ⟨V, hV⟩ := exists_isFundSol hX'
  have key := flat_transport_eq (isOpen_kzRegion r) (starConvex_kzRegion r) hflat'
    (fun t ht => kzRegion_comp hι (hmem t ht)) (fun t _ => (hd' t).hasDerivWithinAt) continuousOn_const hV
  have e0 : γ 0 = c := by simp [hγ]
  have e1 : γ 1 = z := by simp [hγ]
  simp only [e0, e1] at key
  have hUV : U 1 * f 1 = f (V 1) := by
    let F : B →L[ℝ] A := ⟨f.restrictScalars ℝ, hf⟩
    refine linear_eqOn_of_hasDerivWithinAt hX (W := fun t => U t * f 1) (W' := fun t => f (V t))
      (fun t ht => ?_) (fun t ht => ?_) ?_ ⟨zero_le_one, le_rfl⟩
    · exact ((hU.2 t ht).mul_const (f 1)).congr_deriv (mul_assoc _ _ _)
    · refine (F.hasFDerivAt.comp_hasDerivWithinAt t (hV.2 t ht)).congr_deriv ?_
      change f (kzFormOf Ω' κ (γ t ∘ ι) ((z - c) ∘ ι) * V t) = kzFormOf Ω κ (γ t) (z - c) * f (V t)
      rw [hmul, ← corner_kzFormOf f hι h1 h0, mul_assoc, ← hmul, one_mul]
    · change U 0 * f 1 = f (V 0)
      rw [hU.1, hV.1, one_mul]
  rw [radialTransport_eq hX hU, ← key, hmul, ← hUV, mul_assoc, ← hmul, one_mul]

end KZHolonomy.Cabling

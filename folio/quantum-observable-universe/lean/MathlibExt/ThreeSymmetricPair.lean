import MathlibExt.ThreeSymmetricClassification

/-!
# Nearly Kähler pairs from automorphisms of order 3

Let `σ` be an automorphism of order 3 of a real Lie algebra `L`. Take a metric on the complement
`𝔪` of the fixed subalgebra that is naturally reductive and that `σ` and the fixed subalgebra
preserve. It gives a homogeneous nearly Kähler structure on the level of Lie algebras
(`isNearlyKahlerPair_of_automorphism`). The complex structure is `J = (2σ + 1) / s` with `s² = 3`,
and the connection is half of the bracket. `isNearlyKahlerPair_of_invariantForm` is the case of an
invariant form on the whole Lie algebra.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Proposition 1.10.
-/

namespace MathlibExt.ThreeSymmetric

open Module

section ring

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [Invertible (3 : R)]
  {σ : L →ₗ⁅R⁆ L} (hσ : ∀ x, σ (σ (σ x)) = x)

/-- The kernel of the projection to `𝔪` is the fixed subalgebra. -/
theorem ker_proj : LinearMap.ker (proj hσ) = (fixed σ).toSubmodule :=
  Submodule.ext fun _ => proj_eq_zero_iff hσ

theorem proj_coe (x : compl σ) : proj hσ x = x := Subtype.ext (by
  rw [coe_proj, mem_compl.mp x.2, smul_zero, sub_zero])

/-- The fixed subalgebra and `𝔪` are a reductive pair. -/
theorem isReductive_compl : IsReductive (compl σ).subtype (proj hσ) where
  proj := proj_coe hσ
  lie_mem a b ha hb := by
    rw [proj_eq_zero_iff] at *
    exact (fixed σ).lie_mem ha hb
  lie_stable a x ha := by
    rw [proj_eq_zero_iff] at ha
    exact congrArg Subtype.val (proj_coe hσ ⟨_, lie_mem_compl ha x.2⟩)

/-- The dimensions of the isotropy algebra and of `𝔪` add up. -/
theorem finrank_ker_proj_add [LieAlgebra ℝ L] [Invertible (3 : ℝ)]
    [FiniteDimensional ℝ L] {σ : L →ₗ⁅ℝ⁆ L} (hσ : ∀ x, σ (σ (σ x)) = x) :
    finrank ℝ (LinearMap.ker (proj hσ)) + finrank ℝ (compl σ) = finrank ℝ L := by
  rw [ker_proj]; exact Submodule.finrank_add_eq_of_isCompl (isCompl hσ)

end ring

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [Invertible (3 : ℝ)] [Invertible (2 : ℝ)]
  {σ : L →ₗ⁅ℝ⁆ L} (hσ : ∀ x, σ (σ (σ x)) = x)

/-- **An automorphism of order 3 gives a nearly Kähler pair.** The number `s` is a square
root of three. -/
theorem isNearlyKahlerPair_of_automorphism {s : ℝ} (hs : s * s = 3)
    {g : LinearMap.BilinForm ℝ (compl σ)} (hsymm : ∀ x y, g x y = g y x)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hg : ∀ x y, g (shiftCompl hσ x) (shiftCompl hσ y) = g x y)
    (hr : IsNaturallyReductive g (bracket hσ))
    (hskew : ∀ a (x y : compl σ), a ∈ fixed σ →
      g (proj hσ ⁅a, (x : L)⁆) y = -g x (proj hσ ⁅a, (y : L)⁆))
    (hf : ∀ a ∈ fixed σ, (∀ x ∈ compl σ, ⁅a, x⁆ = 0) → a = 0)
    (hne : ∃ x y, bracket hσ x y ≠ 0) :
    IsNearlyKahlerPair g (s⁻¹ • twice (shiftCompl hσ)) (⅟(2 : ℝ) • bracket hσ)
      (compl σ).subtype (proj hσ) := by
  have hT := torsion_bracket hσ
  have hc : ∀ v : compl σ, (3 : ℝ) • v = 0 → v = 0 := fun v hv =>
    (smul_eq_zero.mp hv).resolve_left three_ne_zero
  have hΛ := isLeviCivita_half hsymm hT.self hr
  have hs0 : s ≠ 0 := fun h => by rw [h, zero_mul] at hs; norm_num at hs
  have hsq : ∀ x, (s⁻¹ • twice (shiftCompl hσ)) ((s⁻¹ • twice (shiftCompl hσ)) x) = -x :=
    fun x => by
      simp only [LinearMap.smul_apply, map_smul, hT.twice_twice, smul_neg, smul_smul]
      rw [← hs, inv_mul_cancel_left₀ hs0, inv_mul_cancel₀ hs0, one_smul]
  have hJ : ∀ x y, (⅟(2 : ℝ) • bracket hσ) x ((s⁻¹ • twice (shiftCompl hσ)) y) =
      -(s⁻¹ • twice (shiftCompl hσ)) ((⅟(2 : ℝ) • bracket hσ) x y) := fun x y => by
    simp only [LinearMap.smul_apply, map_smul, hT.twice_right hc, smul_neg]
    rw [smul_comm]
  refine ⟨⟨isReductive_compl hσ, fun x y => hΛ.torsionFree x y, fun a x y ha =>
      hskew a x y ((proj_eq_zero_iff hσ).mp ha), fun a x ha => ?_⟩, fun a ha h => ?_, hsymm, hpos,
    hsq, fun x y => ?_, fun x y z => eq_neg_of_add_eq_zero_left (hΛ.metric x y z), fun x => ?_,
    fun h => ?_⟩
  · have ha' := mem_fixed.mp ((proj_eq_zero_iff hσ).mp ha)
    have h1 : ∀ x : compl σ, proj hσ ⁅a, (shiftCompl hσ x : L)⁆ =
        shiftCompl hσ (proj hσ ⁅a, (x : L)⁆) := fun x => by
      rw [← proj_shift, LieHom.map_lie, ha', coe_shiftCompl]
    change proj hσ ⁅a, ((s⁻¹ • twice (shiftCompl hσ) x : compl σ) : L)⁆ =
      s⁻¹ • twice (shiftCompl hσ) (proj hσ ⁅a, (x : L)⁆)
    rw [twice_apply, twice_apply, ← h1]
    simp only [Submodule.coe_smul, Submodule.coe_add, lie_smul, lie_add, map_smul, map_add]
  · rw [proj_eq_zero_iff] at ha
    refine hf a ha fun x hx => ?_
    exact (congrArg Subtype.val (proj_coe hσ ⟨_, lie_mem_compl ha hx⟩)).symm.trans
      (congrArg Subtype.val (h ⟨x, hx⟩))
  · simp only [LinearMap.smul_apply, map_smul, hT.twice_skew hg, smul_neg]
  · have h0 : (⅟(2 : ℝ) • bracket hσ) x x = 0 := by
      rw [LinearMap.smul_apply, LinearMap.smul_apply, hT.self, smul_zero]
    rw [hJ, h0, map_zero, neg_zero]
  · obtain ⟨x, y, hxy⟩ := hne
    have h1 := h x y
    rw [hJ, neg_eq_iff_add_eq_zero, ← two_smul ℝ] at h1
    have h2 := (smul_eq_zero.mp h1).resolve_left two_ne_zero
    have h3 := hsq ((⅟(2 : ℝ) • bracket hσ) x y)
    rw [h2, map_zero, eq_comm, neg_eq_zero, LinearMap.smul_apply, LinearMap.smul_apply] at h3
    exact hxy ((smul_eq_zero.mp h3).resolve_left (isUnit_of_invertible _).ne_zero)

/-- **The same for an invariant form on the whole Lie algebra.** -/
theorem isNearlyKahlerPair_of_invariantForm {s : ℝ} (hs : s * s = 3)
    {B : LinearMap.BilinForm ℝ L} (hB : ∀ x y, B (σ x) (σ y) = B x y)
    (hsymm : ∀ x y, B x y = B y x) (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆)
    (hpos : ∀ x ∈ compl σ, x ≠ 0 → 0 < B x x)
    (hf : ∀ a ∈ fixed σ, (∀ x ∈ compl σ, ⁅a, x⁆ = 0) → a = 0)
    (hne : ∃ x y, bracket hσ x y ≠ 0) :
    IsNearlyKahlerPair (B.restrict (compl σ)) (s⁻¹ • twice (shiftCompl hσ))
      (⅟(2 : ℝ) • bracket hσ) (compl σ).subtype (proj hσ) := by
  refine isNearlyKahlerPair_of_automorphism hσ hs (fun x y => hsymm x y)
    (fun x hx => hpos x x.2 fun h => hx (Subtype.ext h)) (fun x y => hB x y)
    (isNaturallyReductive_restrict hσ hB hsymm hinv) (fun a x y _ => ?_) hf hne
  change B (proj hσ ⁅a, (x : L)⁆) y = -B x (proj hσ ⁅a, (y : L)⁆)
  rw [form_proj hσ hB _ y.2, hsymm x, form_proj hσ hB _ x.2, hinv, hsymm x]

end MathlibExt.ThreeSymmetric

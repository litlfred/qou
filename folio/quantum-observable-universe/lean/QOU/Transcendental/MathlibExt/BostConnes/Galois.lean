import QOU.Transcendental.MathlibExt.BostConnes.KMSStates

/-!
# The Galois symmetry of the Hecke algebra

An automorphism `g` of the cyclotomic field `Qcyc` permutes the roots of unity, so it gives an
automorphism `u` of `ℚ/ℤ` with `g ζ_γ = ζ_{u γ}` (`exists_perm`). By the presentation of the Hecke algebra
(Prop. 18) there is exactly one `*`-endomorphism `α_g` with `α_g μ_n = μ_n` and `α_g e(γ) = e(u γ)`
(`existsUnique_symmetry`). It carries the extreme KMS state of an embedding `ρ` to the one of `ρ ∘ g`
(`comp_symmetry`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per

/-- The roots of unity of an extension of `ℚ` in `ℂ` are the values of `rt`. -/
theorem exists_rt_of_pow_eq_one {N : ℕ} (hN : 0 < N) {z : ℂ} (hz : z ^ N = 1) : ∃ δ, rt δ = z := by
  haveI : NeZero N := ⟨hN.ne'⟩
  obtain ⟨i, -, hi⟩ := (isPrimitiveRoot_rt hN).eq_pow_of_pow_eq_one hz
  exact ⟨i • unitFrac N, by rw [rt_nsmul, hi]⟩

theorem zeta_injective : Function.Injective zeta := fun _ _ h => rt_injective (congrArg Subtype.val h)

theorem zeta_add (γ δ : QmodZ) : zeta (γ + δ) = zeta γ * zeta δ := Subtype.ext (rt_add γ δ)

theorem zeta_zero : zeta 0 = 1 := Subtype.ext rt_zero

/-- **An automorphism of the cyclotomic field acts on `ℚ/ℤ`.** -/
theorem exists_perm (g : Qcyc ≃ₐ[ℚ] Qcyc) (γ : QmodZ) : ∃ δ, zeta δ = g (zeta γ) := by
  obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
  have h1 : zeta (j • unitFrac N) ^ N = 1 := by
    rw [zeta_nsmul, ← pow_mul, mul_comm, pow_mul, (isPrimitiveRoot_zeta hN).pow_eq_one, one_pow]
  obtain ⟨δ, h2⟩ := exists_rt_of_pow_eq_one hN (z := (g (zeta (j • unitFrac N)) : ℂ)) (by
    rw [← SubmonoidClass.coe_pow, ← map_pow, h1, map_one, OneMemClass.coe_one])
  exact ⟨δ, Subtype.ext h2⟩

/-- `α` is the symmetry of the Hecke algebra that belongs to `g`: it fixes the isometries `μ_n` and moves
`e(γ)` as `g` moves the root of unity `ζ_γ`. -/
def IsSymmetry (g : Qcyc ≃ₐ[ℚ] Qcyc) (α : HeckeQ →⋆ₐ[ℚ] HeckeQ) : Prop :=
  (∀ n, 0 < n → α (muH n) = muH n) ∧ ∀ γ δ, zeta δ = g (zeta γ) → α (eH γ) = eH δ

/-- **The Galois group acts on the Hecke algebra.** -/
theorem existsUnique_symmetry (g : Qcyc ≃ₐ[ℚ] Qcyc) : ∃! α, IsSymmetry g α := by
  choose u hu using exists_perm g
  have hu' : ∀ {γ δ}, zeta δ = g (zeta γ) → u γ = δ := fun h => zeta_injective ((hu _).trans h.symm)
  have hadd : ∀ γ δ, u (γ + δ) = u γ + u δ := fun γ δ => hu' (by
    rw [zeta_add, hu, hu, zeta_add, map_mul])
  have h0 : u 0 = 0 := hu' (by rw [zeta_zero, map_one])
  let U : QmodZ →+ QmodZ := { toFun := u, map_zero' := h0, map_add' := hadd }
  have hinj : Function.Injective u := fun γ δ h => zeta_injective (g.injective (by
    rw [← hu, ← hu, h]))
  have hsurj : Function.Surjective u := fun δ => by
    obtain ⟨γ, hγ⟩ := exists_perm g.symm δ
    exact ⟨γ, hu' (by rw [hγ, AlgEquiv.apply_symm_apply])⟩
  have hrel : HeckeRelations HeckeQ QmodZ muH fun γ => eH (u γ) :=
    { isometry := heckeRelations.isometry
      mul := heckeRelations.mul
      commute_coprime := heckeRelations.commute_coprime
      e_zero := by rw [h0, heckeRelations.e_zero]
      e_add := fun γ δ => by rw [hadd, heckeRelations.e_add]
      e_star := fun γ => by rw [heckeRelations.e_star]; exact congrArg eH (map_neg U γ).symm
      e_mu := fun n γ hn => by
        rw [heckeRelations.e_mu n _ hn]; exact congrArg (muH n * eH ·) (map_nsmul U n γ).symm
      average := fun n γ hn => by
        rw [heckeRelations.average n _ hn]
        congr 1
        refine (finsum_mem_eq_of_bijOn u ⟨?_, hinj.injOn, ?_⟩ fun _ _ => rfl).symm
        · intro δ (hδ : n • δ = γ)
          show n • u δ = u γ
          rw [← hδ]; exact (map_nsmul U n δ).symm
        · intro δ (hδ : n • δ = u γ)
          obtain ⟨δ', rfl⟩ := hsurj δ
          exact ⟨δ', hinj ((map_nsmul U n δ').trans hδ), rfl⟩ }
  obtain ⟨α, ⟨h1, h2⟩, h3⟩ := bostConnesProp18_heckeQ.2 HeckeQ muH _ hrel
  refine ⟨α, ⟨h1, fun γ δ h => by rw [h2, hu' h]⟩, fun α' h => h3 α' ⟨h.1, fun γ => h.2 γ _ (hu γ)⟩⟩

/-- The symmetries multiply as the automorphisms do. -/
theorem IsSymmetry.comp {g h : Qcyc ≃ₐ[ℚ] Qcyc} {α α' : HeckeQ →⋆ₐ[ℚ] HeckeQ} (hα : IsSymmetry g α)
    (hα' : IsSymmetry h α') : IsSymmetry (g * h) (α.comp α') := by
  refine ⟨fun n hn => by rw [StarAlgHom.comp_apply, hα'.1 n hn, hα.1 n hn], fun γ δ h1 => ?_⟩
  obtain ⟨ε, h2⟩ := exists_perm h γ
  rw [StarAlgHom.comp_apply, hα'.2 γ ε h2]
  exact hα.2 ε δ (by rw [h1, h2, AlgEquiv.mul_apply])

theorem isSymmetry_one : IsSymmetry 1 (StarAlgHom.id ℚ HeckeQ) :=
  ⟨fun _ _ => rfl, fun _ _ h => congrArg eH (zeta_injective h).symm⟩

/-- A `*`-endomorphism that fixes the isometries and moves the `e(γ)` carries KMS states to KMS states with
the values `φ (α (e γ))`, and so is determined on them by these values. -/
theorem ext_of_apply_eH {β : ℝ} (hβ : 0 < β) {φ ψ : HeckeQ →ₗ[ℚ] ℂ} (hφ : IsKMS muH eH β φ)
    (hψ : IsKMS muH eH β ψ) (h : ∀ γ, φ (eH γ) = ψ (eH γ)) : φ = ψ := by
  rw [← toHecke_toPer heckeBasis hβ hφ, ← toHecke_toPer heckeBasis hβ hψ]
  congr 1
  exact waveBasis.ext fun γ => by rw [waveBasis_apply, toPer_wave, toPer_wave, h]

/-- A symmetry carries KMS states to KMS states. -/
theorem IsSymmetry.isKMS {g : Qcyc ≃ₐ[ℚ] Qcyc} {α : HeckeQ →⋆ₐ[ℚ] HeckeQ} (hα : IsSymmetry g α) {β : ℝ}
    {φ : HeckeQ →ₗ[ℚ] ℂ} (hφ : IsKMS muH eH β φ) : IsKMS muH eH β (φ.comp (α : HeckeQ →ₐ[ℚ] HeckeQ).toLinearMap) where
  one := (congrArg φ (map_one α)).trans hφ.one
  nonneg n c x := by
    have h1 := hφ.nonneg n c fun i => α (x i)
    have h2 : ∀ i j, φ (star (α (x i)) * α (x j)) =
        (φ.comp (α : HeckeQ →ₐ[ℚ] HeckeQ).toLinearMap) (star (x i) * x j) := fun i j => by
      rw [← map_star, ← map_mul]; rfl
    simpa only [h2] using h1
  kms a b ha hb γ x := by
    obtain ⟨δ, hδ⟩ := exists_perm g γ
    have h1 : α (mon muH eH a b γ) = mon muH eH a b δ := by
      rw [mon, map_mul, map_mul, map_star, hα.1 a ha, hα.1 b hb, hα.2 γ δ hδ, mon]
    have h2 := hφ.kms a b ha hb δ (α x)
    rw [← h1, ← map_mul, ← map_mul] at h2
    exact h2

/-- The extreme KMS state of an embedding `ρ` of the cyclotomic field, for `β > 1`. -/
noncomputable def embState {β : ℝ} (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) : HeckeQ →ₗ[ℚ] ℂ :=
  toHecke heckeBasis (gibbsPt hβ ρ)

theorem embState_mem {β : ℝ} (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) :
    embState hβ ρ ∈ (kmsStates muH eH β).extremePoints ℝ :=
  range_toHecke_gibbsPt heckeBasis hβ ▸ Set.mem_range_self ρ

/-- **The Galois action on the extreme KMS states**: `φ_ρ ∘ α_g = φ_{ρ ∘ g}`. -/
theorem embState_comp {β : ℝ} (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) {g : Qcyc ≃ₐ[ℚ] Qcyc}
    {α : HeckeQ →⋆ₐ[ℚ] HeckeQ} (hα : IsSymmetry g α) :
    (embState hβ ρ).comp (α : HeckeQ →ₐ[ℚ] HeckeQ).toLinearMap =
      embState hβ (ρ.comp (g : Qcyc →ₐ[ℚ] Qcyc)) := by
  refine ext_of_apply_eH (one_pos.trans hβ) (hα.isKMS (embState_mem hβ ρ).1) (embState_mem hβ _).1
    fun γ => ?_
  obtain ⟨δ, hδ⟩ := exists_perm g γ
  have h1 : (embState hβ ρ).comp (α : HeckeQ →ₐ[ℚ] HeckeQ).toLinearMap (eH γ) = embState hβ ρ (eH δ) :=
    congrArg (embState hβ ρ) (hα.2 γ δ hδ)
  rw [h1, embState, embState, toHecke_e, toHecke_e, gibbsPt_wave, gibbsPt_wave, hδ]
  rfl

end BostConnes

import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.ConjSndChart

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`

Let `S` be a strict nearly Kähler structure on `SU(2) × SU(2)` for which each left multiplication is
an automorphism. Then `S` is homothetic to the structure of `modelS3S3`, up to the sign of the
almost complex structure (`uniqueInvariant_modelS3S3`). This is Proposition 2.5 of Butruille.

The proof has three steps.

* The structure `S` is given by a metric and an almost complex structure on `ℝ³ × ℝ³` that satisfy
  the equations of a left-invariant nearly Kähler structure (`isNK_blocks`).
* These equations determine the two tensors, up to a scale, a sign, and an automorphism `ρ` of the
  cross product in the second factor (`MathlibExt.CrossSquare.IsNK.normal_form`).
* The automorphism `ρ` is the conjugation by an element `u` of `SU(2)` (`exists_conj`). The map
  `(p, q) ↦ (p, u q u⁻¹)` is a homothety from the model to `S`.

The source reduces the structure group to `SU(3)` and solves the equations in a frame that
diagonalises the fundamental form. The proof here uses only the cross product and the scalar
product.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §2.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.uniqueInvariant_modelS3S3`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- **Uniqueness of the model `S³ × S³`** (Proposition 2.5): each strict nearly Kähler structure for
which the left multiplications are automorphisms is homothetic to the model, up to the sign of the
almost complex structure. -/
theorem uniqueInvariant_modelS3S3 {t : ℝ} (ht : 3 * t ^ 2 = 1) :
    (modelS3S3 ht).UniqueInvariant := by
  intro S hS
  obtain ⟨D, hΘ, hg, hJ⟩ := InvariantNK.exists_data (C := charted) (S := S) (fun h => (hS h).1)
    (invariantNK ht).toInvariantHermitian
  have N := isNK_blocks D hΘ
  obtain ⟨p, κ, hp, hκ, hQ, j1, j2, g1, g2, g3⟩ := N.normal_form
  set q := IsNK.Q (blockEndo D) with hq
  have hp0 : p ≠ 0 := fun h => by rw [h] at hp; norm_num at hp
  have hr : (2 * p)⁻¹ * (2 * p) = 1 := inv_mul_cancel₀ (mul_ne_zero two_ne_zero hp0)
  let ρ : V3 →ₗ[ℝ] V3 := (2 * p)⁻¹ • q
  have hρ : ∀ x y, crossProduct (ρ x) (ρ y) = ρ (crossProduct x y) := fun x y => by
    simp only [ρ, LinearMap.smul_apply, map_smul, hQ, smul_smul]
    congr 1; linear_combination (2 * p)⁻¹ * hr
  have hρ0 : ∀ x, ρ x = 0 → x = 0 := fun x hx => by
    obtain ⟨κ', hκ'⟩ := N.exists_kappa
    have h1 : (2 * p)⁻¹ • q x = 0 := hx
    exact N.Q_inj hκ' ((smul_eq_zero.1 h1).resolve_left (by simpa using hp0))
  have hρq : ∀ x, ρ x = q ((2 * p)⁻¹ • x) := fun x => by simp [ρ]
  obtain ⟨u, hu⟩ := exists_conj hρ hρ0
  have hA := conjSnd_chart hu
  have hd := fun x => (hasMFDerivAt_of_linear (continuous_conjSnd u) hA x).mfderiv
  have split : ∀ x y : V3, ((x, y) : V3 × V3) = (x, 0) + (0, y) := fun x y => by simp
  have hgA : ∀ v w, D.g₀ (sndMap ρ v) (sndMap ρ w) = κ / 2 * g₀ v w := fun v w => by
    rw [sndMap_apply, sndMap_apply, ← blockForm_apply, g₀_apply, split, split (blocks w).1]
    simp only [map_add, LinearMap.add_apply]
    rw [N.symm (0, _) ((blocks w).1, 0), hρq, hρq, g1, g2, g2, g3]
    simp only [dotProduct_smul, smul_dotProduct, smul_eq_mul]
    rw [dotProduct_comm (blocks w).1 (blocks v).2]
    have hB : ∀ x y : V3, B x y = dotProduct x y := fun _ _ => rfl
    simp only [MathlibExt.SquareNK.met, hB]
    linear_combination (κ * (2 * p * (2 * p)⁻¹ + 1) * dotProduct (blocks v).2 (blocks w).2 -
      κ / 2 * (dotProduct (blocks v).1 (blocks w).2 + dotProduct (blocks v).2 (blocks w).1)) * hr
  have hJA : ∀ v, sndMap ρ (J₀ p v) = D.J₀ (sndMap ρ v) := fun v => by
    have h1 : D.J₀ (sndMap ρ v) = blocks.symm (blockEndo D ((blocks v).1, ρ (blocks v).2)) := by
      rw [blockEndo_apply, blocks.symm_apply_apply]; rfl
    rw [h1, split, map_add, hρq, j1, j2, sndMap_apply, J₀_apply, blocks.apply_symm_apply]
    congr 1
    refine Prod.ext ?_ ?_
    · simp only [MathlibExt.SquareNK.cpx, Prod.fst_add, smul_smul]
      have : -(4 * p ^ 2) * (2 * p)⁻¹ = -(2 * p) := by
        linear_combination -(2 * p) * hr
      rw [this]; module
    · simp only [MathlibExt.SquareNK.cpx, Prod.snd_add, hρq, smul_sub, map_sub, map_smul, smul_smul]
      have : (2 * p)⁻¹ * p * 2 = 1 := by linear_combination hr
      linear_combination (norm := module) this • q (blocks v).1
  have hs : p = t ∨ p = -t := sq_eq_sq_iff_eq_or_eq_neg.1 (by linarith)
  refine ⟨κ / 2, half_pos hκ, conjHomeo u, contMDiff_of_linear (continuous_conjSnd u) hA,
    fun x v w => ?_, ?_⟩
  · refine (DFunLike.congr_fun (DFunLike.congr_fun (hg (conjHomeo u x)) _) _).trans
      (Eq.trans ?_ (hgA v w))
    exact congrArg₂ (fun a b => D.g₀ a b) (DFunLike.congr_fun (hd x) v)
      (DFunLike.congr_fun (hd x) w)
  · rcases hs with rfl | rfl
    · refine Or.inl fun x v => ?_
      have h3 : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (onSpace (conjSnd u)) x (J₀ p v) =
          D.J₀ (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (onSpace (conjSnd u)) x v) := by
        rw [hd x]; exact hJA v
      exact h3.trans (DFunLike.congr_fun (hJ (conjHomeo u x)) _).symm
    · refine Or.inr fun x v => ?_
      have hneg : J₀ (-t) v = -J₀ t v := by
        rw [J₀_apply, J₀_apply, ← map_neg]
        congr 1
        refine Prod.ext ?_ ?_ <;> simp [MathlibExt.SquareNK.cpx]
      have h3 : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (onSpace (conjSnd u)) x (J₀ t v) =
          -D.J₀ (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (onSpace (conjSnd u)) x v) := by
        have h4 : -(sndMap ρ (J₀ t v)) = D.J₀ (sndMap ρ v) :=
          (map_neg (sndMap ρ) (J₀ t v)).symm.trans ((congrArg _ hneg.symm).trans (hJA v))
        rw [hd x]
        exact neg_eq_iff_eq_neg.1 h4
      exact h3.trans (congrArg Neg.neg (DFunLike.congr_fun (hJ (conjHomeo u x)) _).symm)

end QOU.Eightfold.ButruilleNK.SU2

import MathlibExt.RankMinor
import Mathlib.LinearAlgebra.Determinant

/-!
# An injective endomorphism is onto up to a regular scalar

Over a field, an injective linear map between spaces of the same finite dimension is onto. Over a
commutative ring it need not be (`2 : ℤ → ℤ`), but its determinant `c` is not a zero divisor
(McCoy), and by the adjugate every `c • w` is in the image. So an identity that is linear in `w`
and holds on the image holds everywhere: multiply by `c`, then cancel it.

* `det_mem_nonZeroDivisors_of_injective` — an injective endomorphism of `R^n` has a regular
  determinant.
* `exists_regular_smul_mem_range` — the statement for a linear map `R^ι → R^κ`, `|ι| = |κ|`.
-/

namespace MathlibExt

variable {R : Type*} [CommRing R]

/-- **McCoy, the square case.** The determinant of an injective endomorphism of `R^n` is not a
zero divisor. -/
theorem det_mem_nonZeroDivisors_of_injective {n : ℕ} {g : Module.End R (Fin n → R)}
    (hg : Function.Injective g) : LinearMap.det g ∈ nonZeroDivisors R := by
  let N := LinearMap.toMatrix' g
  have hN : LinearIndependent R N.transpose.row := by
    refine N.mulVec_injective_iff.mp fun x y hxy => hg ?_
    simpa only [N, LinearMap.toMatrix'_mulVec] using hxy
  rw [← LinearMap.det_toMatrix', ← N.det_transpose, mem_nonZeroDivisors_iff_right]
  intro a ha
  by_contra hne
  obtain ⟨f, hf⟩ := RankMinor.exists_selector_mul_det_ne_zero N.transpose hN hne
  let σ : Equiv.Perm (Fin n) :=
    Equiv.ofBijective f.1 (Finite.injective_iff_bijective.mp f.2.injective)
  have hσ : (CauchyBinet.minorA N.transpose f).det = Equiv.Perm.sign σ * N.transpose.det :=
    N.transpose.det_permute' σ
  exact hf (by rw [hσ, mul_left_comm, ha, mul_zero])

private theorem smul_one_mulVec {n : ℕ} (c : R) (w : Fin n → R) :
    (c • LinearMap.toMatrix' (LinearMap.id : Module.End R (Fin n → R))).mulVec w = c • w := by
  rw [← map_smul, LinearMap.toMatrix'_mulVec, LinearMap.smul_apply, LinearMap.id_apply]

/-- **An injective linear map between free modules of the same finite rank is onto up to a
scalar that is not a zero divisor.** -/
theorem exists_regular_smul_mem_range {ι κ : Type*} [Fintype ι] [Fintype κ]
    (hcard : Fintype.card ι = Fintype.card κ) (f : (ι → R) →ₗ[R] (κ → R))
    (hf : Function.Injective f) :
    ∃ c ∈ nonZeroDivisors R, ∀ w, ∃ u, f u = c • w := by
  let e : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  let e' : κ ≃ Fin (Fintype.card ι) := (Fintype.equivFin κ).trans (finCongr hcard.symm)
  let g : Module.End R (Fin (Fintype.card ι) → R) :=
    LinearMap.funLeft R R e'.symm ∘ₗ f ∘ₗ LinearMap.funLeft R R e
  have he' := LinearMap.funLeft_injective_of_surjective R R _ e'.symm.surjective
  have hg : Function.Injective g :=
    he'.comp (hf.comp (LinearMap.funLeft_injective_of_surjective R R _ e.surjective))
  let N := LinearMap.toMatrix' g
  have hadj : ∀ w, g (N.adjugate.mulVec w) = LinearMap.det g • w := fun w => by
    rw [← LinearMap.toMatrix'_mulVec, ← LinearMap.det_toMatrix']
    change N.mulVec (N.adjugate.mulVec w) = N.det • w
    have h := smul_one_mulVec N.det w
    rw [LinearMap.toMatrix'_id, ← N.mul_adjugate] at h
    simpa using h
  refine ⟨LinearMap.det g, det_mem_nonZeroDivisors_of_injective hg, fun w =>
    ⟨LinearMap.funLeft R R e (N.adjugate.mulVec (LinearMap.funLeft R R e'.symm w)), he' ?_⟩⟩
  exact (hadj _).trans (map_smul _ _ _).symm

end MathlibExt

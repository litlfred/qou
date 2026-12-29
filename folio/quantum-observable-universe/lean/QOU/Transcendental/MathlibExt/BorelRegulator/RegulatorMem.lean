import QOU.Transcendental.MathlibExt.BorelRegulator.ApplyRegulator

/-!
# The regulator on the rational K-groups, step 2 of 4: `regulator_mem`

The overview is in `QOU.Transcendental.MathlibExt.BorelRegulator`.

Archimedean step: T3 `BorelRegulator.regulator_mem`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module TensorProduct

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i) (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)
  [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

/-- The values of the regulator in degree `2 m + 1` are vectors `z` with `star z = (-1)^m z`. -/
theorem regulator_mem (m : ℕ) (x : groupHomology (Rep.trivial ℚ (stableGL R) ℚ) (2 * m + 1)) :
    regulator φ hφ hs hR (2 * m + 1) x ∈ signedPart 𝕜 m := by
  let c : (∀ i, 𝕜 i) →ₗ[ℝ] ∀ i, 𝕜 i :=
    { toFun := fun z => star z - (-1 : ℤˣ) ^ m • z
      map_add' := fun z w => by rw [star_add, smul_add]; abel
      map_smul' := fun r z => by
        rw [star_smul, star_trivial, smul_comm, ← smul_sub, RingHom.id_apply] }
  have hc {z : ∀ i, 𝕜 i} : c z = 0 ↔ z ∈ signedPart 𝕜 m := sub_eq_zero
  refine hc.1 ((forall_dual_apply_eq_zero_iff ℝ _).1 fun l => ?_)
  refine (apply_regulator φ hφ hs hR _ (l ∘ₗ c) x).trans ?_
  have h (N : ℕ) : traceInvariants (2 * m + 1) (formTrace 𝕜 (Fin N) (l ∘ₗ c)) = 0 :=
    Subtype.ext (ContinuousAlternatingMap.ext fun v =>
      (congrArg l (hc.2 (placeTrace_standardForm_mem m v))).trans (map_zero l))
  have h' (N : ℕ) : levelForm φ hφ N (2 * m + 1) (l ∘ₗ c) = 0 := by
    refine (traceClass_apply _ _ _ _ _).trans ?_
    rw [h, map_zero, map_zero]
  exact LinearMap.congr_fun (congrArg (fun f => f ∘ₗ
    (levelIso hs hR (le_refl (2 * (2 * m + 1) + s + 1))).symm.toLinearMap) (h' _)) x

end MathlibExt.BorelRegulator

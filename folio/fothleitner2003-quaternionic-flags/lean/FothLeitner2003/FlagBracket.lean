import FothLeitner2003.BruhatQuatrissonBlocks
import FothLeitner2003.FlagManifold
import FothLeitner2003.RelatedFields

/-!
# The bracket `[ℵ, ℵ]` on `Σ\Sp(n)`, and Proposition 5.1 of [fothleitner2003]

`κ` on `Sp(n)` and `ℵ` on `Σ\Sp(n)` are related by the projection `π`, so `[ℵ, ℵ](π(h)) = π_* [κ, κ](h)`
(`related_br`). On the group, `[κ, κ] = [Λ, Λ]^ℓ - [Λ, Λ]^r` (`br_kappaVF`). Translated to the
identity this is `alephBracket` (`alephBracket_eq_zero`), which is not zero for `n ≥ 3`
(`BruhatQuatrisson.prop_5_1_false`).

`prop_5_1`: for every `n` the field `κ` descends to exactly one field `ℵ` on `Σ\Sp(n)`, `ℵ` is smooth
and `Σ`-invariant, and it is a quatrisson structure exactly for `n ≤ 2`.

The covectors of `Σ\Sp(n)` are found with the functions `g ↦ φ(g* D g)`, where `D` is the real diagonal
matrix with entries `0, 1, …, n - 1` and `φ` is linear (`testFn`). They are invariant under `Σ`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5, Proposition 5.1.
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open ExteriorAlgebra VectorFields Multivector BruhatQuatrisson Quaternion
open Matrix (diagonal)
open scoped Manifold ContDiff

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace
attribute [-instance] instTopologicalSpaceMatrix
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The derivative of a quadratic map on a space of finite dimension. -/
lemma quad_deriv {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M] [FiniteDimensional ℝ M]
    (b : M →ₗ[ℝ] M →ₗ[ℝ] M) : ContDiff ℝ ∞ (fun m => b m m) ∧
      ∀ m v, fderiv ℝ (fun m => b m m) m v = b m v + b v m := by
  let B : M →L[ℝ] M →L[ℝ] M := LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := M) (F' := M)).toLinearMap ∘ₗ b)
  have hB : ∀ x y, B x y = b x y := fun _ _ => rfl
  refine ⟨B.contDiff.clm_apply contDiff_id, fun m v => ?_⟩
  have h := B.hasFDerivAt_of_bilinear (hasFDerivAt_id m) (hasFDerivAt_id m)
  exact (congrArg (fun T : M →L[ℝ] M => T v) h.fderiv).trans rfl

section Matrices

variable {n : ℕ}

/-- The real diagonal matrix with entries `0, 1, …, n - 1`. -/
def dMat (n : ℕ) : Mat ℝ n := diagonal fun i => (((i : ℕ) : ℝ) : ℍ[ℝ])

/-- `(a, b) ↦ a* D b`. -/
noncomputable def bMat (n : ℕ) : Mat ℝ n →ₗ[ℝ] Mat ℝ n →ₗ[ℝ] Mat ℝ n :=
  LinearMap.mk₂ ℝ (fun a b => star a * dMat n * b)
    (fun a a' b => by rw [star_add, add_mul, add_mul])
    (fun r a b => by
      rw [Matrix.star_eq_conjTranspose, SpLieGroup.conjTranspose_smul', SpLieGroup.smul_mul', SpLieGroup.smul_mul']
      rfl)
    (fun a b b' => mul_add _ _ _) (fun r a b => SpLieGroup.mul_smul' _ _ _)

lemma bMat_apply (a b : Mat ℝ n) : bMat n a b = star a * dMat n * b := rfl

/-- A skew-Hermitian matrix that commutes with `D` is diagonal. -/
lemma mem_diagS_of_comm {X : Mat ℝ n} (h : star X = -X) (hD : dMat n * X = X * dMat n) :
    X ∈ diagS ℝ n := by
  refine ⟨fun p q hpq => ?_, fun p => ?_⟩
  · have h1 := congrFun (congrFun hD p) q
    rw [dMat, Matrix.diagonal_mul, Matrix.mul_diagonal, ← Quaternion.coe_commutes, ← sub_eq_zero,
      ← sub_mul, ← Quaternion.coe_sub] at h1
    refine (mul_eq_zero.1 h1).resolve_left fun h2 => hpq (Fin.ext ?_)
    have h3 : (((p : ℕ) : ℝ) - ((q : ℕ) : ℝ)) = 0 := by
      simpa using congrArg (fun z : ℍ[ℝ] => z.re) h2
    exact_mod_cast sub_eq_zero.1 h3
  · exact congrFun (congrFun h p) p

lemma dMat_comm (d : Fin n → ℍ[ℝ]) : dMat n * diagonal d = diagonal d * dMat n := by
  rw [dMat, Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
  exact congrArg _ (funext fun i => Quaternion.coe_commutes _ _)

end Matrices

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G] [FiniteDimensional ℝ E]
  {n : ℕ} {ρ : G →* Mat ℝ n}

/-! ### The Lie algebra -/

omit [FiniteDimensional ℝ E] in
lemma dir_leftField (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ) (v : GroupLieAlgebra J G) :
    dir J ρ (leftField J G v) = fun g => ρ g * dρ J ρ 1 v := funext fun g => by
  have h := dρ_dL (E := E) hρ g 1 v
  rw [mul_one] at h
  exact h

omit [FiniteDimensional ℝ E] in
lemma dir_dir_leftField (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ) (v w : GroupLieAlgebra J G) :
    dir J (dir J ρ (leftField J G w)) (leftField J G v) 1 = dρ J ρ 1 v * dρ J ρ 1 w := by
  let T : Mat ℝ n →L[ℝ] Mat ℝ n :=
    LinearMap.toContinuousLinearMap (LinearMap.mulRight ℝ (dρ J ρ 1 w))
  have h1 := mfderiv_comp (I := J) (I' := 𝓘(ℝ, Mat ℝ n)) (I'' := 𝓘(ℝ, Mat ℝ n)) (1 : G) (g := T)
    (f := ρ) T.mdifferentiableAt (hρ.mdifferentiableAt (by simp))
  rw [T.mfderiv_eq] at h1
  rw [dir_leftField hρ]
  have h2 := congrFun (dir_leftField hρ v) 1
  rw [map_one, one_mul] at h2
  exact (congrArg (fun S : E →L[ℝ] Mat ℝ n => S (leftField J G v 1)) h1).trans
    (congrArg (fun x : Mat ℝ n => x * dρ J ρ 1 w) h2)

omit [FiniteDimensional ℝ E] in
/-- The derivative of a representation is a homomorphism of Lie algebras. -/
lemma dρ_lie [CompleteSpace E] [J.Boundaryless] (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ)
    (v w : GroupLieAlgebra J G) :
    dρ J ρ 1 (⁅v, w⁆ : GroupLieAlgebra J G) = ⁅dρ J ρ 1 v, dρ J ρ 1 w⁆ := by
  have : IsManifold J 2 G := .of_le (n := ∞) (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  have h1 := mfderiv_mlieBracket (I := J) (f := ρ) (x₀ := (1 : G))
    (hρ.contMDiffAt.of_le (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)))
    ((leftField J G v).md 1) ((leftField J G w).md 1)
  rw [dir_dir_leftField hρ, dir_dir_leftField hρ] at h1
  have h2 : dir J ρ (VectorField.mlieBracket J (leftField J G v) (leftField J G w)) 1 =
      dir J ρ (leftField J G ⁅v, w⁆) 1 :=
    congrArg (fun X : VF J G => dir J ρ X 1) (lie_left v w)
  rw [h2, dir_leftField hρ] at h1
  dsimp only at h1
  rw [map_one, one_mul] at h1
  exact h1

omit [FiniteDimensional ℝ E] in
/-- `dρ` takes the bracket of `⋀ 𝔤` to the bracket of matrices. -/
lemma map_dρ_br [CompleteSpace E] [J.Boundaryless] (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ)
    (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) :
    letI := lieAlgebraLieRinehart ℝ (GroupLieAlgebra J G)
    map (dρ J ρ 1).toLinearMap (br ℝ Λ Λ : ExteriorAlgebra ℝ E) =
      sch n (map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E))
        (map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E)) := by
  letI := lieAlgebraLieRinehart ℝ (GroupLieAlgebra J G)
  letI := lieAlgebraLieRinehart ℝ (Mat ℝ n)
  let φ : GroupLieAlgebra J G →ₗ[ℝ] Mat ℝ n := (dρ J ρ 1).toLinearMap
  have h1 := br_ext (A := ℝ) (φ := φ) (c := 1)
    (fun x y => ((dρ_lie hρ x y).symm).trans (one_smul ℝ _).symm) Λ Λ
  have h2 : ∀ x, ext (A := ℝ) φ x = map (dρ J ρ 1).toLinearMap (x : ExteriorAlgebra ℝ E) := fun x =>
    DFunLike.congr_fun (ExteriorAlgebra.hom_ext (f := ext (A := ℝ) φ) (g := map φ)
      (LinearMap.ext fun v => (ext_ι φ v).trans (map_apply_ι φ v).symm)) x
  rw [h2, h2, one_smul] at h1
  have h3 := congrArg (fun S : ExteriorAlgebra ℝ (Mat ℝ n) →ₗ[ℝ] ExteriorAlgebra ℝ (Mat ℝ n) →ₗ[ℝ]
    ExteriorAlgebra ℝ (Mat ℝ n) => S (map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E))
      (map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E)))
    (schoutenLR_eq_schouten (Module.Free.chooseBasis ℝ (Mat ℝ n)))
  exact h1.symm.trans h3

/-! ### The projection of the group to the flag manifold -/

section Projection

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]

/-- `C x = dρ_h(x) ρ(h)*`: the tangent space at `h`, translated from the right to matrices. -/
noncomputable def trR (J : ModelWithCorners ℝ E HG) (ρ : G →* Mat ℝ n) (h : G) : E →ₗ[ℝ] Mat ℝ n where
  toFun x := dρ J ρ h x * star (ρ h)
  map_add' x y := by rw [map_add, add_mul]
  map_smul' r x := by rw [map_smul, SpLieGroup.smul_mul']; rfl

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] in
lemma star_mul_self (hρ : IsSp J n ρ) (h : G) : ρ h * star (ρ h) = 1 ∧ star (ρ h) * ρ h = 1 :=
  have h1 := (hρ.range (ρ h)).1 ⟨h, rfl⟩
  ⟨h1, UnitaryLie.comm_one _ _ h1⟩

omit [FiniteDimensional ℝ E] in
lemma trR_dR (hρ : IsSp J n ρ) (h : G) (v : E) : trR J ρ h (dR J h 1 v) = dρ J ρ 1 v := by
  have h1 := dρ_dR hρ.smooth h 1 v
  rw [one_mul] at h1
  change dρ J ρ h (dR J h 1 v) * star (ρ h) = _
  rw [h1, mul_assoc, (star_mul_self hρ h).1, mul_one]

omit [FiniteDimensional ℝ E] in
lemma trR_dL (hρ : IsSp J n ρ) (h : G) (v : E) :
    trR J ρ h (dL J h 1 v) = Ad (ρ h) (dρ J ρ 1 v) := by
  have h1 := dρ_dL hρ.smooth h 1 v
  rw [mul_one] at h1
  change dρ J ρ h (dL J h 1 v) * star (ρ h) = _
  rw [h1]; rfl

omit [FiniteDimensional ℝ E] in
lemma star_trR (hρ : IsSp J n ρ) (h : G) (x : E) : star (trR J ρ h x) = -trR J ρ h x := by
  have h1 := dR_comp J h⁻¹ h h
  rw [mul_inv_cancel, inv_mul_cancel] at h1
  have h2 : dR J h 1 (dR J h⁻¹ h x) = x :=
    (congrArg (fun S : E →L[ℝ] E => S x) h1).trans (dR_one h x)
  rw [← h2, trR_dR hρ]
  exact (hρ.range_deriv _).1 ⟨_, rfl⟩

omit [FiniteDimensional ℝ E] in
/-- The derivative of `g ↦ g* D g`. -/
lemma mfderiv_quad (hρ : IsSp J n ρ) (h : G) (x : E) :
    (show E →L[ℝ] Mat ℝ n from mfderiv J 𝓘(ℝ, Mat ℝ n) (fun g => bMat n (ρ g) (ρ g)) h) x =
      star (ρ h) * (dMat n * trR J ρ h x - trR J ρ h x * dMat n) * ρ h := by
  have h0 := quad_deriv (bMat n)
  have h1 := mfderiv_comp (I := J) (I' := 𝓘(ℝ, Mat ℝ n)) (I'' := 𝓘(ℝ, Mat ℝ n)) h
    (g := fun m => bMat n m m) (f := ρ) (h0.1.contMDiff.mdifferentiableAt (by simp))
    (hρ.smooth.mdifferentiableAt (by simp))
  rw [mfderiv_eq_fderiv] at h1
  refine (congrArg (fun S : E →L[ℝ] Mat ℝ n => S x) h1).trans ((h0.2 (ρ h) (dρ J ρ h x)).trans ?_)
  have h2 : dρ J ρ h x = trR J ρ h x * ρ h := by
    change _ = dρ J ρ h x * star (ρ h) * ρ h
    rw [mul_assoc, (star_mul_self hρ h).2, mul_one]
  rw [h2, bMat_apply, bMat_apply, star_mul, star_trR hρ]
  noncomm_ring

variable {π : G → P} (hπ : ContMDiff J I ∞ π) {F : P → Mat ℝ n}
  (hF : ContMDiff I 𝓘(ℝ, Mat ℝ n) ∞ F) (hFπ : ∀ h, F (π h) = bMat n (ρ h) (ρ h))
include hπ hF hFπ

omit [FiniteDimensional ℝ E] in
lemma mfderiv_F (hρ : IsSp J n ρ) (h : G) (x : E) :
    (show V →L[ℝ] Mat ℝ n from mfderiv I 𝓘(ℝ, Mat ℝ n) F (π h))
      ((show E →L[ℝ] V from mfderiv J I π h) x) =
      star (ρ h) * (dMat n * trR J ρ h x - trR J ρ h x * dMat n) * ρ h := by
  have h1 := mfderiv_comp (I := J) (I' := I) (I'' := 𝓘(ℝ, Mat ℝ n)) h
    (hF.mdifferentiableAt (by simp)) (hπ.mdifferentiableAt (by simp))
  have h2 : F ∘ π = fun g => bMat n (ρ g) (ρ g) := funext hFπ
  rw [h2] at h1
  exact (congrArg (fun S : E →L[ℝ] Mat ℝ n => S x) h1).symm.trans (mfderiv_quad hρ h x)

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] hπ hF hFπ in
lemma conj_eq_zero (hρ : IsSp J n ρ) (h : G) {X : Mat ℝ n} (hX : star X = -X)
    (h0 : star (ρ h) * (dMat n * X - X * dMat n) * ρ h = 0) : X ∈ diagS ℝ n := by
  refine mem_diagS_of_comm hX (sub_eq_zero.1 ?_)
  have h1 := (star_mul_self hρ h).1
  calc dMat n * X - X * dMat n =
      (ρ h * star (ρ h)) * (dMat n * X - X * dMat n) * (ρ h * star (ρ h)) := by
        rw [h1, one_mul, mul_one]
    _ = ρ h * (star (ρ h) * (dMat n * X - X * dMat n) * ρ h) * star (ρ h) := by
        simp only [mul_assoc]
    _ = 0 := by rw [h0, mul_zero, zero_mul]

omit [FiniteDimensional ℝ E] in
/-- The kernel of `π_*` is the diagonal part. -/
lemma mem_diagS_of_ker (hρ : IsSp J n ρ) (h : G) {x : E}
    (hx : (show E →L[ℝ] V from mfderiv J I π h) x = 0) : trR J ρ h x ∈ diagS ℝ n := by
  refine conj_eq_zero hρ h (star_trR hρ h x) ?_
  rw [← mfderiv_F hπ hF hFπ hρ h x, hx]
  exact map_zero _

omit [FiniteDimensional ℝ E] in
/-- The derivative of `F` is injective, by dimension. -/
lemma injective_mfderiv_F [FiniteDimensional ℝ V] (hρ : IsSp J n ρ)
    (hV : Module.finrank ℝ V = Module.finrank ℝ (FlagManifold.OffDiag n)) (h : G) :
    Function.Injective (show V →L[ℝ] Mat ℝ n from mfderiv I 𝓘(ℝ, Mat ℝ n) F (π h)) := by
  set L : V →ₗ[ℝ] Mat ℝ n :=
    (show V →L[ℝ] Mat ℝ n from mfderiv I 𝓘(ℝ, Mat ℝ n) F (π h)).toLinearMap with hL
  let val' : FlagManifold.OffDiag n → Mat ℝ n := fun y => ((y : UnitaryLie.skew (Mat ℝ n)) : Mat ℝ n)
  have hs : ∀ y, star (val' y) = -val' y := fun y => UnitaryLie.mem_skew.1 y.1.2
  let Θ : FlagManifold.OffDiag n →ₗ[ℝ] Mat ℝ n :=
    { toFun := fun y => star (ρ h) * (dMat n * val' y - val' y * dMat n) * ρ h
      map_add' := fun x y => by
        have : val' (x + y) = val' x + val' y := rfl
        rw [this]; noncomm_ring
      map_smul' := fun r y => by
        have : val' (r • y) = r • val' y := rfl
        rw [this, SpLieGroup.mul_smul', SpLieGroup.smul_mul', ← smul_sub, SpLieGroup.mul_smul',
          SpLieGroup.smul_mul']; rfl }
  have hΘ : Function.Injective Θ := (injective_iff_map_eq_zero Θ).2 fun y hy => by
    have h1 := conj_eq_zero hρ h (hs y) hy
    refine Subtype.ext (Subtype.ext (Matrix.ext fun i j => ?_))
    by_cases hij : i = j
    · subst hij; exact FlagManifold.mem_OffDiag.1 y.2 i
    · exact h1.1 i j hij
  have hr : LinearMap.range Θ ≤ LinearMap.range L := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨v, hv⟩ := (hρ.range_deriv (val' y)).2 (hs y)
    refine ⟨(show E →L[ℝ] V from mfderiv J I π h) (dR J h 1 v), ?_⟩
    refine (mfderiv_F hπ hF hFπ hρ h _).trans ?_
    exact congrArg (fun X : Mat ℝ n => star (ρ h) * (dMat n * X - X * dMat n) * ρ h)
      ((trR_dR hρ h v).trans hv)
  have h1 := Submodule.finrank_mono hr
  rw [LinearMap.finrank_range_of_inj hΘ, ← hV] at h1
  have h2 := L.finrank_range_add_finrank_ker
  exact LinearMap.ker_eq_bot.1 (Submodule.finrank_eq_zero.1 (by omega : Module.finrank ℝ (LinearMap.ker L) = 0))

omit [FiniteDimensional ℝ E] in
/-- Every covector at `π(h)` is the differential of a smooth function. -/
lemma exists_testFn [FiniteDimensional ℝ V] [IsManifold I ∞ P] (hρ : IsSp J n ρ)
    (hV : Module.finrank ℝ V = Module.finrank ℝ (FlagManifold.OffDiag n)) (h : G)
    (φ : Module.Dual ℝ V) : ∃ f : Fn I P, dFn f (π h) = φ := by
  set L : V →ₗ[ℝ] Mat ℝ n :=
    (show V →L[ℝ] Mat ℝ n from mfderiv I 𝓘(ℝ, Mat ℝ n) F (π h)).toLinearMap with hL
  obtain ⟨T, hT⟩ := L.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.2 (injective_mfderiv_F hπ hF hFπ hρ hV h))
  let S : Mat ℝ n →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (φ ∘ₗ T)
  refine ⟨⟨S ∘ F, S.contMDiff.comp hF⟩, LinearMap.ext fun v => ?_⟩
  have h1 := mfderiv_comp (I := I) (I' := 𝓘(ℝ, Mat ℝ n)) (I'' := 𝓘(ℝ, ℝ)) (π h) (g := S) (f := F)
    S.mdifferentiableAt (hF.mdifferentiableAt (by simp))
  rw [S.mfderiv_eq] at h1
  refine (congrArg (fun S : V →L[ℝ] ℝ => S v) h1).trans ?_
  exact congrArg φ (LinearMap.congr_fun hT v)

omit [FiniteDimensional ℝ E] in
/-- If `π_*` kills `Ω^ℓ - Ω^r` at `h` and `Ω = [Λ, Λ]`, then `alephBracket (ρ h) = 0`. -/
lemma alephBracket_eq_zero (hρ : IsSp J n ρ) {Ω : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΩ : map (dρ J ρ 1).toLinearMap (Ω : ExteriorAlgebra ℝ E) = sch n (Lam ℝ n) (Lam ℝ n)) (h : G)
    (h0 : map (show E →L[ℝ] V from mfderiv J I π h).toLinearMap
      (kappaField J Ω h : ExteriorAlgebra ℝ E) = 0) : alephBracket (ρ h) = 0 := by
  set S : E →ₗ[ℝ] V := (show E →L[ℝ] V from mfderiv J I π h).toLinearMap with hS
  let C : E →ₗ[ℝ] Mat ℝ n := trR J ρ h
  obtain ⟨g, hg⟩ := S.rangeRestrict.exists_rightInverse_of_surjective S.range_rangeRestrict
  obtain ⟨p, hp⟩ :=
    (LinearMap.range S).subtype.exists_leftInverse_of_injective (LinearMap.range S).ker_subtype
  let U : V →ₗ[ℝ] Mat ℝ n ⧸ diagS ℝ n := (diagS ℝ n).mkQ ∘ₗ C ∘ₗ g ∘ₗ p
  have hU : U ∘ₗ S = (diagS ℝ n).mkQ ∘ₗ C := LinearMap.ext fun x => by
    have h1 : p (S x) = S.rangeRestrict x := LinearMap.congr_fun hp (S.rangeRestrict x)
    have h2 : S (g (S.rangeRestrict x)) = S x :=
      congrArg Subtype.val (LinearMap.congr_fun hg (S.rangeRestrict x))
    change (diagS ℝ n).mkQ (C (g (p (S x)))) = (diagS ℝ n).mkQ (C x)
    rw [h1, ← sub_eq_zero, ← map_sub, ← map_sub]
    refine (Submodule.Quotient.mk_eq_zero _).2 (mem_diagS_of_ker hπ hF hFπ hρ h ?_)
    exact (map_sub S _ _).trans (sub_eq_zero.2 h2)
  have h1 : map C (kappaField J Ω h : ExteriorAlgebra ℝ E) = kappaBracketR (ρ h) := by
    have a1 : C ∘ₗ (dL J h 1).toLinearMap = Ad (ρ h) ∘ₗ (dρ J ρ 1).toLinearMap :=
      LinearMap.ext (trR_dL hρ h)
    have a2 : C ∘ₗ (dR J h 1).toLinearMap = (dρ J ρ 1).toLinearMap := LinearMap.ext (trR_dR hρ h)
    have a3 : map C (map (dL J h 1).toLinearMap (Ω : ExteriorAlgebra ℝ E)) =
        map (Ad (ρ h)) (sch n (Lam ℝ n) (Lam ℝ n)) := by
      have key : ∀ x : ExteriorAlgebra ℝ E,
          map C (map (dL J h 1).toLinearMap x) = map (Ad (ρ h)) (map (dρ J ρ 1).toLinearMap x) :=
        fun x => by rw [← AlgHom.comp_apply, map_comp_map, a1, ← map_comp_map, AlgHom.comp_apply]
      exact (key Ω).trans (congrArg (map (Ad (ρ h))) hΩ)
    have a4 : map C (map (dR J h 1).toLinearMap (Ω : ExteriorAlgebra ℝ E)) =
        sch n (Lam ℝ n) (Lam ℝ n) := by
      have key : ∀ x : ExteriorAlgebra ℝ E,
          map C (map (dR J h 1).toLinearMap x) = map (dρ J ρ 1).toLinearMap x :=
        fun x => by rw [← AlgHom.comp_apply, map_comp_map, a2]
      exact (key Ω).trans hΩ
    exact (map_sub (map C) _ _).trans (congrArg₂ (· - ·) a3 a4)
  have key : ∀ x : ExteriorAlgebra ℝ E, map C x = kappaBracketR (ρ h) → map S x = 0 →
      alephBracket (ρ h) = 0 := fun x hx hx0 => by
    rw [alephBracket, ← hx, ← AlgHom.comp_apply, map_comp_map, ← hU, ← map_comp_map,
      AlgHom.comp_apply, hx0, map_zero]
  exact key _ h1 h0

omit [FiniteDimensional ℝ E] in
/-- **`ℵ` is not a quatrisson structure for `n ≥ 3`.** -/
theorem not_isQuatrisson [FiniteDimensional ℝ V] [IsManifold I ∞ P] [CompleteSpace E]
    [CompleteSpace V] [J.Boundaryless] [I.Boundaryless] (hρ : IsSp J n ρ)
    (hV : Module.finrank ℝ V = Module.finrank ℝ (FlagManifold.OffDiag n)) (hn : 3 ≤ n)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)} (hΛ4 : Λ ∈ ⋀[ℝ]^4 (GroupLieAlgebra J G))
    (hΛ : map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ n)
    {ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    (hℵ : ∀ h, (ℵ (π h) : ExteriorAlgebra ℝ V) =
      map (show E →L[ℝ] V from mfderiv J I π h).toLinearMap
        (kappaField J Λ h : ExteriorAlgebra ℝ E)) : ¬ IsQuatrisson ℵ := by
  rintro ⟨Z, hZ, hZℵ, hZ0⟩
  letI := lieAlgebraLieRinehart ℝ (GroupLieAlgebra J G)
  have h4 : kappaVF Λ ∈ ⋀[Fn J G]^4 (VF J G) :=
    Submodule.sub_mem _ (ext_mem _ hΛ4) (ext_mem _ hΛ4)
  have hr : Related π (kappaVF Λ) Z := fun h => by
    rw [evalAt_kappaVF]
    exact (hℵ h).symm.trans (hZℵ (π h)).symm
  have h1 := related_br hπ (exists_testFn hπ hF hFπ hρ hV) 8 rfl h4 h4 hZ hZ hr hr
  rw [br_kappaVF] at h1
  have hΩ : map (dρ J ρ 1).toLinearMap (br ℝ Λ Λ : ExteriorAlgebra ℝ E) =
      sch n (Lam ℝ n) (Lam ℝ n) := by rw [map_dρ_br hρ.smooth, hΛ]
  refine prop_5_1_false hn fun g hg => ?_
  obtain ⟨h, rfl⟩ := (hρ.range g).2 hg.1
  refine alephBracket_eq_zero hπ hF hFπ hρ hΩ h ?_
  have h2 := h1 h
  rw [evalAt_kappaVF] at h2
  exact h2.trans (hZ0 (π h))

end Projection

end FothLeitner2003.QuatrissonAction

namespace FothLeitner2003.FlagManifold

open BruhatQuatrisson QuatrissonAction Quaternion UnitaryLie QuotientManifold SpLieGroup
open ExteriorAlgebra VectorFields Multivector
open Matrix (diagonal)
open scoped Manifold ContDiff

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace
attribute [-instance] instTopologicalSpaceMatrix

section Generic

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G] [FiniteDimensional ℝ E]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]
  [IsManifold I ∞ P] [FiniteDimensional ℝ V]

variable (I) in
/-- `ξ` is a **smooth 4-vector field**: the field of values of an element of `⋀⁴` of the vector
fields over the smooth functions. -/
def IsSmooth4 (ξ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)) : Prop :=
  ∃ Z ∈ ⋀[Fn I P]^4 (VF I P), ∀ p, evalAt p Z = ξ p

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] in
/-- `Λ` has degree `4`. -/
lemma IsLam.mem {n : ℕ} {ρ : G →* Mat ℝ n} (hρ : IsSp J n ρ)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)} (hΛ : IsLam J ρ Λ) :
    Λ ∈ ⋀[ℝ]^4 (GroupLieAlgebra J G) := by
  choose x hx using exists_omega hρ
  let w : ExteriorAlgebra ℝ E := ∑ p, ∑ q, if p < q then ιMulti ℝ 4 (x p q) else 0
  have h1 : map (dρ J ρ 1).toLinearMap w = Lam ℝ n := by
    simp only [w, map_sum, Lam]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
    split_ifs with h
    · exact hx p q
    · exact map_zero _
  have h2 : (Λ : ExteriorAlgebra ℝ E) = w := map_dρ_injective hρ (hΛ.trans h1.symm)
  have h3 : w ∈ ⋀[ℝ]^4 E := by
    refine Submodule.sum_mem _ fun p _ => Submodule.sum_mem _ fun q _ => ?_
    split_ifs
    · rw [← ιMulti_span_fixedDegree]; exact Submodule.subset_span ⟨x p q, rfl⟩
    · exact Submodule.zero_mem _
  rw [← h2] at h3
  exact h3

lemma prop_5_1_aux [CompleteSpace E] [CompleteSpace V] [J.Boundaryless] [I.Boundaryless] {n : ℕ}
    {ρ : G →* Mat ℝ n} (hρ : IsSp J n ρ)
    (hV : Module.finrank ℝ V = Module.finrank ℝ (OffDiag n)) {act : P → G → P} {o : P}
    (hone : ∀ p, act p 1 = p) (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) (htr : ∀ p, ∃ h, act o h = p)
    (hq : ∀ f : P → ℝ, ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h => f (act o h)) → ContMDiff I 𝓘(ℝ, ℝ) ∞ f)
    (hstab : ∀ σ : G, act o σ = o ↔ ∃ d : Fin n → ℍ[ℝ], ρ σ = diagonal d)
    (hq' : ∀ f : P → Mat ℝ n, ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ (fun h => f (act o h)) →
      ContMDiff I 𝓘(ℝ, Mat ℝ n) ∞ f)
    {F : P → Mat ℝ n} (hFo : ∀ h, F (act o h) = bMat n (ρ h) (ρ h))
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)} (hΛ : IsLam J ρ Λ) :
    ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
      Descends J I act o (kappaField J Λ) ℵ ∧
      (∀ ℵ', Descends J I act o (kappaField J Λ) ℵ' → ℵ' = ℵ) ∧ IsSmooth4 I ℵ ∧
      (∀ σ, act o σ = o → Invariant I act σ ℵ) ∧ (IsQuatrisson ℵ ↔ n ≤ 2) := by
  have ha := smoothAction_of hone hmul hs
  have hstab0 : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0 := fun σ hσ => by
    obtain ⟨d, hd⟩ := (hstab σ).1 hσ
    exact kappaField_spheroid hρ hΛ hd
  have h4 := IsLam.mem hρ hΛ
  obtain ⟨ℵ, h1, h2⟩ := existsUnique_descent ha o htr hstab0
  obtain ⟨Z, hZ, hZ'⟩ := exists_alephVF hone hmul hs htr hq h4 hstab0 h1
  have hπ : ContMDiff J I ∞ (act o) := hs.comp (contMDiff_const.prodMk contMDiff_id)
  have hF : ContMDiff I 𝓘(ℝ, Mat ℝ n) ∞ F := hq' F
    (((quad_deriv (bMat n)).1.contMDiff.comp hρ.smooth).congr hFo)
  refine ⟨ℵ, h1, h2, ⟨Z, hZ, hZ'⟩, fun σ hσ p => descent_stabiliser ha o htr hstab0 h1 hσ p,
    fun h => ?_, fun hn => ?_⟩
  · by_contra hn
    exact not_isQuatrisson hπ hF hFo hρ hV (by omega) h4 hΛ h1 h
  · refine ⟨Z, hZ, hZ', evalAt_br_eq_zero (hV.trans_lt ?_) hZ⟩
    interval_cases n
    · exact (Module.finrank_zero_of_subsingleton (M := OffDiag 0)).trans_lt (by norm_num)
    · have : Subsingleton (OffDiag 1) := ⟨fun x y => Subtype.ext (Subtype.ext (Matrix.ext fun i j => by
        rw [Subsingleton.elim j i]
        exact (mem_OffDiag.1 x.2 i).trans (mem_OffDiag.1 y.2 i).symm))⟩
      exact (Module.finrank_zero_of_subsingleton (M := OffDiag 1)).trans_lt (by norm_num)
    · rw [finrank_offDiag]; norm_num

end Generic

lemma act_base {n : ℕ} (g : SpG n) : act (flagSlice n) (base n) g = mk (flagSlice n) g := by
  rw [base, act_mk, one_mul]

/-- The function `Σ g ↦ g* D g` on the flag manifold. -/
noncomputable def quadF (n : ℕ) (p : Flag n) : Mat ℝ n :=
  bMat n (val (Mat ℝ n) (rep _ p)) (val (Mat ℝ n) (rep _ p))

lemma quadF_mk {n : ℕ} (g : SpG n) :
    quadF n (mk (flagSlice n) g) = bMat n (val (Mat ℝ n) g) (val (Mat ℝ n) g) := by
  obtain ⟨d, hd⟩ := mem_Sig.1 (mk_eq.1 (mk_rep (mk (flagSlice n) g)))
  set r := rep (flagSlice n) (mk (flagSlice n) g)
  have h1 : val (Mat ℝ n) g = diagonal d * val (Mat ℝ n) r := by
    rw [← hd, ← map_mul, inv_mul_cancel_right]
  have h2 : star (diagonal d) * diagonal d = (1 : Mat ℝ n) := by
    rw [← hd]; exact (star_mul_self isSp_val _).2
  change bMat n (val _ r) (val _ r) = _
  rw [h1, bMat_apply, bMat_apply, star_mul]
  calc star (val (Mat ℝ n) r) * dMat n * val (Mat ℝ n) r =
      star (val (Mat ℝ n) r) * (star (diagonal d) * diagonal d) * dMat n * val (Mat ℝ n) r := by
        rw [h2, mul_one]
    _ = star (val (Mat ℝ n) r) * star (diagonal d) * (diagonal d * dMat n) * val (Mat ℝ n) r := by
        simp only [mul_assoc]
    _ = _ := by rw [← dMat_comm]; simp only [mul_assoc]

/-- **Proposition 5.1** of [fothleitner2003], corrected, for every `n`. Let `Λ ∈ ⋀⁴ 𝔤` be the sum of the
volume elements of the `V_{pq}`, `p < q`. The field `κ = Λ^ℓ - Λ^r` on `Sp(n)` descends to exactly one
field `ℵ` on `Σ\Sp(n)`; `ℵ` is a smooth 4-vector field, invariant under `Σ`, the stabiliser of the base
point; and `[ℵ, ℵ] = 0`, that is, `ℵ` is a quatrisson structure, exactly for `n ≤ 2`. -/
theorem prop_5_1 (n : ℕ) :
    (∃! Λ : ExteriorAlgebra ℝ (GroupLieAlgebra (JSp n) (SpG n)), IsLam (JSp n) (val (Mat ℝ n)) Λ) ∧
    ∀ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra (JSp n) (SpG n)), IsLam (JSp n) (val (Mat ℝ n)) Λ →
      ∃ ℵ : ∀ p : Flag n, ExteriorAlgebra ℝ (TangentSpace (IFl n) p),
        Descends (JSp n) (IFl n) (act (flagSlice n)) (base n) (kappaField (JSp n) Λ) ℵ ∧
        (∀ ℵ', Descends (JSp n) (IFl n) (act (flagSlice n)) (base n) (kappaField (JSp n) Λ) ℵ' →
          ℵ' = ℵ) ∧
        IsSmooth4 (IFl n) ℵ ∧
        (∀ σ, act (flagSlice n) (base n) σ = base n → Invariant (IFl n) (act (flagSlice n)) σ ℵ) ∧
        (IsQuatrisson ℵ ↔ n ≤ 2) :=
  ⟨(prop_5_4 n).1, fun _ hΛ => prop_5_1_aux (n := n) isSp_val rfl (act_one (S := flagSlice n)) act_mul
    contMDiff_act (act_transitive (S := flagSlice n))
    (fun _ hf => contMDiff_of_mk (hf.congr fun g => congrArg _ (act_base g).symm)) stabiliser
    (fun _ hf => contMDiff_of_mk (hf.congr fun g => congrArg _ (act_base g).symm))
    (F := quadF n) (fun h => (congrArg _ (act_base h)).trans (quadF_mk h)) hΛ⟩

end FothLeitner2003.FlagManifold

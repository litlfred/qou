import FothLeitner2003.BruhatQuatrisson
import FothLeitner2003.HomogeneousRepresentative
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Matrix.Normed

/-!
# Propositions 4.1 and 5.4 of [fothleitner2003] on the Lie group `Sp(2)` and on `ℍP¹`

A quatrisson structure on a manifold is a smooth 4-vector field with zero Schouten bracket
(`IsQuatrisson`).

* `prop_4_1_homogeneous`: a Lie group `G` acts smoothly and transitively from the right on a
  4-dimensional manifold `P`, and `Λ ∈ ⋀⁴ 𝔤` is a product of four vectors, invariant under the
  stabiliser of `o ∈ P`. Then `κ = Λ^ℓ - Λ^r` is a quatrisson structure on `G`, there is exactly one
  field `ℵ` on `P` with `ℵ(o·h) = p_* κ(h)`, and it is a quatrisson structure, invariant under the
  stabiliser of `o`.
* `prop_4_1_sp2`: the case of `G = Sp(2)` and `P = Σ\Sp(2) = ℍP¹`. The group is given as a Lie
  group `G` with a faithful smooth representation `ρ` onto the quaternionic matrices with `g g* = 1`,
  whose derivative at `1` is an isomorphism onto the skew-Hermitian matrices (`IsSp`). `FlagManifold`
  constructs the group and the manifold and applies both theorems to them.
* `prop_5_4_sp`: Proposition 5.4, that the action of `Sp(n)` on `Σ\Sp(n)` is multiplicative, for every
  `n`.

The bracket on `G` is computed in `InvariantFields`. On `P` the bracket has degree `7`, and the
tangent spaces have dimension `4`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, Proposition 4.1
-- and §5, Proposition 5.4 (erratum E4.3: `dim Sp(2) = 10`, so `[κ, κ] = 0` needs the
-- computation on the group).
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open _root_.VectorField Set ExteriorAlgebra VectorFields Multivector
open scoped Manifold Topology ContDiff Bundle

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]
  [IsManifold I ∞ P]

/-- The value of a multivector field of degree `n` has degree `n`. -/
lemma evalAt_mem (p : P) {n : ℕ} {Z : ExteriorAlgebra (Fn I P) (VF I P)}
    (hZ : Z ∈ ⋀[Fn I P]^n (VF I P)) : evalAt p Z ∈ ⋀[ℝ]^n (TangentSpace I p) := by
  refine hom_ind (C := fun n Z => evalAt p Z ∈ ⋀[ℝ]^n (TangentSpace I p)) (fun a => ?_)
    (fun n x y hx hy => ?_) (fun n u w _ ih => ?_) hZ
  · rw [evalAt_algebraMap]; exact alg_mem _
  · rw [RingHom.map_add]; exact Submodule.add_mem _ hx hy
  · rw [RingHom.map_mul, evalAt_ι]; exact ι_mul_mem _ ih

/-- There are no `n`-vectors on a space of dimension less than `n`. -/
lemma pow_eq_bot {W : Type*} [AddCommGroup W] [Module ℝ W] [FiniteDimensional ℝ W] {n : ℕ}
    (h : Module.finrank ℝ W < n) : (⋀[ℝ]^n W) = ⊥ := by
  rw [← ιMulti_span_fixedDegree, Submodule.span_eq_bot]
  rintro _ ⟨v, rfl⟩
  refine AlternatingMap.map_linearDependent _ v fun hv => ?_
  have := hv.fintype_card_le_finrank
  rw [Fintype.card_fin] at this
  omega

omit [IsManifold I ∞ P] in
/-- An `n`-vector at a point is zero when the dimension is less than `n`. -/
lemma eq_zero_of_mem_pow [FiniteDimensional ℝ V] {n : ℕ} (hV : Module.finrank ℝ V < n) (p : P)
    {x : ExteriorAlgebra ℝ (TangentSpace I p)} (h : x ∈ ⋀[ℝ]^n (TangentSpace I p)) : x = 0 := by
  have key : ∀ x : ExteriorAlgebra ℝ V, x ∈ ⋀[ℝ]^n V → x = 0 := fun x hx => by
    rw [pow_eq_bot hV] at hx
    exact (Submodule.mem_bot ℝ).1 hx
  exact key x h

section Quatrisson

variable [CompleteSpace V] [I.Boundaryless]

/-- A **quatrisson structure** on `P`: a field `ξ` of 4-vectors that is the field of values of a
smooth 4-vector field `Z`, an element of `⋀⁴` of the vector fields over the smooth functions, with
`[Z, Z] = 0` at every point. -/
def IsQuatrisson (ξ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)) : Prop :=
  ∃ Z ∈ ⋀[Fn I P]^4 (VF I P), (∀ p, evalAt p Z = ξ p) ∧ ∀ p, evalAt p (br ℝ Z Z) = 0

/-- On a manifold of dimension at most `6` every smooth 4-vector field is a quatrisson structure. -/
lemma evalAt_br_eq_zero [FiniteDimensional ℝ V] (hV : Module.finrank ℝ V < 7)
    {Z : ExteriorAlgebra (Fn I P) (VF I P)} (hZ : Z ∈ ⋀[Fn I P]^4 (VF I P)) (p : P) :
    evalAt p (br ℝ (A := Fn I P) (L := VF I P) Z Z) = 0 := by
  have h1 : br ℝ (A := Fn I P) (L := VF I P) Z Z ∈ ⋀[Fn I P]^7 (VF I P) := br_mem ℝ hZ hZ
  have h2 := evalAt_mem p h1
  exact eq_zero_of_mem_pow hV p h2

end Quatrisson

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G] [FiniteDimensional ℝ E] [FiniteDimensional ℝ V]

/-- `κ` is a quatrisson structure on `G` when `Λ` is a product of four vectors. -/
theorem isQuatrisson_kappa [CompleteSpace E] [J.Boundaryless] (x : Fin 4 → GroupLieAlgebra J G) :
    IsQuatrisson (I := J) (kappaField J (ιMulti ℝ 4 x)) := by
  have h4 : ιMulti ℝ 4 x ∈ ⋀[ℝ]^4 (GroupLieAlgebra J G) := by
    rw [← ιMulti_span_fixedDegree]; exact Submodule.subset_span ⟨x, rfl⟩
  refine ⟨kappaVF (ιMulti ℝ 4 x), Submodule.sub_mem _ (ext_mem _ h4) (ext_mem _ h4),
    evalAt_kappaVF _, fun g => ?_⟩
  rw [br_kappaVF_four]
  exact RingHom.map_zero (evalAt (I := J) g)

/-- **Proposition 4.1** for a homogeneous space of dimension `4`. -/
theorem prop_4_1_homogeneous [CompleteSpace E] [CompleteSpace V] [J.Boundaryless] [I.Boundaryless]
    (hV : Module.finrank ℝ V = 4) {act : P → G → P} {o : P} (hone : ∀ p, act p 1 = p)
    (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2)
    (htr : ∀ p, ∃ h, act o h = p)
    (hq : ∀ f : P → ℝ, ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h => f (act o h)) → ContMDiff I 𝓘(ℝ, ℝ) ∞ f)
    (x : Fin 4 → GroupLieAlgebra J G)
    (hΛ : ∀ σ : G, act o σ = o → kappaField J (ιMulti ℝ 4 x) σ = 0) :
    IsQuatrisson (I := J) (kappaField J (ιMulti ℝ 4 x)) ∧
    ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
      (∀ h, ℵ (act o h) = map (mfderiv J I (act o) h).toLinearMap (kappaField J (ιMulti ℝ 4 x) h)) ∧
      (∀ ℵ' : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p), (∀ h, ℵ' (act o h) =
        map (mfderiv J I (act o) h).toLinearMap (kappaField J (ιMulti ℝ 4 x) h)) → ℵ' = ℵ) ∧
      IsQuatrisson ℵ ∧
      ∀ σ : G, act o σ = o → ∀ p, ℵ (act p σ) = map (mfderiv I I (act · σ) p).toLinearMap (ℵ p) := by
  have ha := smoothAction_of hone hmul hs
  have h4 : ιMulti ℝ 4 x ∈ ⋀[ℝ]^4 (GroupLieAlgebra J G) := by
    rw [← ιMulti_span_fixedDegree]; exact Submodule.subset_span ⟨x, rfl⟩
  obtain ⟨ℵ, h1, h2⟩ := existsUnique_descent ha o htr hΛ
  obtain ⟨Z, hZ, hZ'⟩ := exists_alephVF hone hmul hs htr hq h4 hΛ h1
  exact ⟨isQuatrisson_kappa x, ℵ, h1, h2, ⟨Z, hZ, hZ', evalAt_br_eq_zero (by omega) hZ⟩,
    fun σ hσ p => descent_stabiliser ha o htr hΛ h1 hσ p⟩

/-! ### The group `Sp(n)` -/

section Sp

open BruhatQuatrisson Quaternion
open Matrix (diagonal)

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace
attribute [-instance] instTopologicalSpaceMatrix

/-- **The Lie group `Sp(n)`**: a Lie group with a faithful smooth representation by quaternionic
matrices, whose image is the group of matrices with `g g* = 1` and whose derivative at `1` is an
isomorphism onto the skew-Hermitian matrices. -/
structure IsSp (J : ModelWithCorners ℝ E HG) (n : ℕ) (ρ : G →* Mat ℝ n) : Prop where
  injective : Function.Injective ρ
  range : ∀ g : Mat ℝ n, (∃ h, ρ h = g) ↔ g * star g = 1
  smooth : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ
  injective_deriv : Function.Injective (mfderiv J 𝓘(ℝ, Mat ℝ n) ρ 1)
  range_deriv : ∀ X : Mat ℝ n, (∃ v, mfderiv J 𝓘(ℝ, Mat ℝ n) ρ 1 v = X) ↔ star X = -X

/-- The derivative of the representation, in the model space. -/
noncomputable def dρ (J : ModelWithCorners ℝ E HG) {n : ℕ} (ρ : G →* Mat ℝ n) (g : G) : E →L[ℝ] Mat ℝ n :=
  mfderiv J 𝓘(ℝ, Mat ℝ n) ρ g

variable {n : ℕ} {ρ : G →* Mat ℝ n}

omit [FiniteDimensional ℝ E] in
lemma dρ_dL (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ) (g h : G) (v : E) :
    dρ J ρ (g * h) (dL J g h v) = ρ g * dρ J ρ h v := by
  let T : Mat ℝ n →L[ℝ] Mat ℝ n := LinearMap.toContinuousLinearMap (LinearMap.mulLeft ℝ (ρ g))
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := 𝓘(ℝ, Mat ℝ n)) h (g := ρ) (f := (g * ·))
    (hρ.mdifferentiableAt (by simp)) (mdiff_mul_left g h)
  have h2 := mfderiv_comp (I := J) (I' := 𝓘(ℝ, Mat ℝ n)) (I'' := 𝓘(ℝ, Mat ℝ n)) h (g := T) (f := ρ)
    T.mdifferentiableAt (hρ.mdifferentiableAt (by simp))
  have h3 : ρ ∘ (g * ·) = T ∘ ρ := funext fun x => map_mul ρ g x
  rw [h3, h2, T.mfderiv_eq] at h1
  exact (congrArg (fun S : E →L[ℝ] Mat ℝ n => S v) h1).symm

omit [FiniteDimensional ℝ E] in
lemma dρ_dR (hρ : ContMDiff J 𝓘(ℝ, Mat ℝ n) ∞ ρ) (g h : G) (v : E) :
    dρ J ρ (h * g) (dR J g h v) = dρ J ρ h v * ρ g := by
  let T : Mat ℝ n →L[ℝ] Mat ℝ n := LinearMap.toContinuousLinearMap (LinearMap.mulRight ℝ (ρ g))
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := 𝓘(ℝ, Mat ℝ n)) h (g := ρ) (f := (· * g))
    (hρ.mdifferentiableAt (by simp)) (mdiff_mul_right g h)
  have h2 := mfderiv_comp (I := J) (I' := 𝓘(ℝ, Mat ℝ n)) (I'' := 𝓘(ℝ, Mat ℝ n)) h (g := T) (f := ρ)
    T.mdifferentiableAt (hρ.mdifferentiableAt (by simp))
  have h3 : ρ ∘ (· * g) = T ∘ ρ := funext fun x => map_mul ρ x g
  rw [h3, h2, T.mfderiv_eq] at h1
  exact (congrArg (fun S : E →L[ℝ] Mat ℝ n => S v) h1).symm

omit [FiniteDimensional ℝ E] in
/-- `κ` vanishes at the diagonal matrices: `Λ` is invariant under `Σ`. -/
lemma kappaField_spheroid (hρ : IsSp J n ρ) {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ n) {σ : G}
    {d : Fin n → ℍ[ℝ]} (hσ : ρ σ = diagonal d) : kappaField J Λ σ = 0 := by
  have h1 : ρ σ * star (ρ σ) = 1 := (hρ.range _).1 ⟨σ, rfl⟩
  have h2 : ρ σ⁻¹ = star (ρ σ) := by
    have h : ρ σ⁻¹ * ρ σ = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
    calc ρ σ⁻¹ = ρ σ⁻¹ * (ρ σ * star (ρ σ)) := by rw [h1, mul_one]
      _ = star (ρ σ) := by rw [← mul_assoc, h, one_mul]
  have hd : IsSpheroid d := by
    intro p
    have h := congrFun (congrFun h1 p) p
    rw [hσ, Matrix.star_eq_conjTranspose, Matrix.diagonal_conjTranspose,
      Matrix.diagonal_mul_diagonal, Matrix.diagonal_apply_eq, Matrix.one_apply_eq] at h
    exact h
  let A : E →L[ℝ] E := (dR J σ⁻¹ σ).comp (dL J σ 1)
  have h3 : ∀ v, dρ J ρ 1 (A v) = Ad (diagonal d) (dρ J ρ 1 v) := fun v => by
    have a1 := dρ_dR hρ.smooth σ⁻¹ σ (dL J σ 1 v)
    have a2 := dρ_dL hρ.smooth σ 1 v
    rw [mul_inv_cancel] at a1
    rw [mul_one] at a2
    refine a1.trans ?_
    rw [a2, h2, hσ]; rfl
  have h4 : map A.toLinearMap (Λ : ExteriorAlgebra ℝ E) = Λ := by
    refine map_injective_field (f := (dρ J ρ 1).toLinearMap)
      (LinearMap.ker_eq_bot.2 hρ.injective_deriv) ?_
    have h5 : (dρ J ρ 1).toLinearMap ∘ₗ A.toLinearMap =
        Ad (diagonal d) ∘ₗ (dρ J ρ 1).toLinearMap := LinearMap.ext h3
    have key : ∀ x : ExteriorAlgebra ℝ E, map (dρ J ρ 1).toLinearMap x = Lam ℝ n →
        map (dρ J ρ 1).toLinearMap (map A.toLinearMap x) = map (dρ J ρ 1).toLinearMap x :=
      fun x hx => by
        rw [← AlgHom.comp_apply, map_comp_map, h5, ← map_comp_map, AlgHom.comp_apply, hx,
          map_Ad_Lam hd]
    exact key Λ hΛ
  have h6 : (dR J σ 1).comp A = dL J σ 1 := by
    have h7 := dR_comp J σ⁻¹ σ σ
    rw [mul_inv_cancel, inv_mul_cancel] at h7
    refine ContinuousLinearMap.ext fun v => ?_
    exact (congrArg (fun S : E →L[ℝ] E => S (dL J σ 1 v)) h7).trans (dR_one σ _)
  have h8 := map_comp_apply (dR J σ 1) A (Λ : ExteriorAlgebra ℝ E)
  rw [h4, h6] at h8
  exact sub_eq_zero.2 h8.symm

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] in
/-- The volume element of `V_{pq}` comes from a product of four vectors of `𝔤`. -/
lemma exists_omega (hρ : IsSp J n ρ) (p q : Fin n) :
    ∃ x : Fin 4 → GroupLieAlgebra J G,
      map (dρ J ρ 1).toLinearMap (ιMulti ℝ 4 x : ExteriorAlgebra ℝ E) = omega p q := by
  have h : ∀ i, ∃ v, dρ J ρ 1 v = BruhatQuatrisson.E p q (unit i) := fun i =>
    (hρ.range_deriv _).2 (by
      simp [BruhatQuatrisson.E, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_single])
  choose x hx using h
  exact ⟨x, by rw [omega, map_apply_ιMulti]; exact congrArg (ιMulti ℝ 4) (funext hx)⟩

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] in
/-- The extension of `dρ` to multivectors is injective. -/
lemma map_dρ_injective (hρ : IsSp J n ρ) :
    Function.Injective (map (dρ J ρ 1).toLinearMap : ExteriorAlgebra ℝ E →ₐ[ℝ] _) :=
  map_injective_field (f := (dρ J ρ 1).toLinearMap) (LinearMap.ker_eq_bot.2 hρ.injective_deriv)

omit [LieGroup J ∞ G] [FiniteDimensional ℝ E] in
/-- **There is exactly one `Λ ∈ ⋀ 𝔤`** that corresponds to `Λ = Σ_{p<q} ω_{pq}` in `⋀ 𝔰𝔭_n`. -/
theorem existsUnique_Lam (hρ : IsSp J n ρ) :
    ∃! Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G),
      map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ n := by
  have h : ∀ p q : Fin n, ∃ w : ExteriorAlgebra ℝ E,
      map (dρ J ρ 1).toLinearMap w = if p < q then omega p q else 0 := fun p q => by
    by_cases hpq : p < q
    · obtain ⟨x, hx⟩ := exists_omega hρ p q
      exact ⟨_, hx.trans (if_pos hpq).symm⟩
    · exact ⟨0, (map_zero _).trans (if_neg hpq).symm⟩
  choose w hw using h
  refine ⟨(∑ p, ∑ q, w p q : ExteriorAlgebra ℝ E), ?_, fun Λ hΛ => map_dρ_injective hρ (hΛ.trans ?_)⟩
  · simp only [map_sum, hw]; rfl
  · simp only [map_sum, hw]; rfl

/-- **Proposition 4.1** of [fothleitner2003]. Let `G` be the Lie group `Sp(2)`, acting smoothly and
transitively from the right on a 4-dimensional manifold `P`, such that the stabiliser of `o` is the
group `Σ` of diagonal matrices; so `P = Σ\Sp(2) = ℍP¹`. Let `Λ` be the volume element of `V₁₂`. Then
`κ = Λ^ℓ - Λ^r` is a quatrisson structure on `Sp(2)`, it descends to exactly one field `ℵ` on `P`,
and `ℵ` is a `Σ`-invariant quatrisson structure. -/
theorem prop_4_1_sp2 [CompleteSpace E] [CompleteSpace V] [J.Boundaryless] [I.Boundaryless]
    {ρ : G →* Mat ℝ 2} (hρ : IsSp J 2 ρ) (hV : Module.finrank ℝ V = 4) {act : P → G → P} {o : P}
    (hone : ∀ p, act p 1 = p) (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2)
    (htr : ∀ p, ∃ h, act o h = p)
    (hq : ∀ f : P → ℝ, ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h => f (act o h)) → ContMDiff I 𝓘(ℝ, ℝ) ∞ f)
    (hstab : ∀ σ : G, act o σ = o ↔ ∃ d : Fin 2 → ℍ[ℝ], ρ σ = diagonal d) :
    ∃ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G),
      map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ 2 ∧
      IsQuatrisson (I := J) (kappaField J Λ) ∧
      ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
        (∀ h, ℵ (act o h) = map (mfderiv J I (act o) h).toLinearMap (kappaField J Λ h)) ∧
        (∀ ℵ' : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p), (∀ h, ℵ' (act o h) =
          map (mfderiv J I (act o) h).toLinearMap (kappaField J Λ h)) → ℵ' = ℵ) ∧
        IsQuatrisson ℵ ∧
        ∀ (σ : G) (d : Fin 2 → ℍ[ℝ]), ρ σ = diagonal d → ∀ p,
          ℵ (act p σ) = map (mfderiv I I (act · σ) p).toLinearMap (ℵ p) := by
  obtain ⟨x, hx⟩ := exists_omega hρ 0 1
  have h1 : map (dρ J ρ 1).toLinearMap (ιMulti ℝ 4 x : ExteriorAlgebra ℝ E) = Lam ℝ 2 :=
    hx.trans (by simp [Lam, Fin.sum_univ_two])
  obtain ⟨h2, ℵ, h3, h4, h5, h6⟩ := prop_4_1_homogeneous hV hone hmul hs htr hq x fun σ hσ => by
    obtain ⟨d, hd⟩ := (hstab σ).1 hσ
    exact kappaField_spheroid hρ h1 hd
  exact ⟨ιMulti ℝ 4 x, h1, h2, ℵ, h3, h4, h5, fun σ d hd => h6 σ ((hstab σ).2 ⟨d, hd⟩)⟩

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ V] [IsManifold I ∞ P] in
/-- **Proposition 5.4** of [fothleitner2003]. Let `G` be the Lie group `Sp(n)`, acting differentiably
and transitively from the right on a manifold `P`, such that the stabiliser of `o` is the group `Σ`
of diagonal matrices; so `P = Σ\Sp(n)`. Then `κ = Λ^ℓ - Λ^r` descends to exactly one field `ℵ` on `P`,
and the action is multiplicative: `ℵ(y·g) = (β_g)_* ℵ(y) + (β_y)_* κ(g)`. -/
theorem prop_5_4_sp (hρ : IsSp J n ρ) {act : P → G → P} (ha : SmoothAction J I Side.right act) {o : P}
    (htr : ∀ p, ∃ h, act o h = p)
    (hstab : ∀ σ : G, act o σ = o ↔ ∃ d : Fin n → ℍ[ℝ], ρ σ = diagonal d)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ n) :
    ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
      (∀ h, ℵ (act o h) = map (mfderiv J I (act o) h).toLinearMap (kappaField J Λ h)) ∧
      (∀ ℵ' : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p), (∀ h, ℵ' (act o h) =
        map (mfderiv J I (act o) h).toLinearMap (kappaField J Λ h)) → ℵ' = ℵ) ∧
      ∀ y g, ℵ (act y g) = map (mfderiv I I (act · g) y).toLinearMap (ℵ y) +
        map (mfderiv J I (act y) g).toLinearMap (kappaField J Λ g) := by
  obtain ⟨ℵ, h1, h2⟩ := existsUnique_descent ha o htr fun σ hσ => by
    obtain ⟨d, hd⟩ := (hstab σ).1 hσ
    exact kappaField_spheroid hρ hΛ hd
  exact ⟨ℵ, h1, h2, isMultiplicative_descent ha o htr h1⟩

end Sp

end FothLeitner2003.QuatrissonAction

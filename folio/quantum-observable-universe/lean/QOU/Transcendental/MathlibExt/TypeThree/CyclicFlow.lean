import QOU.Transcendental.MathlibExt.TypeThree.Defs
import QOU.Transcendental.MathlibExt.TypeThree.StarDensity
import QOU.Transcendental.MathlibExt.BostConnes.KMSStrip

/-!
# The modular flow of a KMS state

Let `σ` be a strongly continuous one-parameter group of a C*-algebra `A`, let `φ` be a `σ`-invariant KMS_β state with
`β > 0`, and `(π, ω)` its cyclic representation. Then `π(A)''` has a modular flow `α` for the vector `ω`, with
`α_t(π(x)) = π(σ_{-βt}(x))` (`exists_modularFlow`).

The unitaries `U_t` with `U_t π(x) ω = π(σ_t(x)) ω` form a strongly continuous one-parameter group
(`exists_unitary_group`), and `α_t` is the conjugation by `U_{-βt}`. The KMS condition passes from `π(A)` to
`π(A)''` because an operator and its adjoint can be approximated at `ω` at the same time (`exists_approx_star`), and
this controls the boundary values uniformly in `t`.
-/

set_option autoImplicit false

namespace TypeThree

open BostConnes Complex Filter Topology
open scoped InnerProductSpace ComplexConjugate

variable {A : Type*} [CStarAlgebra A] {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

/-- The von Neumann algebra `π(A)''`. -/
noncomputable def gen (π : A →⋆ₐ[ℂ] (K →L[ℂ] K)) : VonNeumannAlgebra K where
  toStarSubalgebra := StarSubalgebra.centralizer ℂ
    ((StarSubalgebra.centralizer ℂ (π.range : Set (K →L[ℂ] K)) : StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K))
  centralizer_centralizer' := by
    show Set.centralizer (Set.centralizer ((StarSubalgebra.centralizer ℂ ((StarSubalgebra.centralizer ℂ
      (π.range : Set (K →L[ℂ] K)) : StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K)) :
      StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K))) = ((StarSubalgebra.centralizer ℂ ((StarSubalgebra.centralizer ℂ
      (π.range : Set (K →L[ℂ] K)) : StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K)) :
      StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K))
    rw [StarSubalgebra.coe_centralizer_centralizer, Set.centralizer_centralizer_centralizer]

variable {π : A →⋆ₐ[ℂ] (K →L[ℂ] K)} {ω : K} {σ : ℝ → A →⋆ₐ[ℂ] A} {β : ℝ} {φ : A →L[ℂ] ℂ}

theorem coe_gen : (gen π : Set (K →L[ℂ] K)) = (Set.range π).centralizer.centralizer := by
  show ((StarSubalgebra.centralizer ℂ ((StarSubalgebra.centralizer ℂ (π.range : Set (K →L[ℂ] K)) :
    StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K)) : StarSubalgebra ℂ (K →L[ℂ] K)) : Set (K →L[ℂ] K)) = _
  rw [StarSubalgebra.coe_centralizer_centralizer, StarMemClass.star_coe_eq, Set.union_self]; rfl

theorem mem_gen {X : K →L[ℂ] K} : X ∈ gen π ↔ ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → X * Y = Y * X := by
  rw [← SetLike.mem_coe, coe_gen]
  constructor
  · intro h Y hY
    exact (h Y (by rintro _ ⟨a, rfl⟩; exact hY a)).symm
  · intro h Y hY
    exact (h Y fun a => hY _ ⟨a, rfl⟩).symm

theorem map_mem_gen (a : A) : π a ∈ gen π := mem_gen.2 fun _ hY => hY a

/-- `π`, with values in `π(A)''`. -/
noncomputable def toGen (π : A →⋆ₐ[ℂ] (K →L[ℂ] K)) (a : A) : Alg (gen π) := ⟨π a, map_mem_gen a⟩

/-- **The unitary group of an invariant state.** -/
theorem exists_unitary_group (h0 : ∀ x, σ 0 x = x) (hadd : ∀ s t x, σ (s + t) x = σ s (σ t x))
    (hcont : ∀ x, Continuous fun t => σ t x) (hc : Continuous π) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ)
    (hd : Dense (Set.range fun x => π x ω)) (hinv : ∀ t x, φ (σ t x) = φ x) :
    ∃ U : ℝ → K ≃ₗᵢ[ℂ] K, (∀ t, U t ω = ω) ∧ (∀ t x v, U t (π x v) = π (σ t x) (U t v)) ∧
      (∀ s t v, U (s + t) v = U s (U t v)) ∧ (∀ v, U 0 v = v) ∧ ∀ v, Continuous fun t => U t v := by
  have h1 : ∀ t, ∃ V : K ≃ₗᵢ[ℂ] K, V ω = ω ∧ ∀ x v, V (π x v) = π (σ t x) (V v) := fun t => by
    have hs : Dense (Set.range fun x => (π.comp (σ t)) x ω) := by
      refine hd.mono ?_
      rintro _ ⟨x, rfl⟩
      refine ⟨σ (-t) x, ?_⟩
      show π (σ t (σ (-t) x)) ω = π x ω
      rw [← hadd, add_neg_cancel, h0]
    exact exists_unitary_of_cyclic hd hs fun x => by
      rw [← hω]
      exact (hinv t x).symm.trans (hω _)
  choose U hU1 hU2 using h1
  have hU3 : ∀ t x, U t (π x ω) = π (σ t x) ω := fun t x => by rw [hU2, hU1]
  have hext : ∀ {f g : K → K}, Continuous f → Continuous g → (∀ x, f (π x ω) = g (π x ω)) → ∀ v, f v = g v :=
    fun hf hg h v => congrFun (Continuous.ext_on hd hf hg (by rintro _ ⟨x, rfl⟩; exact h x)) v
  refine ⟨U, hU1, hU2, fun s t => ?_, ?_, fun v => ?_⟩
  · exact hext (U (s + t)).continuous ((U s).continuous.comp (U t).continuous) fun x => by
      show _ = U s (U t (π x ω))
      rw [hU3, hU3, hU3, hadd]
  · exact hext (U 0).continuous continuous_id fun x => by rw [hU3, h0]
  · have h5 : closure (Set.range fun x => π x ω) ⊆ {v | Continuous fun t => U t v} := by
      refine closure_minimal ?_ ?_
      · rintro _ ⟨x, rfl⟩
        simp only [Set.mem_setOf_eq, hU3]
        exact (ContinuousLinearMap.apply ℂ K ω).continuous.comp (hc.comp (hcont x))
      refine isClosed_of_closure_subset fun y hy => ?_
      refine continuous_of_uniform_approx_of_continuous fun u hu => ?_
      obtain ⟨ε, hε, hu'⟩ := Metric.mem_uniformity_dist.1 hu
      obtain ⟨w, hw, hwy⟩ := Metric.mem_closure_iff.1 hy ε hε
      exact ⟨_, hw, fun t => hu' (by rw [(U t).dist_map]; exact hwy)⟩
    exact h5 (hd v)

section unitary

variable {M : VonNeumannAlgebra K}

/-- `V X V⁻¹`. -/
noncomputable def conjOp (V : K ≃ₗᵢ[ℂ] K) (X : K →L[ℂ] K) : K →L[ℂ] K :=
  (V.toContinuousLinearEquiv : K →L[ℂ] K).comp (X.comp (V.symm.toContinuousLinearEquiv : K →L[ℂ] K))

omit [CompleteSpace K] in
theorem conjOp_apply (V : K ≃ₗᵢ[ℂ] K) (X : K →L[ℂ] K) (v : K) : conjOp V X v = V (X (V.symm v)) := rfl

/-- Conjugation by a unitary that preserves `M`. -/
noncomputable def conjAlg (V : K ≃ₗᵢ[ℂ] K) (hV : ∀ X ∈ M, conjOp V X ∈ M) : Alg M →⋆ₐ[ℂ] Alg M where
  toFun X := ⟨conjOp V X, hV _ X.2⟩
  map_one' := Subtype.ext (ContinuousLinearMap.ext fun v => V.apply_symm_apply v)
  map_mul' X Y := Subtype.ext (ContinuousLinearMap.ext fun v => by
    show V ((X : K →L[ℂ] K) ((Y : K →L[ℂ] K) (V.symm v))) =
      V ((X : K →L[ℂ] K) (V.symm (V ((Y : K →L[ℂ] K) (V.symm v)))))
    rw [V.symm_apply_apply])
  map_zero' := Subtype.ext (ContinuousLinearMap.ext fun v => V.map_zero)
  map_add' X Y := Subtype.ext (ContinuousLinearMap.ext fun v => V.map_add _ _)
  commutes' c := Subtype.ext (ContinuousLinearMap.ext fun v => by
    show V (c • V.symm v) = c • v
    rw [map_smul, V.apply_symm_apply])
  map_star' X := Subtype.ext (by
    show conjOp V (star (X : K →L[ℂ] K)) = star (conjOp V X)
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.star_eq_adjoint,
      ContinuousLinearMap.eq_adjoint_iff]
    intro x y
    rw [conjOp_apply, conjOp_apply, LinearIsometryEquiv.inner_map_eq_flip,
      ContinuousLinearMap.adjoint_inner_left, LinearIsometryEquiv.inner_map_eq_flip, V.symm_symm])

end unitary

/-- A unitary that moves `π(x)` to `π(s x)` for a surjective `s` preserves `π(A)''`. -/
theorem conjOp_mem_gen (V : K ≃ₗᵢ[ℂ] K) {s : A → A} (hV : ∀ x v, V (π x v) = π (s x) (V v)) {X : K →L[ℂ] K}
    (hX : X ∈ gen π) : conjOp V X ∈ gen π := by
  refine mem_gen.2 fun Y hY => ?_
  have h1 := mem_gen.1 hX (conjOp V.symm Y) fun a => ContinuousLinearMap.ext fun v => by
    show π a (V.symm (Y (V v))) = V.symm (Y (V (π a v)))
    apply V.injective
    rw [hV, V.apply_symm_apply, V.apply_symm_apply, hV]
    exact DFunLike.congr_fun (hY (s a)) (V v)
  refine ContinuousLinearMap.ext fun v => ?_
  have h2 : X (V.symm (Y (V (V.symm v)))) = V.symm (Y (V (X (V.symm v)))) := DFunLike.congr_fun h1 (V.symm v)
  show V (X (V.symm (Y v))) = Y (V (X (V.symm v)))
  rw [V.apply_symm_apply] at h2
  rw [h2, V.apply_symm_apply]

/-- A strip function for the inverse temperature `β`, in the time `-βt`, with the boundary values exchanged. -/
theorem Joins.rescale {p q : ℝ → ℂ} {F : ℂ → ℂ} (hβ : 0 < β) (hF : Joins β p q F) :
    Joins 1 (fun t => q (-(β * t))) (fun t => p (-(β * t))) fun z => F (-(β * z) + β * I) where
  cont := hF.cont.comp (by fun_prop) fun z hz => by
    have h1 : (-(β * z) + β * I : ℂ).im = β * (1 - z.im) := by simp; ring
    show (-(β * z) + β * I : ℂ).im ∈ Set.Icc 0 β
    rw [h1]
    exact ⟨mul_nonneg hβ.le (by linarith [hz.2]), by nlinarith [hz.1]⟩
  diff := hF.diff.comp (by fun_prop) fun z hz => by
    have h1 : (-(β * z) + β * I : ℂ).im = β * (1 - z.im) := by simp; ring
    show (-(β * z) + β * I : ℂ).im ∈ Set.Ioo 0 β
    rw [h1]
    exact ⟨mul_pos hβ (by linarith [hz.2]), by nlinarith [hz.1]⟩
  bdd := by
    obtain ⟨C, hC⟩ := hF.bdd
    refine ⟨C, fun z hz => hC _ ?_⟩
    have h1 : (-(β * z) + β * I : ℂ).im = β * (1 - z.im) := by simp; ring
    show (-(β * z) + β * I : ℂ).im ∈ Set.Icc 0 β
    rw [h1]
    exact ⟨mul_nonneg hβ.le (by linarith [hz.2]), by nlinarith [hz.1]⟩
  bot t := by
    rw [← hF.top]; push_cast; rfl
  top t := by
    rw [← hF.bot]; congr 1; push_cast; ring

/-- **The modular flow of a KMS state.** -/
theorem exists_modularFlow (hβ : 0 < β) (h0 : ∀ x, σ 0 x = x) (hadd : ∀ s t x, σ (s + t) x = σ s (σ t x))
    (hcont : ∀ x, Continuous fun t => σ t x) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ)
    (hd : Dense (Set.range fun x => π x ω)) (hinv : ∀ t x, φ (σ t x) = φ x) (hk : IsKMSFor σ β φ) :
    ∃ α, IsModularFlow (gen π) ω α ∧ ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x) := by
  have hc : Continuous π := AddMonoidHomClass.continuous_of_bound π 1 fun y => by
    rw [one_mul]; exact NonUnitalStarAlgHom.norm_apply_le π y
  obtain ⟨U, u1, u2, u3, u4, u5⟩ := exists_unitary_group h0 hadd hcont hc hω hd hinv
  have hsymm : ∀ t v, (U t).symm v = U (-t) v := fun t v => by
    apply (U t).injective
    rw [(U t).apply_symm_apply, ← u3, add_neg_cancel, u4]
  have hsω : ∀ t, (U t).symm ω = ω := fun t => by rw [hsymm, u1]
  let α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π) := fun t =>
    conjAlg (U (-(β * t))) fun X hX => conjOp_mem_gen _ (u2 _) hX
  have hα : ∀ t (X : Alg (gen π)) v, (α t X : K →L[ℂ] K) v = U (-(β * t)) ((X : K →L[ℂ] K) (U (β * t) v)) :=
    fun t X v => by
      show U (-(β * t)) ((X : K →L[ℂ] K) ((U (-(β * t))).symm v)) = _
      rw [hsymm, neg_neg]
  have hαω : ∀ t (X : Alg (gen π)), (α t X : K →L[ℂ] K) ω = U (-(β * t)) ((X : K →L[ℂ] K) ω) := fun t X => by
    rw [hα, u1]
  refine ⟨α, ⟨fun X => ?_, fun s t X => ?_, fun X u v => ?_, fun t X => ?_, fun X Y => ?_⟩, fun t x => ?_⟩
  · refine Subtype.ext (ContinuousLinearMap.ext fun v => ?_)
    rw [hα, mul_zero, neg_zero, u4, u4]
  · refine Subtype.ext (ContinuousLinearMap.ext fun v => ?_)
    rw [hα, hα, hα, ← u3, ← u3]
    congr 2
    · ring_nf
    · congr 2; ring
  · have h1 : ∀ t, ⟪u, (α t X : K →L[ℂ] K) v⟫_ℂ = ⟪U (β * t) u, (X : K →L[ℂ] K) (U (β * t) v)⟫_ℂ := fun t => by
      rw [hα, ← (U (β * t)).inner_map_map u, ← u3, add_neg_cancel, u4]
    simp only [h1]
    have h2 : Continuous fun t : ℝ => β * t := by fun_prop
    exact ((u5 u).comp h2).inner ((X : K →L[ℂ] K).continuous.comp ((u5 v).comp h2))
  · rw [hαω, ← (U (β * t)).inner_map_map ω, ← u3, add_neg_cancel, u4, u1]
  · -- the KMS condition
    have hg : ∀ Z : Alg (gen π), ∀ n : ℕ, ∃ a, ‖(Z : K →L[ℂ] K) ω - π a ω‖ < 1 / ((n : ℝ) + 1) ∧
        ‖star (Z : K →L[ℂ] K) ω - star (π a) ω‖ < 1 / ((n : ℝ) + 1) := fun Z n =>
      exists_approx_star π (mem_gen.1 Z.2) ω (by positivity)
    choose a ha ha' using hg
    have hJ : ∀ n, ∃ F, Joins 1 (fun t => ⟪ω, π (σ (-(β * t)) (a X n) * a Y n) ω⟫_ℂ)
        (fun t => ⟪ω, π (a Y n * σ (-(β * t)) (a X n)) ω⟫_ℂ) F := fun n => by
      obtain ⟨F, hF⟩ := hk (a Y n) (a X n)
      have h1 := Joins.rescale hβ hF
      simp only [hω] at h1
      exact ⟨_, h1⟩
    choose Φ hΦ using hJ
    have hadj : ∀ (Z : K →L[ℂ] K) (v w : K), ⟪v, Z w⟫_ℂ = ⟪star Z v, w⟫_ℂ := fun Z v w => by
      rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left]
    -- the boundary values, for operators
    have hp : ∀ t (Z W : Alg (gen π)), ⟪ω, ((α t Z * W : Alg (gen π)) : K →L[ℂ] K) ω⟫_ℂ =
        ⟪star (Z : K →L[ℂ] K) ω, U (β * t) ((W : K →L[ℂ] K) ω)⟫_ℂ := fun t Z W => by
      show ⟪ω, (α t Z : K →L[ℂ] K) ((W : K →L[ℂ] K) ω)⟫_ℂ = _
      rw [hα, ← (U (β * t)).inner_map_map ω, ← u3, add_neg_cancel, u4, u1, hadj]
    have hq : ∀ t (Z W : Alg (gen π)), ⟪ω, ((W * α t Z : Alg (gen π)) : K →L[ℂ] K) ω⟫_ℂ =
        ⟪star (W : K →L[ℂ] K) ω, U (-(β * t)) ((Z : K →L[ℂ] K) ω)⟫_ℂ := fun t Z W => by
      show ⟪ω, (W : K →L[ℂ] K) ((α t Z : K →L[ℂ] K) ω)⟫_ℂ = _
      rw [hαω, hadj]
    have hπ : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x) := fun t x =>
      Subtype.ext (ContinuousLinearMap.ext fun v => by
        rw [hα]
        show U (-(β * t)) (π x (U (β * t) v)) = π _ v
        rw [u2, ← u3, neg_add_cancel, u4])
    -- the error
    have herr : ∀ (Z W : Alg (gen π)) (n : ℕ) (r : ℝ),
        ‖⟪star (π (a Z n)) ω, U r (π (a W n) ω)⟫_ℂ -
          ⟪star (Z : K →L[ℂ] K) ω, U r ((W : K →L[ℂ] K) ω)⟫_ℂ‖ ≤
          1 / ((n : ℝ) + 1) * (‖(W : K →L[ℂ] K) ω‖ + 1) + ‖star (Z : K →L[ℂ] K) ω‖ * (1 / ((n : ℝ) + 1)) :=
      fun Z W n r => by
        have e1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 := by
          rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
        have e2 : ⟪star (π (a Z n)) ω, U r (π (a W n) ω)⟫_ℂ - ⟪star (Z : K →L[ℂ] K) ω, U r ((W : K →L[ℂ] K) ω)⟫_ℂ =
            -⟪star (Z : K →L[ℂ] K) ω - star (π (a Z n)) ω, U r (π (a W n) ω)⟫_ℂ -
              ⟪star (Z : K →L[ℂ] K) ω, U r ((W : K →L[ℂ] K) ω - π (a W n) ω)⟫_ℂ := by
          rw [map_sub, inner_sub_left, inner_sub_right]; ring
        have e3 : ‖π (a W n) ω‖ ≤ ‖(W : K →L[ℂ] K) ω‖ + 1 := by
          have : π (a W n) ω = (W : K →L[ℂ] K) ω - ((W : K →L[ℂ] K) ω - π (a W n) ω) := by abel
          rw [this]
          exact (norm_sub_le _ _).trans (add_le_add_right ((ha W n).le.trans e1) _)
        rw [e2]
        refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
        · rw [norm_neg]
          refine (norm_inner_le_norm _ _).trans ?_
          rw [(U r).norm_map]
          exact mul_le_mul (ha' Z n).le e3 (norm_nonneg _) (by positivity)
        · refine (norm_inner_le_norm _ _).trans ?_
          rw [(U r).norm_map]
          exact mul_le_mul_of_nonneg_left (ha W n).le (norm_nonneg _)
    have hlim : ∀ Z W : Alg (gen π), Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1) * (‖(W : K →L[ℂ] K) ω‖ + 1) +
        ‖star (Z : K →L[ℂ] K) ω‖ * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := fun Z W => by
      have : Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
      simpa using (this.mul_const (‖(W : K →L[ℂ] K) ω‖ + 1)).add (this.const_mul ‖star (Z : K →L[ℂ] K) ω‖)
    have hsum := (hlim X Y).add (hlim Y X)
    rw [add_zero] at hsum
    refine exists_joins_of_tendsto hΦ zero_le_one hsum (fun n t => ?_) fun n t => ?_
    · have e1 : ⟪ω, π (σ (-(β * t)) (a X n) * a Y n) ω⟫_ℂ =
          ⟪ω, ((α t (toGen π (a X n)) * toGen π (a Y n) : Alg (gen π)) : K →L[ℂ] K) ω⟫_ℂ := by
        rw [hπ, map_mul]; rfl
      rw [e1, hp, hp]
      exact (herr X Y n _).trans (le_add_of_nonneg_right (by positivity))
    · have e1 : ⟪ω, π (a Y n * σ (-(β * t)) (a X n)) ω⟫_ℂ =
          ⟪ω, ((toGen π (a Y n) * α t (toGen π (a X n)) : Alg (gen π)) : K →L[ℂ] K) ω⟫_ℂ := by
        rw [hπ, map_mul]; rfl
      rw [e1, hq, hq]
      exact (herr Y X n _).trans (le_add_of_nonneg_left (by positivity))
  · refine Subtype.ext (ContinuousLinearMap.ext fun v => ?_)
    rw [hα]
    show U (-(β * t)) (π x (U (β * t) v)) = π _ v
    rw [u2, ← u3, neg_add_cancel, u4]

end TypeThree

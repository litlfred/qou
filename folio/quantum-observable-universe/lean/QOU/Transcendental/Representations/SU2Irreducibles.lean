import MathlibExt.SL2ClebschGordan
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The irreducible representations of `SU(2)` are the `V(n)`

`exists_iso_repV`: let `G` be a compact group with a continuous injective homomorphism onto the
unitary elements of `SL₂(ℂ)`, so `G` is `SU(2)`. Every finite-dimensional irreducible continuous
complex representation of `G` is isomorphic to exactly one of the `V(n)`, the binary forms of
degree `n`.

The proof does not pass through the Lie algebra. The matrix coefficients of the `V(n)` span a
subalgebra of `C(G)`, by Clebsch–Gordan; it is closed under complex conjugation and separates the
points, so it is dense by Stone–Weierstrass (`dense_coeffs`). If `W` is irreducible and is no
`V(n)`, then averaging a linear map `V(n) → W` over `G` gives a map of representations, which is
`0`. So the matrix coefficients of `W` are orthogonal to those of all `V(n)`, hence to all of
`C(G)`, hence to themselves, and `W = 0`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)

/-- `q` identifies `G` with the unitary elements of `SL₂(ℂ)`, that is with `SU(2)`. -/
structure IsSU2 : Prop where
  mem : ∀ x, q x ∈ SL2.unitary ℂ
  surj : ∀ g ∈ SL2.unitary ℂ, ∃ x, q x = g
  inj : Function.Injective q
  cont_a : Continuous fun x => (q x).a
  cont_b : Continuous fun x => (q x).b

variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

lemma cont_d : Continuous fun x => (q x).d := by
  have : (fun x => (q x).d) = fun x => star (q x).a := funext fun x => (h.mem x).1
  rw [this]; exact continuous_star.comp h.cont_a

lemma cont_c : Continuous fun x => (q x).c := by
  have : (fun x => (q x).c) = fun x => -star (q x).b := funext fun x => (h.mem x).2
  rw [this]; exact (continuous_star.comp h.cont_b).neg

/-- `V(n)` is a continuous representation. -/
lemma cont_repV (n : ℕ) (v : Fin (n + 1) → ℂ) : Continuous fun x => repV n (q x) v := by
  have he := LinearMap.isClosedEmbedding_of_injective (f := form (K := ℂ) n)
    (LinearMap.ker_eq_bot.2 (form_injective n))
  rw [he.isEmbedding.continuous_iff]
  refine continuous_pi fun z => ?_
  have : (fun x => (form n ∘ fun x => repV n (q x) v) x z) = fun x =>
      ∑ i : Fin (n + 1), v i * ((n.choose i : ℂ) *
        (((q x).a * z.1 + (q x).c * z.2) ^ (n - i.val) *
          ((q x).b * z.1 + (q x).d * z.2) ^ i.val)) := by
    funext x
    rw [Function.comp_apply, form_repV, subst_apply, form_apply]
  rw [this]
  have ha := h.cont_a; have hb := h.cont_b; have hc := h.cont_c; have hd := h.cont_d
  fun_prop

/-- The matrix coefficient `x ↦ λ(x v)` of `V(n)`. -/
noncomputable def coeff (n : ℕ) (l : Module.Dual ℂ (Fin (n + 1) → ℂ)) (v : Fin (n + 1) → ℂ) : C(G, ℂ) :=
  ⟨fun x => l (repV n (q x) v), l.continuous_of_finiteDimensional.comp (h.cont_repV n v)⟩

/-- The span of the matrix coefficients of all `V(n)`. -/
noncomputable def coeffs : Submodule ℂ C(G, ℂ) :=
  Submodule.span ℂ {F | ∃ n l v, F = h.coeff n l v}

lemma coeff_mem (n l v) : h.coeff n l v ∈ h.coeffs := Submodule.subset_span ⟨n, l, v, rfl⟩

/-- A product of matrix coefficients is a sum of matrix coefficients: Clebsch–Gordan. -/
lemma coeff_mul_mem (m n l l' v v') : h.coeff m l v * h.coeff n l' v' ∈ h.coeffs := by
  obtain ⟨Φ, hΦ⟩ := (clebsch_gordan (K := ℂ) m n).1
  set L : Module.Dual ℂ ((Fin (m + 1) → ℂ) ⊗[ℂ] (Fin (n + 1) → ℂ)) :=
    LinearMap.mul' ℂ ℂ ∘ₗ TensorProduct.map l l' with hL
  set y := Φ.symm (v ⊗ₜ v') with hy
  have : h.coeff m l v * h.coeff n l' v' = ∑ k : Fin (min m n + 1),
      h.coeff (m + n - 2 * k.val) 
        (L ∘ₗ Φ.toLinearMap ∘ₗ
          LinearMap.single ℂ (fun k : Fin (min m n + 1) => Fin (m + n - 2 * k.val + 1) → ℂ) k) (y k) := by
    ext x
    have h1 : L ((repV m).tprod (repV n) (q x) (v ⊗ₜ v')) =
        l (repV m (q x) v) * l' (repV n (q x) v') := by simp [hL]
    have h2 : (v ⊗ₜ[ℂ] v') = Φ y := (Φ.apply_symm_apply _).symm
    rw [ContinuousMap.mul_apply, ContinuousMap.sum_apply]
    change l _ * l' _ = _
    rw [← h1, h2, ← hΦ]
    change (L ∘ₗ Φ.toLinearMap) _ = _
    rw [← Finset.univ_sum_single (Integrates.repPi _ (q x) y), map_sum]
    rfl
  rw [this]
  exact Submodule.sum_mem _ fun k _ => h.coeff_mem _ _ _

lemma mul_mem {F F' : C(G, ℂ)} (hF : F ∈ h.coeffs) (hF' : F' ∈ h.coeffs) : F * F' ∈ h.coeffs := by
  induction hF using Submodule.span_induction with
  | mem F hF =>
    obtain ⟨m, l, v, rfl⟩ := hF
    induction hF' using Submodule.span_induction with
    | mem F' hF' => obtain ⟨n, l', v', rfl⟩ := hF'; exact h.coeff_mul_mem _ _ _ _ _ _
    | zero => rw [mul_zero]; exact zero_mem _
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha
  | zero => rw [zero_mul]; exact zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ ha

/-- The algebra of matrix coefficients. -/
noncomputable def alg : Subalgebra ℂ C(G, ℂ) :=
  h.coeffs.toSubalgebra (by
    have : (1 : C(G, ℂ)) = h.coeff 0 (LinearMap.proj 0) (vn ℂ 0 0) := by
      ext x
      change (1 : ℂ) = repV 0 (q x) (vn ℂ 0 0) 0
      rw [repV_vn_zero]; simp
    rw [this]; exact h.coeff_mem _ _ _) fun _ _ => h.mul_mem

/-- The entry `a`, as a continuous function. -/
def fa : C(G, ℂ) := ⟨fun x => (q x).a, h.cont_a⟩
/-- The entry `b`, as a continuous function. -/
def fb : C(G, ℂ) := ⟨fun x => (q x).b, h.cont_b⟩

lemma generators_mem : h.fa ∈ h.alg ∧ h.fb ∈ h.alg ∧ star h.fa ∈ h.alg ∧ star h.fb ∈ h.alg := by
  have e0 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 0) 0 = g.a := fun g => by rw [repV_vn_zero]; simp
  have e1 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 0) 1 = g.c := fun g => by rw [repV_vn_zero]; simp
  have e3 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 1) 1 = g.d := fun g => by
    have := congrFun (form_repV 1 g (vn ℂ 1 1)) (0, 1)
    rw [subst_apply, form_vn, form_apply] at this
    simpa [Fin.sum_univ_two] using this
  have e2 : ∀ g : SL2 ℂ, repV 1 g (vn ℂ 1 1) 0 = g.b := fun g => by
    rw [repV_zero, form_vn]; simp
  have ma : h.fa ∈ h.alg := by
    have : h.fa = h.coeff 1 (LinearMap.proj 0) (vn ℂ 1 0) := by ext x; exact (e0 _).symm
    rw [this]; exact h.coeff_mem _ _ _
  have mb : h.fb ∈ h.alg := by
    have : h.fb = h.coeff 1 (LinearMap.proj 0) (vn ℂ 1 1) := by ext x; exact (e2 _).symm
    rw [this]; exact h.coeff_mem _ _ _
  have mc : star h.fb ∈ h.alg := by
    have : star h.fb = h.coeff 1 (-LinearMap.proj 1) (vn ℂ 1 0) := by
      ext x
      change star (q x).b = -(repV 1 (q x) (vn ℂ 1 0) 1)
      rw [e1, (h.mem x).2, neg_neg]
    rw [this]; exact h.coeff_mem _ _ _
  have md : star h.fa ∈ h.alg := by
    have : star h.fa = h.coeff 1 (LinearMap.proj 1) (vn ℂ 1 1) := by
      ext x
      change star (q x).a = repV 1 (q x) (vn ℂ 1 1) 1
      rw [e3, (h.mem x).1]
    rw [this]; exact h.coeff_mem _ _ _
  exact ⟨ma, mb, md, mc⟩

/-- **The matrix coefficients of the `V(n)` are dense in `C(G)`** (Stone–Weierstrass). -/
theorem dense_coeffs [CompactSpace G] : Dense (h.coeffs : Set C(G, ℂ)) := by
  set A : StarSubalgebra ℂ C(G, ℂ) := StarAlgebra.adjoin ℂ {h.fa, h.fb} with hA
  have hle : (A : Set C(G, ℂ)) ⊆ h.coeffs := by
    have : A.toSubalgebra ≤ h.alg := by
      rw [hA, StarAlgebra.adjoin_toSubalgebra, Algebra.adjoin_le_iff]
      obtain ⟨ma, mb, md, mc⟩ := h.generators_mem
      rintro F (hF | hF)
      · rcases hF with rfl | rfl
        exacts [ma, mb]
      · rcases hF with hF | hF
        · rw [← star_star F, hF]; exact md
        · rw [← star_star F, Set.mem_singleton_iff.1 hF]; exact mc
    exact this
  refine Dense.mono hle ?_
  have hsep : A.SeparatesPoints := by
    intro x y hxy
    by_contra hne
    push_neg at hne
    have ea : (q x).a = (q y).a :=
      hne _ ⟨h.fa, StarAlgebra.subset_adjoin ℂ _ (Set.mem_insert _ _), rfl⟩
    have eb : (q x).b = (q y).b :=
      hne _ ⟨h.fb, StarAlgebra.subset_adjoin ℂ _ (Set.mem_insert_of_mem _ rfl), rfl⟩
    refine hxy (h.inj (SL2.ext ea eb ?_ ?_))
    · rw [(h.mem x).2, (h.mem y).2, eb]
    · rw [(h.mem x).1, (h.mem y).1, ea]
  have := ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints A hsep
  rw [dense_iff_closure_eq, ← StarSubalgebra.topologicalClosure_coe, this]
  rfl

/-- A subspace of `V(n)` stable under `G` is `0` or everything. -/
theorem eq_bot_or_top {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ x, ∀ v ∈ p, repV n (q x) v ∈ p) : p = ⊥ ∨ p = ⊤ := by
  have hω := Complex.isPrimitiveRoot_exp (2 * n + 2) (by omega)
  refine eq_bot_or_top_of_unitary_stable (ω := Complex.exp (2 * Real.pi * Complex.I / (2 * n + 2 : ℕ)))
    ?_ hω p fun g hg v hv => ?_
  · have : ‖Complex.exp (2 * Real.pi * Complex.I / (2 * n + 2 : ℕ))‖ = 1 :=
      hω.norm'_eq_one (by omega)
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, this]; simp
  · obtain ⟨x, rfl⟩ := h.surj g hg
    exact hp x v hv

section Main

variable [IsTopologicalGroup G] [CompactSpace G]
  {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ G W)

/-- **Averaging.** If the only map of representations `V(n) → W` is `0`, for every `n`, then
`W = 0`. -/
theorem exists_intertwiner [Nontrivial W]
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun x => φ (π x w)) :
    ∃ n, ∃ T : (Fin (n + 1) → ℂ) →ₗ[ℂ] W, T ≠ 0 ∧ ∀ x v, T (repV n (q x) v) = π x (T v) := by
  by_contra hno
  push_neg at hno
  letI : MeasurableSpace G := borel G
  haveI : BorelSpace G := ⟨rfl⟩
  set μ : Measure G := Measure.haar
  have hint : ∀ {F : G → ℂ}, Continuous F → Integrable F μ := fun hF =>
    hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  obtain ⟨w, hw⟩ := exists_ne (0 : W)
  -- the averaged operator
  have orth : ∀ (n : ℕ) (l : Module.Dual ℂ (Fin (n + 1) → ℂ)) (v : Fin (n + 1) → ℂ)
      (φ : Module.Dual ℂ W), ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ = 0 := by
    intro n l v φ
    have hc : ∀ (v : Fin (n + 1) → ℂ) (φ : Module.Dual ℂ W),
        Continuous fun x => l (repV n (q x⁻¹) v) * φ (π x w) := fun v φ =>
      ((h.coeff n l v).continuous.comp continuous_inv).mul (hπ φ w)
    let I : (Fin (n + 1) → ℂ) →ₗ[ℂ] Module.Dual ℂ W →ₗ[ℂ] ℂ :=
      LinearMap.mk₂ ℂ (fun v φ => ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ)
        (fun v v' φ => by
          beta_reduce
          rw [← integral_add (hint (hc v φ)) (hint (hc v' φ))]
          simp only [map_add, add_mul])
        (fun c v φ => by
          rw [smul_eq_mul, ← integral_const_mul]; simp only [map_smul, smul_eq_mul, mul_assoc])
        (fun v φ φ' => by
          beta_reduce
          rw [← integral_add (hint (hc v φ)) (hint (hc v φ'))]
          simp only [LinearMap.add_apply, mul_add])
        (fun c v φ => by
          rw [smul_eq_mul, ← integral_const_mul]
          simp only [LinearMap.smul_apply, smul_eq_mul, mul_left_comm])
    let S : (Fin (n + 1) → ℂ) →ₗ[ℂ] W := (Module.evalEquiv ℂ W).symm.toLinearMap ∘ₗ I
    have hS : ∀ v (φ : Module.Dual ℂ W), φ (S v) = ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ := by
      intro v φ
      change φ ((Module.evalEquiv ℂ W).symm (I v)) = I v φ
      rw [Module.apply_evalEquiv_symm_apply]
    have hSeq : ∀ y v, S (repV n (q y) v) = π y (S v) := by
      intro y v
      rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
      intro φ
      rw [map_sub, sub_eq_zero, hS]
      have h1 : φ (π y (S v)) = (φ ∘ₗ π y) (S v) := rfl
      rw [h1, hS, ← integral_mul_left_eq_self _ y]
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      have h2 : repV n (q (y * x)⁻¹) (repV n (q y) v) = repV n (q x⁻¹) v := by
        rw [← Module.End.mul_apply, ← map_mul, ← map_mul]; simp
      simp only [h2, map_mul, Module.End.mul_apply, LinearMap.comp_apply]
    have hS0 : S = 0 := by
      by_contra hne
      obtain ⟨x, v, hxv⟩ := hno n S hne
      exact hxv (hSeq x v)
    rw [← hS, hS0, LinearMap.zero_apply, map_zero]
  obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual ℂ W, φ w ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hw ((Module.forall_dual_apply_eq_zero_iff ℂ w).1 hall)
  have hf : Continuous fun x => φ (π x w) := hπ φ w
  let L : C(G, ℂ) →ₗ[ℂ] ℂ :=
    { toFun := fun c => ∫ x, c x⁻¹ * φ (π x w) ∂μ
      map_add' := fun c c' => by
        have hi : ∀ c : C(G, ℂ), Integrable (fun x => c x⁻¹ * φ (π x w)) μ := fun c =>
          hint ((c.continuous.comp continuous_inv).mul hf)
        rw [← integral_add (hi c) (hi c')]
        simp only [ContinuousMap.add_apply, add_mul]
      map_smul' := fun r c => by
        rw [RingHom.id_apply, smul_eq_mul, ← integral_const_mul]
        simp only [ContinuousMap.smul_apply, smul_eq_mul, mul_assoc] }
  have hLc : Continuous L := by
    refine (L.mkContinuous (∫ x, ‖φ (π x w)‖ ∂μ) fun c => ?_).continuous
    refine (norm_integral_le_integral_norm _).trans ?_
    rw [mul_comm, ← integral_const_mul]
    refine integral_mono (hint ((c.continuous.comp continuous_inv).mul hf)).norm
      ((hint hf).norm.const_mul _) fun x => ?_
    beta_reduce
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right (c.norm_coe_le_norm _) (norm_nonneg _)
  have hL0 : ∀ c, L c = 0 := by
    have hcl : IsClosed {c | L c = 0} := isClosed_eq hLc continuous_const
    have hsub : (h.coeffs : Set C(G, ℂ)) ⊆ {c | L c = 0} := by
      have : h.coeffs ≤ LinearMap.ker L := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨n, l, v, rfl⟩
        exact orth n l v φ
      exact this
    intro c
    have := hcl.closure_subset_iff.2 hsub
    rw [h.dense_coeffs.closure_eq] at this
    exact this (Set.mem_univ c)
  have h0 := hL0 ⟨fun x => star (φ (π x⁻¹ w)), continuous_star.comp (hf.comp continuous_inv)⟩
  have h1 : ∫ x, ‖φ (π x w)‖ ^ 2 ∂μ = 0 := by
    have : ((∫ x, ‖φ (π x w)‖ ^ 2 ∂μ : ℝ) : ℂ) = 0 := by
      refine (integral_ofReal (𝕜 := ℂ)).symm.trans (Eq.trans ?_ h0)
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      change _ = star (φ (π x⁻¹⁻¹ w)) * φ (π x w)
      rw [inv_inv, Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]; rfl
    exact_mod_cast this
  have hcn : Continuous fun x => ‖φ (π x w)‖ ^ 2 := hf.norm.pow 2
  have h2 := (integral_eq_zero_iff_of_nonneg (fun x => by positivity)
    (hcn.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).1 h1
  have h3 := congrFun ((hcn.ae_eq_iff_eq μ continuous_const).1 h2) 1
  simp only [map_one, Module.End.one_apply] at h3
  exact hφ (norm_eq_zero.1 (pow_eq_zero_iff (two_ne_zero)|>.1 h3))

/-- **The irreducible representations of `SU(2)`.** Every finite-dimensional irreducible continuous
complex representation of `SU(2)` is isomorphic to `V(n)` for exactly one `n`. The dimension of
`V(n)` is `n + 1`, so `n + 1 = dim W`. -/
theorem exists_iso_repV [Nontrivial W]
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun x => φ (π x w))
    (hirr : ∀ p : Submodule ℂ W, (∀ x, ∀ w ∈ p, π x w ∈ p) → p = ⊥ ∨ p = ⊤) :
    ∃! n, ∃ T : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] W, ∀ x v, T (repV n (q x) v) = π x (T v) := by
  obtain ⟨n, T, hT, hTe⟩ := h.exists_intertwiner π hπ
  have hker : LinearMap.ker T = ⊥ := (h.eq_bot_or_top _ fun x v hv => by
    rw [LinearMap.mem_ker] at hv ⊢; rw [hTe, hv, map_zero]).resolve_right fun e =>
      hT (LinearMap.ker_eq_top.1 e)
  have hran : LinearMap.range T = ⊤ := (hirr _ fun x w hw => by
    obtain ⟨v, rfl⟩ := hw; exact ⟨_, hTe x v⟩).resolve_left fun e =>
      hT (LinearMap.range_eq_bot.1 e)
  refine ⟨n, ⟨LinearEquiv.ofBijective T
    ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩, hTe⟩, ?_⟩
  rintro m ⟨S, -⟩
  have h1 := S.finrank_eq
  have h2 := (LinearEquiv.ofBijective T
    ⟨LinearMap.ker_eq_bot.1 hker, LinearMap.range_eq_top.1 hran⟩).finrank_eq
  rw [Module.finrank_fin_fun] at h1 h2
  omega

end Main

end IsSU2

end QOU.SU2

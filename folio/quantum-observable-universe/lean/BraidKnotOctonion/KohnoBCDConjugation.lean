import BraidKnotOctonion.KohnoBCDIntertwiner
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Ring.Units

/-!
# Two deformations of a representation are conjugate

Let `θ_κ, ρ_κ : F → A` be representations of an algebra in a Banach algebra that tend to the same
`π` as `κ → 0`. Let `w_i, w'_i ∈ F` be such that `π(w_i)`, `π(w'_i)` are dual bases of `π(F)` for a
functional `τ`, and `Σ_i π(w_i) π(w'_i)` is invertible. The Gram operator of `θ_κ` (`gram`) is then
invertible for small `κ` and gives an element `conjElt` that depends on `κ` in the same way as
`θ_κ` and `ρ_κ` do.

* `eventually_conj`: if `θ_κ(F) ⊆ π(F)` and `ker θ_κ ⊆ ker ρ_κ`, then `conjElt` is invertible and
  `ρ_κ(x) U = U θ_κ(x)`, for small `κ`.
* `eventually_conj_of_analytic`: for analytic families it is enough to know this along a filter that
  tends to `0`, for example along the real axis; the conclusion holds in a full neighbourhood.
* `exists_dual_basis`: an algebra of operators closed under adjoints has a basis `u_i` with
  `tr(u_i* u_j) = δ_{ij}`; the `u_i*` are dual to it and `Σ_i u_i u_i*` is invertible.
* `eventually_conj_of_adjoint`: so the conclusion holds when `π(F)` is closed under adjoints on a
  finite-dimensional inner product space.
-/

namespace QOU.KohnoBCD.Intertwiner

open Filter Topology

variable {𝕜 F A : Type*} [NontriviallyNormedField 𝕜] [CompleteSpace 𝕜] [Ring F] [Algebra 𝕜 F]
  [NormedRing A] [NormedAlgebra 𝕜 A] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The Gram operator `c ↦ (Σ_j τ(θ(w'_i w_j)) c_j)_i`. -/
noncomputable def gram (τ : A →ₗ[𝕜] 𝕜) (θ : F →ₐ[𝕜] A) (w w' : ι → F) :
    (ι → 𝕜) →L[𝕜] (ι → 𝕜) :=
  ∑ i, ∑ j, τ (θ (w' i * w j)) •
    (ContinuousLinearMap.proj (R := 𝕜) (φ := fun _ : ι => 𝕜) j).smulRight (Pi.single i 1)

omit [CompleteSpace 𝕜] in
lemma gram_apply (τ : A →ₗ[𝕜] 𝕜) (θ : F →ₐ[𝕜] A) (w w' : ι → F) (c : ι → 𝕜) (i : ι) :
    gram τ θ w w' c i = ∑ j, τ (θ (w' i * w j)) * c j := by
  simp only [gram, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.proj_apply, Finset.sum_apply,
    Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single i (fun k _ hk => Finset.sum_eq_zero fun j _ => if_neg hk.symm)
    fun h => absurd (Finset.mem_univ _) h]
  simp only [if_true]

/-- The entries of the inverse of the Gram operator. -/
noncomputable def coeff (τ : A →ₗ[𝕜] 𝕜) (θ : F →ₐ[𝕜] A) (w w' : ι → F) (i j : ι) : 𝕜 :=
  Ring.inverse (gram τ θ w w') (Pi.single j 1) i

/-- The dual family `Σ_j h_{ij} w'_j`. -/
noncomputable def dual (τ : A →ₗ[𝕜] 𝕜) (θ : F →ₐ[𝕜] A) (w w' : ι → F) (i : ι) : F :=
  ∑ j, coeff τ θ w w' i j • w' j

/-- `U = Σ_i ρ(w_i) θ(Σ_j h_{ij} w'_j)`. -/
noncomputable def conjElt (τ : A →ₗ[𝕜] 𝕜) (θ ρ : F →ₐ[𝕜] A) (w w' : ι → F) : A :=
  twist θ ρ w (dual τ θ w w')

omit [CompleteSpace 𝕜] in
lemma dual_pairing {τ : A →ₗ[𝕜] 𝕜} {θ : F →ₐ[𝕜] A} {w w' : ι → F} (h : IsUnit (gram τ θ w w'))
    (i k : ι) : τ (θ (dual τ θ w w' i * w k)) = if i = k then 1 else 0 := by
  have h1 := congrFun (congrArg (fun g : (ι → 𝕜) →L[𝕜] (ι → 𝕜) => g (Pi.single k 1))
    (Ring.inverse_mul_cancel _ h)) i
  have h2 : gram τ θ w w' (Pi.single k 1) =
      ∑ j, τ (θ (w' j * w k)) • (Pi.single j (1 : 𝕜) : ι → 𝕜) := by
    ext l
    rw [gram_apply]
    simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
      if_true, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_ite_eq]
  simp only [ContinuousLinearMap.mul_apply, h2, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul, ContinuousLinearMap.one_apply, Pi.single_apply] at h1
  rw [← h1, dual, Finset.sum_mul]
  simp only [smul_mul_assoc, map_sum, map_smul, smul_eq_mul]
  exact Finset.sum_congr rfl fun j _ => mul_comm _ _

omit [CompleteSpace 𝕜] in
/-- **The intertwining relation** at a parameter with invertible Gram operator. -/
theorem conjElt_intertwine {τ : A →ₗ[𝕜] 𝕜} {θ ρ : F →ₐ[𝕜] A} {w w' : ι → F}
    (h : IsUnit (gram τ θ w w')) (S : Submodule 𝕜 A) [FiniteDimensional 𝕜 S]
    (hS : Module.finrank 𝕜 S ≤ Fintype.card ι) (hθ : ∀ x, θ x ∈ S)
    (hker : ∀ x, θ x = 0 → ρ x = 0) (x : F) :
    ρ x * conjElt τ θ ρ w w' = conjElt τ θ ρ w w' * θ x := by
  have hd := dual_pairing h
  have span {v : ι → F} (hv : ∀ c : ι → 𝕜, ∑ i, c i • θ (v i) = 0 → ∀ i, c i = 0) (x : F) :
      ∃ c : ι → 𝕜, θ x = ∑ i, c i • θ (v i) := by
    let v' : ι → S := fun i => ⟨θ (v i), hθ _⟩
    have hli : LinearIndependent 𝕜 v' := Fintype.linearIndependent_iff.mpr fun c hc =>
      hv c (by simpa only [map_sum, map_smul, map_zero] using congrArg S.subtype hc)
    have htop := hli.span_eq_top_of_card_eq_finrank'
      (le_antisymm hli.fintype_card_le_finrank hS)
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun 𝕜).mp
      (htop ▸ Submodule.mem_top : (⟨θ x, hθ x⟩ : S) ∈ Submodule.span 𝕜 (Set.range v'))
    exact ⟨c, by simpa only [map_sum, map_smul] using (congrArg S.subtype hc).symm⟩
  have pair (c : ι → 𝕜) (k : ι) :
      τ (θ (dual τ θ w w' k) * ∑ i, c i • θ (w i)) = c k := by
    simp only [Finset.mul_sum, mul_smul_comm, ← map_mul, map_sum, map_smul, hd, smul_eq_mul,
      mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have pair' (c : ι → 𝕜) (k : ι) :
      τ ((∑ i, c i • θ (dual τ θ w w' i)) * θ (w k)) = c k := by
    simp only [Finset.sum_mul, smul_mul_assoc, ← map_mul, map_sum, map_smul, hd, smul_eq_mul,
      mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  refine intertwine θ ρ w _ τ hker (fun x => ?_) (fun x => ?_) x
  · obtain ⟨c, hc⟩ := span (v := w) (fun c hc k => by rw [← pair c k, hc, mul_zero, map_zero]) x
    simp only [map_mul, hc, pair]
  · obtain ⟨c, hc⟩ := span (v := dual τ θ w w')
      (fun c hc k => by rw [← pair' c k, hc, zero_mul, map_zero]) x
    simp only [map_mul, hc, pair']

section Limit

variable [FiniteDimensional 𝕜 A] {X : Type*} {l : Filter X} {τ : A →ₗ[𝕜] 𝕜}
  {θ ρ : X → F →ₐ[𝕜] A} {π : F →ₐ[𝕜] A} {w w' : ι → F}

lemma tendsto_gram (hθ : ∀ x, Tendsto (fun κ => θ κ x) l (𝓝 (π x)))
    (hπ : ∀ i j, τ (π (w' i * w j)) = if i = j then 1 else 0) :
    Tendsto (fun κ => gram τ (θ κ) w w') l (𝓝 1) := by
  have h1 : gram τ π w w' = 1 := by
    ext c i
    rw [gram_apply]
    simp only [hπ, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true,
      ContinuousLinearMap.one_apply]
  rw [← h1]
  exact tendsto_finset_sum _ fun i _ => tendsto_finset_sum _ fun j _ =>
    ((τ.continuous_of_finiteDimensional.tendsto _).comp (hθ _)).smul_const _

lemma eventually_isUnit_gram (hθ : ∀ x, Tendsto (fun κ => θ κ x) l (𝓝 (π x)))
    (hπ : ∀ i j, τ (π (w' i * w j)) = if i = j then 1 else 0) :
    ∀ᶠ κ in l, IsUnit (gram τ (θ κ) w w') :=
  (tendsto_gram hθ hπ).eventually (Units.isOpen.mem_nhds isUnit_one)

lemma tendsto_conjElt (hθ : ∀ x, Tendsto (fun κ => θ κ x) l (𝓝 (π x)))
    (hρ : ∀ x, Tendsto (fun κ => ρ κ x) l (𝓝 (π x)))
    (hπ : ∀ i j, τ (π (w' i * w j)) = if i = j then 1 else 0) :
    Tendsto (fun κ => conjElt τ (θ κ) (ρ κ) w w') l (𝓝 (∑ i, π (w i) * π (w' i))) := by
  have hc (i j) : Tendsto (fun κ => coeff τ (θ κ) w w' i j) l (𝓝 (if i = j then 1 else 0)) := by
    have h1 : Tendsto (fun κ => Ring.inverse (gram τ (θ κ) w w')) l (𝓝 1) := by
      have h2 := (NormedRing.inverse_continuousAt (1 : ((ι → 𝕜) →L[𝕜] (ι → 𝕜))ˣ)).tendsto
      rw [Units.val_one, Ring.inverse_one] at h2
      exact h2.comp (tendsto_gram hθ hπ)
    let ev : ((ι → 𝕜) →L[𝕜] (ι → 𝕜)) →L[𝕜] 𝕜 :=
      (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.apply 𝕜 (ι → 𝕜) (Pi.single j 1))
    have h3 := (ev.continuous.tendsto _).comp h1
    rwa [show ev 1 = if i = j then 1 else 0 from Pi.single_apply j 1 i] at h3
  have hsum : ∑ i, π (w i) * π (w' i) =
      ∑ i, π (w i) * ∑ j, (if i = j then (1 : 𝕜) else 0) • π (w' j) := by
    simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [hsum]
  simp only [conjElt, twist, dual, map_sum, map_smul]
  exact tendsto_finset_sum _ fun i _ => (hρ _).mul
    (tendsto_finset_sum _ fun j _ => (hc i j).smul (hθ _))

variable [CompleteSpace A]

/-- **Two deformations of `π` with `θ_κ(F) ⊆ π(F)` and `ker θ_κ ⊆ ker ρ_κ` are conjugate** near the
base point. -/
theorem eventually_conj (hθ : ∀ x, Tendsto (fun κ => θ κ x) l (𝓝 (π x)))
    (hρ : ∀ x, Tendsto (fun κ => ρ κ x) l (𝓝 (π x)))
    (hπ : ∀ i j, τ (π (w' i * w j)) = if i = j then 1 else 0)
    (hspan : ∀ x, π x ∈ Submodule.span 𝕜 (Set.range fun i => π (w i)))
    (hU : IsUnit (∑ i, π (w i) * π (w' i)))
    (hmem : ∀ᶠ κ in l, ∀ x, θ κ x ∈ LinearMap.range π.toLinearMap)
    (hker : ∀ᶠ κ in l, ∀ x, θ κ x = 0 → ρ κ x = 0) :
    ∀ᶠ κ in l, IsUnit (conjElt τ (θ κ) (ρ κ) w w') ∧
      ∀ x, ρ κ x * conjElt τ (θ κ) (ρ κ) w w' = conjElt τ (θ κ) (ρ κ) w w' * θ κ x := by
  filter_upwards [eventually_isUnit_gram hθ hπ, hmem, hker,
    (tendsto_conjElt hθ hρ hπ).eventually (Units.isOpen.mem_nhds hU)] with κ h1 h2 h3 h4
  refine ⟨h4, conjElt_intertwine h1 _ ?_ h2 h3⟩
  refine (Submodule.finrank_mono ?_).trans (finrank_range_le_card fun i => π (w i))
  rintro _ ⟨x, rfl⟩
  exact hspan x

end Limit

section Analytic

variable [FiniteDimensional 𝕜 A] [CompleteSpace A] {l : Filter 𝕜} {κ₀ : 𝕜} {τ : A →ₗ[𝕜] 𝕜}
  {θ ρ : 𝕜 → F →ₐ[𝕜] A} {w w' : ι → F}

omit [CompleteSpace A] in
lemma analyticAt_conjElt (hθ : ∀ x, AnalyticAt 𝕜 (fun κ => θ κ x) κ₀)
    (hρ : ∀ x, AnalyticAt 𝕜 (fun κ => ρ κ x) κ₀) (h : IsUnit (gram τ (θ κ₀) w w')) :
    AnalyticAt 𝕜 (fun κ => conjElt τ (θ κ) (ρ κ) w w') κ₀ := by
  have hg : AnalyticAt 𝕜 (fun κ => gram τ (θ κ) w w') κ₀ :=
    Finset.analyticAt_fun_sum _ fun i _ => Finset.analyticAt_fun_sum _ fun j _ =>
      (((LinearMap.toContinuousLinearMap τ).analyticAt _).comp (hθ _)).smul analyticAt_const
  have hc (i j) : AnalyticAt 𝕜 (fun κ => coeff τ (θ κ) w w' i j) κ₀ := by
    obtain ⟨u, hu⟩ := h
    have hi : AnalyticAt 𝕜 (fun κ => Ring.inverse (gram τ (θ κ) w w')) κ₀ :=
      AnalyticAt.comp (g := Ring.inverse) (hu ▸ analyticAt_inverse u) hg
    let ev : ((ι → 𝕜) →L[𝕜] (ι → 𝕜)) →L[𝕜] 𝕜 :=
      (ContinuousLinearMap.proj i).comp (ContinuousLinearMap.apply 𝕜 (ι → 𝕜) (Pi.single j 1))
    exact (ev.analyticAt _).comp hi
  simp only [conjElt, twist, dual, map_sum, map_smul]
  exact Finset.analyticAt_fun_sum _ fun i _ => (hρ _).mul
    (Finset.analyticAt_fun_sum _ fun j _ => (hc i j).smul (hθ _))

/-- **Analytic deformations.** If `θ_κ(F) ⊆ π(F)` and `ker θ_κ ⊆ ker ρ_κ` hold along a filter `l`
that tends to `κ₀` (for instance the real axis), then `θ_κ` and `ρ_κ` are conjugate for all `κ` in
a full neighbourhood of `κ₀`, for a finitely generated `F`. -/
theorem eventually_conj_of_analytic [l.NeBot] (hl : l ≤ 𝓝[≠] κ₀)
    (hθ : ∀ x, AnalyticAt 𝕜 (fun κ => θ κ x) κ₀) (hρ : ∀ x, AnalyticAt 𝕜 (fun κ => ρ κ x) κ₀)
    (h0 : ρ κ₀ = θ κ₀) (hπ : ∀ i j, τ (θ κ₀ (w' i * w j)) = if i = j then 1 else 0)
    (hspan : ∀ x, θ κ₀ x ∈ Submodule.span 𝕜 (Set.range fun i => θ κ₀ (w i)))
    (hU : IsUnit (∑ i, θ κ₀ (w i) * θ κ₀ (w' i)))
    (hmem : ∀ᶠ κ in l, ∀ x, θ κ x ∈ LinearMap.range (θ κ₀).toLinearMap)
    (hker : ∀ᶠ κ in l, ∀ x, θ κ x = 0 → ρ κ x = 0) {s : Set F} (hs : s.Finite)
    (hgen : Algebra.adjoin 𝕜 s = ⊤) :
    ∀ᶠ κ in 𝓝 κ₀, ∃ U : Aˣ, ∀ x, ρ κ x * U = U * θ κ x := by
  have tθ (x) : Tendsto (fun κ => θ κ x) (𝓝 κ₀) (𝓝 (θ κ₀ x)) := (hθ x).continuousAt
  have tρ (x) : Tendsto (fun κ => ρ κ x) (𝓝 κ₀) (𝓝 (θ κ₀ x)) := by
    have := (hρ x).continuousAt.tendsto; rwa [h0] at this
  have hl' : l ≤ 𝓝 κ₀ := hl.trans nhdsWithin_le_nhds
  have hev := eventually_conj (fun x => (tθ x).mono_left hl') (fun x => (tρ x).mono_left hl') hπ
    hspan hU hmem hker
  have hA := analyticAt_conjElt (τ := τ) (w := w) (w' := w') hθ hρ
    (eventually_isUnit_gram tθ hπ).self_of_nhds
  have hx (x) (_ : x ∈ s) : ∀ᶠ κ in 𝓝 κ₀, ρ κ x * conjElt τ (θ κ) (ρ κ) w w' =
      conjElt τ (θ κ) (ρ κ) w w' * θ κ x :=
    (((hρ x).mul hA).frequently_eq_iff_eventually_eq (hA.mul (hθ x))).mp
      ((hev.mono fun κ h => h.2 x).frequently.filter_mono hl)
  filter_upwards [(hs.eventually_all).mpr hx,
    (tendsto_conjElt tθ tρ hπ).eventually (Units.isOpen.mem_nhds hU)] with κ h1 h2
  obtain ⟨U, hUe⟩ := h2
  refine ⟨U, fun x => ?_⟩
  rw [hUe]
  have hxt : x ∈ Algebra.adjoin 𝕜 s := hgen ▸ Algebra.mem_top
  refine Algebra.adjoin_induction (p := fun x _ => ρ κ x * conjElt τ (θ κ) (ρ κ) w w' =
    conjElt τ (θ κ) (ρ κ) w w' * θ κ x) h1 (fun c => ?_) (fun x y _ _ hx hy => ?_)
    (fun x y _ _ hx hy => ?_) hxt
  · simp only [AlgHom.commutes, Algebra.commutes]
  · simp only [map_add, add_mul, mul_add, hx, hy]
  · simp only [map_mul]
    rw [mul_assoc, hy, ← mul_assoc, hx, mul_assoc]

end Analytic

/-! ### Algebras of operators closed under adjoints -/

section SelfAdjoint

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [FiniteDimensional 𝕜 E]

open LinearMap (adjoint)

variable (𝕜 E) in
/-- `tr x = Σ_i ⟨b_i, x b_i⟩` in an orthonormal basis `b`. -/
noncomputable def tr : (E →ₗ[𝕜] E) →ₗ[𝕜] 𝕜 where
  toFun x := ∑ i, inner 𝕜 (stdOrthonormalBasis 𝕜 E i) (x (stdOrthonormalBasis 𝕜 E i))
  map_add' x y := by simp only [LinearMap.add_apply, inner_add_right, Finset.sum_add_distrib]
  map_smul' c x := by
    simp only [LinearMap.smul_apply, inner_smul_right, Finset.mul_sum, smul_eq_mul,
      RingHom.id_apply]

lemma tr_adjoint (x : E →ₗ[𝕜] E) : tr 𝕜 E (adjoint x) = starRingEnd 𝕜 (tr 𝕜 E x) := by
  change ∑ i, inner 𝕜 (stdOrthonormalBasis 𝕜 E i) (adjoint x (stdOrthonormalBasis 𝕜 E i)) =
    starRingEnd 𝕜 (∑ i, inner 𝕜 (stdOrthonormalBasis 𝕜 E i) (x (stdOrthonormalBasis 𝕜 E i)))
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [LinearMap.adjoint_inner_right, inner_conj_symm]

/-- The columns of an operator in an orthonormal basis. -/
noncomputable def cols : (E →ₗ[𝕜] E) →ₗ[𝕜] PiLp 2 fun _ : Fin (Module.finrank 𝕜 E) => E :=
  (WithLp.linearEquiv 2 𝕜 _).symm.toLinearMap ∘ₗ
    LinearMap.pi fun i => LinearMap.applyₗ (stdOrthonormalBasis 𝕜 E i)

lemma inner_cols (x y : E →ₗ[𝕜] E) : inner 𝕜 (cols x) (cols y) = tr 𝕜 E (adjoint x * y) := by
  rw [PiLp.inner_apply]
  exact Finset.sum_congr rfl fun i _ => (LinearMap.adjoint_inner_right _ _ _).symm

lemma cols_injective : Function.Injective (cols (𝕜 := 𝕜) (E := E)) := fun x y h =>
  (stdOrthonormalBasis 𝕜 E).toBasis.ext fun i => by
    rw [OrthonormalBasis.coe_toBasis]
    exact congrFun (congrArg (WithLp.linearEquiv 2 𝕜 _) h) i

/-- A subspace `S` of `End E` has a basis with `tr(u_i* u_j) = δ_{ij}`. -/
lemma exists_orthonormal (S : Submodule 𝕜 (E →ₗ[𝕜] E)) :
    ∃ (d : ℕ) (u : Fin d → E →ₗ[𝕜] E), (∀ i, u i ∈ S) ∧
      (∀ i j, tr 𝕜 E (adjoint (u i) * u j) = if i = j then 1 else 0) ∧
      ∀ x ∈ S, ∃ c : Fin d → 𝕜, x = ∑ k, c k • u k := by
  obtain ⟨d, v, hv, hspan⟩ : ∃ (d : ℕ) (v : Fin d → PiLp 2 fun _ => E), Orthonormal 𝕜 v ∧
      Submodule.span 𝕜 (Set.range v) = S.map cols :=
    ⟨_, _, (stdOrthonormalBasis 𝕜 (S.map cols)).orthonormal.comp_linearIsometry
      (S.map cols).subtypeₗᵢ, by
        rw [Set.range_comp, Submodule.coe_subtypeₗᵢ, ← Submodule.map_span,
          ← OrthonormalBasis.coe_toBasis, Module.Basis.span_eq, Submodule.map_subtype_top]⟩
  have hc (i) : ∃ u ∈ S, cols u = v i := by
    have : v i ∈ S.map cols := hspan ▸ Submodule.subset_span ⟨i, rfl⟩
    exact this
  choose u hu hΦu using hc
  refine ⟨d, u, hu, fun i j => ?_, fun x hx => ?_⟩
  · rw [← inner_cols, hΦu, hΦu]
    exact orthonormal_iff_ite.mp hv i j
  · have hx' : cols x ∈ Submodule.span 𝕜 (Set.range v) := hspan ▸ ⟨x, hx, rfl⟩
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun 𝕜).mp hx'
    refine ⟨c, cols_injective ?_⟩
    rw [map_sum, ← hc]
    exact Finset.sum_congr rfl fun k _ => by rw [map_smul, hΦu]

/-- `Σ_i u_i u_i*` is invertible if the `u_i*` generate the identity. -/
lemma isUnit_sum {ι : Type*} [Fintype ι] (u : ι → E →ₗ[𝕜] E) (c : ι → 𝕜)
    (h1 : (1 : E →ₗ[𝕜] E) = ∑ k, c k • adjoint (u k)) : IsUnit (∑ i, u i * adjoint (u i)) := by
  rw [LinearMap.isUnit_iff_ker_eq_bot, LinearMap.ker_eq_bot']
  intro v hv
  have h0 (i) : adjoint (u i) v = 0 := by
    have h2 : ∑ i, inner 𝕜 (adjoint (u i) v) (adjoint (u i) v) = 0 := by
      have h2 : inner 𝕜 v ((∑ i, u i * adjoint (u i)) v) = 0 := by rw [hv, inner_zero_right]
      rw [LinearMap.sum_apply, inner_sum] at h2
      rw [← h2]
      exact Finset.sum_congr rfl fun i _ => LinearMap.adjoint_inner_left (u i) _ _
    have h3 := congrArg RCLike.re h2
    rw [map_sum, map_zero, Finset.sum_eq_zero_iff_of_nonneg fun i _ => inner_self_nonneg] at h3
    exact (inner_self_eq_zero (𝕜 := 𝕜)).mp (by
      rw [← inner_self_ofReal_re (𝕜 := 𝕜), h3 i (Finset.mem_univ i), RCLike.ofReal_zero])
  have h2 := LinearMap.congr_fun h1 v
  rw [LinearMap.sum_apply] at h2
  exact h2.trans (Finset.sum_eq_zero fun i _ => by rw [LinearMap.smul_apply, h0, smul_zero])

/-- **Dual bases for the trace.** Let `S` be a subalgebra of `End E` closed under adjoints. It has a
basis `u_i` with `tr(u_i* u_j) = δ_{ij}`, the adjoints `u_i*` are the dual basis, and
`Σ_i u_i u_i*` is invertible. -/
theorem exists_dual_basis (S : Subalgebra 𝕜 (E →ₗ[𝕜] E)) (hS : ∀ x ∈ S, adjoint x ∈ S) :
    ∃ (d : ℕ) (u : Fin d → E →ₗ[𝕜] E), (∀ i, u i ∈ S) ∧
      (∀ i j, tr 𝕜 E (adjoint (u i) * u j) = if i = j then 1 else 0) ∧
      (∀ x ∈ S, x = ∑ k, tr 𝕜 E (adjoint (u k) * x) • u k) ∧
      (∀ x ∈ S, x = ∑ k, tr 𝕜 E (x * u k) • adjoint (u k)) ∧
      IsUnit (∑ i, u i * adjoint (u i)) := by
  obtain ⟨d, u, hu, horth, hspan⟩ := exists_orthonormal (Subalgebra.toSubmodule S)
  have hrep (x) (hx : x ∈ S) : x = ∑ k, tr 𝕜 E (adjoint (u k) * x) • u k := by
    obtain ⟨c, hc⟩ := hspan x hx
    have h (k) : tr 𝕜 E (adjoint (u k) * x) = c k := by
      rw [hc, Finset.mul_sum]
      simp only [mul_smul_comm, map_sum, map_smul, horth, smul_eq_mul, mul_ite, mul_one, mul_zero,
        Finset.sum_ite_eq, Finset.mem_univ, if_true]
    simp only [h]
    exact hc
  have hrep' (x) (hx : x ∈ S) : x = ∑ k, tr 𝕜 E (x * u k) • adjoint (u k) := by
    have h := congrArg adjoint (hrep _ (hS x hx))
    rw [LinearMap.adjoint_adjoint, map_sum] at h
    refine h.trans (Finset.sum_congr rfl fun k _ => ?_)
    rw [LinearEquiv.map_smulₛₗ, ← tr_adjoint]
    congr 2
    exact (LinearMap.adjoint_comp _ _).trans (by
      rw [LinearMap.adjoint_adjoint, LinearMap.adjoint_adjoint]; rfl)
  exact ⟨d, u, hu, horth, hrep, hrep', isUnit_sum u _ (hrep' 1 S.one_mem)⟩

variable {F : Type*} [Ring F] [Algebra 𝕜 F] [CompleteSpace E]

/-- **Conjugacy of analytic deformations of a self-adjoint representation.** Let `θ_κ` and `ρ_κ` be
analytic families of representations of a finitely generated algebra on a finite-dimensional inner
product space, equal at `κ₀`, where the image `S` is closed under adjoints. If `θ_κ(F) ⊆ S` and
`ker θ_κ ⊆ ker ρ_κ` along a filter that tends to `κ₀`, then `θ_κ` and `ρ_κ` are conjugate for all
`κ` near `κ₀`. -/
theorem eventually_conj_of_adjoint {l : Filter 𝕜} [l.NeBot] {κ₀ : 𝕜} (hl : l ≤ 𝓝[≠] κ₀)
    {θ ρ : 𝕜 → F →ₐ[𝕜] E →L[𝕜] E} (hθ : ∀ x, AnalyticAt 𝕜 (fun κ => θ κ x) κ₀)
    (hρ : ∀ x, AnalyticAt 𝕜 (fun κ => ρ κ x) κ₀) (h0 : ρ κ₀ = θ κ₀)
    (hadj : ∀ x, ∃ y, θ κ₀ y = ContinuousLinearMap.adjoint (θ κ₀ x))
    (hmem : ∀ᶠ κ in l, ∀ x, θ κ x ∈ LinearMap.range (θ κ₀).toLinearMap)
    (hker : ∀ᶠ κ in l, ∀ x, θ κ x = 0 → ρ κ x = 0) {s : Set F} (hs : s.Finite)
    (hgen : Algebra.adjoin 𝕜 s = ⊤) :
    ∀ᶠ κ in 𝓝 κ₀, ∃ U : (E →L[𝕜] E)ˣ, ∀ x, ρ κ x * U = U * θ κ x := by
  let c : (E →L[𝕜] E) →ₐ[𝕜] (E →ₗ[𝕜] E) :=
    AlgHom.ofLinearMap (ContinuousLinearMap.coeLM 𝕜) rfl fun _ _ => rfl
  have hc : Function.Injective c := ContinuousLinearMap.coe_injective
  have hca (x : E →L[𝕜] E) : c (ContinuousLinearMap.adjoint x) = LinearMap.adjoint (c x) :=
    LinearMap.ext fun v => ext_inner_right 𝕜 fun w => by
      rw [LinearMap.adjoint_inner_left]
      exact ContinuousLinearMap.adjoint_inner_left x w v
  obtain ⟨d, u, hu, horth, hrep, -, hU⟩ := exists_dual_basis (c.comp (θ κ₀)).range (by
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := hadj x
    exact ⟨y, (congrArg c hy).trans (hca _)⟩)
  choose w hw using hu
  choose w' hw' using fun i => hadj (w i)
  have e (i) : c (θ κ₀ (w i)) = u i := hw i
  have e' (i) : c (θ κ₀ (w' i)) = LinearMap.adjoint (u i) := by rw [hw', hca, e]
  refine eventually_conj_of_analytic (w := w) (w' := w')
    (τ := tr 𝕜 E ∘ₗ c.toLinearMap) hl hθ hρ h0 (fun i j => ?_) (fun x => ?_) ?_
    hmem hker hs hgen
  · rw [← horth, ← e', ← e j, map_mul]; exact congrArg (tr 𝕜 E) (map_mul c _ _)
  · refine (Submodule.mem_span_range_iff_exists_fun 𝕜).mpr
      ⟨fun k => tr 𝕜 E (LinearMap.adjoint (u k) * c (θ κ₀ x)), hc ?_⟩
    have h1 := hrep (c (θ κ₀ x)) ⟨x, rfl⟩
    simp only [map_sum, map_smul, e]
    exact h1.symm
  · have h1 : c (∑ i, θ κ₀ (w i) * θ κ₀ (w' i)) = ∑ i, u i * LinearMap.adjoint (u i) := by
      simp only [map_sum, map_mul, e, e']
    rw [← h1] at hU
    have unit {x : E →L[𝕜] E} (hx : IsUnit (c x)) : IsUnit x := by
      obtain ⟨V, hV⟩ := hx
      refine ⟨⟨x, LinearMap.toContinuousLinearMap (V⁻¹ : (E →ₗ[𝕜] E)ˣ).1, hc ?_, hc ?_⟩, rfl⟩
      · rw [map_mul, ← hV, map_one]; exact V.mul_inv
      · rw [map_mul, ← hV, map_one]; exact V.inv_mul
    exact unit hU

end SelfAdjoint

end QOU.KohnoBCD.Intertwiner

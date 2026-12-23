import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Trace

/-!
# An intertwiner between two representations with the same kernel

Let `θ, ρ : F → A` be two representations of an algebra and `w_i`, `w'_i` elements of `F` whose
images under `θ` are dual bases of `θ(F)` for a linear functional `τ`. If `ker θ ⊆ ker ρ`, then

`U = Σ_i ρ(w_i) θ(w'_i)`   satisfies   `ρ(x) U = U θ(x)`   for all `x` (`intertwine`).

No trace property of `τ` is used. For a matrix algebra that is closed under adjoints there are such
dual bases for the trace, and there `U = Σ_i u_i u_i*` is invertible (`exists_dual_basis`). So if
`θ` and `ρ` depend continuously on a parameter and agree at a point where the image is closed under
adjoints, `U` is an isomorphism near that point.
-/

namespace QOU.KohnoBCD.Intertwiner

section Algebra

variable {K F A : Type*} [CommRing K] [Ring F] [Algebra K F] [Ring A] [Algebra K A]
  {ι : Type*} [Fintype ι]

/-- `U = Σ_i ρ(w_i) θ(w'_i)`. -/
def twist (θ ρ : F →ₐ[K] A) (w w' : ι → F) : A := ∑ i, ρ (w i) * θ (w' i)

/-- **The intertwiner.** `θ(w_i)` and `θ(w'_i)` are dual bases of the image of `θ` for the functional
`τ`, and the kernel of `θ` is contained in that of `ρ`. -/
theorem intertwine (θ ρ : F →ₐ[K] A) (w w' : ι → F) (τ : A →ₗ[K] K)
    (hker : ∀ x, θ x = 0 → ρ x = 0)
    (hw : ∀ x, θ x = ∑ k, τ (θ (w' k * x)) • θ (w k))
    (hw' : ∀ x, θ x = ∑ k, τ (θ (x * w k)) • θ (w' k)) (x : F) :
    ρ x * twist θ ρ w w' = twist θ ρ w w' * θ x := by
  have hρ (y : F) : ρ y = ∑ k, τ (θ (w' k * y)) • ρ (w k) := by
    have h := hker (y - ∑ k, τ (θ (w' k * y)) • w k) (by
      simp only [map_sub, map_sum, map_smul, ← hw, sub_self])
    simpa only [map_sub, map_sum, map_smul, sub_eq_zero] using h
  calc ρ x * twist θ ρ w w' = ∑ i, ρ (x * w i) * θ (w' i) := by
        rw [twist, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [map_mul, mul_assoc]
    _ = ∑ i, ∑ k, τ (θ (w' k * (x * w i))) • (ρ (w k) * θ (w' i)) :=
        Finset.sum_congr rfl fun i _ => by
          rw [hρ (x * w i), Finset.sum_mul]
          exact Finset.sum_congr rfl fun k _ => smul_mul_assoc _ _ _
    _ = ∑ k, ρ (w k) * θ (w' k * x) := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [hw' (w' k * x), Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [mul_smul_comm, mul_assoc]
    _ = twist θ ρ w w' * θ x := by
        rw [twist, Finset.sum_mul]
        exact Finset.sum_congr rfl fun k _ => by rw [map_mul, mul_assoc]

end Algebra

section Adjoint

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [FiniteDimensional 𝕜 E]

open LinearMap (adjoint trace)

omit [FiniteDimensional 𝕜 E] in
lemma trace_eq_sum {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι 𝕜 E) (x : E →ₗ[𝕜] E) :
    trace 𝕜 E x = ∑ i, inner 𝕜 (b i) (x (b i)) := by
  classical
  rw [LinearMap.trace_eq_matrix_trace 𝕜 b.toBasis x, Matrix.trace]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Matrix.diag_apply, LinearMap.toMatrix_apply, b.coe_toBasis, b.coe_toBasis_repr_apply,
    b.repr_apply_apply]

lemma trace_adjoint (x : E →ₗ[𝕜] E) : trace 𝕜 E (adjoint x) = starRingEnd 𝕜 (trace 𝕜 E x) := by
  rw [trace_eq_sum (stdOrthonormalBasis 𝕜 E), trace_eq_sum (stdOrthonormalBasis 𝕜 E), map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [LinearMap.adjoint_inner_right, inner_conj_symm]

/-- The columns of an operator in an orthonormal basis. -/
noncomputable def cols {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι 𝕜 E) :
    (E →ₗ[𝕜] E) →ₗ[𝕜] PiLp 2 fun _ : ι => E :=
  (WithLp.linearEquiv 2 𝕜 _).symm.toLinearMap ∘ₗ LinearMap.pi fun i => LinearMap.applyₗ (b i)

lemma inner_cols {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι 𝕜 E) (x y : E →ₗ[𝕜] E) :
    inner 𝕜 (cols b x) (cols b y) = trace 𝕜 E (adjoint x * y) := by
  rw [trace_eq_sum b, PiLp.inner_apply]
  exact Finset.sum_congr rfl fun i _ => (LinearMap.adjoint_inner_right _ _ _).symm

omit [FiniteDimensional 𝕜 E] in
lemma cols_injective {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι 𝕜 E) :
    Function.Injective (cols b) := fun x y h =>
  b.toBasis.ext fun i => by
    rw [b.coe_toBasis]
    exact congrFun (congrArg (WithLp.linearEquiv 2 𝕜 _) h) i

/-- A subspace `S` of `End E` has a basis with `tr(u_i* u_j) = δ_{ij}`. -/
lemma exists_orthonormal (S : Submodule 𝕜 (E →ₗ[𝕜] E)) :
    ∃ (d : ℕ) (u : Fin d → E →ₗ[𝕜] E), (∀ i, u i ∈ S) ∧
      (∀ i j, trace 𝕜 E (adjoint (u i) * u j) = if i = j then 1 else 0) ∧
      ∀ x ∈ S, ∃ c : Fin d → 𝕜, x = ∑ k, c k • u k := by
  let b := stdOrthonormalBasis 𝕜 E
  obtain ⟨d, v, hv, hspan⟩ : ∃ (d : ℕ) (v : Fin d → PiLp 2 fun _ => E), Orthonormal 𝕜 v ∧
      Submodule.span 𝕜 (Set.range v) = S.map (cols b) :=
    ⟨_, _, (stdOrthonormalBasis 𝕜 (S.map (cols b))).orthonormal.comp_linearIsometry
      (S.map (cols b)).subtypeₗᵢ, by
        rw [Set.range_comp, Submodule.coe_subtypeₗᵢ, ← Submodule.map_span,
          ← OrthonormalBasis.coe_toBasis, Module.Basis.span_eq, Submodule.map_subtype_top]⟩
  have hc (i) : ∃ u ∈ S, cols b u = v i := by
    have : v i ∈ S.map (cols b) := hspan ▸ Submodule.subset_span ⟨i, rfl⟩
    exact this
  choose u hu hΦu using hc
  refine ⟨d, u, hu, fun i j => ?_, fun x hx => ?_⟩
  · rw [← inner_cols b, hΦu, hΦu]
    exact orthonormal_iff_ite.mp hv i j
  · have hx' : cols b x ∈ Submodule.span 𝕜 (Set.range v) := hspan ▸ ⟨x, hx, rfl⟩
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun 𝕜).mp hx'
    refine ⟨c, cols_injective b ?_⟩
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
      (∀ i j, trace 𝕜 E (adjoint (u i) * u j) = if i = j then 1 else 0) ∧
      (∀ x ∈ S, x = ∑ k, trace 𝕜 E (adjoint (u k) * x) • u k) ∧
      (∀ x ∈ S, x = ∑ k, trace 𝕜 E (x * u k) • adjoint (u k)) ∧
      IsUnit (∑ i, u i * adjoint (u i)) := by
  obtain ⟨d, u, hu, horth, hspan⟩ := exists_orthonormal (Subalgebra.toSubmodule S)
  have hrep (x) (hx : x ∈ S) : x = ∑ k, trace 𝕜 E (adjoint (u k) * x) • u k := by
    obtain ⟨c, hc⟩ := hspan x hx
    have h (k) : trace 𝕜 E (adjoint (u k) * x) = c k := by
      rw [hc, Finset.mul_sum]
      simp only [mul_smul_comm, map_sum, map_smul, horth, smul_eq_mul, mul_ite, mul_one, mul_zero,
        Finset.sum_ite_eq, Finset.mem_univ, if_true]
    simp only [h]
    exact hc
  have hrep' (x) (hx : x ∈ S) : x = ∑ k, trace 𝕜 E (x * u k) • adjoint (u k) := by
    have h := congrArg adjoint (hrep _ (hS x hx))
    rw [LinearMap.adjoint_adjoint, map_sum] at h
    refine h.trans (Finset.sum_congr rfl fun k _ => ?_)
    rw [LinearEquiv.map_smulₛₗ, ← trace_adjoint]
    congr 2
    exact (LinearMap.adjoint_comp _ _).trans (by
      rw [LinearMap.adjoint_adjoint, LinearMap.adjoint_adjoint]; rfl)
  exact ⟨d, u, hu, horth, hrep, hrep', isUnit_sum u _ (hrep' 1 S.one_mem)⟩

end Adjoint

end QOU.KohnoBCD.Intertwiner

import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Dual bases for the trace on an algebra of operators closed under adjoints

Let `S` be a subalgebra of `End E`, `E` a finite-dimensional inner product space, closed under
adjoints. It has a basis `u_i` with `tr(u_i* u_j) = δ_{ij}`; the `u_i*` are dual to it for the
trace, and `Σ_i u_i u_i*` is invertible (`exists_dual_basis`). This is the input at the base point
for the intertwiner of `KohnoBCDIntertwiner`.
-/

namespace QOU.KohnoBCD.Intertwiner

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

end QOU.KohnoBCD.Intertwiner

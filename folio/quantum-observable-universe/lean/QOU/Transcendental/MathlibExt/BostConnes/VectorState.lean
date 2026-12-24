import QOU.Transcendental.MathlibExt.BostConnes.Fock
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule

/-!
# A cyclic vector in a multiple of `ℓ²(ℕ*)`

For a square summable family of numbers `c_n` the vector `ω = (c_n δ_n)_n` of `Mult ℕ+ Fock` gives the functional
`S ↦ Σ_n |c_n|² ⟨δ_n, S δ_n⟩` (`inner_ample_diagVec`), and if no `c_n` is zero, then it is cyclic for every
`*`-closed set of operators with only scalars in its commutant (`dense_diagVec`).
-/

set_option autoImplicit false

namespace BostConnes

open scoped ENNReal ComplexConjugate

theorem norm_dl (m : ℕ+) : ‖dl m‖ = 1 := by
  rw [dl, lp.norm_single (by norm_num), norm_one]

/-- The vector `(c_n δ_n)_n`. -/
noncomputable def diagVec (c : ℕ+ → ℂ) (hc : Summable fun n => ‖c n‖ ^ 2) : Mult ℕ+ Fock :=
  ⟨fun n => c n • dl n, (memℓp_gen_iff two_pos').2 (hc.congr fun n => by
    rw [norm_smul, norm_dl, mul_one, ENNReal.toReal_ofNat, Real.rpow_two])⟩

variable {c : ℕ+ → ℂ} (hc : Summable fun n => ‖c n‖ ^ 2)

theorem inner_ample_diagVec (S : Fock →L[ℂ] Fock) :
    inner ℂ (diagVec c hc) (ample ℕ+ Fock S (diagVec c hc)) = ∑' n, ((‖c n‖ ^ 2 : ℝ) : ℂ) * S (dl n) n := by
  rw [lp.inner_eq_tsum]
  refine tsum_congr fun n => ?_
  show inner ℂ (c n • dl n) (S (c n • dl n)) = _
  rw [map_smul, inner_smul_left, inner_smul_right, inner_dl, ← mul_assoc, Complex.conj_mul']
  push_cast; rfl

/-- A closed subspace that is invariant under an operator and its adjoint: the projection commutes with it. -/
theorem commute_proj {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
    (U : Submodule ℂ K) [U.HasOrthogonalProjection] {A : K →L[ℂ] K} (h : ∀ x ∈ U, A x ∈ U)
    (h' : ∀ x ∈ U, star A x ∈ U) : A * U.starProjection = U.starProjection * A :=
  ContinuousLinearMap.ext fun v => by
    refine (Submodule.eq_starProjection_of_mem_orthogonal (h _ (Submodule.starProjection_apply_mem U v)) ?_).symm
    show A v - A (U.starProjection v) ∈ Uᗮ
    rw [← map_sub]
    refine (Submodule.mem_orthogonal _ _).2 fun u hu => ?_
    rw [← ContinuousLinearMap.adjoint_inner_left]
    exact (Submodule.mem_orthogonal _ _).1 (Submodule.sub_starProjection_mem_orthogonal v) _ (h' u hu)

/-- The operator `f ↦ f n • δ_m`. -/
noncomputable def unitOp (m n : ℕ+) : Fock →L[ℂ] Fock := (innerSL ℂ (dl n)).smulRight (dl m)

theorem unitOp_apply (m n : ℕ+) (f : Fock) : unitOp m n f = f n • dl m := by
  show inner ℂ (dl n) f • dl m = _
  rw [inner_dl]

/-- **The vector is cyclic.** -/
theorem dense_diagVec (h0 : ∀ n, c n ≠ 0) {M : Set (Fock →L[ℂ] Fock)}
    (hM : ∀ T : Fock →L[ℂ] Fock, (∀ S ∈ M, S * T = T * S) → ∃ c : ℂ, T = c • 1)
    (hs : ∀ S ∈ M, star S ∈ M) (U : Submodule ℂ (Mult ℕ+ Fock)) (hω : diagVec c hc ∈ U)
    (hU : ∀ S ∈ M, ∀ x ∈ U, ample ℕ+ Fock S x ∈ U) : Dense (U : Set (Mult ℕ+ Fock)) := by
  set K := U.topologicalClosure with hK
  have hKU : ∀ S ∈ M, ∀ x ∈ K, ample ℕ+ Fock S x ∈ K := fun S hS x hx =>
    map_mem_closure (ample ℕ+ Fock S).continuous hx fun y hy => hU S hS y hy
  haveI : CompleteSpace K := U.isClosed_topologicalClosure.completeSpace_coe
  have h1 : ∀ S ∈ M, ample ℕ+ Fock S * K.starProjection = K.starProjection * ample ℕ+ Fock S := fun S hS =>
    commute_proj K (hKU S hS) fun x hx => by rw [← map_star]; exact hKU _ (hs S hS) x hx
  have hω' : K.starProjection (diagVec c hc) = diagVec c hc :=
    Submodule.starProjection_eq_self_iff.2 (U.le_topologicalClosure hω)
  have h2 : ∀ S, ample ℕ+ Fock S (diagVec c hc) ∈ K := fun S => by
    have h3 := DFunLike.congr_fun (commute_ample hM h1 S) (diagVec c hc)
    have h4 : ample ℕ+ Fock S (diagVec c hc) = K.starProjection (ample ℕ+ Fock S (diagVec c hc)) := by
      refine Eq.trans ?_ h3
      show _ = ample ℕ+ Fock S (K.starProjection (diagVec c hc))
      rw [hω']
    rw [h4]; exact Submodule.starProjection_apply_mem K _
  have h5 : Kᗮ = ⊥ := (Submodule.eq_bot_iff _).2 fun η hη => lp.ext (funext fun n => lp.ext (funext fun m => by
    have h6 := (Submodule.mem_orthogonal _ _).1 hη _ (h2 (unitOp m n))
    have h7 : ample ℕ+ Fock (unitOp m n) (diagVec c hc) = inc n (c n • dl m) := lp.ext (funext fun k => by
      show unitOp m n (c k • dl k) = _
      rw [unitOp_apply, inc_apply]
      show (c k * dl k n) • dl m = _
      rw [dl_apply]
      by_cases h : k = n
      · subst h; rw [if_pos rfl, if_pos rfl, mul_one]
      · rw [if_neg h, if_neg (Ne.symm h), mul_zero, zero_smul])
    have h8 : inner ℂ (inc n (c n • dl m)) η = conj (c n) * η n m := by
      have h9 := lp.inner_single_left (𝕜 := ℂ) (G := fun _ : ℕ+ => Fock) n (c n • dl m) η
      refine h9.trans ?_
      rw [inner_smul_left, inner_dl]
    rw [h7, h8] at h6
    exact (mul_eq_zero.1 h6).resolve_left ((map_ne_zero _).2 (h0 n))))
  have h10 : K = ⊤ := by
    have h11 := Submodule.topologicalClosure_eq_top_iff.2 h5
    rwa [U.isClosed_topologicalClosure.submodule_topologicalClosure_eq] at h11
  exact Submodule.dense_iff_topologicalClosure_eq_top.2 h10

/-- The orbit of the vector under an algebra that contains the `ample S`, `S ∈ M`, is dense. -/
theorem dense_orbit {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]
    (P : A →⋆ₐ[ℂ] (Mult ℕ+ Fock →L[ℂ] Mult ℕ+ Fock)) (h0 : ∀ n, c n ≠ 0) {M : Set (Fock →L[ℂ] Fock)}
    (hM : ∀ T : Fock →L[ℂ] Fock, (∀ S ∈ M, S * T = T * S) → ∃ c : ℂ, T = c • 1) (hs : ∀ S ∈ M, star S ∈ M)
    (hP : ∀ S ∈ M, ∃ x, P x = ample ℕ+ Fock S) : Dense (Set.range fun x => P x (diagVec c hc)) := by
  let U : Submodule ℂ (Mult ℕ+ Fock) := LinearMap.range
    ({ toFun := fun x => P x (diagVec c hc)
       map_add' := fun x y => by rw [map_add]; rfl
       map_smul' := fun a x => by rw [map_smul]; rfl } : A →ₗ[ℂ] Mult ℕ+ Fock)
  refine dense_diagVec hc h0 hM hs U ⟨1, ?_⟩ ?_
  · show P 1 (diagVec c hc) = _
    rw [map_one]; rfl
  · rintro S hS _ ⟨y, rfl⟩
    obtain ⟨x, hx⟩ := hP S hS
    refine ⟨x * y, ?_⟩
    show P (x * y) (diagVec c hc) = ample ℕ+ Fock S (P y (diagVec c hc))
    rw [map_mul, hx]; rfl

end BostConnes

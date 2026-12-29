import Mathlib.Analysis.InnerProductSpace.Projection.Basic

/-!
# Complete reducibility for families of operators closed under adjoints

Let `V` be a finite-dimensional complex vector space with the Hermitian form `⟨v, w⟩ = Σ_p c_p conj(ℓ_p v) ℓ_p w`, where `c_p > 0` and the functionals `ℓ_p` separate vectors.

`exists_proj`: let `a_i` be operators such that the adjoint of each is one of its powers. Then every subspace stable under all `a_i` is the image of a projection that
commutes with them.

*Proof.* The orthogonal projection. ∎

Base field: `ℂ`, because the form must be positive.
-/

set_option autoImplicit false

open scoped InnerProductSpace ComplexConjugate

namespace StableProjection

variable {V P I : Type*} [AddCommGroup V] [Module ℂ V] [Fintype P]

/-- The Hermitian form. -/
noncomputable def herm (c : P → ℝ) (l : P → V →ₗ[ℂ] ℂ) (v w : V) : ℂ := ∑ p, (c p : ℂ) * conj (l p v) * l p w

/-- The Hermitian form is an inner product. -/
noncomputable def core {c : P → ℝ} (hc : ∀ p, 0 < c p) {l : P → V →ₗ[ℂ] ℂ} (hl : ∀ v, (∀ p, l p v = 0) → v = 0) : InnerProductSpace.Core ℂ V :=
  have hself : ∀ v, herm c l v v = ((∑ p, c p * ‖l p v‖ ^ 2 : ℝ) : ℂ) := fun v => by
    rw [herm, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun p _ => ?_
    rw [mul_assoc, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq]; push_cast; ring
  have hnn : ∀ v p, 0 ≤ c p * ‖l p v‖ ^ 2 := fun v p => mul_nonneg (hc p).le (by positivity)
  { inner := herm c l
    conj_inner_symm := fun x y => by
      change conj (herm c l y x) = herm c l x y
      rw [herm, herm, map_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [map_mul, map_mul, Complex.conj_conj, Complex.conj_ofReal]; ring
    re_inner_nonneg := fun x => by
      change 0 ≤ (herm c l x x).re
      rw [hself, Complex.ofReal_re]; exact Finset.sum_nonneg fun p _ => hnn x p
    add_left := fun x y z => by
      change herm c l (x + y) z = herm c l x z + herm c l y z
      rw [herm, herm, herm, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [map_add, map_add]; ring
    smul_left := fun x y r => by
      change herm c l (r • x) y = conj r * herm c l x y
      rw [herm, herm, Finset.mul_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [map_smul, smul_eq_mul, map_mul]; ring
    definite := fun x hx => hl x fun p => by
      change herm c l x x = 0 at hx
      rw [hself, Complex.ofReal_eq_zero, Finset.sum_eq_zero_iff_of_nonneg fun p _ => hnn x p] at hx
      have h1 := (mul_eq_zero.1 (hx p (Finset.mem_univ p))).resolve_left (hc p).ne'
      exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1) }

theorem proj_of_inner {V I : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V] {a : I → Module.End ℂ V}
    (h : ∀ i, ∃ r : ℕ, ∀ v w, ⟪a i v, w⟫_ℂ = ⟪v, (a i ^ r) w⟫_ℂ) (U : Submodule ℂ V) (hU : ∀ i, ∀ v ∈ U, a i v ∈ U) :
    ∃ e : Module.End ℂ V, (∀ i, Commute e (a i)) ∧ (∀ v, e v ∈ U) ∧ ∀ v ∈ U, e v = v := by
  have hpow : ∀ i (r : ℕ), ∀ v ∈ U, (a i ^ r) v ∈ U := fun i r => by
    induction r with
    | zero => exact fun v hv => hv
    | succ r ih => intro v hv; rw [pow_succ, Module.End.mul_apply]; exact ih _ (hU i v hv)
  have hUo : ∀ i, ∀ v ∈ Uᗮ, a i v ∈ Uᗮ := fun i v hv => (Submodule.mem_orthogonal' _ _).2 fun u hu => by
    obtain ⟨r, hr⟩ := h i
    rw [hr]; exact (Submodule.mem_orthogonal' _ _).1 hv _ (hpow i r u hu)
  let p : Module.End ℂ V := (U.starProjection : V →L[ℂ] V).toLinearMap
  refine ⟨p, fun i => LinearMap.ext fun v => ?_, fun v => U.starProjection_apply_mem v, fun v hv => Submodule.starProjection_eq_self_iff.2 hv⟩
  refine Submodule.eq_starProjection_of_mem_of_inner_eq_zero (hU i _ (U.starProjection_apply_mem v)) fun w hw => ?_
  have h1 : v - U.starProjection v ∈ Uᗮ := U.sub_starProjection_mem_orthogonal v
  have h2 := (Submodule.mem_orthogonal' _ _).1 (hUo i _ h1) w hw
  rwa [map_sub] at h2

theorem exists_proj [FiniteDimensional ℂ V] {c : P → ℝ} (hc : ∀ p, 0 < c p) {l : P → V →ₗ[ℂ] ℂ} (hl : ∀ v, (∀ p, l p v = 0) → v = 0)
    {a : I → Module.End ℂ V} (h : ∀ i, ∃ r : ℕ, ∀ v w, herm c l (a i v) w = herm c l v ((a i ^ r) w)) (U : Submodule ℂ V) (hU : ∀ i, ∀ v ∈ U, a i v ∈ U) :
    ∃ e : Module.End ℂ V, (∀ i, Commute e (a i)) ∧ (∀ v, e v ∈ U) ∧ ∀ v ∈ U, e v = v :=
  letI : NormedAddCommGroup V := InnerProductSpace.Core.toNormedAddCommGroup (𝕜 := ℂ) (F := V) (cd := core hc hl)
  letI : InnerProductSpace ℂ V := InnerProductSpace.ofCore (core hc hl).toCore
  proj_of_inner h U hU

end StableProjection

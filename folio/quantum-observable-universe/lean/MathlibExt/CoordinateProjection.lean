import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.InnerProductSpace.Spectrum

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Orthogonal projections in coordinates

For a subspace `K` of `ℂ^I`, `proj K i j` is the entry of the orthogonal projection onto `K`.

* `proj_intertwine`: if `T` maps `K` to `K'` and the adjoint of `T` maps `K'` to `K`, then
  `proj K' T = T proj K`.
* `nonneg_of_eigen`: a Hermitian array `Z` is positive if `0 ≤ t` for each real `t` for which there
  is a nonzero Hermitian `p` with `Z p = t p` that commutes with everything that commutes with `Z`.
-/

namespace CoordinateProjection

open Finset

variable {I I' : Type*} [Fintype I] [Fintype I'] [DecidableEq I] [DecidableEq I']

/-- The entry `i j` of the orthogonal projection onto `K`. -/
noncomputable def proj (K : Submodule ℂ (EuclideanSpace ℂ I)) (i j : I) : ℂ :=
  K.starProjection (EuclideanSpace.single j 1) i

variable (K : Submodule ℂ (EuclideanSpace ℂ I)) (K' : Submodule ℂ (EuclideanSpace ℂ I'))

theorem sum_coord {κ : Type*} (s : Finset κ) (f : κ → EuclideanSpace ℂ I) (i : I) :
    (∑ k ∈ s, f k) i = ∑ k ∈ s, f k i := by
  exact map_sum (EuclideanSpace.proj i : EuclideanSpace ℂ I →L[ℂ] ℂ) f s

theorem sum_proj (ξ : EuclideanSpace ℂ I) (i : I) :
    ∑ j, proj K i j * ξ j = K.starProjection ξ i := by
  have h : ξ = ∑ j, ξ j • EuclideanSpace.single j (1 : ℂ) := by
    ext i
    rw [sum_coord]
    simp
  conv_rhs => rw [h, map_sum, sum_coord]
  simp [proj, mul_comm]

/-- The columns lie in `K`. -/
theorem col_mem (j : I) : (WithLp.toLp 2 fun i => proj K i j) ∈ K :=
  K.starProjection_apply_mem (EuclideanSpace.single j 1)

theorem sum_proj_of_mem {ξ : I → ℂ} (h : WithLp.toLp 2 ξ ∈ K) (i : I) :
    ∑ j, proj K i j * ξ j = ξ i := by
  have := sum_proj K (WithLp.toLp 2 ξ) i
  rw [Submodule.starProjection_eq_self_iff.2 h] at this
  exact this

theorem star_proj (i j : I) : star (proj K i j) = proj K j i := by
  have h := K.inner_starProjection_left_eq_right (EuclideanSpace.single i (1 : ℂ))
    (EuclideanSpace.single j 1)
  simp only [EuclideanSpace.inner_single_right, EuclideanSpace.inner_single_left, map_one,
    one_mul] at h
  rw [proj, proj, h.symm]
  exact star_star _

theorem proj_intertwine {T : I' → I → ℂ}
    (h1 : ∀ ξ : I → ℂ, WithLp.toLp 2 ξ ∈ K → (WithLp.toLp 2 fun i => ∑ j, T i j * ξ j) ∈ K')
    (h2 : ∀ ξ : I' → ℂ, WithLp.toLp 2 ξ ∈ K' →
      (WithLp.toLp 2 fun j => ∑ i, star (T i j) * ξ i) ∈ K) (a : I') (b : I) :
    ∑ i, proj K' a i * T i b = ∑ j, T a j * proj K j b := by
  have e1 := sum_proj_of_mem K' (h1 _ (col_mem K b)) a
  have e2 := sum_proj_of_mem K (h2 _ (col_mem K' a)) b
  rw [← e1]
  have e3 : ∑ i, proj K' a i * T i b = star (∑ i, star (T i b) * proj K' i a) := by
    rw [star_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [star_mul, star_star, star_proj]
  rw [e3, ← e2, star_sum]
  simp only [star_mul, star_sum, star_star, star_proj, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

/-- The linear map with entries `Z i j`. -/
noncomputable def op (Z : I → I → ℂ) : EuclideanSpace ℂ I →ₗ[ℂ] EuclideanSpace ℂ I where
  toFun ξ := WithLp.toLp 2 fun i => ∑ j, Z i j * ξ j
  map_add' x y := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c x := by ext i; simp [mul_sum, mul_left_comm]

theorem op_apply (Z : I → I → ℂ) (ξ : EuclideanSpace ℂ I) (i : I) :
    op Z ξ i = ∑ j, Z i j * ξ j := rfl

theorem inner_eq (ξ η : EuclideanSpace ℂ I) : inner ℂ ξ η = ∑ i, star (ξ i) * η i := by
  rw [PiLp.inner_apply]
  exact sum_congr rfl fun i _ => by rw [RCLike.inner_apply, mul_comm]; rfl

theorem op_symmetric {Z : I → I → ℂ} (hZ : ∀ i j, star (Z i j) = Z j i) :
    (op Z).IsSymmetric := by
  intro ξ η
  rw [inner_eq, inner_eq]
  simp only [op_apply, star_sum, star_mul, hZ, sum_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

theorem nonneg_of_eigen {Z : I → I → ℂ} (hZ : ∀ i j, star (Z i j) = Z j i)
    (H : ∀ (t : ℝ) (p : I → I → ℂ), (∀ i j, star (p i j) = p j i) →
      (∀ i j, ∑ k, Z i k * p k j = t * p i j) →
      (∀ S : I → I → ℂ, (∀ i j, ∑ k, S i k * Z k j = ∑ k, Z i k * S k j) →
        ∀ i j, ∑ k, p i k * S k j = ∑ k, S i k * p k j) →
      (∃ i j, p i j ≠ 0) → 0 ≤ t) (ω : I → ℂ) :
    0 ≤ (∑ i, ∑ j, star (ω i) * (Z i j * ω j)).re ∧
      (∑ i, ∑ j, star (ω i) * (Z i j * ω j)).im = 0 := by
  have hs := op_symmetric hZ
  have hn : Module.finrank ℂ (EuclideanSpace ℂ I) = Fintype.card I := finrank_euclideanSpace
  let b := hs.eigenvectorBasis hn
  have hb : ∀ k, op Z (b k) = (hs.eigenvalues hn k : ℂ) • b k := hs.apply_eigenvectorBasis hn
  have ht : ∀ k, 0 ≤ hs.eigenvalues hn k := by
    intro k
    set t := hs.eigenvalues hn k with htdef
    let K := Module.End.eigenspace (op Z) (t : ℂ)
    have hmem : ∀ ξ : I → ℂ, WithLp.toLp 2 ξ ∈ K ↔ ∀ i, ∑ j, Z i j * ξ j = t * ξ i := fun ξ => by
      rw [Module.End.mem_eigenspace_iff]
      exact ⟨fun h i => congrFun (congrArg WithLp.ofLp h) i, fun h => by ext i; exact h i⟩
    refine H t (proj K) (star_proj K) (fun i j => (hmem _).1 (col_mem K j) i) ?_ ?_
    · intro S hS i j
      have inv : ∀ S : I → I → ℂ, (∀ i j, ∑ k, S i k * Z k j = ∑ k, Z i k * S k j) →
          ∀ ξ : I → ℂ, WithLp.toLp 2 ξ ∈ K → (WithLp.toLp 2 fun i => ∑ j, S i j * ξ j) ∈ K := by
        intro S hS ξ hξ
        rw [hmem] at hξ ⊢
        intro i
        calc ∑ j, Z i j * ∑ l, S j l * ξ l = ∑ l, (∑ j, Z i j * S j l) * ξ l := by
              simp only [mul_sum, sum_mul]; rw [sum_comm]; simp only [mul_assoc]
          _ = ∑ l, (∑ j, S i j * Z j l) * ξ l := by simp only [hS]
          _ = ∑ j, S i j * ∑ l, Z j l * ξ l := by
              simp only [mul_sum, sum_mul]; rw [sum_comm]; simp only [mul_assoc]
          _ = _ := by simp only [hξ, mul_sum]; exact sum_congr rfl fun j _ => by ring
      refine proj_intertwine K K (inv S hS) (inv (fun j i => star (S i j)) fun i j => ?_) i j
      have := congrArg star (hS j i)
      simp only [star_sum, star_mul, hZ] at this
      simpa only [mul_comm] using this.symm
    · by_contra hc
      push_neg at hc
      have hbk : b k ∈ K := Module.End.mem_eigenspace_iff.2 (hb k)
      have h0 : b k = 0 := by
        ext i
        have := sum_proj K (b k) i
        rw [Submodule.starProjection_eq_self_iff.2 hbk] at this
        rw [← this]
        simp [hc]
      have := b.orthonormal.ne_zero k
      exact this h0
  have key : (∑ i, ∑ j, star (ω i) * (Z i j * ω j)) =
      ((∑ k, hs.eigenvalues hn k * Complex.normSq (inner ℂ (b k) (WithLp.toLp 2 ω)) : ℝ) : ℂ) := by
    have e1 : (∑ i, ∑ j, star (ω i) * (Z i j * ω j)) =
        inner ℂ (WithLp.toLp 2 ω : EuclideanSpace ℂ I) (op Z (WithLp.toLp 2 ω)) := by
      rw [inner_eq]; simp only [op_apply, mul_sum]; rfl
    rw [e1, ← b.sum_inner_mul_inner, Complex.ofReal_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [← hs (b k), hb, inner_smul_left, Complex.conj_ofReal, Complex.ofReal_mul,
      ← Complex.mul_conj, inner_conj_symm]
    ring
  rw [key]
  exact ⟨by rw [Complex.ofReal_re]; exact sum_nonneg fun k _ =>
    mul_nonneg (ht k) (Complex.normSq_nonneg _), Complex.ofReal_im _⟩

end CoordinateProjection

import QOU.Transcendental.MathlibExt.Kesten.RegularRepresentation
import MathlibExt.CompactQuantum.Fell
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Almost invariant vectors make a compact quantum group amenable

Let the coefficients of a unitary corepresentation `u` of dimension `n` generate `A`. If `L²` of the Haar
state has vectors `x` with `n ‖x‖² - Re ⟨x, χ(u) x⟩ ≤ δ ‖x‖²` for every `δ > 0`, then
`‖π(a)‖ ≤ ‖λ(a)‖` for every *-representation `π` of `A`: the reduced norm is the full norm.

The proof replaces the step "the counit extends to `A_red`, so `A` is amenable" of the paper, which cites
Blanchard, by a direct one:

1. Fell absorption (`MathlibExt.CompactQuantum.haar_absorb_sum`): for a coefficient
   `φ(b) = ⟨ξ, π(b) ξ⟩`, the functional `Ψ = (⟨x, · x⟩ ⊗ φ) Δ` is a Gram sum
   `Σ h(z_p* b z_{p'}) ⟨ζ_p, ζ_{p'}⟩`. In an orthonormal basis of the span of the `ζ_p` it is a sum of terms
   `⟨y, b y⟩`, so `Ψ(a* a) ≤ ‖λ(a)‖² Ψ(1)`.
2. `Ψ(1) = ‖x‖² ‖ξ‖²`, and `Ψ(a* a)` tends to `‖x‖² ‖π(a) ξ‖²` when `x` is almost invariant.

Archimedean step: T3 norm_le_norm_lam

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1.
-/

set_option autoImplicit false

open Finset TensorProduct Coalgebra MathlibExt.CompactQuantum

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- If `L²` has almost invariant vectors for a corepresentation that generates `A`, every
*-representation of `A` is bounded by the regular one. -/
theorem norm_le_norm_lam (V : G.GNS) {ι : Type w} [Fintype ι] [DecidableEq ι]
    {u : UnitaryCorep ℂ A ι} (hu : Generates u) (h : ∀ δ > 0, ∃ x : A, x ≠ 0 ∧
      Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x)
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (π : A →⋆ₐ[ℂ] (H →L[ℂ] H)) (a : A) : ‖π a‖ ≤ ‖V.lam a‖ := by
  have hvec : ∀ x, ‖V.vec x‖ ^ 2 = G.nsq x := fun x => by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), V.inner_vec]; rfl
  have cs : ∀ x y, ‖G.haar (star x * y)‖ ≤ ‖V.vec x‖ * ‖V.vec y‖ := fun x y => by
    rw [← V.inner_vec]; exact norm_inner_le_norm _ _
  -- a Gram sum is a sum of squares
  have gram : ∀ {P : Type (max v w)} (S : Finset P) (z : P → A) (ζ : P → H) (a : A) (C : ℝ)
      (_ : ∀ x, G.nsq (a * x) ≤ C * G.nsq x),
      (∑ p ∈ S, ∑ p' ∈ S, G.haar (star (z p) * (star a * a) * z p') * inner ℂ (ζ p) (ζ p')).re
        ≤ C * (∑ p ∈ S, ∑ p' ∈ S, G.haar (star (z p) * 1 * z p') * inner ℂ (ζ p) (ζ p')).re := by
    intro P S z ζ a C hC
    let E := Submodule.span ℂ (ζ '' (S : Set P))
    haveI : FiniteDimensional ℂ E := FiniteDimensional.span_of_finite ℂ (S.finite_toSet.image ζ)
    let e := stdOrthonormalBasis ℂ E
    have hE : ∀ p ∈ S, ζ p ∈ E := fun p hp => Submodule.subset_span ⟨p, hp, rfl⟩
    have hζ : ∀ p ∈ S, ∀ p' ∈ S, inner ℂ (ζ p) (ζ p')
        = ∑ i, inner ℂ (ζ p) (e i : H) * inner ℂ (e i : H) (ζ p') := fun p hp p' hp' =>
      (e.sum_inner_mul_inner (⟨ζ p, hE p hp⟩ : E) (⟨ζ p', hE p' hp'⟩ : E)).symm
    let y := fun i => ∑ p ∈ S, (inner ℂ (e i : H) (ζ p) : ℂ) • z p
    have key : ∀ c : A, ∑ p ∈ S, ∑ p' ∈ S, G.haar (star (z p) * c * z p') * inner ℂ (ζ p) (ζ p')
        = ∑ i, G.haar (star (y i) * c * y i) := by
      intro c
      have h1 : ∀ i, G.haar (star (y i) * c * y i) = ∑ p ∈ S, ∑ p' ∈ S,
          G.haar (star (z p) * c * z p') * (inner ℂ (ζ p) (e i : H) * inner ℂ (e i : H) (ζ p')) := by
        intro i
        simp only [y, star_sum, sum_mul, mul_sum, map_sum, star_smul, smul_mul_assoc, mul_smul_comm,
          map_smul, smul_eq_mul]
        rw [sum_comm]
        refine sum_congr rfl fun p _ => sum_congr rfl fun p' _ => ?_
        rw [show star (inner ℂ (e i : H) (ζ p) : ℂ) = inner ℂ (ζ p) (e i : H) from inner_conj_symm _ _]
        ring
      rw [sum_congr rfl fun i (_ : i ∈ univ) => h1 i]
      symm
      rw [sum_comm]
      refine sum_congr rfl fun p hp => ?_
      rw [sum_comm]
      refine sum_congr rfl fun p' hp' => ?_
      rw [hζ p hp p' hp', Finset.mul_sum]
    rw [key, key, Complex.re_sum, Complex.re_sum, mul_sum]
    refine sum_le_sum fun i _ => ?_
    have := hC (y i)
    simp only [nsq, re, star_mul] at this
    rwa [mul_one, show star (y i) * (star a * a) * y i = star (y i) * star a * (a * y i) by noncomm_ring]
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg (V.lam a)) fun ξ => ?_
  -- the coefficient `b ↦ ⟨ξ, π(b) ξ⟩`
  let φ : A →ₗ[ℂ] ℂ :=
    { toFun := fun b => inner ℂ ξ (π b ξ)
      map_add' := fun a b => by rw [map_add, ContinuousLinearMap.add_apply, inner_add_right]
      map_smul' := fun c a => by
        rw [map_smul, ContinuousLinearMap.smul_apply, inner_smul_right]; rfl }
  have hφ : ∀ a b, φ (star a * b) = inner ℂ (π a ξ) (π b ξ) := fun a b => by
    show inner ℂ ξ (π (star a * b) ξ) = _
    rw [map_mul, map_star, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.mul_apply,
      ContinuousLinearMap.adjoint_inner_right]
  refine le_of_sq_le_sq ?_ (by positivity)
  set C := ‖V.lam a‖ ^ 2
  have hC : ∀ x, G.nsq (a * x) ≤ C * G.nsq x := fun x => by
    rw [← hvec, ← hvec, ← mul_pow, ← V.lam_vec]
    exact pow_le_pow_left₀ (norm_nonneg _) (ContinuousLinearMap.le_opNorm _ _) 2
  rw [mul_pow]
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨T, hT⟩ := TensorProduct.exists_finset (comul (R := ℂ) (star a * a))
  set M := ∑ p ∈ T, ‖φ p.2‖
  have hM : 0 ≤ M := sum_nonneg fun _ _ => norm_nonneg _
  -- one `δ` for all the terms of `Δ(a* a)`
  obtain ⟨δ, hδ, hδT⟩ : ∃ δ > 0, ∀ p ∈ T, ∀ x : A,
      Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x →
        G.nsq (p.1 * x - counit (R := ℂ) p.1 • x) ≤ (ε / (M + 1)) ^ 2 * G.nsq x := by
    clear_value M
    clear hT
    induction T using Finset.cons_induction_on with
    | empty => exact ⟨1, one_pos, by simp⟩
    | cons p T _ ih =>
      obtain ⟨δ, hδ, h1⟩ := ih
      obtain ⟨δ', hδ', h2⟩ : ∃ δ > 0, ∀ x : A, Fintype.card ι * G.nsq x - G.re x (u.character * x) ≤ δ * G.nsq x →
          G.nsq (p.1 * x - counit (R := ℂ) p.1 • x) ≤ (ε / (M + 1)) ^ 2 * G.nsq x := by
        obtain ⟨e, n, he, hn, h2⟩ := (G.tame hu p.1).2 ((ε / (M + 1)) ^ 2) (1 : ℝ) (by positivity) one_pos
        refine ⟨e / n, div_pos he hn, fun x hx => ?_⟩
        rw [div_mul_eq_mul_div, le_div_iff₀ hn, mul_comm] at hx
        simpa only [one_mul] using h2 x hx
      refine ⟨min δ δ', lt_min hδ hδ', fun p' hp' x hx => ?_⟩
      have h0 := G.nsq_nonneg x
      rcases Finset.mem_cons.1 hp' with rfl | hp'
      · exact h2 x (hx.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h0))
      · exact h1 p' hp' x (hx.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h0))
  obtain ⟨x, hx, hxδ⟩ := h δ hδ
  have hpos : 0 < G.nsq x := G.haar_pos x hx
  -- Fell absorption for `x`, and the Gram inequality
  obtain ⟨P, S, z, ζ, hP⟩ : ∃ (P : Type (max v w)) (S : Finset P) (z : P → A) (ζ : P → H), ∀ b,
      pair (sandwich G.haar (star x) x) φ (comul b)
        = ∑ p ∈ S, ∑ p' ∈ S, G.haar (star (z p) * b * z p') * inner ℂ (ζ p) (ζ p') := by
    let c := G.basis.repr x
    have hx : x = ∑ I ∈ c.support, c I • (G.irr I.1).mat I.2.1 I.2.2 := by
      conv_lhs => rw [← G.basis.linearCombination_repr x]
      rw [Finsupp.linearCombination_apply]
      exact sum_congr rfl fun I _ => by rw [← G.basis_apply]
    refine ⟨Σ I : (Σ a, G.J a × G.J a), G.J I.1, c.support.sigma fun _ => univ,
      fun p => c p.1 • (G.irr p.1.1).mat p.1.2.1 p.2,
      fun p => π (star ((G.irr p.1.1).mat p.1.2.2 p.2)) ξ, fun b => ?_⟩
    have := haar_absorb_sum G.haar φ G.haar_inv c.support (fun I => (G.irr I.1).mat)
      (fun I => (G.irr I.1).comul_mat) (fun I => G.comul_star_mat (G.irr I.1).toCorep)
      (fun I => (G.irr I.1).mat_mul_star) (fun I => I.2.1) (fun I => I.2.2) c b
    rw [← hx] at this
    simpa only [hφ] using this
  have h1 := gram S z ζ a C hC
  rw [← hP, ← hP, Bialgebra.comul_one, Algebra.TensorProduct.one_def, pair_tmul, sandwich_apply,
    one_mul] at h1
  have h2 : φ 1 = ((‖ξ‖ ^ 2 : ℝ) : ℂ) := by
    show inner ℂ ξ (π 1 ξ) = _
    rw [map_one, ContinuousLinearMap.one_apply, inner_self_eq_norm_sq_to_K]; norm_cast
  have h3 : φ (star a * a) = ((‖π a ξ‖ ^ 2 : ℝ) : ℂ) := by
    rw [hφ, inner_self_eq_norm_sq_to_K]; norm_cast
  rw [h2, Complex.re_mul_ofReal, show (G.haar (star x * x)).re = G.nsq x from rfl] at h1
  -- the functional is close to its value on an invariant vector
  have h4 : ‖pair (sandwich G.haar (star x) x) φ (comul (star a * a))
      - G.haar (star x * x) * φ (star a * a)‖ ≤ ε * G.nsq x := by
    have e1 : φ (star a * a) = ∑ p ∈ T, counit (R := ℂ) p.1 * φ p.2 := by
      have := congrArg (fun t => φ (TensorProduct.lid ℂ A t))
        (rTensor_counit_comul (R := ℂ) (star a * a))
      rw [hT] at this
      simpa [map_sum] using this.symm
    have e2 : pair (sandwich G.haar (star x) x) φ (comul (star a * a))
        - G.haar (star x * x) * φ (star a * a)
        = ∑ p ∈ T, G.haar (star x * (p.1 * x - counit (R := ℂ) p.1 • x)) * φ p.2 := by
      rw [hT, e1, map_sum, mul_sum, ← sum_sub_distrib]
      refine sum_congr rfl fun p _ => ?_
      rw [pair_tmul, sandwich_apply, mul_sub, map_sub, mul_smul_comm, map_smul, smul_eq_mul]
      ring
    rw [e2]
    calc _ ≤ ∑ p ∈ T, ε / (M + 1) * G.nsq x * ‖φ p.2‖ := by
          refine norm_sum_le_of_le _ fun p hp => ?_
          rw [norm_mul]
          refine mul_le_mul_of_nonneg_right ((cs _ _).trans ?_) (norm_nonneg _)
          have h5 := hδT p hp x hxδ
          rw [← hvec, ← hvec, ← mul_pow] at h5
          have h6 := le_of_sq_le_sq h5 (by positivity)
          rw [← hvec]
          nlinarith [mul_le_mul_of_nonneg_left h6 (norm_nonneg (V.vec x))]
      _ = ε * (M / (M + 1)) * G.nsq x := by rw [← mul_sum]; ring
      _ ≤ ε * 1 * G.nsq x := by
          have : M / (M + 1) ≤ 1 := (div_le_one (by positivity)).2 (by linarith)
          gcongr
      _ = _ := by rw [mul_one]
  have h5 := (Complex.abs_re_le_norm _).trans h4
  rw [Complex.sub_re, h3, Complex.re_mul_ofReal, show (G.haar (star x * x)).re = G.nsq x from rfl]
    at h5
  have h6 := (abs_le.1 h5).1
  refine le_of_mul_le_mul_right ?_ hpos
  nlinarith

end MathlibExt.CompactQuantumGroup

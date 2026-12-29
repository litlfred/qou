/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.AdjointUnits
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The adjoint representation of `SU(V)` is irreducible

`V` is a complex inner product space of finite dimension `n`. A complex subspace of the traceless
endomorphisms of `V` that is stable under conjugation by every unitary of determinant one is zero
or everything (`special_unitary_irreducible`). For `n = 3` this is the octet in `3 ⊗ 3̄ = 8 ⊕ 1`;
its dimension is `n² - 1` (`finrank_ker_trace`, over any commutative ring).

The proof passes from the unitary group to the elementary automorphisms `1 ± unit i j` without
derivatives. If `A³ = -A` and `A` is skew-adjoint, then `1 + s A + (1 - c) A²` is unitary for real
`c² + s² = 1`. The difference of the conjugations by it and by its inverse is
`2 s ([A, x] + (1 - c)(A x A² - A² x A))`, so the two rotations `(c, s) = (0, 1)` and `(3/5, 4/5)`
give `[A, x]`. The elements `unit i j - unit j i` and `i (unit i j + unit j i)` are such `A`, and
they span `unit i j`.

Ref: [fulton-harris1991] §12, §13.
-/

set_option autoImplicit false

open Module ComplexConjugate

open scoped InnerProductSpace

namespace MathlibExt.Adjoint

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

/-- `N` is stable under conjugation by the unitary automorphisms of determinant one. -/
def SpecialUnitaryStable (N : Submodule ℂ (End ℂ V)) : Prop :=
  ∀ g : V ≃ₗᵢ[ℂ] V, LinearMap.det (g.toLinearEquiv : V →ₗ[ℂ] V) = 1 → ∀ x ∈ N,
    (g.toLinearEquiv : V →ₗ[ℂ] V) ∘ₗ x ∘ₗ (g.symm.toLinearEquiv : V →ₗ[ℂ] V) ∈ N

/-- The determinant of a unitary has absolute value one. -/
theorem norm_det_unitary (g : V ≃ₗᵢ[ℂ] V) :
    ‖LinearMap.det (g.toLinearEquiv : V →ₗ[ℂ] V)‖ = 1 := by
  let a := stdOrthonormalBasis ℂ V
  have h := a.toBasis.det_comp (g.toLinearEquiv : V →ₗ[ℂ] V) a.toBasis
  rw [a.toBasis.det_self, mul_one] at h
  rw [← h]
  convert a.det_to_matrix_orthonormalBasis (a.map g) using 3
  funext i; simp [OrthonormalBasis.map_apply]

/-- Conjugation by a unitary equals conjugation by a unitary of determinant one: rescale by an
`n`-th root of the determinant. -/
theorem SpecialUnitaryStable.unitary {N : Submodule ℂ (End ℂ V)} (h : SpecialUnitaryStable N)
    (hV : finrank ℂ V ≠ 0) (g : V ≃ₗᵢ[ℂ] V) {x : End ℂ V} (hx : x ∈ N) :
    (g.toLinearEquiv : V →ₗ[ℂ] V) ∘ₗ x ∘ₗ (g.symm.toLinearEquiv : V →ₗ[ℂ] V) ∈ N := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq
    (LinearMap.det (g.toLinearEquiv : V →ₗ[ℂ] V))⁻¹ (Nat.pos_of_ne_zero hV)
  have hd := norm_det_unitary g
  have hz1 : ‖z‖ = 1 := by
    have : ‖z‖ ^ finrank ℂ V = 1 := by rw [← norm_pow, hz, norm_inv, hd, inv_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg z) hV).1 this
  have hz0 : z ≠ 0 := norm_ne_zero_iff.1 (by rw [hz1]; exact one_ne_zero)
  let e : V ≃ₗᵢ[ℂ] V := ⟨LinearEquiv.smulOfNeZero ℂ V z hz0, fun v => by
    change ‖z • v‖ = ‖v‖; rw [norm_smul, hz1, one_mul]⟩
  have key : ((g.trans e).toLinearEquiv : V →ₗ[ℂ] V) = z • (g.toLinearEquiv : V →ₗ[ℂ] V) := by
    ext v; rfl
  have := h (g.trans e) (by
    rw [key, LinearMap.det_smul, hz]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.1 (by rw [hd]; exact one_ne_zero))) x hx
  convert this using 1
  ext v
  change g (x (g.symm v)) = z • g (x (g.symm (e.symm v)))
  have hs : e.symm v = z⁻¹ • v := by
    refine e.injective ?_
    rw [e.apply_symm_apply]
    change v = z • z⁻¹ • v
    rw [smul_smul, mul_inv_cancel₀ hz0, one_smul]
  rw [hs]
  simp [smul_smul, hz0]

/-- The same for a pair of mutually inverse endomorphisms that are adjoint to each other. -/
theorem SpecialUnitaryStable.pair {N : Submodule ℂ (End ℂ V)} (h : SpecialUnitaryStable N)
    (hV : finrank ℂ V ≠ 0) {g g' : End ℂ V} (h1 : g * g' = 1) (h2 : g' * g = 1)
    (ha : ∀ v w, ⟪g v, w⟫_ℂ = ⟪v, g' w⟫_ℂ) {x : End ℂ V} (hx : x ∈ N) : g * x * g' ∈ N := by
  let e : V ≃ₗᵢ[ℂ] V := (LinearEquiv.ofLinear g g' h1 h2).isometryOfInner fun v w => by
    change ⟪g v, g w⟫_ℂ = ⟪v, w⟫_ℂ
    rw [ha, ← Module.End.mul_apply, h2, Module.End.one_apply]
  exact h.unitary hV e hx

/-- `A³ = -A`, `c² + s² = 1`: the elements `1 ± s A + (1 - c) A²` are inverse to each other. -/
theorem rotation_mul {A : End ℂ V} (hA : A * A * A = -A) {c s : ℂ} (hcs : c ^ 2 + s ^ 2 = 1) :
    (1 + s • A + (1 - c) • (A * A)) * (1 - s • A + (1 - c) • (A * A)) = 1 := by
  have h4 : A * A * (A * A) = -(A * A) := by rw [← mul_assoc, hA, neg_mul]
  have h3 : A * (A * A) = -A := by rw [← mul_assoc, hA]
  simp only [mul_add, add_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, h4, h3,
    hA]
  generalize A * A = B
  linear_combination (norm := module) -hcs • B

/-- Stability under the unitary group gives stability under commutation with a skew-adjoint `A`
that satisfies `A³ = -A`. -/
theorem SpecialUnitaryStable.commutator {N : Submodule ℂ (End ℂ V)} (h : SpecialUnitaryStable N)
    (hV : finrank ℂ V ≠ 0) {A : End ℂ V} (hA : A * A * A = -A)
    (hs : ∀ v w, ⟪A v, w⟫_ℂ = -⟪v, A w⟫_ℂ) {x : End ℂ V} (hx : x ∈ N) : A * x - x * A ∈ N := by
  have key : ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → s ≠ 0 →
      A * x - x * A + (1 - c : ℂ) • (A * x * (A * A) - A * A * x * A) ∈ N := by
    intro c s hcs hs0
    have hcs' : (c : ℂ) ^ 2 + (s : ℂ) ^ 2 = 1 := by exact_mod_cast hcs
    have hcs'' : (c : ℂ) ^ 2 + (-s : ℂ) ^ 2 = 1 := by rw [neg_sq]; exact hcs'
    have r1 := rotation_mul hA hcs'
    have r2 := rotation_mul hA hcs''
    simp only [neg_smul, sub_neg_eq_add] at r2
    rw [← sub_eq_add_neg] at r2
    have ad : ∀ t : ℝ, ∀ v w, ⟪(1 + (t : ℂ) • A + (1 - c : ℂ) • (A * A)) v, w⟫_ℂ
        = ⟪v, (1 - (t : ℂ) • A + (1 - c : ℂ) • (A * A)) w⟫_ℂ := by
      intro t v w
      have e : ((1 : ℂ) - c) = ((1 - c : ℝ) : ℂ) := by push_cast; rfl
      simp only [e, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
        Module.End.one_apply, Module.End.mul_apply, inner_add_left, inner_add_right,
        inner_sub_right, inner_smul_left, inner_smul_right, hs, Complex.conj_ofReal]
      ring
    have m1 := h.pair hV r1 r2 (ad s) hx
    have ad' := ad (-s)
    simp only [Complex.ofReal_neg, neg_smul, sub_neg_eq_add] at ad'
    simp only [← sub_eq_add_neg] at ad'
    have m2 := h.pair hV r2 r1 ad' hx
    have hs0' : (s : ℂ) ≠ 0 := by exact_mod_cast hs0
    have m3 := N.smul_mem ((2 * s : ℂ)⁻¹) (N.sub_mem m1 m2)
    convert m3 using 1
    rw [eq_inv_smul_iff₀ (mul_ne_zero two_ne_zero hs0')]
    simp only [mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm, smul_add, smul_sub, smul_smul, ← mul_assoc]
    module
  have k1 := key 0 1 (by norm_num) one_ne_zero
  have k2 := key (3 / 5) (4 / 5) (by norm_num) (by norm_num)
  have := N.sub_mem (N.smul_mem (5 / 3 : ℂ) k2) (N.smul_mem (2 / 3 : ℂ) k1)
  convert this using 1
  push_cast
  module

/-- **The adjoint representation of `SU(V)` is irreducible.** A complex subspace of the traceless
endomorphisms that is stable under conjugation by the unitary automorphisms of determinant one is
zero or everything. -/
theorem special_unitary_irreducible (N : Submodule ℂ (End ℂ V))
    (hN : N ≤ LinearMap.ker (LinearMap.trace ℂ V)) (h : SpecialUnitaryStable N) :
    N = ⊥ ∨ N = LinearMap.ker (LinearMap.trace ℂ V) := by
  by_cases hV : finrank ℂ V = 0
  · have := Module.finrank_zero_iff.1 hV
    have : Subsingleton (End ℂ V) := ⟨fun f g => LinearMap.ext fun v => Subsingleton.elim _ _⟩
    exact Or.inl (Subsingleton.elim _ _)
  let a := stdOrthonormalBasis ℂ V
  let b := a.toBasis
  have hu : ∀ i j v w, ⟪unit b i j v, w⟫_ℂ = ⟪v, unit b j i w⟫_ℂ := by
    intro i j v w
    have r : ∀ v i, b.repr v i = ⟪a i, v⟫_ℂ := fun v i => by
      rw [← a.repr_apply_apply]; rfl
    have hb : ∀ i, b i = a i := fun i => by simp [b]
    rw [unit_apply, unit_apply, inner_smul_left, inner_smul_right, r, r, hb, hb, inner_conj_symm,
      mul_comm]
  have ad : ∀ i j, i ≠ j → ∀ x ∈ N, unit b i j * x - x * unit b i j ∈ N := by
    intro i j hij x hx
    have e1 := unit_mul_ne b i j (Ne.symm hij)
    have e2 := unit_mul_ne b j i hij
    have e3 := unit_mul_ne b j j (Ne.symm hij)
    have e4 := unit_mul_ne b i i hij
    have m1 := h.commutator hV (A := unit b i j - unit b j i) (by
      simp [mul_sub, sub_mul, e1, e2, e3, e4, neg_add_eq_sub]) (fun v w => by
      simp only [LinearMap.sub_apply, inner_sub_left, inner_sub_right, hu]; ring) hx
    have m2 := h.commutator hV (A := Complex.I • (unit b i j + unit b j i)) (by
      simp [mul_add, add_mul, smul_smul, e1, e2, e3, e4, add_comm]) (fun v w => by
      simp only [LinearMap.add_apply, LinearMap.smul_apply, inner_add_left, inner_add_right,
        inner_smul_left, inner_smul_right, hu, Complex.conj_I]; ring) hx
    have := N.smul_mem (1 / 2 : ℂ) (N.sub_mem m1 (N.smul_mem Complex.I m2))
    convert this using 1
    simp only [smul_mul_assoc, mul_smul_comm, ← smul_sub, smul_smul, Complex.I_mul_I, sub_mul,
      mul_sub, add_mul, mul_add]
    module
  refine eq_bot_or_eq_of_isField (b := b) (Field.toIsField ℂ) (fun i j hij x hx => ?_) ?_ hN
  · have m1 := ad i j hij x hx
    have m2 := ad i j hij _ m1
    have e1 := unit_mul_ne b i j (Ne.symm hij)
    have m3 : unit b i j * x * unit b i j ∈ N := by
      have := N.smul_mem (-(1 / 2) : ℂ) m2
      convert this using 1
      have e2 : unit b i j * (unit b i j * x) = 0 := by rw [← mul_assoc, e1, zero_mul]
      have e3 : x * unit b i j * unit b i j = 0 := by rw [mul_assoc, e1, mul_zero]
      simp only [mul_sub, sub_mul, e2, e3, ← mul_assoc]
      module
    constructor
    · convert N.sub_mem (N.add_mem hx m1) m3 using 1
      noncomm_ring
    · convert N.sub_mem (N.sub_mem hx m1) m3 using 1
      noncomm_ring
  · rw [← finrank_eq_card_basis b]; exact_mod_cast hV

end MathlibExt.Adjoint

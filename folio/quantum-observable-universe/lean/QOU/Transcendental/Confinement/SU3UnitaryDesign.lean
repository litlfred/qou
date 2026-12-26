import MathlibExt.UnitaryDesign
import QOU.Transcendental.Confinement.SU3WilsonAreaLaw

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Twenty-seven elements of `SU(3)` with the Haar averages of degree two

In an orthonormal basis `b j`, `j : ZMod 3`, let `h (a, m, c)` send `b j` to
`ω ^ (c + m j) • b (j + a)`: a cyclic shift, times a diagonal of cube roots of unity, times a
central one. These 27 operators are unitary with determinant `1`, and they form a
`UnitaryDesign.Design`: averaging over them gives the same first and second moments of the trace
as Haar measure. The sums over `c` vanish because `ω` has order 3. The sum of `|tr (h N)|²` is
Parseval on `ZMod 3` along each cyclic diagonal of `N`.

Archimedean step: T3 `exists_design`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset ComplexConjugate UnitaryDesign

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The trace of an operator, as a positive trace. -/
noncomputable def opTrace (h3 : Module.finrank ℂ V = 3) : Trace (V →L[ℂ] V) :=
  let b := stdOrthonormalBasis ℂ V
  have key : ∀ f : V →L[ℂ] V, LinearMap.trace ℂ V (f : V →ₗ[ℂ] V) = ∑ i, inner ℂ (b i) (f (b i)) := by
    intro f
    rw [LinearMap.trace_eq_matrix_trace ℂ b.toBasis]
    refine sum_congr rfl fun i _ => ?_
    change LinearMap.toMatrix b.toBasis b.toBasis (f : V →ₗ[ℂ] V) i i = _
    rw [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis, OrthonormalBasis.coe_toBasis_repr_apply,
      OrthonormalBasis.repr_apply_apply]
    rfl
  { τ := (LinearMap.trace ℂ V).comp (ContinuousLinearMap.coeLM ℂ)
    comm := fun f g => LinearMap.trace_mul_comm ℂ (f : V →ₗ[ℂ] V) g
    star' := fun f => by
      change LinearMap.trace ℂ V ((star f : V →L[ℂ] V) : V →ₗ[ℂ] V) = conj (LinearMap.trace ℂ V _)
      rw [key]
      change _ = conj (LinearMap.trace ℂ V (f : V →ₗ[ℂ] V))
      rw [key, map_sum]
      refine sum_congr rfl fun i _ => ?_
      rw [inner_conj_symm, ContinuousLinearMap.star_eq_adjoint,
        ContinuousLinearMap.adjoint_inner_right]
    one := by
      change LinearMap.trace ℂ V (1 : V →ₗ[ℂ] V) = 3
      rw [LinearMap.trace_one, h3]; norm_num
    nonneg := fun f => by
      change 0 ≤ (LinearMap.trace ℂ V ((star f * f : V →L[ℂ] V) : V →ₗ[ℂ] V)).re
      rw [key, Complex.re_sum]
      refine sum_nonneg fun i _ => ?_
      change 0 ≤ (inner ℂ (b i) ((star f) (f (b i)))).re
      rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right]
      exact inner_self_nonneg (𝕜 := ℂ) }

/-- **`SU(3)` contains a finite family with the Haar averages of degree at most two.** -/
theorem exists_design (h3 : Module.finrank ℂ V = 3) :
    ∃ d : Design (opTrace h3) (ZMod 3 × ZMod 3 × ZMod 3), ∀ i, ∃ g : SU V, op g = d.h i := by
  let b : OrthonormalBasis (ZMod 3) ℂ V := (stdOrthonormalBasis ℂ V).reindex (finCongr h3)
  let ω : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)
  have hω : IsPrimitiveRoot ω 3 := by simpa [ω] using Complex.isPrimitiveRoot_exp 3 (by norm_num)
  have hω3 : ω ^ 3 = 1 := hω.pow_eq_one
  have hω1 : conj ω * ω = 1 := by
    rw [← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq, hω.norm'_eq_one (by norm_num)]
    simp
  have hω0 : 1 + ω + ω ^ 2 = 0 := by
    have := hω.geom_sum_eq_zero (by norm_num); simpa [sum_range_succ] using this
  let ψ : ZMod 3 → ℂ := fun v => ω ^ v.val
  have ψadd : ∀ u v, ψ (u + v) = ψ u * ψ v := fun u v => by
    change ω ^ (u + v).val = ω ^ u.val * ω ^ v.val
    rw [← pow_add, ZMod.val_add]
    conv_rhs => rw [← Nat.div_add_mod (u.val + v.val) 3, pow_add, pow_mul, hω3, one_pow, one_mul]
  have ψnorm : ∀ v, conj (ψ v) * ψ v = 1 := fun v => by
    change conj (ω ^ v.val) * ω ^ v.val = 1
    rw [map_pow, ← mul_pow, hω1, one_pow]
  have ψsum : ∑ v, ψ v = 0 := by
    have : ∑ v, ψ v = ω ^ 0 + ω ^ 1 + ω ^ 2 := Fin.sum_univ_three _
    rw [this, pow_zero, pow_one, hω0]
  have ψsum2 : ∑ v, ψ v * ψ v = 0 := by
    have : ∑ v, ψ v * ψ v = ω ^ 0 * ω ^ 0 + ω ^ 1 * ω ^ 1 + ω ^ 2 * ω ^ 2 := Fin.sum_univ_three _
    rw [this]; linear_combination hω0 + ω * hω3
  -- the operators
  let H : ZMod 3 × ZMod 3 × ZMod 3 → V →L[ℂ] V := fun i =>
    LinearMap.toContinuousLinearMap (b.toBasis.constr ℂ fun j => ψ (i.2.2 + i.2.1 * j) • b (j + i.1))
  have Hb : ∀ i j, H i (b j) = ψ (i.2.2 + i.2.1 * j) • b (j + i.1) := fun i j => by
    change b.toBasis.constr ℂ _ (b j) = _
    rw [← OrthonormalBasis.coe_toBasis, Module.Basis.constr_basis]
  have hin : ∀ j k, inner ℂ (b j) (b k) = if j = k then (1 : ℂ) else 0 :=
    orthonormal_iff_ite.1 b.orthonormal
  have hl : ∀ i, star (H i) * H i = 1 := by
    intro i
    refine ContinuousLinearMap.coe_injective (b.toBasis.ext fun k => ?_)
    rw [OrthonormalBasis.coe_toBasis]
    refine b.repr.injective ?_
    ext j
    rw [OrthonormalBasis.repr_apply_apply, OrthonormalBasis.repr_apply_apply]
    change inner ℂ (b j) (star (H i) (H i (b k))) = inner ℂ (b j) (b k)
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right, Hb, Hb,
      inner_smul_left, inner_smul_right, hin, hin]
    by_cases hjk : j = k
    · subst hjk; rw [if_pos rfl, if_pos rfl, mul_one, ψnorm]
    · rw [if_neg hjk, if_neg fun h => hjk (add_right_cancel h), mul_zero, mul_zero]
  have hr : ∀ i, H i * star (H i) = 1 := by
    intro i
    have h := hl i
    have h1 : ((star (H i) : V →L[ℂ] V) : V →ₗ[ℂ] V) * (H i : V →ₗ[ℂ] V) = 1 :=
      congrArg (fun f : V →L[ℂ] V => (f : V →ₗ[ℂ] V)) h
    have h2 := LinearMap.mul_eq_one_comm.1 h1
    exact ContinuousLinearMap.coe_injective h2
  have hdet : ∀ i, (H i).det = 1 := by
    intro i
    change LinearMap.det (H i : V →ₗ[ℂ] V) = 1
    have he : ∀ j k, LinearMap.toMatrix b.toBasis b.toBasis (H i : V →ₗ[ℂ] V) j k =
        ψ (i.2.2 + i.2.1 * k) * if j = k + i.1 then 1 else 0 := by
      intro j k
      rw [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis,
        OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply]
      change inner ℂ (b j) (H i (b k)) = _
      rw [Hb, inner_smul_right, hin]
    have hψ : ψ (i.2.2 + i.2.1 * 0) * ψ (i.2.2 + i.2.1 * 1) * ψ (i.2.2 + i.2.1 * 2) = 1 := by
      rw [← ψadd, ← ψadd]
      have : ∀ x y : ZMod 3, x + y * 0 + (x + y * 1) + (x + y * 2) = 0 := by decide
      rw [this]; exact pow_zero _
    rw [← LinearMap.det_toMatrix b.toBasis]
    let E : ZMod 3 → ZMod 3 → ℂ := fun j k =>
      ψ (i.2.2 + i.2.1 * k) * if j = k + i.1 then 1 else 0
    have hD : (LinearMap.toMatrix b.toBasis b.toBasis (H i : V →ₗ[ℂ] V)).det =
        E 0 0 * E 1 1 * E 2 2 - E 0 0 * E 1 2 * E 2 1 - E 0 1 * E 1 0 * E 2 2 +
          E 0 1 * E 1 2 * E 2 0 + E 0 2 * E 1 0 * E 2 1 - E 0 2 * E 1 1 * E 2 0 := by
      refine ((LinearMap.toMatrix b.toBasis b.toBasis (H i : V →ₗ[ℂ] V)).det_fin_three).trans ?_
      simp only [he]; rfl
    rw [hD]
    have ha : ∀ a : ZMod 3, a = 0 ∨ a = 1 ∨ a = 2 := by decide
    simp only [E]
    generalize ψ (i.2.2 + i.2.1 * 0) = x at hψ ⊢
    generalize ψ (i.2.2 + i.2.1 * 1) = y at hψ ⊢
    generalize ψ (i.2.2 + i.2.1 * 2) = z at hψ ⊢
    rcases ha i.1 with h | h | h <;> rw [h]
    · simp (decide := true) only [if_true, if_false]
      linear_combination hψ
    · simp (decide := true) only [if_true, if_false]
      linear_combination hψ
    · simp (decide := true) only [if_true, if_false]
      linear_combination hψ
  -- the trace of `H i * N`
  have key : ∀ f : V →L[ℂ] V, (opTrace h3).τ f = ∑ j, inner ℂ (b j) (f (b j)) := by
    intro f
    change LinearMap.trace ℂ V (f : V →ₗ[ℂ] V) = _
    rw [LinearMap.trace_eq_matrix_trace ℂ b.toBasis]
    refine sum_congr rfl fun i _ => ?_
    change LinearMap.toMatrix b.toBasis b.toBasis (f : V →ₗ[ℂ] V) i i = _
    rw [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis,
      OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply]
    rfl
  have tr : ∀ i N, (opTrace h3).τ (H i * N) =
      ψ i.2.2 * ∑ j, ψ (i.2.1 * j) * inner ℂ (b j) (N (b (j + i.1))) := by
    intro i N
    rw [(opTrace h3).comm, key, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    change inner ℂ (b j) (N (H i (b j))) = _
    rw [Hb, map_smul, inner_smul_right, ψadd, mul_assoc]
  have parse : ∀ n : ZMod 3 → ℂ, ∑ m, Complex.normSq (∑ j, ψ (m * j) * n j) =
      3 * ∑ j, Complex.normSq (n j) := by
    intro n
    have e0 : ψ (0 : ZMod 3) = 1 := pow_zero _
    have e1 : ψ (1 : ZMod 3) = ω := pow_one _
    have e2 : ψ (2 : ZMod 3) = ω ^ 2 := rfl
    have hs : ∀ F : ZMod 3 → ℂ, ∑ j, F j = F 0 + F 1 + F 2 := fun F => Fin.sum_univ_three F
    have hs' : ∀ F : ZMod 3 → ℝ, ∑ j, F j = F 0 + F 1 + F 2 := fun F => Fin.sum_univ_three F
    rw [hs', hs']
    simp only [hs]
    have q : (2 : ZMod 3) * 2 = 1 := by decide
    simp only [zero_mul, mul_zero, one_mul, mul_one, q, e0, e1, e2]
    exact parseval_three hω1 hω3 hω0 _ _ _
  have hsN : ∀ N : V →L[ℂ] V, (opTrace h3).hs N =
      ∑ j, ∑ k, Complex.normSq (inner ℂ (b j) (N (b k))) := by
    intro N
    rw [Trace.hs, key, Complex.re_sum, sum_comm]
    refine sum_congr rfl fun k _ => ?_
    change (inner ℂ (b k) (star N (N (b k)))).re = _
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right,
      ← b.sum_inner_mul_inner, Complex.re_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [← inner_conj_symm (N (b k)) (b j), ← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re]
  refine ⟨Design.mk H hl hr (fun N => ?_) (fun N => ?_) (fun N => ?_) (fun N => ?_),
    fun i => ⟨⟨⟨H i, unitary.mem_iff.2 ⟨hl i, hr i⟩⟩, hdet i⟩, rfl⟩⟩
  · simp only [tr, Fintype.sum_prod_type, ← sum_mul, ψsum, zero_mul, sum_const_zero]
  · simp only [tr, Fintype.sum_prod_type, mul_pow, ← sum_mul]
    simp only [sq (ψ _), ψsum2, zero_mul, sum_const_zero]
  · have hc : ∀ a m c, H (a, m, c) = ψ c • H (a, m, 0) := by
      intro a m c
      refine ContinuousLinearMap.coe_injective (b.toBasis.ext fun k => ?_)
      rw [OrthonormalBasis.coe_toBasis]
      change H (a, m, c) (b k) = ψ c • H (a, m, 0) (b k)
      rw [Hb, Hb, smul_smul, ← ψadd]
      simp
    simp only [Fintype.sum_prod_type]
    refine sum_eq_zero fun a _ => sum_eq_zero fun m _ => ?_
    have : ∀ c, (opTrace h3).τ (H (a, m, c) * N * (H (a, m, c) * N)) =
        ψ c * ψ c * (opTrace h3).τ (H (a, m, 0) * N * (H (a, m, 0) * N)) := by
      intro c
      rw [hc a m c, smul_mul_assoc, smul_mul_smul_comm, map_smul, smul_eq_mul]
    rw [sum_congr rfl fun c _ => this c, ← sum_mul, ψsum2, zero_mul]
  · have h1 : ∀ c, Complex.normSq (ψ c) = 1 := fun c => by
      have := ψnorm c
      rw [← Complex.normSq_eq_conj_mul_self] at this; exact_mod_cast this
    simp only [tr, Fintype.sum_prod_type, map_mul, h1, one_mul, sum_const, card_univ, ZMod.card,
      ← smul_sum, parse, Fintype.card_prod]
    rw [hsN, ← mul_sum, sum_comm]
    have h2 : ∀ j, ∑ a, Complex.normSq (inner ℂ (b j) (N (b (j + a)))) =
        ∑ k, Complex.normSq (inner ℂ (b j) (N (b k))) := fun j =>
      Fintype.sum_equiv (Equiv.addLeft j) _ _ fun _ => rfl
    rw [sum_congr rfl fun j _ => h2 j]
    simp only [nsmul_eq_mul]; push_cast; ring

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw

import HeckeTemperleyLieb.HeckeRegularRep
import Mathlib.LinearAlgebra.Trace

/-!
# Traces and dimensions of a split algebra

Let `A` be an `R`-algebra with an isomorphism `e : A ≃ₐ[R] ∏ᵢ End(R^{dᵢ})`, over any commutative
ring `R`; `χᵢ(a) = tr (e a)ᵢ` is the character of the `i`-th block.

* `trace_eq_sum_blockWeight`: a linear map `τ : A → R` with `τ(xy) = τ(yx)` is `Σᵢ yᵢ χᵢ`, where
  `yᵢ` is the value of `τ` on a rank-one idempotent of block `i` (`blockWeight`). These weights are
  the only ones (`blockWeight_unique`).
* `sum_dim_mul_blockWeight`: `Σᵢ dᵢ yᵢ = τ(1)`.
* `sum_dim_sq`: `Σᵢ dᵢ²` is the rank of `A`.

For the Hecke algebra of `n + 1` strands this gives the normalisation of the weights of every trace
with `τ(1) = 1` (`hecke_trace_weights`) and the count `Σᵢ dᵢ² = (n+1)!` with `dᵢ² ≤ (n+1)!`
(`hecke_plancherel`), for every `q` at which the algebra splits. No condition on roots of unity
is used beyond the splitting itself.

LaTeX labels: `prop:wedderburn-trace-identity`, `prop:plancherel-weight-boundedness`
-/

namespace QOU.SchurWeyl.SplitTraceWeights

open Finset

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]
  {d : ι → ℕ} (e : A ≃ₐ[R] ∀ i, Module.End R (Fin (d i) → R))

/-- The rank-one operator `v ↦ v_l · e_k`. -/
def rankOne {m : ℕ} (k l : Fin m) : Module.End R (Fin m → R) :=
  (LinearMap.proj l).smulRight (Pi.single k 1)

theorem rankOne_mul {m : ℕ} (a b c f : Fin m) :
    (rankOne a b * rankOne c f : Module.End R (Fin m → R)) = if b = c then rankOne a f else 0 := by
  split_ifs with h
  · subst h
    ext v j
    simp [rankOne, Module.End.mul_apply]
  · refine LinearMap.ext fun v => ?_
    simp [rankOne, Module.End.mul_apply, Pi.single_eq_of_ne h]

theorem eq_sum_rankOne {m : ℕ} (f : Module.End R (Fin m → R)) :
    f = ∑ l, ∑ k, f (Pi.single l 1) k • rankOne k l := by
  refine LinearMap.ext fun v => funext fun j => ?_
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum, Finset.sum_apply]
  simp only [LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, rankOne,
    LinearMap.smulRight_apply, LinearMap.proj_apply, Pi.smul_apply, smul_eq_mul]
  refine sum_congr rfl fun l _ => ?_
  rw [sum_eq_single j (fun k _ hk => by rw [Pi.single_eq_of_ne (Ne.symm hk), mul_zero, mul_zero])
    (fun h => absurd (mem_univ j) h), Pi.single_eq_same, mul_one,
    ← mul_one (v l), ← smul_eq_mul (v l), Pi.single_smul, map_smul, Pi.smul_apply, smul_eq_mul,
    smul_eq_mul, mul_one, mul_comm]

theorem trace_eq_sum_diag {m : ℕ} (f : Module.End R (Fin m → R)) :
    LinearMap.trace R _ f = ∑ k, f (Pi.single k 1) k := by
  conv_lhs => rw [eq_sum_rankOne f]
  simp only [map_sum, map_smul, rankOne, LinearMap.trace_smulRight, LinearMap.proj_apply,
    smul_eq_mul]
  refine sum_congr rfl fun l _ => ?_
  rw [sum_eq_single l (fun k _ hk => by rw [Pi.single_eq_of_ne (Ne.symm hk), mul_zero])
    (fun h => absurd (mem_univ l) h), Pi.single_eq_same, mul_one]

/-- A linear form that sees only the diagonal rank-one operators is a multiple of the trace. -/
theorem eq_mul_trace {m : ℕ} (T : Module.End R (Fin m → R) →ₗ[R] R) (w : R)
    (hT : ∀ k l, T (rankOne k l) = if k = l then w else 0) (f : Module.End R (Fin m → R)) :
    T f = w * LinearMap.trace R _ f := by
  rw [trace_eq_sum_diag, mul_sum]
  conv_lhs => rw [eq_sum_rankOne f]
  simp only [map_sum, map_smul, hT, smul_eq_mul]
  refine sum_congr rfl fun l _ => ?_
  rw [sum_eq_single l (fun k _ hk => by rw [if_neg hk, mul_zero])
    (fun h => absurd (mem_univ l) h), if_pos rfl, mul_comm]

/-- The value of `τ` on a rank-one idempotent of block `i` (`0` for an empty block). -/
def blockWeight (τ : A →ₗ[R] R) (i : ι) : R :=
  if h : 0 < d i then τ (e.symm (Pi.single i (rankOne ⟨0, h⟩ ⟨0, h⟩))) else 0

omit [Fintype ι] in
theorem trace_rankOne (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (i : ι)
    (k l : Fin (d i)) :
    τ (e.symm (Pi.single i (rankOne k l))) = if k = l then blockWeight e τ i else 0 := by
  have h0 : 0 < d i := k.pos
  have hmul : ∀ a b c f : Fin (d i), e.symm (Pi.single i (rankOne a b))
      * e.symm (Pi.single i (rankOne c f))
      = if b = c then e.symm (Pi.single i (rankOne a f)) else 0 := by
    intro a b c f
    rw [← map_mul, ← Pi.single_mul, rankOne_mul]
    split_ifs <;> simp
  have h := hτ (e.symm (Pi.single i (rankOne k ⟨0, h0⟩))) (e.symm (Pi.single i (rankOne ⟨0, h0⟩ l)))
  rw [hmul, hmul, if_pos rfl] at h
  rw [h, blockWeight, dif_pos h0]
  by_cases hkl : k = l
  · rw [if_pos hkl, if_pos hkl.symm]
  · rw [if_neg hkl, if_neg (Ne.symm hkl), map_zero]

/-- **A trace on a split algebra is a combination of the block characters.** -/
theorem trace_eq_sum_blockWeight (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) (a : A) :
    τ a = ∑ i, blockWeight e τ i * LinearMap.trace R _ (e a i) := by
  have ha : a = ∑ i, e.symm (Pi.single i (e a i)) := by
    rw [← map_sum, Finset.univ_sum_single, AlgEquiv.symm_apply_apply]
  conv_lhs => rw [ha, map_sum]
  refine sum_congr rfl fun i _ => ?_
  exact eq_mul_trace (τ ∘ₗ e.symm.toLinearMap ∘ₗ
    LinearMap.single R (fun i => Module.End R (Fin (d i) → R)) i) _
    (fun k l => trace_rankOne e τ hτ i k l) (e a i)

/-- The weights are determined by the trace, on every block that is not zero. -/
theorem blockWeight_unique (τ : A →ₗ[R] R) (y : ι → R)
    (hy : ∀ a, τ a = ∑ i, y i * LinearMap.trace R _ (e a i)) (i : ι) (h : 0 < d i) :
    y i = blockWeight e τ i := by
  rw [blockWeight, dif_pos h, hy, sum_eq_single i, AlgEquiv.apply_symm_apply, Pi.single_eq_same,
    trace_eq_sum_diag, sum_eq_single ⟨0, h⟩]
  · simp [rankOne]
  · intro k _ hk
    simp [rankOne, Pi.single_eq_of_ne hk.symm]
  · exact fun hk => absurd (mem_univ _) hk
  · intro j _ hj
    rw [AlgEquiv.apply_symm_apply, Pi.single_eq_of_ne hj, map_zero, mul_zero]
  · exact fun hi => absurd (mem_univ _) hi

/-- **The weights, counted with the block dimensions, sum to the trace of the identity.** -/
theorem sum_dim_mul_blockWeight (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) :
    ∑ i, (d i : R) * blockWeight e τ i = τ 1 := by
  rw [trace_eq_sum_blockWeight e τ hτ 1]
  refine sum_congr rfl fun i _ => ?_
  rw [map_one, Pi.one_apply, trace_eq_sum_diag]
  simp [mul_comm]

omit [DecidableEq ι] in
include e in
/-- **The squares of the block dimensions sum to the rank.** -/
theorem sum_dim_sq [Nontrivial R] : ∑ i, d i ^ 2 = Module.finrank R A := by
  rw [e.toLinearEquiv.finrank_eq, Module.finrank_pi_fintype]
  refine sum_congr rfl fun i _ => ?_
  rw [Module.finrank_linearMap, Module.finrank_fin_fun, sq]

section Hecke

variable {q qi : R} {n : ℕ} (E : Hecke R q qi n ≃ₐ[R] ∀ i, Module.End R (Fin (d i) → R))

/-- **Normalisation of the weights of a trace on a split Hecke algebra.** If `τ(xy) = τ(yx)` and
`τ(1) = 1`, then `τ = Σᵢ yᵢ χᵢ` with `Σᵢ dᵢ yᵢ = 1`. -/
theorem hecke_trace_weights (τ : Hecke R q qi n →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (h1 : τ 1 = 1) :
    (∀ x, τ x = ∑ i, blockWeight E τ i * LinearMap.trace R _ (E x i)) ∧
      ∑ i, (d i : R) * blockWeight E τ i = 1 :=
  ⟨trace_eq_sum_blockWeight E τ hτ, (sum_dim_mul_blockWeight E τ hτ).trans h1⟩

omit [DecidableEq ι] in
include E in
/-- **Plancherel weights of a split Hecke algebra**, multiplied through by `(n+1)!`: the squares
`dᵢ²` sum to `(n+1)!`, so each is at most `(n+1)!`. -/
theorem hecke_plancherel [Nontrivial R] :
    ∑ i, d i ^ 2 = (n + 1).factorial ∧ ∀ i, d i ^ 2 ≤ (n + 1).factorial := by
  have h : ∑ i, d i ^ 2 = (n + 1).factorial :=
    (sum_dim_sq E).trans (HeckeCoset.finrank_hecke_eq_factorial_any q qi n)
  exact ⟨h, fun i => h ▸ single_le_sum (f := fun i => d i ^ 2) (fun j _ => Nat.zero_le _)
    (mem_univ i)⟩

end Hecke

end QOU.SchurWeyl.SplitTraceWeights

import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Module.LinearMap.End

/-!
# Inverting an endomorphism with eigenvalues in ℕ by polynomials

Bean `qou-0klr`. `Q_N` is the rational polynomial with `Q_N(0) = 0` and `Q_N(m) = 1/m` for `1 ≤ m ≤ N`
(`invPoly_eval`). On an eigenvector of `W` for `m ≤ N`, `Q_N(W)` is multiplication by `1/m`
(`approxInv_eigen`), and a map that intertwines two endomorphisms intertwines every polynomial in them
(`aeval_intertwine`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open Polynomial

/-! ## Polynomials in an endomorphism -/

section Poly

variable {k M M' : Type*} [CommRing k] [AddCommMonoid M] [Module k M] [AddCommMonoid M'] [Module k M']

/-- A map that intertwines two endomorphisms intertwines every polynomial in them. -/
theorem aeval_intertwine (g : M →ₗ[k] M') {W : Module.End k M} {W' : Module.End k M'}
    (h : ∀ x, g (W x) = W' (g x)) (Q : k[X]) (x : M) : g (aeval W Q x) = aeval W' Q (g x) := by
  induction Q using Polynomial.induction_on' with
  | add p q hp hq => simp only [map_add, LinearMap.add_apply, hp, hq]
  | monomial n a =>
    have hn : ∀ (n : ℕ) (x : M), g ((W ^ n) x) = (W' ^ n) (g x) := by
      intro n
      induction n with
      | zero => intro x; simp
      | succ n ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, h]
    simp only [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, map_smul, hn]

theorem aeval_eigen {W : Module.End k M} {x : M} {r : k} (h : W x = r • x) (Q : k[X]) :
    aeval W Q x = Q.eval r • x := by
  induction Q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, LinearMap.add_apply, hp, hq, eval_add, add_smul]
  | monomial n a =>
    have hn : ∀ n : ℕ, (W ^ n) x = r ^ n • x := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, Module.End.mul_apply, h, map_smul, ih, smul_smul, pow_succ']
    rw [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, hn, eval_monomial, smul_smul]

/-- `Q_N(m) = 1/m` for `1 ≤ m ≤ N`, `Q_N(0) = 0`. -/
noncomputable def invPoly (N : ℕ) : ℚ[X] :=
  Lagrange.interpolate (Finset.range (N + 1)) (fun i : ℕ => (i : ℚ)) (fun i : ℕ => (i : ℚ)⁻¹)

theorem invPoly_eval {N m : ℕ} (h : m ≤ N) : (invPoly N).eval (m : ℚ) = (m : ℚ)⁻¹ :=
  Lagrange.eval_interpolate_at_node (v := fun i : ℕ => (i : ℚ)) (fun i : ℕ => (i : ℚ)⁻¹)
    (fun _ _ _ _ h => Nat.cast_injective h) (Finset.mem_range.2 (Nat.lt_succ_of_le h))

variable [Algebra ℚ k]

/-- `Q_N(W)`. -/
noncomputable def approxInv (W : Module.End k M) (N : ℕ) : Module.End k M :=
  aeval W ((invPoly N).map (algebraMap ℚ k))

theorem approxInv_intertwine (g : M →ₗ[k] M') {W : Module.End k M} {W' : Module.End k M'}
    (h : ∀ x, g (W x) = W' (g x)) (N : ℕ) (x : M) : g (approxInv W N x) = approxInv W' N (g x) :=
  aeval_intertwine g h _ x

theorem approxInv_eigen {W : Module.End k M} {x : M} {m : ℕ} (h : W x = (m : k) • x) {N : ℕ}
    (hm : m ≤ N) : approxInv W N x = algebraMap ℚ k (m : ℚ)⁻¹ • x := by
  rw [approxInv, aeval_eigen h, ← map_natCast (algebraMap ℚ k), eval_map_algebraMap,
    aeval_algebraMap_apply_eq_algebraMap_eval, invPoly_eval hm]

end Poly

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

import MathlibExt.QMat.GlSplit
import MathlibExt.QMat.GlCommute

/-!
# The dual pair `(U_q(𝔤𝔩_k), U_q(𝔤𝔩_n))` on the functions on quantum `k × n` matrices

`dualPair` is Toledano Laredo's theorem on the action of `U_ħ𝔤𝔩_k ⊗ U_ħ𝔤𝔩_n` on the functions
`S_ħ(M*_{k,n})` on quantum matrices: the action and its module algebra property, the splitting into
columns and into rows, and the formulas on the ordered monomials.

Here `R` is any commutative ring and `q` is a unit of `R` with the inverse `q⁻¹`. The source has
`R = ℂ[[ħ]]` and `q = e^ħ`, and completes the algebras for the `ħ`-adic topology. There
`K_i = e^{ħ D_i}`; over `R` both `K_i` and `D_i` are generators, and `K_i` acts by `q` to the
eigenvalue of `D_i` (`rowAct_k_mon`, `colAct_k_mon`).

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4.
-/

set_option autoImplicit false

universe u

namespace QMat

open QStep (qIntSym)

open scoped TensorProduct

variable {R : Type u} [CommRing R] {q qi : R} (hq : q * qi = 1)

section DualAction

variable (I J : Type*) [LinearOrder I] [LinearOrder J]

/-- **The action of `U_q(𝔤𝔩) ⊗ U_q(𝔤𝔩)`**: the first factor acts on the rows and the second on the
columns. -/
noncomputable def dualAct :
    UqGl R q qi I ⊗[R] UqGl R q qi J →ₐ[R] Module.End R (Alg R q qi I J) :=
  Algebra.TensorProduct.lift (rowAct I J hq) (colAct I J hq)
    fun u v => LinearMap.ext fun z => row_col_comm hq u v z

theorem dualAct_tmul (u : UqGl R q qi I) (v : UqGl R q qi J) (z : Alg R q qi I J) :
    dualAct hq I J (u ⊗ₜ v) z = rowAct I J hq u (colAct I J hq v z) := by
  exact congrArg (fun f : Module.End R (Alg R q qi I J) => f z) (Algebra.TensorProduct.lift_tmul _ _ _ u v)

end DualAction

/-- **Toledano Laredo, the dual pair.**

1. `U_q(𝔤𝔩_k) ⊗ U_q(𝔤𝔩_n)` acts on the functions on quantum `k × n` matrices. Both factors act on a
   product by their coproduct and on `1` by their counit, and the homogeneous components are
   invariant.
2. `p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)` is an isomorphism of graded `U_q(𝔤𝔩_k)`-modules from the
   `n`-th tensor power of the functions on a column, and `q₁ ⊗ ⋯ ⊗ q_k ↦ r₁(q₁) ⋯ r_k(q_k)` is an
   isomorphism of graded `U_q(𝔤𝔩_n)`-modules from the `k`-th tensor power of the functions on a row.
3. The generators act on the ordered monomials by (5.17)–(5.22).

Cited result: arxiv-math-0009181v3#theorem:5.4 -/
theorem dualPair (k n : ℕ) :
    ((∀ u v z, dualAct hq (Fin k) (Fin n) (u ⊗ₜ v) z =
        rowAct (Fin k) (Fin n) hq u (colAct (Fin k) (Fin n) hq v z)) ∧
      (∀ u x y, rowAct (Fin k) (Fin n) hq u (x * y) =
        LinearMap.mul' R _ (rowAct₂ hq (UqGl.comul hq u) (x ⊗ₜ y))) ∧
      (∀ v x y, colAct (Fin k) (Fin n) hq v (x * y) =
        LinearMap.mul' R _ (colAct₂ hq (UqGl.comul hq v) (x ⊗ₜ y))) ∧
      (∀ u, rowAct (Fin k) (Fin n) hq u 1 = algebraMap R _ (counit u)) ∧
      (∀ v, colAct (Fin k) (Fin n) hq v 1 = algebraMap R _ (counit v)) ∧
      ∀ d w, ∀ z ∈ homog R q qi (Fin k) (Fin n) d,
        dualAct hq (Fin k) (Fin n) w z ∈ homog R q qi (Fin k) (Fin n) d) ∧
    ((∃ Φ : ((rowMod (Fin k) Unit hq).pow hq n).Iso (rowMod (Fin k) (Fin n) hq),
        ∀ p : Fin n → Alg R q qi (Fin k) Unit, Φ.equiv ((rowMod (Fin k) Unit hq).pure hq p) =
          (List.ofFn fun j => colAt R q qi (Fin k) j (p j)).prod) ∧
      ∃ Ψ : ((colMod Unit (Fin n) hq).pow hq k).Iso (colMod (Fin k) (Fin n) hq),
        ∀ p : Fin k → Alg R q qi Unit (Fin n), Ψ.equiv ((colMod Unit (Fin n) hq).pure hq p) =
          (List.ofFn fun i => rowAt hq i (p i)).prod) ∧
    ∀ m : Fin n → Fin k → ℕ,
      (∀ i, rowAct _ _ hq (UqGl.gen q qi (.d i)) (mon m) = (∑ j, (m j i : R)) • mon m) ∧
      (∀ a : Adj (Fin k), rowAct _ _ hq (UqGl.gen q qi (.e a)) (mon m) =
        ∑ j, (qIntSym q qi (m j a.1.2) * ∏ j' with j < j', q ^ m j' a.1.1 * qi ^ m j' a.1.2) •
          mon (shift m a.1.1 j a.1.2 j)) ∧
      (∀ a : Adj (Fin k), rowAct _ _ hq (UqGl.gen q qi (.f a)) (mon m) =
        ∑ j, (qIntSym q qi (m j a.1.1) * ∏ j' with j' < j, qi ^ m j' a.1.1 * q ^ m j' a.1.2) •
          mon (shift m a.1.2 j a.1.1 j)) ∧
      (∀ j, colAct _ _ hq (UqGl.gen q qi (.d j)) (mon m) = (∑ i, (m j i : R)) • mon m) ∧
      (∀ b : Adj (Fin n), colAct _ _ hq (UqGl.gen q qi (.e b)) (mon m) =
        ∑ i, (qIntSym q qi (m b.1.2 i) * ∏ i' with i < i', q ^ m b.1.1 i' * qi ^ m b.1.2 i') •
          mon (shift m i b.1.1 i b.1.2)) ∧
      ∀ b : Adj (Fin n), colAct _ _ hq (UqGl.gen q qi (.f b)) (mon m) =
        ∑ i, (qIntSym q qi (m b.1.1 i) * ∏ i' with i' < i, qi ^ m b.1.1 i' * q ^ m b.1.2 i') •
          mon (shift m i b.1.2 i b.1.1) := by
  have h1 : ∀ u, rowAct (R := R) (Fin k) (Fin n) hq u 1 = algebraMap R _ (counit u) := fun u => by
    rw [← map_one (algebraMap R _), rowAct_counit, mul_one]
  have h2 : ∀ v, colAct (R := R) (Fin k) (Fin n) hq v 1 = algebraMap R _ (counit v) := fun v => by
    rw [colAct_apply, map_one, ← map_one (algebraMap R _), rowAct_counit, mul_one,
        AlgEquiv.commutes]
  refine ⟨⟨dualAct_tmul hq _ _, fun u x y => rowAct_mul hq u (x ⊗ₜ y),
    fun v x y => colAct_mul hq v (x ⊗ₜ y), h1, h2, fun d w z hz => ?_⟩,
    ⟨⟨rowIso hq k n, rowIso_pure hq k⟩, ⟨colIso hq n k, colIso_pure hq n k⟩⟩,
    fun m => ⟨fun i => rowAct_d_mon hq i m, fun a => rowAct_e_mon hq a m,
      fun a => rowAct_f_mon hq a m, fun j => colAct_d_mon hq j m, fun b => colAct_e_mon hq b m,
      fun b => colAct_f_mon hq b m⟩⟩
  induction w using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add w w' h h' => rw [map_add]; exact Submodule.add_mem _ h h'
  | tmul u v => rw [dualAct_tmul]; exact rowAct_homog hq d u (colAct_homog hq d v hz)

end QMat

import MathlibExt.QuantumExterior.Relations
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.TensorProduct.Free
import Mathlib.Algebra.DualNumber
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.RingTheory.TensorProduct.Finite

/-!
# The quantum exterior algebra of `R^n ⊗ R^m` is free of rank `2^{nm}`

Over every commutative ring `R` with a unit `q`, `QExt q n m` is a free module of rank `2^{nm}`, the
rank of the classical exterior algebra of `R^{nm}` (`finrank_qExt`). So the algebra is flat over the
parameter: `q = 1` gives the classical algebra (`q = 1` is allowed here).

**Proof.** `mulEquiv` adds one column. The relations are symmetric under `z_{ij} ↔ z_{ji}`
(`transpose`), so the algebra of one column is the algebra of one row, and `mulEquiv` reduces it to
one generator with `z² = 0`.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2; the source credits the statement to Berenstein and
Zwicknagl.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q : Rˣ} {n m : ℕ} {A : Type*} [Ring A] [Algebra R A]

/-- The relations are symmetric under the exchange of the two factors. -/
theorem IsQExt.swap {z : Fin n → Fin m → A} (h : IsQExt q z) : IsQExt q fun j i => z i j where
  sq j i := h.sq i j
  col i hjp := h.row i hjp
  row j _ _ hil := h.col j hil
  comm hjp hil := h.comm hil hjp
  cross {j p i l} hjp hli := by
    have := h.cross hli hjp
    rw [this]
    module

variable (q n m) in
/-- The exchange of the two factors, `z_{ij} ↦ z_{ji}`. -/
noncomputable def transposeHom : QExt q n m →ₐ[R] QExt q m n := lift isQExt_gen.swap

@[simp] theorem transposeHom_gen (i : Fin n) (j : Fin m) :
    transposeHom q n m (gen q i j) = gen q j i := by simp [transposeHom]

theorem algHom_ext {f g : QExt q n m →ₐ[R] A} (h : ∀ i j, f (gen q i j) = g (gen q i j)) : f = g :=
  RingQuot.ringQuot_ext' (S := R) (s := Rel q n m) _ _ (FreeAlgebra.hom_ext (funext fun p =>
    h p.1 p.2))

variable (q n m) in
/-- **`A(n, m) ≅ A(m, n)`.** -/
noncomputable def transpose : QExt q n m ≃ₐ[R] QExt q m n :=
  AlgEquiv.ofAlgHom (transposeHom q n m) (transposeHom q m n)
    (algHom_ext fun i j => by simp) (algHom_ext fun i j => by simp)

/-! ## The base cases -/

variable (q n) in
/-- Without columns the algebra is the ground ring. -/
noncomputable def zeroEquiv : QExt q n 0 ≃ₐ[R] R :=
  AlgEquiv.ofAlgHom (lift (z := fun _ j => j.elim0)
      ⟨fun _ j => j.elim0, fun j => j.elim0, fun _ j => j.elim0, fun {_ _ j} => j.elim0,
        fun {_ _ j} => j.elim0⟩)
    (Algebra.ofId R _) (Subsingleton.elim _ _) (algHom_ext fun _ j => j.elim0)

theorem isQExt_eps : IsQExt q fun (_ _ : Fin 1) => (DualNumber.eps : DualNumber R) where
  sq _ _ := DualNumber.eps_mul_eps
  col _ h := absurd h (by simp [Subsingleton.elim _ (0 : Fin 1)])
  row _ _ _ h := absurd h (by simp [Subsingleton.elim _ (0 : Fin 1)])
  comm h := absurd h (by simp [Subsingleton.elim _ (0 : Fin 1)])
  cross h := absurd h (by simp [Subsingleton.elim _ (0 : Fin 1)])

variable (q) in
/-- With one generator the algebra is `R[z]/z²`. -/
noncomputable def oneEquiv : QExt q 1 1 ≃ₐ[R] DualNumber R :=
  AlgEquiv.ofAlgHom (lift isQExt_eps)
    (DualNumber.lift ⟨(Algebra.ofId R _, gen q 0 0), isQExt_gen.sq 0 0, fun r =>
      (Algebra.commutes r (gen q 0 0)).symm⟩)
    (DualNumber.algHom_ext (by simp))
    (algHom_ext fun i j => by
      rw [Subsingleton.elim i 0, Subsingleton.elim j 0]
      simp)

/-! ## Freeness -/

theorem free_one_one : Module.Free R (QExt q 1 1) ∧ Module.Finite R (QExt q 1 1) ∧
    (Nontrivial R → Module.finrank R (QExt q 1 1) = 2) := by
  let e : QExt q 1 1 ≃ₗ[R] R × R := (oneEquiv q).toLinearEquiv
  exact ⟨.of_equiv e.symm, .equiv e.symm, fun _ => by simp [e.finrank_eq]⟩

theorem free_step (hC : Module.Free R (QExt q n 1) ∧ Module.Finite R (QExt q n 1) ∧
      (Nontrivial R → Module.finrank R (QExt q n 1) = 2 ^ n)) (m : ℕ) :
    Module.Free R (QExt q n m) ∧ Module.Finite R (QExt q n m) ∧
      (Nontrivial R → Module.finrank R (QExt q n m) = 2 ^ (n * m)) := by
  obtain ⟨h₁, h₂, h₃⟩ := hC
  induction m with
  | zero =>
    let e : QExt q n 0 ≃ₗ[R] R := (zeroEquiv q n).toLinearEquiv
    exact ⟨.of_equiv e.symm, .equiv e.symm, fun _ => by simp [e.finrank_eq]⟩
  | succ m ih =>
    obtain ⟨i₁, i₂, i₃⟩ := ih
    let e : (QExt q n m ⊗[R] QExt q n 1) ≃ₗ[R] QExt q n (m + 1) := mulEquiv
    exact ⟨.of_equiv e, .equiv e, fun hn => by
      rw [← e.finrank_eq, Module.finrank_tensorProduct, i₃ hn, h₃ hn, ← pow_add, Nat.mul_succ]⟩

theorem free_col (n : ℕ) : Module.Free R (QExt q n 1) ∧ Module.Finite R (QExt q n 1) ∧
    (Nontrivial R → Module.finrank R (QExt q n 1) = 2 ^ n) := by
  obtain ⟨h₁, h₂, h₃⟩ := free_step (q := q) (n := 1) (by simpa using free_one_one) n
  let e := (transpose q 1 n).toLinearEquiv
  exact ⟨.of_equiv e, .equiv e, fun hn => by rw [← e.finrank_eq, h₃ hn, one_mul]⟩

instance : Module.Free R (QExt q n m) := (free_step (free_col n) m).1

instance : Module.Finite R (QExt q n m) := (free_step (free_col n) m).2.1

/-- **The rank is that of the classical exterior algebra of `R^{nm}`.** -/
theorem finrank_qExt [Nontrivial R] : Module.finrank R (QExt q n m) = 2 ^ (n * m) :=
  (free_step (free_col n) m).2.2 inferInstance

end MathlibExt.QuantumExterior

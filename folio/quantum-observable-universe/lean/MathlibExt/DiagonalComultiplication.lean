import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Finiteness
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# The comultiplication dual to a commutative product

`A` is a commutative algebra over a commutative ring `R` with a linear functional `h`. The comultiplication dual to the
product under the pairing
`⟨f, g⟩ = h(fg)` is `Δ(f)`, the functional `g ⊗ k ↦ h(f g k)` on `A ⊗ A`.

* `frobenius`: `⟨f ⊗ Δ(k), −⟩` after multiplying the first two factors is `Δ(fk)`, and the same on the other side.
* `not_representable`: if the pairing is non-degenerate and `A` is not finite over `R`, then `Δ(1)` is not given by an element of `A ⊗ A`.
* `finite_group`: for the functions on a finite set with the mean value, `Δ(f)` is given by the element `Σ_x |X| f(x) δ_x ⊗ δ_x`.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace MathlibExt.DiagonalComultiplication

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] (h : A →ₗ[R] R)

/-- **The dual comultiplication**: `Δ(f)(g ⊗ k) = h(f g k)`. -/
def Δ : A →ₗ[R] Module.Dual R (A ⊗[R] A) :=
  (LinearMap.lcomp R R (LinearMap.mul' R A)) ∘ₗ (LinearMap.compRight R h ∘ₗ LinearMap.mul R A)

theorem Δ_apply (f : A) (t : A ⊗[R] A) : Δ h f t = h (f * LinearMap.mul' R A t) := rfl

theorem Δ_tmul (f g k : A) : Δ h f (g ⊗ₜ[R] k) = h (f * (g * k)) := rfl

/-- The pairing on `A ⊗ A`: `⟨a ⊗ b, g ⊗ k⟩ = h(ag) h(bk)`. -/
def pair₂ : A ⊗[R] A →ₗ[R] Module.Dual R (A ⊗[R] A) :=
  TensorProduct.dualDistrib R A A ∘ₗ
    TensorProduct.map (LinearMap.compRight R h ∘ₗ LinearMap.mul R A) (LinearMap.compRight R h ∘ₗ LinearMap.mul R A)

theorem pair₂_tmul (a b g k : A) : pair₂ h (a ⊗ₜ[R] b) (g ⊗ₜ[R] k) = h (a * g) * h (b * k) := rfl

/-- **The dual comultiplication is the only one**. -/
theorem unique (D : A → Module.Dual R (A ⊗[R] A)) (hD : ∀ f g k, D f (g ⊗ₜ[R] k) = h (f * (g * k))) (f : A) : D f = Δ h f :=
  TensorProduct.ext' fun g k => hD f g k

/-- **The Frobenius relation.** `(μ ⊗ id)(f ⊗ T)` is the functional `s ↦ T((f ⊗ 1) s)`, and `(id ⊗ μ)(T ⊗ f)` is `s ↦ T((1 ⊗ f) s)`. -/
theorem frobenius (f k : A) (s : A ⊗[R] A) :
    Δ h k ((f ⊗ₜ[R] 1) * s) = Δ h (f * k) s ∧ Δ h k ((1 ⊗ₜ[R] f) * s) = Δ h (k * f) s := by
  have e : ∀ t s : A ⊗[R] A, LinearMap.mul' R A (t * s) = LinearMap.mul' R A t * LinearMap.mul' R A s := fun t s =>
    map_mul (Algebra.TensorProduct.lmul' R (S := A)) t s
  constructor <;> rw [Δ_apply, Δ_apply, e] <;> congr 1 <;> simp <;> ring

/-- The Frobenius relation in terms of the maps `μ(f ⊗ −) ⊗ id` and `id ⊗ μ(f ⊗ −)`. -/
theorem frobenius' (f k : A) (s : A ⊗[R] A) :
    Δ h k ((LinearMap.mulLeft R f).rTensor A s) = Δ h (f * k) s ∧ Δ h k ((LinearMap.mulLeft R f).lTensor A s) = Δ h (k * f) s := by
  have e1 : (Δ h k) ∘ₗ (LinearMap.mulLeft R f).rTensor A = Δ h (f * k) := TensorProduct.ext' fun g m => by
    change h (k * (f * g * m)) = h (f * k * (g * m))
    congr 1; ring
  have e2 : (Δ h k) ∘ₗ (LinearMap.mulLeft R f).lTensor A = Δ h (k * f) := TensorProduct.ext' fun g m => by
    change h (k * (g * (f * m))) = h (k * f * (g * m))
    congr 1; ring
  exact ⟨LinearMap.congr_fun e1 s, LinearMap.congr_fun e2 s⟩

/-- `μ ⊗ id` after `f ⊗ −` on elements is multiplication by `f ⊗ 1`, and it is dual to itself. -/
theorem pair₂_mul (f : A) (t s : A ⊗[R] A) : pair₂ h ((f ⊗ₜ[R] 1) * t) s = pair₂ h t ((f ⊗ₜ[R] 1) * s) := by
  induction t with
  | add x y hx hy => rw [mul_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hx, hy]
  | tmul a b =>
    induction s with
    | add x y hx hy => rw [mul_add, map_add, map_add, hx, hy]
    | tmul g k =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, pair₂_tmul, pair₂_tmul, one_mul, one_mul]
      congr 2; ring

/-- **`Δ(1)` is not an element of `A ⊗ A`** when the pairing is non-degenerate and `A` is not finite. -/
theorem not_representable (hh : ∀ f, (∀ g, h (f * g) = 0) → f = 0) (hA : ¬Module.Finite R A) (t : A ⊗[R] A) :
    pair₂ h t ≠ Δ h 1 := by
  intro e
  obtain ⟨S, rfl⟩ := TensorProduct.exists_finset (R := R) t
  refine hA (Module.Finite.of_surjective (Fintype.linearCombination R fun i : S => i.1.2) fun g => ⟨fun i => h (i.1.1 * g), ?_⟩)
  rw [Fintype.linearCombination_apply, S.sum_coe_sort (fun i : A × A => h (i.1 * g) • i.2)]
  refine sub_eq_zero.1 (hh _ fun k => ?_)
  have h1 := LinearMap.congr_fun e (g ⊗ₜ[R] k)
  rw [map_sum, LinearMap.sum_apply, Δ_tmul, one_mul] at h1
  rw [sub_mul, map_sub, Finset.sum_mul, map_sum, ← h1, sub_eq_zero]
  exact Finset.sum_congr rfl fun i _ => by rw [smul_mul_assoc, map_smul, pair₂_tmul, smul_eq_mul]

/-- **For a finite set the dual comultiplication is an element of `A ⊗ A`**, supported on the diagonal. -/
theorem finite_group (X : Type*) [Fintype X] [DecidableEq X] (w : R) (hw : w * (Fintype.card X : R) = 1) (f : X → R) :
    pair₂ (w • ∑ x : X, LinearMap.proj x) (∑ x : X, ((Fintype.card X : R) * f x) • ((Pi.single x (1 : R)) ⊗ₜ[R] (Pi.single x (1 : R)))) =
      Δ (w • ∑ x : X, LinearMap.proj x) f := by
  refine TensorProduct.ext' fun g k => ?_
  have h1 : ∀ x (u : X → R), (w • ∑ x : X, LinearMap.proj x : (X → R) →ₗ[R] R) (Pi.single x 1 * u) = w * u x := fun x u => by
    simp [LinearMap.sum_apply, Pi.single_apply]
  rw [map_sum, LinearMap.sum_apply, Δ_tmul]
  simp only [map_smul, LinearMap.smul_apply, pair₂_tmul, h1, smul_eq_mul, LinearMap.sum_apply, LinearMap.proj_apply, Pi.mul_apply,
    Finset.mul_sum]
  exact Finset.sum_congr rfl fun x _ => by linear_combination (w * f x * g x * k x) * hw

end MathlibExt.DiagonalComultiplication

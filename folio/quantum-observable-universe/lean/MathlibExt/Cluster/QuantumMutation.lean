import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Quantum mutation of a quantum torus

`Λ` is an abelian group with an alternating integral form `ω`, and `q` is a unit of a commutative
ring `R`. The quantum torus algebra has a basis `X_v`, `v ∈ Λ`, with
`X_v X_w = q ^ ω(v, w) X_{v + w}`. An algebra map from it to an `R`-algebra `A` is the same as a
family `X : Λ → A` with these relations; `IsTorus` is this condition.

The quantum mutation at `e ∈ Λ` is conjugation by the quantum dilogarithm `Ψ_q(X_e)`, which
satisfies `Ψ_q(q² x) = (1 + q x) Ψ_q(x)`. Its effect on the basis needs no infinite product:

  `X_v ↦ X_v (1 + q X_e)(1 + q³ X_e) ⋯ (1 + q^{2k-1} X_e)`   for `k = ω(e, v) ≥ 0`,

and for `k < 0` the inverse factors `(1 + q⁻¹ X_e)⁻¹ ⋯ (1 + q^{2k+1} X_e)⁻¹`. So all that is needed
of `A` is that the elements `1 + q ^ (2 i + 1) X_e` are units (`Factors`).

* `IsTorus.mutate`: the mutated family satisfies the relations again, so the mutation is an
  algebra map.
* `mutate_eq_conj`: it is the conjugation by any unit with the functional equation of `Ψ_q`.
* `mutate_of_eq_zero`, `mutate_of_eq_one`, `mutate_add_of_eq_neg_one`: the cases `ω(e, v) = 0`,
  `1` and `-1`, in which the result is a sum of basis elements with coefficient `1`.
* `mutate_casimir`: the central elements `X_v`, with `ω(·, v) = 0`, are fixed.

## References

* V. V. Fock, A. B. Goncharov, *The quantum dilogarithm and representations of quantum cluster
  varieties*, Invent. Math. 175 (2009), section 1.
* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), section 4.1.3, (34)–(36). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.QuantumMutation

variable {R : Type*} [CommRing R] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra R A]

/-- The relations of the quantum torus: `X₀ = 1` and `X_v X_w = q ^ ω(v, w) X_{v + w}`. -/
structure IsTorus (q : Rˣ) (ω : Λ →+ Λ →+ ℤ) (X : Λ → A) : Prop where
  zero : X 0 = 1
  mul : ∀ v w, X v * X w = ((q ^ ω v w : Rˣ) : R) • X (v + w)

/-- Units `t i = 1 + q ^ (2 i + 1) y`, the factors in the functional equation of `Ψ_q(y)`. -/
def Factors (q : Rˣ) (y : A) (t : ℤ → Aˣ) : Prop :=
  ∀ i, (t i : A) = 1 + ((q ^ (2 * i + 1) : Rˣ) : R) • y

/-- `t 0 * ⋯ * t (k - 1)` for `k ≥ 0` and `(t (-1))⁻¹ * ⋯ * (t k)⁻¹` for `k < 0`. -/
def shift {G : Type*} [Group G] (t : ℤ → G) : ℤ → G
  | (n : ℕ) => Nat.rec 1 (fun i g => g * t i) n
  | Int.negSucc n => Nat.rec (t (-1))⁻¹ (fun i g => g * (t (-(i : ℤ) - 2))⁻¹) n

section Shift

variable {G : Type*} [Group G] (t : ℤ → G)

@[simp] theorem shift_zero : shift t 0 = 1 := rfl

theorem shift_add_one (k : ℤ) : shift t (k + 1) = shift t k * t k := by
  rcases k with n | n
  · rfl
  · rcases n with _ | n
    · change (1 : G) = (t (-1))⁻¹ * t (-1)
      simp
    · have h : Int.negSucc (n + 1) + 1 = Int.negSucc n := by omega
      have h' : Int.negSucc (n + 1) = -(n : ℤ) - 2 := by omega
      rw [h]
      change shift t (Int.negSucc n) = shift t (Int.negSucc n) * (t (-(n : ℤ) - 2))⁻¹ * _
      rw [h', inv_mul_cancel_right]

@[simp] theorem shift_one : shift t 1 = t 0 := by
  have := shift_add_one t 0
  simpa using this

theorem shift_neg_one : shift t (-1) = (t (-1))⁻¹ := rfl

/-- Two functions on `ℤ` that satisfy the same first-order recursion and agree at `0` agree. -/
theorem eq_of_recursion {f g : ℤ → G} (h0 : f 0 = g 0) (hf : ∀ k, f (k + 1) = f k * t k)
    (hg : ∀ k, g (k + 1) = g k * t k) (k : ℤ) : f k = g k := by
  induction k using Int.induction_on with
  | zero => exact h0
  | succ i ih => rw [hf, hg, ih]
  | pred i ih =>
    have h1 := hf (-(i : ℤ) - 1)
    have h2 := hg (-(i : ℤ) - 1)
    rw [sub_add_cancel] at h1 h2
    exact mul_right_cancel (h1.symm.trans (ih.trans h2))

theorem shift_commute (ht : ∀ i j, Commute (t i) (t j)) (k l : ℤ) :
    Commute (shift t k) (shift t l) := by
  have h1 : ∀ (g : G), (∀ i, Commute g (t i)) → ∀ k, Commute g (shift t k) := by
    intro g hg k
    induction k using Int.induction_on with
    | zero => simp
    | succ i ih => rw [shift_add_one]; exact ih.mul_right (hg _)
    | pred i ih =>
      have h := shift_add_one t (-(i : ℤ) - 1)
      rw [sub_add_cancel] at h
      rw [eq_mul_inv_of_mul_eq h.symm]
      exact ih.mul_right (hg _).inv_right
  exact h1 _ (fun i => (h1 (t i) (ht i) k).symm) l

end Shift

variable {q : Rˣ} {ω : Λ →+ Λ →+ ℤ} {X : Λ → A} {e : Λ} {t : ℤ → Aˣ}

/-- The quantum mutation at `e` of the family `X`. -/
def mutate (ω : Λ →+ Λ →+ ℤ) (X : Λ → A) (e : Λ) (t : ℤ → Aˣ) (v : Λ) : A :=
  X v * (shift t (ω e v) : Aˣ)

theorem form_swap (hω : ∀ v, ω v v = 0) (v w : Λ) : ω v w = -ω w v := by
  have := hω (v + w)
  simp only [map_add, AddMonoidHom.add_apply, hω] at this
  linarith

theorem Factors.commute {y : A} (ht : Factors q y t) (i j : ℤ) : Commute (t i) (t j) := by
  ext
  rw [Units.val_mul, Units.val_mul, ht i, ht j]
  simp only [mul_add, add_mul, mul_one, one_mul, smul_mul_smul_comm]
  rw [mul_comm ((q ^ (2 * i + 1) : Rˣ) : R)]
  abel

/-- Reordering of two basis elements. -/
theorem IsTorus.swap (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0) (v w : Λ) :
    X v * X w = ((q ^ (2 * ω v w) : Rˣ) : R) • (X w * X v) := by
  rw [hX.mul, hX.mul, smul_smul, add_comm w v, ← Units.val_mul, ← zpow_add, form_swap hω w v]
  congr 3; ring

/-- Moving a basis element past a factor shifts the factor. -/
theorem IsTorus.factor_mul (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0) (ht : Factors q (X e) t)
    (i : ℤ) (v : Λ) : (t i : A) * X v = X v * t (ω e v + i) := by
  rw [ht, ht, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, hX.swap hω, smul_smul,
    mul_smul_comm, ← Units.val_mul, ← zpow_add]
  congr 4; ring_nf

theorem IsTorus.shift_mul (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0) (ht : Factors q (X e) t)
    (k : ℤ) (v : Λ) :
    ((shift t k : Aˣ) : A) * X v = X v * (((shift t (ω e v))⁻¹ * shift t (ω e v + k) : Aˣ) : A) := by
  induction k using Int.induction_on with
  | zero => simp
  | succ i ih =>
    rw [shift_add_one, Units.val_mul, mul_assoc, hX.factor_mul hω ht, ← mul_assoc, ih, mul_assoc,
      ← Units.val_mul, ← add_assoc, shift_add_one, mul_assoc]
  | pred i ih =>
    have h1 := shift_add_one t (-(i : ℤ) - 1)
    have h2 := shift_add_one t (ω e v + (-(i : ℤ) - 1))
    rw [sub_add_cancel] at h1
    rw [add_assoc, sub_add_cancel] at h2
    rw [h1, h2, Units.val_mul, mul_assoc, hX.factor_mul hω ht, ← mul_assoc _ _ (t _), Units.val_mul,
      ← mul_assoc, ← mul_assoc] at ih
    exact (t (ω e v + (-(i : ℤ) - 1))).isUnit.mul_right_cancel ih

/-- **The quantum mutation is an algebra map**: the mutated family satisfies the relations of the
quantum torus. -/
theorem IsTorus.mutate (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0) (ht : Factors q (X e) t) :
    IsTorus q ω (mutate ω X e t) where
  zero := by simp [QuantumMutation.mutate, hX.zero]
  mul v w := by
    unfold QuantumMutation.mutate
    rw [mul_assoc, ← mul_assoc _ (X w), hX.shift_mul hω ht, mul_assoc (X w), ← Units.val_mul,
      ← mul_assoc, hX.mul, smul_mul_assoc, mul_assoc,
      (shift_commute t (fun i j => ht.commute i j) (ω e w + ω e v) (ω e w)).eq,
      inv_mul_cancel_left, map_add, add_comm (ω e v)]

/-- The mutation is conjugation by the quantum dilogarithm: if `Ψ k`, which stands for
`Ψ_q(q^{2k} X_e)`, satisfies `Ψ (k + 1) = (1 + q^{2k+1} X_e) Ψ k` and `Ψ 0 X_v = X_v Ψ (ω(e, v))`,
then `Ψ 0 X_v (Ψ 0)⁻¹` is the mutation of `X_v`. -/
theorem mutate_eq_conj {Ψ : ℤ → Aˣ} (hΨ : ∀ k, Ψ (k + 1) = Ψ k * t k) (h0 : ∀ k, Commute (Ψ 0) (t k))
    {v : Λ} (hv : (Ψ 0 : A) * X v = X v * Ψ (ω e v)) :
    (Ψ 0 : A) * X v * ((Ψ 0)⁻¹ : Aˣ) = mutate ω X e t v := by
  have h : ∀ k, Ψ k = Ψ 0 * shift t k := eq_of_recursion t (by simp) hΨ fun k => by
    rw [shift_add_one, mul_assoc]
  have hc : ∀ k, Commute (Ψ 0) (shift t k) := fun k => by
    have key : ∀ k, Ψ 0 * shift t k * (Ψ 0)⁻¹ = shift t k :=
      eq_of_recursion t (by simp) (fun k => by
        rw [shift_add_one, ← mul_assoc, mul_assoc _ (t k), ← (h0 k).inv_left.eq, ← mul_assoc])
        (shift_add_one t)
    exact mul_inv_eq_iff_eq_mul.1 (key k)
  rw [hv, mutate, mul_assoc, ← Units.val_mul, h, (hc _).eq, mul_inv_cancel_right]

/-! ## The cases that occur in a spider move -/

theorem mutate_of_eq_zero {v : Λ} (h : ω e v = 0) : mutate ω X e t v = X v := by
  simp [mutate, h]

/-- The central basis elements are fixed. -/
theorem mutate_casimir {v : Λ} (h : ∀ w, ω w v = 0) : mutate ω X e t v = X v :=
  mutate_of_eq_zero (h e)

theorem mutate_of_eq_one (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0) (ht : Factors q (X e) t)
    {v : Λ} (h : ω e v = 1) : mutate ω X e t v = X v + X (v + e) := by
  rw [mutate, h, shift_one, ht, mul_add, mul_one, mul_smul_comm, hX.mul, smul_smul,
    ← Units.val_mul, ← zpow_add, form_swap hω, h]
  norm_num

theorem mutate_add_of_eq_neg_one (hX : IsTorus q ω X) (hω : ∀ v, ω v v = 0)
    (ht : Factors q (X e) t) {v : Λ} (h : ω e v = -1) :
    mutate ω X e t v + mutate ω X e t (v + e) = X v := by
  have h' : ω e (v + e) = -1 := by rw [map_add, hω, h, add_zero]
  have key : X v + X (v + e) = X v * (t (-1) : Aˣ) := by
    rw [ht, mul_add, mul_one, mul_smul_comm, hX.mul, smul_smul, ← Units.val_mul, ← zpow_add,
      form_swap hω, h]
    norm_num
  rw [mutate, mutate, h, h', ← add_mul, key, shift_neg_one, Units.mul_inv_cancel_right]

end MathlibExt.Cluster.QuantumMutation

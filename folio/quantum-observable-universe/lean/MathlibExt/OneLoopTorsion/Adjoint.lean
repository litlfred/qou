import MathlibExt.OneLoopTorsion.FamilyDet
import Mathlib.Algebra.DualNumber
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The adjoint representation of `SL₂`, and tangent vectors

Over any commutative ring `A`. An element of `SL₂` is a quadruple `(a, b, c, d)` with `a d - b c = 1`, the automorphism
`(x, y) ↦ (a x + b y, c x + d y)` of `A²` (`SL2.act`). An endomorphism `(x, y) ↦ (h x + e y, f x - h y)` of trace `0` is
given by its coordinates `![e, h, f]` (`traceless`).

* `Ad : SL₂ A →* End (A³)`: conjugation `X ↦ g X g⁻¹` of the endomorphisms of trace `0` (`traceless_Ad`).
* `trPair g X = tr (g X)`, a functional that `Ad g` preserves.
* `tan g`, for `g` in `SL₂` of the dual numbers `A[ε]`: the endomorphism `X` of trace `0` with
  `g = (1 + ε X) g₀`. It is a crossed homomorphism: `tan (g h) = tan g + Ad g₀ (tan h)`.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open DualNumber

variable {A B : Type*} [CommRing A] [CommRing B]

/-- `SL₂`: the quadruples `(a, b, c, d)` with `a d - b c = 1`. -/
@[ext]
structure SL2 (A : Type*) [CommRing A] where
  /-- The coefficient of `x` in the first coordinate. -/
  a : A
  /-- The coefficient of `y` in the first coordinate. -/
  b : A
  /-- The coefficient of `x` in the second coordinate. -/
  c : A
  /-- The coefficient of `y` in the second coordinate. -/
  d : A
  det_eq : a * d - b * c = 1

namespace SL2

instance : Mul (SL2 A) := ⟨fun g h => ⟨g.a * h.a + g.b * h.c, g.a * h.b + g.b * h.d,
  g.c * h.a + g.d * h.c, g.c * h.b + g.d * h.d, by
    linear_combination (h.a * h.d - h.b * h.c) * g.det_eq + h.det_eq⟩⟩

instance : One (SL2 A) := ⟨⟨1, 0, 0, 1, by ring⟩⟩

instance : Inv (SL2 A) := ⟨fun g => ⟨g.d, -g.b, -g.c, g.a, by linear_combination g.det_eq⟩⟩

variable (g h : SL2 A)

theorem mul_a : (g * h).a = g.a * h.a + g.b * h.c := rfl
theorem mul_b : (g * h).b = g.a * h.b + g.b * h.d := rfl
theorem mul_c : (g * h).c = g.c * h.a + g.d * h.c := rfl
theorem mul_d : (g * h).d = g.c * h.b + g.d * h.d := rfl
theorem inv_a : g⁻¹.a = g.d := rfl
theorem inv_b : g⁻¹.b = -g.b := rfl
theorem inv_c : g⁻¹.c = -g.c := rfl
theorem inv_d : g⁻¹.d = g.a := rfl
theorem one_a : (1 : SL2 A).a = 1 := rfl
theorem one_b : (1 : SL2 A).b = 0 := rfl
theorem one_c : (1 : SL2 A).c = 0 := rfl
theorem one_d : (1 : SL2 A).d = 1 := rfl

instance : Group (SL2 A) where
  mul_assoc g h k := by ext <;> simp only [mul_a, mul_b, mul_c, mul_d] <;> ring
  one_mul g := by ext <;> simp only [mul_a, mul_b, mul_c, mul_d, one_a, one_b, one_c, one_d] <;> ring
  mul_one g := by ext <;> simp only [mul_a, mul_b, mul_c, mul_d, one_a, one_b, one_c, one_d] <;> ring
  inv_mul_cancel g := by
    have := g.det_eq
    ext <;> simp only [mul_a, mul_b, mul_c, mul_d, one_a, one_b, one_c, one_d, inv_a, inv_b, inv_c,
      inv_d]
    · linear_combination this
    · ring
    · ring
    · linear_combination this

/-- `SL₂` of a ring homomorphism. -/
def map (f : A →+* B) : SL2 A →* SL2 B where
  toFun g := ⟨f g.a, f g.b, f g.c, f g.d, by
    rw [← map_mul, ← map_mul, ← map_sub, g.det_eq, map_one]⟩
  map_one' := by ext <;> simp [one_a, one_b, one_c, one_d]
  map_mul' g h := by ext <;> simp [mul_a, mul_b, mul_c, mul_d]

/-- The endomorphism of `A²`. -/
def act : SL2 A →* Module.End A (A × A) where
  toFun g :=
    { toFun := fun v => (g.a * v.1 + g.b * v.2, g.c * v.1 + g.d * v.2)
      map_add' := fun v w => by ext <;> simp <;> ring
      map_smul' := fun r v => by ext <;> simp <;> ring }
  map_one' := by ext v <;> simp [one_a, one_b, one_c, one_d]
  map_mul' g h := by ext v <;> simp [mul_a, mul_b, mul_c, mul_d]

end SL2

/-- **The adjoint representation** in the coordinates `![e, h, f]`. -/
def Ad : SL2 A →* Module.End A (Fin 3 → A) where
  toFun g :=
    { toFun := fun X => ![g.a ^ 2 * X 0 - 2 * g.a * g.b * X 1 - g.b ^ 2 * X 2,
        -(g.a * g.c) * X 0 + (g.a * g.d + g.b * g.c) * X 1 + g.b * g.d * X 2,
        -g.c ^ 2 * X 0 + 2 * g.c * g.d * X 1 + g.d ^ 2 * X 2]
      map_add' := fun X Y => by ext i; fin_cases i <;> simp <;> ring
      map_smul' := fun r X => by ext i; fin_cases i <;> simp <;> ring }
  map_one' := by
    refine LinearMap.ext fun X => ?_
    ext i; fin_cases i <;> simp [SL2.one_a, SL2.one_b, SL2.one_c, SL2.one_d]
  map_mul' g h := by
    refine LinearMap.ext fun X => ?_
    ext i; fin_cases i <;> simp [SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d] <;> ring

theorem Ad_apply (g : SL2 A) (X : Fin 3 → A) : Ad g X =
    ![g.a ^ 2 * X 0 - 2 * g.a * g.b * X 1 - g.b ^ 2 * X 2,
      -(g.a * g.c) * X 0 + (g.a * g.d + g.b * g.c) * X 1 + g.b * g.d * X 2,
      -g.c ^ 2 * X 0 + 2 * g.c * g.d * X 1 + g.d ^ 2 * X 2] := rfl

/-- `Ad g` has the determinant `1`. -/
theorem det_Ad (g : SL2 A) : LinearMap.det (Ad g) = 1 := by
  have hd := g.det_eq
  have h : LinearMap.det (Ad g) = (g.a * g.d - g.b * g.c) ^ 3 := by
    rw [← famDet_single, famDet_three]
    simp [Ad_apply]; ring
  rw [h, hd, one_pow]

/-- The endomorphism of `A²` of trace `0` with the given coordinates. -/
def traceless (X : Fin 3 → A) : Module.End A (A × A) where
  toFun v := (X 1 * v.1 + X 0 * v.2, X 2 * v.1 - X 1 * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

/-- `Ad g` is conjugation by `g`. -/
theorem traceless_Ad (g : SL2 A) (X : Fin 3 → A) :
    traceless (Ad g X) = SL2.act g * traceless X * SL2.act g⁻¹ := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [traceless, Ad_apply, SL2.act, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d] <;> ring

/-- **The functional `X ↦ tr (g X)`** on endomorphisms of trace `0`. For a parabolic `g` this is the pairing with the
nilpotent endomorphism `g - 1`, and in general `g` fixes it. -/
def trPair (g : SL2 A) : (Fin 3 → A) →ₗ[A] A where
  toFun X := g.c * X 0 + (g.a - g.d) * X 1 + g.b * X 2
  map_add' X Y := by simp only [Pi.add_apply]; ring
  map_smul' c X := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem trPair_apply (g : SL2 A) (X : Fin 3 → A) :
    trPair g X = g.c * X 0 + (g.a - g.d) * X 1 + g.b * X 2 := rfl

/-- The functional is invariant under conjugation. -/
theorem trPair_conj (h g : SL2 A) (X : Fin 3 → A) : trPair (h * g * h⁻¹) (Ad h X) = trPair g X := by
  have hd := h.det_eq
  simp only [trPair_apply, Ad_apply, SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d, SL2.inv_a, SL2.inv_b,
    SL2.inv_c, SL2.inv_d, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  linear_combination ((h.a * h.d - h.b * h.c + 1) *
    (g.c * X 0 + (g.a - g.d) * X 1 + g.b * X 2)) * hd

/-- An element fixes its functional. -/
theorem trPair_self (g : SL2 A) (X : Fin 3 → A) : trPair g (Ad g X) = trPair g X := by
  have h := trPair_conj g g X
  rwa [mul_inv_cancel_right] at h

theorem trPair_inv (g : SL2 A) (X : Fin 3 → A) : trPair g⁻¹ X = -trPair g X := by
  rw [trPair_apply, trPair_apply, SL2.inv_a, SL2.inv_b, SL2.inv_c, SL2.inv_d]; ring

/-! ## Tangent vectors -/

/-- The value at `ε = 0`. -/
def base : SL2 A[ε] →* SL2 A := SL2.map (TrivSqZeroExt.fstHom A A A).toRingHom

theorem base_a (g : SL2 A[ε]) : (base g).a = g.a.fst := rfl
theorem base_b (g : SL2 A[ε]) : (base g).b = g.b.fst := rfl
theorem base_c (g : SL2 A[ε]) : (base g).c = g.c.fst := rfl
theorem base_d (g : SL2 A[ε]) : (base g).d = g.d.fst := rfl

/-- **The tangent vector** `X` of `g = (1 + ε X) g₀`. -/
def tan (g : SL2 A[ε]) : Fin 3 → A :=
  ![g.b.snd * g.a.fst - g.a.snd * g.b.fst,
    g.a.snd * g.d.fst - g.b.snd * g.c.fst,
    g.c.snd * g.d.fst - g.d.snd * g.c.fst]

theorem fst_det (g : SL2 A[ε]) :
    g.a.fst * g.d.fst - g.b.fst * g.c.fst = 1 := by
  have := congrArg TrivSqZeroExt.fst (SL2.det_eq g)
  simpa using this

theorem snd_det (g : SL2 A[ε]) :
    g.a.fst * g.d.snd + g.a.snd * g.d.fst
      - (g.b.fst * g.c.snd + g.b.snd * g.c.fst) = 0 := by
  have := congrArg TrivSqZeroExt.snd (SL2.det_eq g)
  simp only [TrivSqZeroExt.snd_sub, TrivSqZeroExt.snd_mul, TrivSqZeroExt.snd_one, smul_eq_mul,
    MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op] at this
  linear_combination this

/-- **The tangent vector is a crossed homomorphism.** -/
theorem tan_mul (g h : SL2 A[ε]) : tan (g * h) = tan g + Ad (base g) (tan h) := by
  have h1 := fst_det h
  have h2 := snd_det h
  have h3 := snd_det g
  have h4 := fst_det g
  rw [Ad_apply]
  ext i
  fin_cases i <;>
    simp [tan, base_a, base_b, base_c, base_d, SL2.mul_a, SL2.mul_b, SL2.mul_c, SL2.mul_d]
  · linear_combination (g.b.snd * g.a.fst - g.a.snd * g.b.fst) * h1 +
      (g.a.fst * g.b.fst) * h2
  · linear_combination (g.a.snd * g.d.fst - g.b.snd * g.c.fst) * h1 +
      (-g.b.fst * g.c.fst) * h2
  · linear_combination (g.c.snd * g.d.fst - g.d.snd * g.c.fst) * h1 +
      (-g.c.fst * g.d.fst) * h2

theorem tan_one : tan (1 : SL2 A[ε]) = 0 := by
  ext i
  fin_cases i <;> simp [tan, SL2.one_a, SL2.one_b, SL2.one_c, SL2.one_d]

theorem tan_inv (g : SL2 A[ε]) : tan g⁻¹ = -(Ad (base g)⁻¹ (tan g)) := by
  have h := tan_mul g⁻¹ g
  rw [inv_mul_cancel, tan_one, map_inv] at h
  exact (neg_eq_of_add_eq_zero_left h.symm).symm

/-- An element of `SL₂ A` as a constant element. -/
def const : SL2 A →* SL2 A[ε] := SL2.map (TrivSqZeroExt.inlHom A A)

theorem const_a (g : SL2 A) : (const g).a = TrivSqZeroExt.inl g.a := rfl
theorem const_b (g : SL2 A) : (const g).b = TrivSqZeroExt.inl g.b := rfl
theorem const_c (g : SL2 A) : (const g).c = TrivSqZeroExt.inl g.c := rfl
theorem const_d (g : SL2 A) : (const g).d = TrivSqZeroExt.inl g.d := rfl

theorem base_const (g : SL2 A) : base (const g) = g := by
  ext <;> rfl

theorem tan_const (g : SL2 A) : tan (const g) = 0 := by
  ext i
  fin_cases i <;> simp [tan, const_a, const_b, const_c, const_d]

/-- The element `1 + ε X`. -/
def expEps (X : Fin 3 → A) : SL2 A[ε] :=
  ⟨1 + X 1 • ε, X 0 • ε, X 2 • ε, 1 - X 1 • ε, by ext <;> simp⟩

theorem base_expEps (X : Fin 3 → A) : base (expEps X) = 1 := by
  ext <;> simp [base_a, base_b, base_c, base_d, expEps, SL2.one_a, SL2.one_b, SL2.one_c, SL2.one_d]

theorem tan_expEps (X : Fin 3 → A) : tan (expEps X) = X := by
  ext i
  fin_cases i <;> simp [tan, expEps]

/-- Conjugation by `1 + ε v` gives the tangent vector `v - Ad g v`. -/
theorem tan_conj (v : Fin 3 → A) (g : SL2 A) :
    tan (expEps v * const g * (expEps v)⁻¹) = v - Ad g v := by
  rw [tan_mul, tan_mul, tan_inv, tan_const, tan_expEps, map_mul, base_expEps, base_const, one_mul,
    inv_one, map_one, Module.End.one_apply, map_neg, sub_eq_add_neg]
  simp

theorem base_conj (v : Fin 3 → A) (g : SL2 A) :
    base (expEps v * const g * (expEps v)⁻¹) = g := by
  rw [map_mul, map_mul, map_inv, base_expEps, base_const, one_mul, inv_one, mul_one]

end OneLoopTorsion

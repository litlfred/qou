import Mathlib.Tactic
import HeckeTemperleyLieb.BraidGroup

/-!
# Braid prime tests, ring-first: Cayley–Hamilton and a non-conjugacy in `B₃`

This file supports `rem:braid-prime-tests-interpretation` (bean qou-rpjz) and uses no `Matrix`.
A `2 × 2` array over a commutative ring is the structure `M2 R` of its four entries.
Multiplication is written out in those entries. Every identity below is then a polynomial
identity in the entries, proved by `ring` or by evaluation.

* `M2.cayley_hamilton`: `M² = tr M · M − det M · 1`. This holds for every `M`, by `ring`.
  `M2.sq_of_trace_det` specialises it: a `2 × 2` array of trace `7` and determinant `8` satisfies
  `M² = 7M − 8`, so it is a root of `f(x) = x² − 7x + 8`.
* `M2.trace_conj`: the trace is invariant under conjugation by a unit, because
  `tr(XY) = tr(YX)` is a polynomial identity.
* `rho : B₃ →* (M2 ℤ)ˣ` sends `σ₀ ↦ [[1, 1], [0, 1]]` and `σ₁ ↦ [[1, 0], [−1, 1]]`. The braid
  relation is checked entrywise.
* `stern_brocot_not_conj`: the Stern–Brocot braids of `37/10` and `41/24`, both of length `9`,
  are not conjugate in `B₃`. Their images have traces `40` and `36`.
-/

namespace QOU.BraidsAndKnots.BraidPrimeRingFirst

open QOU.MathlibExt.Braid

/-- A `2 × 2` array `[[a, b], [c, d]]` over `R`, carried as its four entries. -/
@[ext]
structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace M2

variable {R : Type*} [CommRing R]

instance : Mul (M2 R) :=
  ⟨fun x y => ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d,
    x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩⟩

instance : One (M2 R) := ⟨⟨1, 0, 0, 1⟩⟩

@[simp] theorem mul_a (x y : M2 R) : (x * y).a = x.a * y.a + x.b * y.c := rfl
@[simp] theorem mul_b (x y : M2 R) : (x * y).b = x.a * y.b + x.b * y.d := rfl
@[simp] theorem mul_c (x y : M2 R) : (x * y).c = x.c * y.a + x.d * y.c := rfl
@[simp] theorem mul_d (x y : M2 R) : (x * y).d = x.c * y.b + x.d * y.d := rfl
@[simp] theorem one_a : (1 : M2 R).a = 1 := rfl
@[simp] theorem one_b : (1 : M2 R).b = 0 := rfl
@[simp] theorem one_c : (1 : M2 R).c = 0 := rfl
@[simp] theorem one_d : (1 : M2 R).d = 1 := rfl

instance : Monoid (M2 R) where
  mul_assoc x y z := by ext <;> simp <;> ring
  one_mul x := by ext <;> simp
  mul_one x := by ext <;> simp

/-- Trace. -/
def tr (x : M2 R) : R := x.a + x.d

/-- Determinant. -/
def det (x : M2 R) : R := x.a * x.d - x.b * x.c

/-- The scalar array `r · 1`. -/
def scalar (r : R) : M2 R := ⟨r, 0, 0, r⟩

/-- Entrywise difference, so that `M² = tr M · M − det M · 1` can be stated. -/
def sub (x y : M2 R) : M2 R := ⟨x.a - y.a, x.b - y.b, x.c - y.c, x.d - y.d⟩

/-- `r · M`, entrywise. -/
def smul (r : R) (x : M2 R) : M2 R := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩

/-- **Cayley–Hamilton for `2 × 2` arrays**: `M² = tr M · M − det M · 1`. -/
theorem cayley_hamilton (x : M2 R) : x * x = sub (smul (tr x) x) (scalar (det x)) := by
  ext <;> simp [sub, smul, scalar, tr, det] <;> ring

/-- **Trace 7, determinant 8**: such an array satisfies `M² = 7M − 8`, so it is a root of
`x² − 7x + 8`. -/
theorem sq_of_trace_det (x : M2 R) (ht : tr x = 7) (hd : det x = 8) :
    x * x = sub (smul 7 x) (scalar 8) := by
  rw [cayley_hamilton, ht, hd]

/-- `tr(XY) = tr(YX)`, a polynomial identity. -/
theorem tr_mul_comm (x y : M2 R) : tr (x * y) = tr (y * x) := by
  simp [tr]; ring

/-- **The trace is a conjugacy invariant** on units. -/
theorem trace_conj (u : (M2 R)ˣ) (x : M2 R) :
    tr ((u : M2 R) * x * ((u⁻¹ : (M2 R)ˣ) : M2 R)) = tr x := by
  rw [tr_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

end M2

open M2

/-- `[[1, 1], [0, 1]]` as a unit, with inverse `[[1, −1], [0, 1]]`. -/
def g0 : (M2 ℤ)ˣ :=
  ⟨⟨1, 1, 0, 1⟩, ⟨1, -1, 0, 1⟩, by ext <;> simp, by ext <;> simp⟩

/-- `[[1, 0], [−1, 1]]` as a unit, with inverse `[[1, 0], [1, 1]]`. -/
def g1 : (M2 ℤ)ˣ :=
  ⟨⟨1, 0, -1, 1⟩, ⟨1, 0, 1, 1⟩, by ext <;> simp, by ext <;> simp⟩

/-- The generator images. -/
def gen : Fin 2 → (M2 ℤ)ˣ
  | 0 => g0
  | 1 => g1

theorem gen_relators : ∀ r ∈ braidRelators 2, (FreeGroup.lift gen) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    ext <;> rfl

/-- The representation `B₃ →* (M2 ℤ)ˣ`. -/
def rho : BraidGroup 2 →* (M2 ℤ)ˣ := PresentedGroup.toGroup gen_relators

theorem rho_σ (i : Fin 2) : rho (σ i) = gen i := PresentedGroup.toGroup.of _

/-- The Stern–Brocot braid of `37/10 = [3; 1, 2, 3]`: `σ₀³ σ₁⁻¹ σ₀² σ₁⁻³`. -/
def braid37 : BraidGroup 2 := σ 0 ^ 3 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 3

/-- The Stern–Brocot braid of `41/24 = [1; 1, 2, 2, 3]`: `σ₀ σ₁⁻¹ σ₀² σ₁⁻² σ₀³`. -/
def braid41 : BraidGroup 2 := σ 0 * (σ 1)⁻¹ * σ 0 ^ 2 * (σ 1)⁻¹ ^ 2 * σ 0 ^ 3

theorem rho_braid37 : ((rho braid37 : (M2 ℤ)ˣ) : M2 ℤ) = ⟨37, 11, 10, 3⟩ := by
  simp only [braid37, map_mul, map_inv, map_pow, rho_σ]
  ext <;> rfl

theorem rho_braid41 : ((rho braid41 : (M2 ℤ)ˣ) : M2 ℤ) = ⟨12, 41, 7, 24⟩ := by
  simp only [braid41, map_mul, map_inv, map_pow, rho_σ]
  ext <;> rfl

/-- Conjugate braids have images of equal trace. -/
theorem tr_rho_of_isConj {x y : BraidGroup 2} (h : IsConj x y) :
    tr ((rho x : (M2 ℤ)ˣ) : M2 ℤ) = tr ((rho y : (M2 ℤ)ˣ) : M2 ℤ) := by
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  rw [← hc, map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul, trace_conj]

/-- **The two length-9 Stern–Brocot braids are not conjugate in `B₃`**:
their images have traces `40` and `36`. -/
theorem stern_brocot_not_conj : ¬ IsConj braid37 braid41 := by
  intro h
  have := tr_rho_of_isConj h
  rw [rho_braid37, rho_braid41] at this
  simp [tr] at this

end QOU.BraidsAndKnots.BraidPrimeRingFirst

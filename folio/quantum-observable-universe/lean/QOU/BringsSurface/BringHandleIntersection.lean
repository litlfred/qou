import QOU.BringsSurface.BringH1Cup
import QOU.BringsSurface.BringEmbeddedHandle

/-!
# The two loops of Bring's embedded handle have intersection number 1 modulo 2

`BringEmbeddedHandle` gives two simple loops on the coned `{5,4}` map of Bring's surface that
cross once. This file finds them in the cohomology of `BringH1ModTwo` and `BringH1Cup`, over any
commutative ring `R` with `2 = 0`.

* `loopA_homologous`, `loopB_homologous`: each loop runs through pentagon centres; replacing each
  passage by the two sides of the pentagon that join the same corners (`sidesA`, `sidesB`) changes
  no period. This holds with coefficients in any abelian group.
* `cupZ_dual`: for a closed list of darts there is a cocycle whose cup product with any cocycle
  `z` is the sum of `z` along the list. The matrix of the cup form is its own inverse modulo 2,
  which gives the cocycle from the eight periods.
* `bring_handle_intersection`: the cocycles dual to the two loops have cup product `1`. So, when
  `R` is not trivial, neither loop bounds and their classes differ.

The passage from crossing once to intersection number 1 is not used: the two facts are proved
separately and agree.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringHandleIntersection

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringH1Standard
  QOU.BringsSurface.BringH1ModTwo QOU.BringsSurface.BringH1Cup
  QOU.BringsSurface.BringEmbeddedHandle

/-! ## 1. The loops pushed to the sides of the pentagons -/

/-- `loopA` pushed to sides of pentagons: each passage through a centre is replaced by the two
sides that join the same corners. -/
def sidesA : List Dart := [1, F, w, w * F, w * w, w * w * F]

/-- `loopB` pushed to sides of pentagons. -/
def sidesB : List Dart := sidesA.map (S * ·)

/-- The sum of a function on darts along a list of darts. -/
def along {M : Type*} [AddCommMonoid M] (l : List Dart) (z : Dart → M) : M := (l.map z).sum

theorem two_sides {M : Type*} [AddCommGroup M] {c : Edge → M} (hr : ∀ d, c (rev d) = -c d)
    (ht : ∀ d, c d + c (next d) + c (next (next d)) = 0) (g : Dart) :
    c (g * F⁻¹, 1) + c (g * (F * F), 2) = c (g, 0) + c (g * F, 0) := by
  have h1 : c (g, 0) + c (g, 1) + c (g, 2) = 0 := ht (g, 0)
  have h2 : c (g * F, 0) + c (g * F, 1) + c (g * F, 2) = 0 := ht (g * F, 0)
  have h3 : c (g * F, 2) = -c (g, 1) := hr (g, 1)
  have h4 : c (g * F⁻¹, 1) = -c (g, 2) := hr (g, 2)
  have h5 : c (g * F * F, 2) = -c (g * F, 1) := hr (g * F, 1)
  rw [add_assoc] at h1 h2
  rw [h4, ← mul_assoc, h5, eq_neg_of_add_eq_zero_left h1, eq_neg_of_add_eq_zero_left h2, h3]
  abel

/-- **Pushing does not change any period.** -/
theorem loopA_homologous {M : Type*} [AddCommGroup M] {c : Edge → M}
    (hr : ∀ d, c (rev d) = -c d) (ht : ∀ d, c d + c (next d) + c (next (next d)) = 0) :
    (loopA.map c).sum = along sidesA fun g => c (g, 0) := by
  have h0 := two_sides hr ht 1
  have h1 := two_sides hr ht w
  have h2 := two_sides hr ht (w * w)
  simp only [one_mul] at h0
  simp only [loopA, along, sidesA, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    add_zero]
  rw [← add_assoc (c (F⁻¹, 1)), h0, ← add_assoc (c (w * F⁻¹, 1)), h1, h2]
  abel

theorem loopB_homologous {M : Type*} [AddCommGroup M] {c : Edge → M}
    (hr : ∀ d, c (rev d) = -c d) (ht : ∀ d, c d + c (next d) + c (next (next d)) = 0) :
    (loopB.map c).sum = along sidesB fun g => c (g, 0) := by
  have h := loopA_homologous (c := fun d => c (shift S d))
    (fun d => by rw [shift_rev]; exact hr _) (fun d => ht (shift S d))
  simp only [loopB, sidesB, along, List.map_map]
  exact h

/-! ## 2. Dual classes -/

/-- The period along `l` of the `p`-th of the eight cocycles. -/
def coeff (l : List Dart) (p : Fin 2 × Fin 4) : ℤ := along l fun g => zy p (code g)

/-- The matrix of the cup form. -/
def cupMat (p q : Fin 2 × Fin 4) : ℤ := if p.1 ≠ q.1 ∧ p.2 ≠ q.2 then 1 else 0

theorem cupMat_sq : ∀ p q, (∑ r, cupMat p r * cupMat r q) % 2 = if p = q then 1 else 0 := by
  decide +kernel

theorem coeff_intersection :
    (∑ p, ∑ q, cupMat p q * coeff sidesA p * coeff sidesB q) % 2 = 1 := by decide +kernel

section Dual

variable {R : Type*} [CommRing R] (h2 : (2 : R) = 0)

theorem along_sub (l : List Dart) (x y : Dart → R) :
    along l (x - y) = along l x - along l y := by
  induction l with
  | nil => simp [along]
  | cons a l ih =>
    simp only [along, List.map_cons, List.sum_cons, Pi.sub_apply] at ih ⊢
    rw [ih]; ring

theorem along_sum_smul {ι : Type*} (s : Finset ι) (l : List Dart) (r : ι → R)
    (x : ι → Dart → R) :
    along l (∑ i ∈ s, r i • x i) = ∑ i ∈ s, r i * along l (x i) := by
  induction l with
  | nil => simp [along]
  | cons a l ih =>
    simp only [along, List.map_cons, List.sum_cons, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul] at ih ⊢
    rw [ih, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring

theorem along_zR2 (l : List Dart) (p : Fin 2 × Fin 4) :
    along l (zR2 p : Dart → R) = (coeff l p : R) := by
  induction l with
  | nil => simp [along, coeff]
  | cons a l ih =>
    simp only [along, coeff, List.map_cons, List.sum_cons, Int.cast_add] at ih ⊢
    rw [ih]; rfl

/-- A coboundary sums to zero along each of the two loops. -/
theorem along_d0 (f : C0 R) (g : Dart) :
    along (sidesA.map (g * ·)) (d0 f : Dart → R) = 0 := by
  have hf := mem_C0.1 f.2
  have hF : ∀ x, f.1 (x * A) = f.1 (x * F) := fun x => by rw [← mul_A_S]; exact (hf _).symm
  have hw : ∀ x, f.1 (x * F * F) = f.1 (x * w) := fun x => by
    rw [show x * w = x * F * F * S * S by simp only [w, mul_assoc], hf, hf]
  have h3 : g * (w * w * F) * F = g * (w * w) * F * F := by simp only [mul_assoc]
  have hw3 : w * w * w = 1 := by decide +kernel
  simp only [along, sidesA, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, d0_val, hF,
    mul_one]
  rw [hw g, show g * (w * F) * F = g * w * F * F by simp only [mul_assoc], hw (g * w), h3,
    hw (g * (w * w)), show g * (w * w) * w = g by rw [mul_assoc, hw3, mul_one],
    show g * (w * F) = g * w * F by rw [mul_assoc], show g * (w * w * F) = g * (w * w) * F by
      simp only [mul_assoc], show g * w * w = g * (w * w) by rw [mul_assoc]]
  ring

include h2

/-- The period along a loop in terms of the eight periods. -/
theorem along_eq {l : List Dart} (hl : ∀ f : C0 R, along l (d0 f : Dart → R) = 0) (z : Z1 R) :
    along l (z : Dart → R) = ∑ p, period2 z p * (coeff l p : R) := by
  obtain ⟨f, hf⟩ := eq_periods_sub_d0 h2 z
  rw [hf, along_sub, hl, sub_zero, along_sum_smul]
  simp only [along_zR2]

/-- The cocycle dual to `l`. -/
def dual (l : List Dart) : Z1 R :=
  ∑ p, ((∑ q, cupMat p q * coeff l q : ℤ) : R) • ⟨zR2 p, zR2_mem h2 p⟩

theorem period2_dual (l : List Dart) (p : Fin 2 × Fin 4) :
    period2 (dual h2 l : Z1 R) p = ((∑ q, cupMat p q * coeff l q : ℤ) : R) := by
  simp only [dual, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    period2_zR2 h2, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

/-- **Cupping with the dual cocycle is summing along the loop.** -/
theorem cupZ_dual {l : List Dart} (hl : ∀ f : C0 R, along l (d0 f : Dart → R) = 0) (z : Z1 R) :
    cupZ (dual h2 l : Dart → R) z = along l (z : Dart → R) := by
  rw [cupZ_periods h2, along_eq h2 hl, Finset.sum_comm]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [← Finset.sum_mul, mul_comm]
  congr 1
  simp only [period2_dual]
  have h : ∀ q, (∑ p, cupMat p q * ∑ r, cupMat p r * coeff l r) % 2 = coeff l q % 2 := by
    intro q
    have h1 : ∑ p, cupMat p q * ∑ r, cupMat p r * coeff l r
        = ∑ r, (∑ p, cupMat q p * cupMat p r) * coeff l r := by
      simp only [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun p _ => ?_
      rw [show cupMat p q = cupMat q p by simp only [cupMat, ne_comm]]; ring
    rw [h1, Finset.sum_int_mod]
    simp only [Int.mul_emod (∑ p, cupMat q p * cupMat p _), cupMat_sq]
    rw [← Finset.sum_int_mod, Finset.sum_eq_single q]
    · simp
    · intro r _ hr; simp [Ne.symm hr]
    · simp
  have h' := cast_of_even h2 (R := R) (k := (∑ p, cupMat p q * ∑ r, cupMat p r * coeff l r)
    - coeff l q) (by have := h q; omega)
  rw [Int.cast_sub, sub_eq_zero] at h'
  rw [← h']
  push_cast
  refine Finset.sum_congr rfl fun p _ => ?_
  simp only [cupMat]; push_cast; rfl

end Dual

theorem closed_A {R : Type*} [CommRing R] (f : C0 R) : along sidesA (d0 f : Dart → R) = 0 := by
  simpa using along_d0 f 1

theorem closed_B {R : Type*} [CommRing R] (f : C0 R) : along sidesB (d0 f : Dart → R) = 0 :=
  along_d0 f S

/-- **The two loops have intersection number 1 modulo 2.** -/
theorem bring_handle_intersection {R : Type*} [CommRing R] (h2 : (2 : R) = 0) :
    ∃ a b : Z1 R, (∀ z : Z1 R, cupZ (a : Dart → R) z = along sidesA (z : Dart → R)) ∧
      (∀ z : Z1 R, cupZ (b : Dart → R) z = along sidesB (z : Dart → R)) ∧
      cupZ (a : Dart → R) b = 1 := by
  refine ⟨dual h2 sidesA, dual h2 sidesB, cupZ_dual h2 closed_A, cupZ_dual h2 closed_B, ?_⟩
  rw [cupZ_dual h2 closed_A]
  rw [along_eq h2 closed_A]
  simp only [period2_dual]
  have h := cast_of_odd h2 (R := R) coeff_intersection
  rw [← h]
  push_cast
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl fun q _ => by ring

end QOU.BringsSurface.BringHandleIntersection

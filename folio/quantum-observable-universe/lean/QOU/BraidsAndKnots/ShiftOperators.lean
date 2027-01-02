import QOU.BraidsAndKnots.HeckeSymmetriserIdempotent
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Algebra.Equiv

/-!
# The double affine Hecke algebra inside an algebra of shift operators

Let `L` be a commutative algebra with elements `x_0, …, x_r`, the exchanges `s_i` of `x_i` and
`x_{i+1}`, and a shift `t` with `t x_i = x_{i+1}` and `t x_r = q x_0`. In the algebra of finite sums
`∑ a_g g` with `a_g ∈ L` and `g` automorphisms of `L`, multiplied by `g a = g(a) g`, put

  `T_i = (v x_i - v⁻¹ x_{i+1}) / (x_i - x_{i+1}) s_i - (v - v⁻¹) x_{i+1} / (x_i - x_{i+1})`.

`data` shows that the `T_i`, the `x_i` and `t` satisfy the relations of the double affine Hecke
algebra. This is the representation of Cherednik on polynomials. `pentagon` is the pentagon of the
elliptic Hall algebra in the spherical part, with no condition but the evident one on `t`.

**Why only `0` commutes with `p = ∑ x_i`.** If `z = ∑ a_g g` commutes with `p`, then
`a_g (g(p) - p) = 0` for each `g`. An operator of positive degree in `t` only contains `g` that
multiply some `x_i` by a positive power of `q`, and such `g` move `p`.

-- Ref: [schiffmann-vasserot2011] O. Schiffmann, E. Vasserot, *The elliptic Hall algebra, Cherednik
--      Hecke algebras and Macdonald polynomials*, Compositio Math. 147 (2011), 188-234: Lemma 4.2
--      (the embedding of Cherednik).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.ShiftOperators

open Finset DoubleAffineHecke DoubleAffinePentagon HeckeSymmetriserIdempotent SkewMonoidAlgebra

variable {k : Type*} [CommRing k] {L : Type*} [CommRing L] [Algebra k L]

/-- The variables, the exchanges and the shift. `d_i` is the inverse of `x_i - x_{i+1}`. -/
structure Shift (r : ℕ) (q : k) (x d : ℕ → L) (s : ℕ → L ≃ₐ[k] L) (t : L ≃ₐ[k] L) : Prop where
  inv : ∀ i < r, (x i - x (i + 1)) * d i = 1
  s_left : ∀ i < r, s i (x i) = x (i + 1)
  s_right : ∀ i < r, s i (x (i + 1)) = x i
  s_ne : ∀ i < r, ∀ j ≤ r, j ≠ i → j ≠ i + 1 → s i (x j) = x j
  ss : ∀ i < r, s i * s i = 1
  braid : ∀ i, i + 1 < r → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  far : ∀ i j, i + 1 < j → j < r → s i * s j = s j * s i
  t_x : ∀ i < r, t (x i) = x (i + 1)
  t_last : t (x r) = q • x 0
  ts : ∀ i, i + 1 < r → t * s i = s (i + 1) * t
  tts : ∀ m, r = m + 1 → t * t * s m = s 0 * (t * t)

/-- The algebra of shift operators. -/
abbrev Op (k L : Type*) [CommRing k] [CommRing L] [Algebra k L] : Type _ :=
  SkewMonoidAlgebra L (L ≃ₐ[k] L)

/-- The coefficient of `s_i` in `T_i`. -/
def cA (v vi x y d : L) : L := (v * x - vi * y) * d

/-- The constant coefficient of `T_i`. -/
def cB (v vi y d : L) : L := -((v - vi) * y * d)

lemma map_cA (g : L ≃ₐ[k] L) (v vi : k) (x y d : L) :
    g (cA (algebraMap k L v) (algebraMap k L vi) x y d) =
      cA (algebraMap k L v) (algebraMap k L vi) (g x) (g y) (g d) := by
  simp only [cA, map_mul, map_sub, AlgEquiv.commutes]

lemma map_cB (g : L ≃ₐ[k] L) (v vi : k) (y d : L) :
    g (cB (algebraMap k L v) (algebraMap k L vi) y d) =
      cB (algebraMap k L v) (algebraMap k L vi) (g y) (g d) := by
  simp only [cB, map_mul, map_sub, map_neg, AlgEquiv.commutes]

/-- The operator `T_i`. -/
noncomputable def opT (v vi : k) (x d : ℕ → L) (s : ℕ → L ≃ₐ[k] L) (i : ℕ) : Op k L :=
  single (s i) (cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i)) +
    single 1 (cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i))

/-- The operator of multiplication by `a`. -/
noncomputable def opX (a : L) : Op k L := single 1 a

/-- The operator of an automorphism. -/
noncomputable def opG (g : L ≃ₐ[k] L) : Op k L := single g 1

lemma smm (g g' : L ≃ₐ[k] L) (a b : L) :
    (single g a * single g' b : Op k L) = single (g * g') (a * g b) := single_mul_single

lemma inv_unique {a b c : L} (h1 : a * b = 1) (h2 : a * c = 1) : b = c := by
  calc b = b * (a * c) := by rw [h2, mul_one]
    _ = a * b * c := by ring
    _ = c := by rw [h1, one_mul]

section Scalars

variable {v vi x y z d e f : L}

lemma sc_quad (hv : v * vi = 1) (h : (x - y) * d = 1) :
    cA v vi x y d * cA v vi y x (-d) + cB v vi y d * cB v vi y d = (v - vi) * cB v vi y d + 1 := by
  simp only [cA, cB]; grind

lemma sc_sum (h : (x - y) * d = 1) : cB v vi x (-d) + cB v vi y d = v - vi := by
  simp only [cB]; grind

lemma sc_x :
    cA v vi x y d * y * cB v vi x (-d) + cB v vi y d * x * cA v vi x y d = 0 := by
  simp only [cA, cB]; grind

lemma sc_x' (hv : v * vi = 1) (h : (x - y) * d = 1) :
    cA v vi x y d * y * cA v vi y x (-d) + cB v vi y d * x * cB v vi y d = y := by
  simp only [cA, cB]; grind

lemma sc_br1 (h1 : (x - y) * d = 1) (h2 : (y - z) * e = 1) (h3 : (x - z) * f = 1) :
    cA v vi x y d * cB v vi z f * cB v vi x (-d) + cB v vi y d * cB v vi z e * cA v vi x y d =
      cB v vi z e * cA v vi x y d * cB v vi z f := by
  simp only [cA, cB]; grind

lemma sc_br2 (h1 : (x - y) * d = 1) (h2 : (y - z) * e = 1) (h3 : (x - z) * f = 1) :
    cB v vi y d * cA v vi y z e * cB v vi z f =
      cA v vi y z e * cB v vi z f * cB v vi y (-e) + cB v vi z e * cB v vi y d * cA v vi y z e := by
  simp only [cA, cB]; grind

lemma sc_br3 (h1 : (x - y) * d = 1) (h2 : (y - z) * e = 1) (h3 : (x - z) * f = 1) :
    cA v vi x y d * cB v vi z f * cA v vi y x (-d) + cB v vi y d * cB v vi z e * cB v vi y d =
      cA v vi y z e * cB v vi z f * cA v vi z y (-e) + cB v vi z e * cB v vi y d * cB v vi z e := by
  simp only [cA, cB]; grind

end Scalars

/-- Two sums of eight operators agree if the coefficients of each automorphism do. -/
lemma collect {a b c e f : L ≃ₐ[k] L} {A1 A2 A3 A4 A5 A6 A7 A8 B1 B2 B3 B4 B5 B6 B7 B8 : L}
    (h1 : A1 = B1) (h2 : A2 = B5) (h3 : A3 + A8 = B3 + B8) (h4 : A7 + A4 = B6) (h5 : A5 = B2)
    (h6 : A6 = B7 + B4) :
    (single a A1 + single b A2 + (single 1 A3 + single c A4) +
      (single e A5 + single f A6 + (single c A7 + single 1 A8)) : Op k L) =
    single a B1 + single e B2 + (single 1 B3 + single f B4) +
      (single b B5 + single c B6 + (single f B7 + single 1 B8)) := by
  have h3' := congrArg (single (1 : L ≃ₐ[k] L)) h3
  rw [single_add, single_add] at h3'
  have h3'' : (single 1 A3 : Op k L) = single 1 B3 + single 1 B8 - single 1 A8 :=
    eq_sub_of_add_eq h3'
  rw [h1, h2, ← h4, h5, h6, h3'', single_add, single_add]
  abel

namespace Shift

variable {r : ℕ} {q : k} {x d : ℕ → L} {s : ℕ → L ≃ₐ[k] L} {t : L ≃ₐ[k] L}
  (E : Shift r q x d s t)
include E

lemma s_d {i : ℕ} (hi : i < r) : s i (d i) = -d i := by
  refine inv_unique (a := x (i + 1) - x i) ?_ (by linear_combination E.inv i hi)
  have := congrArg (s i) (E.inv i hi)
  rwa [map_mul, map_sub, E.s_left i hi, E.s_right i hi, map_one] at this

lemma s_d_ne {i j : ℕ} (hi : i < r) (hj : j < r) (h1 : j ≠ i) (h2 : j ≠ i + 1) (h3 : i ≠ j + 1) :
    s i (d j) = d j := by
  refine inv_unique (a := x j - x (j + 1)) ?_ (E.inv j hj)
  have := congrArg (s i) (E.inv j hj)
  rwa [map_mul, map_sub, E.s_ne i hi j (by omega) h1 h2,
    E.s_ne i hi (j + 1) (by omega) (by omega) (by omega), map_one] at this

lemma t_d {i : ℕ} (hi : i + 1 < r) : t (d i) = d (i + 1) := by
  refine inv_unique (a := x (i + 1) - x (i + 1 + 1)) ?_ (E.inv _ hi)
  have := congrArg t (E.inv i (by omega))
  rwa [map_mul, map_sub, E.t_x i (by omega), E.t_x (i + 1) hi, map_one] at this

/-- The inverse of `x_i - x_{i+2}`. -/
lemma inv_two {i : ℕ} (hi : i + 1 < r) : (x i - x (i + 1 + 1)) * s (i + 1) (d i) = 1 := by
  have := congrArg (s (i + 1)) (E.inv i (by omega))
  rwa [map_mul, map_sub, E.s_ne (i + 1) hi i (by omega) (by omega) (by omega), E.s_left _ hi,
    map_one] at this

lemma s_d_succ {i : ℕ} (hi : i + 1 < r) : s i (d (i + 1)) = s (i + 1) (d i) := by
  refine inv_unique (a := x i - x (i + 1 + 1)) ?_ (E.inv_two hi)
  have := congrArg (s i) (E.inv (i + 1) hi)
  rwa [map_mul, map_sub, E.s_right i (by omega),
    E.s_ne i (by omega) (i + 1 + 1) (by omega) (by omega) (by omega), map_one] at this

variable (v vi : k)

/-- The square of `T_i`. -/
lemma opT_sq (hv : v * vi = 1) {i : ℕ} (hi : i < r) :
    opT v vi x d s i * opT v vi x d s i = (v - vi) • opT v vi x d s i + 1 := by
  have hv' : algebraMap k L v * algebraMap k L vi = 1 := by rw [← map_mul, hv, map_one]
  have h := E.inv i hi
  simp only [opT, add_mul, mul_add, smm, map_cA, map_cB, E.s_left i hi, E.s_right i hi, E.s_d hi,
    E.ss i hi, mul_one, one_mul, AlgEquiv.one_apply, smul_add, smul_single, one_def]
  have e1 := sc_quad hv' h
  have e2 := sc_sum (v := algebraMap k L v) (vi := algebraMap k L vi) h
  have e3 : ∀ z : L, (v - vi) • z = (algebraMap k L v - algebraMap k L vi) * z := fun z => by
    rw [Algebra.smul_def, map_sub]
  rw [e3, e3]
  calc _ = single (s i) (cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i) *
            (cB (algebraMap k L v) (algebraMap k L vi) (x i) (-d i) +
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i))) +
          single 1 (cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i) *
            cA (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (x i) (-d i) +
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i) *
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i)) := by
        rw [mul_add, single_add, single_add,
          mul_comm (cB _ _ (x (i + 1)) (d i)) (cA _ _ _ _ _)]
        abel
    _ = _ := by rw [e1, e2, single_add, mul_comm (cA _ _ _ _ _)]; abel

lemma opT_braid {i : ℕ} (hi : i + 1 < r) :
    opT v vi x d s i * opT v vi x d s (i + 1) * opT v vi x d s i =
      opT v vi x d s (i + 1) * opT v vi x d s i * opT v vi x d s (i + 1) := by
  have hi' : i < r := by omega
  have h1 := E.inv i hi'
  have h2 := E.inv (i + 1) hi
  have h3 := E.inv_two hi
  have dd : s (i + 1) (s (i + 1) (d i)) = d i := by
    rw [← AlgEquiv.mul_apply, E.ss _ hi, AlgEquiv.one_apply]
  have dd' : s i (s (i + 1) (d i)) = d (i + 1) := by
    rw [← E.s_d_succ hi, ← AlgEquiv.mul_apply, E.ss _ hi', AlgEquiv.one_apply]
  have b := E.braid i hi
  simp only [opT, add_mul, mul_add, smm, map_cA, map_cB, AlgEquiv.mul_apply, E.s_left i hi',
    E.s_right i hi', E.s_d hi', E.s_left _ hi, E.s_right _ hi, E.s_d hi, E.s_d_succ hi, dd, dd',
    E.s_ne i hi' (i + 1 + 1) (by omega) (by omega) (by omega),
    E.s_ne (i + 1) hi i (by omega) (by omega) (by omega),
    E.ss i hi', E.ss _ hi, mul_one, one_mul, AlgEquiv.one_apply, ← b]
  have e1 := sc_br1 (v := algebraMap k L v) (vi := algebraMap k L vi) h1 h2 h3
  have e2 := sc_br2 (v := algebraMap k L v) (vi := algebraMap k L vi) h1 h2 h3
  have e3 := sc_br3 (v := algebraMap k L v) (vi := algebraMap k L vi) h1 h2 h3
  exact collect (by ring) (by ring) e3 e1 (by ring) e2

lemma opT_far {i j : ℕ} (hij : i + 1 < j) (hj : j < r) :
    Commute (opT v vi x d s i) (opT v vi x d s j) := by
  have hi : i < r := by omega
  change opT v vi x d s i * opT v vi x d s j = opT v vi x d s j * opT v vi x d s i
  simp only [opT, add_mul, mul_add, smm, map_cA, map_cB, E.far i j hij hj,
    E.s_ne i hi j (by omega) (by omega) (by omega),
    E.s_ne i hi (j + 1) (by omega) (by omega) (by omega),
    E.s_ne j hj i (by omega) (by omega) (by omega),
    E.s_ne j hj (i + 1) (by omega) (by omega) (by omega),
    E.s_d_ne hi hj (by omega) (by omega) (by omega), E.s_d_ne hj hi (by omega) (by omega) (by omega),
    mul_one, one_mul, AlgEquiv.one_apply]
  rw [mul_comm (cA _ _ (x j) _ _) (cA _ _ _ _ _), mul_comm (cB _ _ _ (d j)) (cB _ _ _ _),
    mul_comm (cB _ _ _ (d j)) (cA _ _ _ _ _), mul_comm (cA _ _ (x j) _ _) (cB _ _ _ _)]
  abel

lemma opT_x (hv : v * vi = 1) {i : ℕ} (hi : i < r) :
    opT v vi x d s i * opX (x i) * opT v vi x d s i = opX (x (i + 1)) := by
  have hv' : algebraMap k L v * algebraMap k L vi = 1 := by rw [← map_mul, hv, map_one]
  simp only [opT, opX, add_mul, mul_add, smm, map_cA, map_cB, E.s_left i hi, E.s_right i hi,
    E.s_d hi, E.ss i hi, mul_one, one_mul, AlgEquiv.one_apply]
  calc _ = single (s i) (cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i) *
            x (i + 1) * cB (algebraMap k L v) (algebraMap k L vi) (x i) (-d i) +
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i) * x i *
            cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i)) +
          single 1 (cA (algebraMap k L v) (algebraMap k L vi) (x i) (x (i + 1)) (d i) *
            x (i + 1) * cA (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (x i) (-d i) +
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i) * x i *
            cB (algebraMap k L v) (algebraMap k L vi) (x (i + 1)) (d i)) := by
        rw [single_add, single_add]; abel
    _ = _ := by rw [sc_x, sc_x' hv' (E.inv i hi), single_zero, zero_add]

lemma opT_x_ne {i : ℕ} (hi : i < r) {j : ℕ} (hj : j ≤ r) (h1 : j ≠ i) (h2 : j ≠ i + 1) :
    Commute (opT v vi x d s i) (opX (x j)) := by
  change opT v vi x d s i * opX (x j) = opX (x j) * opT v vi x d s i
  simp only [opT, opX, add_mul, mul_add, smm, E.s_ne i hi j hj h1 h2, mul_one, one_mul,
    AlgEquiv.one_apply, mul_comm (x j)]

lemma opG_T {i : ℕ} (hi : i + 1 < r) :
    opG t * opT v vi x d s i = opT v vi x d s (i + 1) * opG t := by
  simp only [opT, opG, add_mul, mul_add, smm, map_cA, map_cB, E.t_x i (by omega), E.t_x _ hi,
    E.t_d hi, E.ts i hi, mul_one, one_mul, map_one]

lemma opG_opG_T {m : ℕ} (hm : r = m + 1) :
    opG t * opG t * opT v vi x d s m = opT v vi x d s 0 * (opG t * opG t) := by
  have h0 : 0 < r := by omega
  have a1 : t (t (x m)) = q • x 0 := by rw [E.t_x m (by omega), ← hm, E.t_last]
  have a2 : t (t (x (m + 1))) = q • x 1 := by rw [← hm, E.t_last, map_smul, E.t_x 0 h0]
  have a3 : q • t (t (d m)) = d 0 := by
    refine inv_unique (a := x 0 - x 1) ?_ (E.inv 0 h0)
    have := congrArg (fun z => t (t z)) (E.inv m (by omega))
    simp only [map_mul, map_sub, a1, a2, map_one] at this
    rw [← this, mul_smul_comm, ← smul_sub, smul_mul_assoc]
  have a4 : ∀ v vi : L, cA v vi (q • x 0) (q • x 1) (t (t (d m))) = cA v vi (x 0) (x 1) (d 0) :=
    fun v vi => by rw [← a3]; simp only [cA, Algebra.smul_def]; ring
  have a5 : ∀ v vi : L, cB v vi (q • x 1) (t (t (d m))) = cB v vi (x 1) (d 0) :=
    fun v vi => by rw [← a3]; simp only [cB, Algebra.smul_def]; ring
  simp only [opT, opG, add_mul, mul_add, smm, map_cA, map_cB, AlgEquiv.mul_apply, a1, a2, a4, a5,
    E.tts m hm, mul_one, one_mul, map_one, zero_add]

/-- **The shift operators satisfy the relations of the double affine Hecke algebra.** -/
theorem data (hv : v * vi = 1) :
    Data r (v - vi) q (opT v vi x d s)
      (fun i => opT v vi x d s i - algebraMap k (Op k L) (v - vi)) (fun i => opX (x i)) (opG t) where
  TU i hi := by
    rw [mul_sub, E.opT_sq v vi hv hi, ← Algebra.commutes, ← Algebra.smul_def, add_sub_cancel_left]
  UT i hi := by
    rw [sub_mul, E.opT_sq v vi hv hi, ← Algebra.smul_def, add_sub_cancel_left]
  quad i hi := (sub_add_cancel _ _).symm
  braid i hi := E.opT_braid v vi hi
  far i j h1 h2 := E.opT_far v vi h1 h2
  xx i _ j _ := by
    change opX _ * opX _ = opX _ * opX _
    simp only [opX, smm, AlgEquiv.one_apply, mul_comm (x i)]
  xT i hi := (E.opT_x v vi hv hi).symm
  xfar i hi j hj h1 h2 := E.opT_x_ne v vi hi hj h1 h2
  wx i hi := by simp only [opG, opX, smm, E.t_x i hi, mul_one, one_mul, AlgEquiv.one_apply]
  wx_last := by
    simp only [opG, opX, smm, E.t_last, mul_one, one_mul, AlgEquiv.one_apply, smul_single]
  wT i hi := E.opG_T v vi hi
  wwT m hm := E.opG_opG_T v vi hm

end Shift

/-! ### The degree -/

/-- A degree on a part of the automorphisms: additive, `0` on the `s_i` and `1` on the shift, and in
positive degree `g` moves `∑ x_i`, in the strong form that `g(p) - p` is not a zero divisor. -/
structure Degree (r : ℕ) (x : ℕ → L) (s : ℕ → L ≃ₐ[k] L) (t : L ≃ₐ[k] L)
    (Deg : ℕ → (L ≃ₐ[k] L) → Prop) : Prop where
  one : Deg 0 1
  mul : ∀ {a b g g'}, Deg a g → Deg b g' → Deg (a + b) (g * g')
  s : ∀ i < r, Deg 0 (s i)
  t : Deg 1 t
  move : ∀ b g, Deg (b + 1) g → ∀ a : L,
    a * (g (∑ i ∈ range (r + 1), x i) - ∑ i ∈ range (r + 1), x i) = 0 → a = 0

/-- The operators of degree `b`: sums of `a_g g` with `g` of degree `b`. -/
noncomputable def part (Deg : ℕ → (L ≃ₐ[k] L) → Prop) (b : ℕ) : AddSubgroup (Op k L) :=
  AddSubgroup.closure {z | ∃ g a, Deg b g ∧ z = single g a}

lemma single_mem {Deg : ℕ → (L ≃ₐ[k] L) → Prop} {b : ℕ} {g : L ≃ₐ[k] L} (h : Deg b g) (a : L) :
    (single g a : Op k L) ∈ part Deg b := AddSubgroup.subset_closure ⟨g, a, h, rfl⟩

lemma deg_of_coeff {Deg : ℕ → (L ≃ₐ[k] L) → Prop} {b : ℕ} {z : Op k L} (hz : z ∈ part Deg b)
    (g : L ≃ₐ[k] L) (h : ¬ Deg b g) : z.coeff g = 0 := by
  induction hz using AddSubgroup.closure_induction with
  | mem y hy =>
    obtain ⟨g', a, h', rfl⟩ := hy
    rw [coeff_single]
    exact Finsupp.single_eq_of_ne fun e => h (e ▸ h')
  | zero => rfl
  | add y z _ _ h1 h2 => rw [coeff_add, Finsupp.add_apply, h1, h2, add_zero]
  | neg y _ h1 => rw [coeff_neg, Finsupp.neg_apply, h1, neg_zero]

section

variable {r : ℕ} {q : k} {x d : ℕ → L} {s : ℕ → L ≃ₐ[k] L} {t : L ≃ₐ[k] L}
  {Deg : ℕ → (L ≃ₐ[k] L) → Prop} (F : Degree r x s t Deg)
include F

lemma mul_mem {a b : ℕ} {y z : Op k L} (hy : y ∈ part Deg a) (hz : z ∈ part Deg b) :
    y * z ∈ part Deg (a + b) := by
  induction hy using AddSubgroup.closure_induction with
  | mem y hy =>
    obtain ⟨g, c, h, rfl⟩ := hy
    induction hz using AddSubgroup.closure_induction with
    | mem z hz =>
      obtain ⟨g', c', h', rfl⟩ := hz
      rw [smm]; exact single_mem (F.mul h h') _
    | zero => rw [mul_zero]; exact zero_mem _
    | add _ _ _ _ h1 h2 => rw [mul_add]; exact add_mem h1 h2
    | neg _ _ h1 => rw [mul_neg]; exact neg_mem h1
  | zero => rw [zero_mul]; exact zero_mem _
  | add _ _ _ _ h1 h2 => rw [add_mul]; exact add_mem h1 h2
  | neg _ _ h1 => rw [neg_mul]; exact neg_mem h1

lemma scalar_mem (c : L) : (single 1 c : Op k L) ∈ part Deg 0 := single_mem F.one c

lemma one_mem : (1 : Op k L) ∈ part Deg 0 := scalar_mem F 1

lemma smul_mem (b : ℕ) (m : k) {z : Op k L} (hz : z ∈ part Deg b) : m • z ∈ part Deg b := by
  rw [Algebra.smul_def]
  simpa using mul_mem F (scalar_mem F (algebraMap k L m)) hz

lemma opT_mem (v vi : k) {i : ℕ} (hi : i < r) : opT v vi x d s i ∈ part Deg 0 :=
  add_mem (single_mem (F.s i hi) _) (scalar_mem F _)

lemma sym_mem (v vi : k) (c : k) : ∀ m b, b + m ≤ r → sym c (opT v vi x d s) b m ∈ part Deg 0
  | 0, _, _ => one_mem F
  | m + 1, b, hb => by
    have e : ∀ j ≤ m + 1, run (opT v vi x d s) b j ∈ part Deg 0 := fun j hj => by
      induction j with
      | zero =>
        rw [run, asc]
        exact one_mem F
      | succ j ih =>
        rw [run_succ]
        exact mul_mem F (a := 0) (b := 0) (ih (by omega)) (opT_mem F v vi (i := b + j) (by omega))
    have e' : coset c (opT v vi x d s) b (m + 1) ∈ part Deg 0 := by
      rw [coset]
      exact AddSubgroup.sum_mem _ fun j hj =>
        smul_mem F 0 (c ^ j) (e j (by have := mem_range.1 hj; omega))
    rw [sym]
    exact mul_mem F (a := 0) (b := 0) (sym_mem v vi c m (b + 1) (by omega)) e'

/-- **Only `0` commutes with `∑ x_i`** in positive degree. -/
lemma eq_zero_of_commute (b : ℕ) {z : Op k L} (hz : z ∈ part Deg (b + 1))
    (h : z * DoubleAffineHecke.pow (fun i => opX (x i)) r 1 =
      DoubleAffineHecke.pow (fun i => opX (x i)) r 1 * z) : z = 0 := by
  set p := ∑ i ∈ range (r + 1), x i with hp
  have e : DoubleAffineHecke.pow (fun i => (opX (x i) : Op k L)) r 1 = single 1 p := by
    simp only [DoubleAffineHecke.pow, pow_one, opX]
    exact (map_sum (singleAddHom (1 : L ≃ₐ[k] L)) x _).symm
  rw [e] at h
  refine SkewMonoidAlgebra.ext fun g => ?_
  rw [coeff_zero, Finsupp.zero_apply]
  by_cases hg : Deg (b + 1) g
  · have h1 := congrArg (fun y => coeff y g) h
    simp only [coeff_mul_single_one, coeff_single_one_mul] at h1
    refine F.move b g hg _ ?_
    change z.coeff g * g p = p * z.coeff g at h1
    rw [mul_sub, h1, mul_comm, sub_self]
  · exact deg_of_coeff hz g hg

/-- **The pentagon for the shift operators.** `S` is the symmetriser of the Hecke algebra of the
`T_i`, and the generators are those of `DoubleAffinePentagon.gen`. -/
theorem pentagon [Algebra ℚ k] [Algebra ℚ (Op k L)] [IsScalarTower ℚ k (Op k L)]
    (E : Shift r q x d s t) {v vi μ : k} (hv : v * vi = 1) (hμ : μ * factor v r = 1) {c : ℕ → k}
    (hc : ∀ n, c n * (q ^ (n + 1) - 1) = 1) :
    ∃ hS : IsIdempotentElem (μ • sym v (opT v vi x d s) 0 r),
      let e := DoubleAffinePentagon.e hS r v vi c (opT v vi x d s)
        (fun i => opT v vi x d s i - algebraMap k (Op k L) (v - vi)) (fun i => opX (x i)) (opG t)
      EllipticHallPentagon.expV (fun n => e 0 (n + 1)) *
          EllipticHallPentagon.expU (fun n => e (n + 1) 0) =
        EllipticHallPentagon.expU (fun n => e (n + 1) 0) *
          EllipticHallPentagon.expUV (fun n => e (n + 1) (n + 1)) *
          EllipticHallPentagon.expV (fun n => e 0 (n + 1)) := by
  have D := E.data v vi hv
  obtain ⟨hS, hC⟩ := symmetriser (Hecke.of_data D) (v := v)
    (by linear_combination -hv) hμ
  refine ⟨hS.idem, DoubleAffinePentagon.pentagon D hS hv hC hc (V := part Deg) ?_
    fun b z hz h => eq_zero_of_commute F b hz h⟩
  exact
    { one := one_mem F
      smul := fun b m z hz => smul_mem F b m hz
      mul := fun h1 h2 => mul_mem F h1 h2
      T := fun i hi => opT_mem F v vi hi
      U := fun i hi => sub_mem (opT_mem F v vi hi) (scalar_mem F _)
      x := fun i _ => scalar_mem F _
      S := smul_mem F 0 μ (sym_mem F v vi v r 0 (by omega))
      w := single_mem F.t 1 }

end

end QOU.BraidsAndKnots.ShiftOperators

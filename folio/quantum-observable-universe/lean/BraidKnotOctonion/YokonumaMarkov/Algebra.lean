import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel

/-!
# The Yokonuma–Hecke algebras

`Y P S` is the algebra with generators `t_i` (`i ∈ S`) and `g_i` (`i + 1 ∈ S`), where `S` is an
initial segment of `ℕ`. The strands are numbered from `0`. The relations are:

* the `t_i` commute and `t_i ^ d = 1`;
* `t_j g_i = g_i t_{σ(j)}`, where `σ` exchanges `i` and `i + 1`;
* the braid relations of type `A` for the `g_i`;
* `g_i ^ 2 = b + c E_i g_i`, where `E_i = ∑_{s < d} t_i ^ s t_{i+1} ^ (d - s)`.

The base `R` is any commutative ring, and `b`, `c` are any elements of `R`. If `d` is invertible,
`b = q` and `c = (q - 1) / d`, then the quadratic relation is `g_i ^ 2 = q + (q - 1) e_i g_i` with
`e_i = (1 / d) ∑ t_i ^ s t_{i+1} ^ (- s)`, as in the source.

-- Ref: [chlouveraki2016-hdr] M. Chlouveraki, HDR (2016), §6.1.
-/

set_option autoImplicit false

namespace YokonumaMarkov

open Finset

/-! ### The sum `∑ u ^ s v ^ (d - s)` -/

section Avg

variable {A : Type*} [Semiring A] (d : ℕ)

/-- The index `s` can be replaced by `d - s` if the terms for `0` and `d` are equal. -/
theorem sum_flip {M : Type*} [AddCommMonoid M] {d : ℕ} {k : ℕ → M} (h : k d = k 0) :
    ∑ s ∈ range d, k s = ∑ s ∈ range d, k (d - s) := by
  have h4 : ∑ s ∈ range d, k s = ∑ s ∈ range d, k (s + 1) := by
    cases d with
    | zero => simp
    | succ d => rw [sum_range_succ' k d, sum_range_succ (fun s => k (s + 1)), h]
  rw [h4, ← sum_range_reflect (fun s => k (s + 1)) d]
  refine sum_congr rfl fun s hs => ?_
  have := mem_range.1 hs
  congr 1
  omega

/-- The sum `∑_{s < d} u ^ s v ^ (d - s)`. If `v ^ d = 1`, it is `∑_{s < d} u ^ s v ^ (-s)`. -/
def avg (u v : A) : A := ∑ s ∈ range d, u ^ s * v ^ (d - s)

theorem map_avg {B F : Type*} [Semiring B] [FunLike F A B] [RingHomClass F A B] (f : F) (u v : A) :
    f (avg d u v) = avg d (f u) (f v) := by
  simp only [avg, map_sum, map_mul, map_pow]

variable {d}

theorem avg_semiconj {x u v u' v' : A} (hu : x * u = u' * x) (hv : x * v = v' * x) :
    x * avg d u v = avg d u' v' * x := by
  rw [avg, avg, mul_sum, sum_mul]
  refine sum_congr rfl fun s _ => ?_
  have h1 : x * u ^ s = u' ^ s * x := (SemiconjBy.pow_right (show SemiconjBy x u u' from hu) s).eq
  have h2 : x * v ^ (d - s) = v' ^ (d - s) * x :=
    (SemiconjBy.pow_right (show SemiconjBy x v v' from hv) _).eq
  rw [← mul_assoc, h1, mul_assoc, h2, mul_assoc]

variable {u v : A} (h : u * v = v * u) (hu : u ^ d = 1) (hv : v ^ d = 1)
include h hu hv

/-- `u` and `v` have the same product with the sum. -/
theorem mul_avg : u * avg d u v = v * avg d u v := by
  set k : ℕ → A := fun s => u ^ s * v ^ (d + 1 - s) with hk
  have h1 : u * avg d u v = ∑ s ∈ range d, k (s + 1) := by
    rw [avg, mul_sum]
    refine sum_congr rfl fun s _ => ?_
    simp only [hk]
    rw [← mul_assoc, ← pow_succ', Nat.add_sub_add_right]
  have h2 : v * avg d u v = ∑ s ∈ range d, k s := by
    rw [avg, mul_sum]
    refine sum_congr rfl fun s hs => ?_
    simp only [hk]
    rw [← mul_assoc, ← (show Commute u v from h).pow_left s |>.eq, mul_assoc, ← pow_succ']
    congr 2
    have := mem_range.1 hs
    omega
  have h3 : k d = k 0 := by
    simp only [hk]
    rw [hu, Nat.add_sub_cancel_left, pow_one, one_mul, pow_zero, one_mul, Nat.sub_zero, pow_succ,
      hv, one_mul]
  cases d with
  | zero => rw [h1, h2]; simp
  | succ d =>
    rw [h1, h2, sum_range_succ, h3, sum_range_succ' k d]

theorem avg_mul : avg d u v * u = avg d u v * v := by
  rw [← avg_semiconj (x := u) rfl h, ← avg_semiconj (x := v) h.symm rfl, mul_avg h hu hv]

theorem avg_mul_pow (s : ℕ) : avg d u v * u ^ s = avg d u v * v ^ s := by
  induction s with
  | zero => rw [pow_zero, pow_zero]
  | succ s ih =>
    rw [pow_succ, ← mul_assoc, ih, pow_succ, ← mul_assoc,
      mul_assoc _ (v ^ s) u, ← ((show Commute u v from h).pow_right s).eq, ← mul_assoc,
      avg_mul h hu hv, mul_assoc, mul_assoc, ← pow_succ, ← pow_succ']

theorem avg_comm : avg d u v = avg d v u := by
  rw [avg, sum_flip (by rw [hu, Nat.sub_self, pow_zero, pow_zero, Nat.sub_zero, hv])]
  refine sum_congr rfl fun s hs => ?_
  have := mem_range.1 hs
  rw [((show Commute u v from h).pow_pow _ _).eq]
  congr 2
  omega

/-- Two sums with a common factor `u ∼ v`. -/
theorem avg_mul_avg (w : A) : avg d u v * avg d u w = avg d u v * avg d v w := by
  rw [avg, avg, avg, ← avg, mul_sum, mul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [← mul_assoc, ← mul_assoc, avg_mul_pow h hu hv]

end Avg

/-! ### The algebra -/

/-- The parameters: the order `d` of the framings, and the coefficients of
`g ^ 2 = b + c E g`. -/
structure Params (R : Type*) [CommRing R] where
  /-- The order of the generators `t_i`. -/
  d : ℕ
  /-- The order is positive. -/
  d_ne : NeZero d
  /-- The constant term of `g_i ^ 2`. -/
  b : R
  /-- The coefficient of `E_i g_i` in `g_i ^ 2`. -/
  c : R

variable {R : Type*} [CommRing R] (P : Params R)

instance : NeZero P.d := P.d_ne

variable {A : Type*} [Ring A] [Algebra R A]

/-- **The relations of the Yokonuma–Hecke algebra**, for the strands in `S`. -/
structure IsFamily (S : Set ℕ) (t g : ℕ → A) : Prop where
  pow : ∀ i ∈ S, t i ^ P.d = 1
  tt : ∀ i ∈ S, ∀ j ∈ S, t i * t j = t j * t i
  tg : ∀ i, i + 1 ∈ S → t i * g i = g i * t (i + 1)
  tg' : ∀ i, i + 1 ∈ S → t (i + 1) * g i = g i * t i
  far : ∀ i, i + 1 ∈ S → ∀ j ∈ S, j ≠ i → j ≠ i + 1 → t j * g i = g i * t j
  quad : ∀ i, i + 1 ∈ S → g i * g i = P.b • 1 + P.c • (avg P.d (t i) (t (i + 1)) * g i)
  braid : ∀ i, i + 2 ∈ S → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1)
  comm : ∀ i j, i + 2 ≤ j → j + 1 ∈ S → g i * g j = g j * g i

/-- The names of the generators. -/
inductive Gen : Type
  /-- The framing generator of the strand `i`. -/
  | t (i : ℕ) : Gen
  /-- The braid generator of the strands `i` and `i + 1`. -/
  | g (i : ℕ) : Gen

/-- The free generator `t_i`. -/
abbrev Ft (R : Type*) [CommRing R] (i : ℕ) : FreeAlgebra R Gen := FreeAlgebra.ι R (Gen.t i)

/-- The free generator `g_i`. -/
abbrev Fg (R : Type*) [CommRing R] (i : ℕ) : FreeAlgebra R Gen := FreeAlgebra.ι R (Gen.g i)

/-- The defining relations, on the free algebra. The generators outside `S` are `0`. -/
inductive Rel (S : Set ℕ) : FreeAlgebra R Gen → FreeAlgebra R Gen → Prop
  | zero_t (i : ℕ) (hi : i ∉ S) : Rel S (Ft R i) 0
  | zero_g (i : ℕ) (hi : i + 1 ∉ S) : Rel S (Fg R i) 0
  | pow (i : ℕ) (hi : i ∈ S) : Rel S (Ft R i ^ P.d) 1
  | tt (i j : ℕ) (hi : i ∈ S) (hj : j ∈ S) : Rel S (Ft R i * Ft R j) (Ft R j * Ft R i)
  | tg (i : ℕ) (hi : i + 1 ∈ S) : Rel S (Ft R i * Fg R i) (Fg R i * Ft R (i + 1))
  | tg' (i : ℕ) (hi : i + 1 ∈ S) : Rel S (Ft R (i + 1) * Fg R i) (Fg R i * Ft R i)
  | far (i j : ℕ) (hi : i + 1 ∈ S) (hj : j ∈ S) (h1 : j ≠ i) (h2 : j ≠ i + 1) :
      Rel S (Ft R j * Fg R i) (Fg R i * Ft R j)
  | quad (i : ℕ) (hi : i + 1 ∈ S) : Rel S (Fg R i * Fg R i)
      (P.b • 1 + P.c • (avg P.d (Ft R i) (Ft R (i + 1)) * Fg R i))
  | braid (i : ℕ) (hi : i + 2 ∈ S) :
      Rel S (Fg R i * Fg R (i + 1) * Fg R i) (Fg R (i + 1) * Fg R i * Fg R (i + 1))
  | comm (i j : ℕ) (h : i + 2 ≤ j) (hj : j + 1 ∈ S) : Rel S (Fg R i * Fg R j) (Fg R j * Fg R i)

/-- **The Yokonuma–Hecke algebra** with the strands in `S`. -/
abbrev Y (S : Set ℕ) : Type _ := RingQuot (Rel P S)

/-- The projection from the free algebra. -/
def proj (S : Set ℕ) : FreeAlgebra R Gen →ₐ[R] Y P S := RingQuot.mkAlgHom R (Rel P S)

/-- The generators `t_i`; the generator is `0` if its index is not in `S`. -/
def t (S : Set ℕ) (i : ℕ) : Y P S := proj P S (Ft R i)

/-- The generators `g_i`; the generator is `0` if `i + 1` is not in `S`. -/
def g (S : Set ℕ) (i : ℕ) : Y P S := proj P S (Fg R i)

theorem proj_surjective (S : Set ℕ) : Function.Surjective (proj P S) :=
  RingQuot.mkAlgHom_surjective R _

theorem t_eq_zero {S : Set ℕ} {i : ℕ} (hi : i ∉ S) : t P S i = 0 :=
  (RingQuot.mkAlgHom_rel R (Rel.zero_t i hi)).trans (map_zero _)

theorem g_eq_zero {S : Set ℕ} {i : ℕ} (hi : i + 1 ∉ S) : g P S i = 0 :=
  (RingQuot.mkAlgHom_rel R (Rel.zero_g i hi)).trans (map_zero _)

theorem isFamily (S : Set ℕ) : IsFamily P S (t P S) (g P S) where
  pow i hi := by
    have h := RingQuot.mkAlgHom_rel R (Rel.pow (P := P) i hi)
    simp only [map_pow, map_one] at h
    exact h
  tt i hi j hj := by
    have h := RingQuot.mkAlgHom_rel R (Rel.tt (P := P) i j hi hj)
    simp only [map_mul] at h
    exact h
  tg i hi := by
    have h := RingQuot.mkAlgHom_rel R (Rel.tg (P := P) i hi)
    simp only [map_mul] at h
    exact h
  tg' i hi := by
    have h := RingQuot.mkAlgHom_rel R (Rel.tg' (P := P) i hi)
    simp only [map_mul] at h
    exact h
  far i hi j hj h1 h2 := by
    have h := RingQuot.mkAlgHom_rel R (Rel.far (P := P) i j hi hj h1 h2)
    simp only [map_mul] at h
    exact h
  quad i hi := by
    have h := RingQuot.mkAlgHom_rel R (Rel.quad (P := P) i hi)
    simp only [map_mul, map_add, map_smul, map_one, map_avg] at h
    exact h
  braid i hi := by
    have h := RingQuot.mkAlgHom_rel R (Rel.braid (P := P) i hi)
    simp only [map_mul] at h
    exact h
  comm i j h hj := by
    have h := RingQuot.mkAlgHom_rel R (Rel.comm (P := P) i j h hj)
    simp only [map_mul] at h
    exact h

variable {P}

/-- The value on a generator. -/
def val (t g : ℕ → A) : Gen → A
  | .t i => t i
  | .g i => g i

/-- **The universal property.** -/
def lift {S : Set ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g') (ht : ∀ i ∉ S, t' i = 0)
    (hg : ∀ i, i + 1 ∉ S → g' i = 0) : Y P S →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (val t' g'), by
    have e1 : ∀ i, FreeAlgebra.lift R (val t' g') (Ft R i) = t' i := fun i =>
      FreeAlgebra.lift_ι_apply _ _
    have e2 : ∀ i, FreeAlgebra.lift R (val t' g') (Fg R i) = g' i := fun i =>
      FreeAlgebra.lift_ι_apply _ _
    intro x y h
    induction h with
    | zero_t i hi => rw [e1, map_zero, ht i hi]
    | zero_g i hi => rw [e2, map_zero, hg i hi]
    | pow i hi => rw [map_pow, e1, map_one, hs.pow i hi]
    | tt i j hi hj => rw [map_mul, map_mul, e1, e1, hs.tt i hi j hj]
    | tg i hi => rw [map_mul, map_mul, e1, e1, e2, hs.tg i hi]
    | tg' i hi => rw [map_mul, map_mul, e1, e1, e2, hs.tg' i hi]
    | far i j hi hj h1 h2 => rw [map_mul, map_mul, e1, e2, hs.far i hi j hj h1 h2]
    | quad i hi =>
      rw [map_mul, map_add, map_smul, map_smul, map_mul, map_avg, map_one, e1, e1, e2,
        hs.quad i hi]
    | braid i hi => simp only [map_mul, e2, hs.braid i hi]
    | comm i j h hj => rw [map_mul, map_mul, e2, e2, hs.comm i j h hj]⟩

theorem lift_proj {S : Set ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g') (ht : ∀ i ∉ S, t' i = 0)
    (hg : ∀ i, i + 1 ∉ S → g' i = 0) (w : FreeAlgebra R Gen) :
    lift hs ht hg (proj P S w) = FreeAlgebra.lift R (val t' g') w :=
  RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _

theorem lift_t {S : Set ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g') (ht : ∀ i ∉ S, t' i = 0)
    (hg : ∀ i, i + 1 ∉ S → g' i = 0) (i : ℕ) : lift hs ht hg (t P S i) = t' i := by
  rw [t, lift_proj, FreeAlgebra.lift_ι_apply]
  rfl

theorem lift_g {S : Set ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g') (ht : ∀ i ∉ S, t' i = 0)
    (hg : ∀ i, i + 1 ∉ S → g' i = 0) (i : ℕ) : lift hs ht hg (g P S i) = g' i := by
  rw [g, lift_proj, FreeAlgebra.lift_ι_apply]
  rfl

/-- Induction on an element of `Y P S`: it is enough to multiply by a generator from the left. -/
theorem induction_left {S : Set ℕ} {p : Y P S → Prop} (h1 : p 1)
    (ha : ∀ x y, p x → p y → p (x + y)) (hr : ∀ (r : R) x, p x → p (r • x))
    (ht : ∀ i ∈ S, ∀ x, p x → p (t P S i * x)) (hg : ∀ i, i + 1 ∈ S → ∀ x, p x → p (g P S i * x))
    (x : Y P S) : p x := by
  have h0 : p 0 := by rw [← zero_smul R (1 : Y P S)]; exact hr 0 1 h1
  have key : ∀ w : FreeAlgebra R Gen, ∀ x, p x → p (proj P S w * x) := by
    intro w
    induction w using FreeAlgebra.induction with
    | grade0 r =>
      intro x hx
      rw [AlgHom.commutes, ← Algebra.smul_def]
      exact hr r x hx
    | grade1 i =>
      intro x hx
      cases i with
      | t i =>
        by_cases hi : i ∈ S
        · exact ht i hi x hx
        · change p (t P S i * x)
          rwa [t_eq_zero P hi, zero_mul]
      | g i =>
        by_cases hi : i + 1 ∈ S
        · exact hg i hi x hx
        · change p (g P S i * x)
          rwa [g_eq_zero P hi, zero_mul]
    | mul a b iha ihb =>
      intro x hx
      rw [map_mul, mul_assoc]
      exact iha _ (ihb x hx)
    | add a b iha ihb =>
      intro x hx
      rw [map_add, add_mul]
      exact ha _ _ (iha x hx) (ihb x hx)
  obtain ⟨w, rfl⟩ := proj_surjective P S x
  rw [← mul_one (proj P S w)]
  exact key w 1 h1

theorem algHom_ext {S : Set ℕ} {f f' : Y P S →ₐ[R] A} (ht : ∀ i ∈ S, f (t P S i) = f' (t P S i))
    (hg : ∀ i, i + 1 ∈ S → f (g P S i) = f' (g P S i)) : f = f' := by
  refine AlgHom.ext fun x => ?_
  induction x using induction_left with
  | h1 => rw [map_one, map_one]
  | ha x y hx hy => rw [map_add, map_add, hx, hy]
  | hr r x hx => rw [map_smul, map_smul, hx]
  | ht i hi x hx => rw [map_mul, map_mul, hx, ht i hi]
  | hg i hi x hx => rw [map_mul, map_mul, hx, hg i hi]

theorem IsFamily.map {B : Type*} [Ring B] [Algebra R B] {S : Set ℕ} {t' g' : ℕ → A}
    (hs : IsFamily P S t' g') (f : A →ₐ[R] B) :
    IsFamily P S (fun i => f (t' i)) fun i => f (g' i) where
  pow i hi := by rw [← map_pow, hs.pow i hi, map_one]
  tt i hi j hj := by rw [← map_mul, ← map_mul, hs.tt i hi j hj]
  tg i hi := by rw [← map_mul, ← map_mul, hs.tg i hi]
  tg' i hi := by rw [← map_mul, ← map_mul, hs.tg' i hi]
  far i hi j hj h1 h2 := by rw [← map_mul, ← map_mul, hs.far i hi j hj h1 h2]
  quad i hi := by
    rw [← map_mul, hs.quad i hi, map_add, map_smul, map_smul, map_mul, map_avg, map_one]
  braid i hi := by simp only [← map_mul, hs.braid i hi]
  comm i j h hj := by rw [← map_mul, ← map_mul, hs.comm i j h hj]

/-- A family for the strands below `m` gives a family for the strands below `n ≤ m`, or for an
initial segment of `ℕ`. -/
theorem IsFamily.restrict {S : Set ℕ} {n : ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g')
    (h : ∀ i < n, i ∈ S) :
    IsFamily P {i | i < n} (fun i => if i < n then t' i else 0)
      fun i => if i + 1 < n then g' i else 0 where
  pow i hi := by rw [if_pos (show i < n from hi), hs.pow i (h i hi)]
  tt i hi j hj := by
    rw [if_pos (show i < n from hi), if_pos (show j < n from hj), hs.tt i (h i hi) j (h j hj)]
  tg i hi := by
    have hi : i + 1 < n := hi
    rw [if_pos (by omega), if_pos hi, if_pos hi, hs.tg i (h _ hi)]
  tg' i hi := by
    have hi : i + 1 < n := hi
    rw [if_pos (by omega), if_pos hi, if_pos (by omega), hs.tg' i (h _ hi)]
  far i hi j hj h1 h2 := by
    rw [if_pos (show j < n from hj), if_pos (show i + 1 < n from hi),
      hs.far i (h _ hi) j (h j hj) h1 h2]
  quad i hi := by
    have hi : i + 1 < n := hi
    rw [if_pos hi, if_pos (by omega), if_pos hi, hs.quad i (h _ hi)]
  braid i hi := by
    have hi : i + 2 < n := hi
    rw [if_pos (by omega), if_pos (by omega), hs.braid i (h _ hi)]
  comm i j hij hj := by
    have hj : j + 1 < n := hj
    rw [if_pos (by omega), if_pos hj, hs.comm i j hij (h _ hj)]

variable (P)

/-- The map from `Y_n` to the algebra with the strands in `S`, if `S` contains `0, …, n - 1`. -/
def incl {S : Set ℕ} {n : ℕ} (h : ∀ i < n, i ∈ S) : Y P {i | i < n} →ₐ[R] Y P S :=
  lift ((isFamily P S).restrict h) (fun _ hi => if_neg hi) fun _ hi => if_neg hi

variable {P}

theorem incl_t {S : Set ℕ} {n : ℕ} (h : ∀ i < n, i ∈ S) {i : ℕ} (hi : i < n) :
    incl P h (t P {i | i < n} i) = t P S i := by
  rw [incl, lift_t, if_pos hi]

theorem incl_g {S : Set ℕ} {n : ℕ} (h : ∀ i < n, i ∈ S) {i : ℕ} (hi : i + 1 < n) :
    incl P h (g P {i | i < n} i) = g P S i := by
  rw [incl, lift_g, if_pos hi]

namespace IsFamily

variable {S : Set ℕ} {t' g' : ℕ → A} (hs : IsFamily P S t' g')
include hs

theorem mul_mul_self {i : ℕ} (hi : i + 1 ∈ S) (x : A) : g' i * (g' i * x) =
    P.b • x + P.c • (avg P.d (t' i) (t' (i + 1)) * (g' i * x)) := by
  rw [← mul_assoc, hs.quad i hi, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, mul_assoc]

end IsFamily

end YokonumaMarkov

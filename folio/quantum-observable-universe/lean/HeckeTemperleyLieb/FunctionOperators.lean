import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.BigOperators.Pi

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Operators on the functions of a finite set

`Sp R X` is the free module of the functions `X → R`, and `Op R X` its ring of endomorphisms. The coefficient `ent M x y` of an operator
is the value at `x` of the image of the function at `y`.
-/

namespace QOU.LinkCarrier

/-- The module of the functions on `X`. -/
def Sp (R : Type*) [CommRing R] (X : Type*) := X → R

variable {R : Type*} [CommRing R] {X : Type*}

instance : AddCommGroup (Sp R X) := inferInstanceAs (AddCommGroup (X → R))
instance : Module R (Sp R X) := inferInstanceAs (Module R (X → R))

instance [Finite X] : Module.Free R (Sp R X) := inferInstanceAs (Module.Free R (X → R))
instance [Finite X] : Module.Finite R (Sp R X) := inferInstanceAs (Module.Finite R (X → R))

/-- The operators on the functions on `X`. -/
abbrev Op (R : Type*) [CommRing R] (X : Type*) := Module.End R (Sp R X)

@[ext] theorem Sp.ext {f g : Sp R X} (h : ∀ x, f x = g x) : f = g := funext h
@[simp] theorem Sp.add_apply (f g : Sp R X) (x : X) : (f + g) x = f x + g x := rfl
@[simp] theorem Sp.sub_apply (f g : Sp R X) (x : X) : (f - g) x = f x - g x := rfl
@[simp] theorem Sp.neg_apply (f : Sp R X) (x : X) : (-f) x = -f x := rfl
@[simp] theorem Sp.zero_apply (x : X) : (0 : Sp R X) x = 0 := rfl
@[simp] theorem Sp.smul_apply (c : R) (f : Sp R X) (x : X) : (c • f) x = c * f x := rfl
@[simp] theorem Sp.sum_apply {ι : Type*} (s : Finset ι) (f : ι → Sp R X) (x : X) : (∑ i ∈ s, f i) x = ∑ i ∈ s, f i x :=
  Finset.sum_apply x s f

theorem Op.ext {M N : Op R X} (h : ∀ f x, M f x = N f x) : M = N := LinearMap.ext fun f => Sp.ext (h f)

variable [DecidableEq X]

/-- The function which is `1` at `x` and `0` elsewhere. -/
def Sp.single (x : X) : Sp R X := fun y => if y = x then 1 else 0

theorem Sp.single_apply (x y : X) : (Sp.single x : Sp R X) y = if y = x then 1 else 0 := rfl

/-- The coefficient at `x` of the image of the function at `y`. -/
def ent (M : Op R X) (x y : X) : R := M (Sp.single y) x

@[simp] theorem ent_add (M N : Op R X) (x y : X) : ent (M + N) x y = ent M x y + ent N x y := rfl
@[simp] theorem ent_sub (M N : Op R X) (x y : X) : ent (M - N) x y = ent M x y - ent N x y := rfl
@[simp] theorem ent_neg (M : Op R X) (x y : X) : ent (-M) x y = -ent M x y := rfl
@[simp] theorem ent_zero (x y : X) : ent (0 : Op R X) x y = 0 := rfl
@[simp] theorem ent_smul (c : R) (M : Op R X) (x y : X) : ent (c • M) x y = c * ent M x y := rfl
theorem ent_congr {M N : Op R X} (h : M = N) (x y : X) : ent M x y = ent N x y := by rw [h]
theorem ent_one (x y : X) : ent (1 : Op R X) x y = if x = y then 1 else 0 := rfl

variable [Fintype X]

theorem Sp.sum_single (f : Sp R X) : ∑ x, f x • Sp.single x = f := by
  ext y
  rw [Sp.sum_apply, Finset.sum_eq_single y]
  · rw [Sp.smul_apply, Sp.single_apply, if_pos rfl, mul_one]
  · intro x _ hx; rw [Sp.smul_apply, Sp.single_apply, if_neg (Ne.symm hx), mul_zero]
  · simp

theorem Op.apply_eq (M : Op R X) (f : Sp R X) (x : X) : M f x = ∑ y, ent M x y * f y := by
  conv_lhs => rw [← Sp.sum_single f, map_sum, Sp.sum_apply]
  exact Finset.sum_congr rfl fun y _ => by rw [map_smul, Sp.smul_apply, mul_comm]; rfl

theorem ent_mul (M N : Op R X) (x y : X) : ent (M * N) x y = ∑ z, ent M x z * ent N z y := M.apply_eq _ x

theorem Op.ext_ent {M N : Op R X} (h : ∀ x y, ent M x y = ent N x y) : M = N :=
  Op.ext fun f x => by rw [Op.apply_eq, Op.apply_eq]; exact Finset.sum_congr rfl fun y _ => by rw [h]

theorem toMatrix'_eq_ent (M : Op R X) (x y : X) :
    LinearMap.toMatrix' (M : (X → R) →ₗ[R] (X → R)) x y = ent M x y := by
  rw [LinearMap.toMatrix'_apply]
  have hs : (Pi.single y 1 : X → R) = Sp.single y := funext fun z => by
    simp [Sp.single, Pi.single_apply]
  exact congrArg (fun v => M v x) hs

/-- The determinant commutes with ring homomorphisms. -/
theorem Op.map_det {S : Type*} [CommRing S] (φ : R →+* S) {T : Op R X} {T' : Op S X} (h : ∀ x y, φ (ent T x y) = ent T' x y) :
    φ T.det = T'.det := by
  have h1 : T.det = (LinearMap.toMatrix' (T : (X → R) →ₗ[R] (X → R))).det := (LinearMap.det_toMatrix' _).symm
  have h2 : T'.det = (LinearMap.toMatrix' (T' : (X → S) →ₗ[S] (X → S))).det := (LinearMap.det_toMatrix' _).symm
  rw [h1, h2, RingHom.map_det]
  congr 1
  ext x y
  exact (congrArg φ (toMatrix'_eq_ent T x y)).trans ((h x y).trans (toMatrix'_eq_ent T' x y).symm)

/-- The determinant as a sum over permutations of the coefficients. -/
theorem Op.det_eq_sum (T : Op R X) : T.det = ∑ π : Equiv.Perm X, Equiv.Perm.sign π • ∏ x, ent T (π x) x := by
  have h1 : T.det = (LinearMap.toMatrix' (T : (X → R) →ₗ[R] (X → R))).det := (LinearMap.det_toMatrix' _).symm
  rw [h1, (LinearMap.toMatrix' (T : (X → R) →ₗ[R] (X → R))).det_apply]
  exact Finset.sum_congr rfl fun π _ => congrArg _ (Finset.prod_congr rfl fun x _ => toMatrix'_eq_ent _ _ _)

/-- The trace is the sum of the coefficients on the diagonal. -/
theorem Op.trace_eq_sum (T : Op R X) : LinearMap.trace R _ T = ∑ x, ent T x x := by
  have h1 := LinearMap.trace_eq_matrix_trace R (Pi.basisFun R X) (T : (X → R) →ₗ[R] (X → R))
  rw [LinearMap.toMatrix_eq_toMatrix'] at h1
  refine h1.trans (Finset.sum_congr rfl fun x _ => ?_)
  exact toMatrix'_eq_ent _ _ _

theorem Op.det_upper [LinearOrder X] (T : Op R X) (h : ∀ x y, y < x → ent T x y = 0) : T.det = ∏ x, ent T x x := by
  rw [Op.det_eq_sum, Finset.sum_eq_single 1]
  · simp
  · intro π _ hπ
    by_cases hx : ∃ x, x < π x
    · obtain ⟨x, hx⟩ := hx
      rw [Finset.prod_eq_zero (f := fun x => ent T (π x) x) (Finset.mem_univ x) (h _ _ hx), smul_zero]
    · refine absurd (Equiv.ext fun x => ?_) hπ
      induction x using WellFoundedLT.induction with
      | ind x ih => exact (not_lt.1 fun hl => hx ⟨x, hl⟩).eq_of_not_lt fun hl => hl.ne (π.injective (ih _ hl))
  · simp

/-- The transposed operator. -/
def Op.tr (T : Op R X) : Op R X where
  toFun f := fun x => ∑ y, ent T y x * f y
  map_add' f g := by ext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by ext x; simp [Finset.mul_sum, mul_left_comm]

theorem Op.tr_apply (T : Op R X) (f : Sp R X) (x : X) : T.tr f x = ∑ y, ent T y x * f y := rfl

theorem Op.ent_tr (T : Op R X) (x y : X) : ent T.tr x y = ent T y x := by simp [ent, Op.tr_apply, Sp.single_apply]

theorem Op.det_tr (T : Op R X) : T.tr.det = T.det := by
  have h1 : ∀ T : Op R X, T.det = (LinearMap.toMatrix' (T : (X → R) →ₗ[R] (X → R))).det := fun T => (LinearMap.det_toMatrix' _).symm
  rw [h1, h1 T, ← (LinearMap.toMatrix' (T : (X → R) →ₗ[R] (X → R))).det_transpose]
  congr 1
  ext x y
  exact (toMatrix'_eq_ent T.tr x y).trans ((T.ent_tr x y).trans (toMatrix'_eq_ent T y x).symm)

theorem Op.det_lower [LinearOrder X] (T : Op R X) (h : ∀ x y, x < y → ent T x y = 0) : T.det = ∏ x, ent T x x := by
  rw [← T.det_tr, T.tr.det_upper fun x y hxy => (T.ent_tr x y).trans (h y x hxy)]
  exact Finset.prod_congr rfl fun x _ => T.ent_tr x x

/-- A function on a disjoint union is a pair of functions. -/
def splitSum (R : Type*) [CommRing R] {X Y Z : Type*} (e : X ⊕ Y ≃ Z) : Sp R Z ≃ₗ[R] Sp R X × Sp R Y where
  toFun f := (fun x => f (e (.inl x)), fun y => f (e (.inr y)))
  invFun f := fun z => Sum.elim f.1 f.2 (e.symm z)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by
    ext z
    obtain ⟨x | y, rfl⟩ := e.surjective z <;> simp
  right_inv f := by ext <;> simp

theorem splitSum_apply {X Y Z : Type*} (e : X ⊕ Y ≃ Z) (f : Sp R Z) : splitSum R e f = (fun x => f (e (.inl x)), fun y => f (e (.inr y))) := rfl

/-- The determinant commutes with ring homomorphisms, for a product of two modules of functions. -/
theorem map_det_prod {Y : Type*} [Fintype Y] [DecidableEq Y] {S : Type*} [CommRing S] (φ : R →+* S) {T : Module.End R (Sp R X × Sp R Y)}
    {T' : Module.End S (Sp S X × Sp S Y)}
    (h : ∀ f, ((fun x => φ ((T f).1 x), fun y => φ ((T f).2 y)) : Sp S X × Sp S Y) = T' (fun x => φ (f.1 x), fun y => φ (f.2 y))) :
    φ T.det = T'.det := by
  let e : X ⊕ Y ≃ X ⊕ Y := Equiv.refl _
  rw [← LinearMap.det_conj T (splitSum R e).symm, ← LinearMap.det_conj T' (splitSum S e).symm]
  refine Op.map_det φ fun x y => ?_
  have h1 : ((fun x => φ ((splitSum R e (Sp.single y)).1 x), fun x => φ ((splitSum R e (Sp.single y)).2 x)) : Sp S X × Sp S Y)
      = splitSum S e (Sp.single y) := by
    refine Prod.ext (Sp.ext fun x => ?_) (Sp.ext fun x => ?_) <;> simp [splitSum_apply, Sp.single_apply, apply_ite φ]
  have h2 := h (splitSum R e (Sp.single y))
  rw [h1] at h2
  rcases x with x | x
  · exact congrFun (congrArg Prod.fst h2) x
  · exact congrFun (congrArg Prod.snd h2) x

/-! ## Two coordinates -/

/-- The operator `(x, y) ↦ (a x + b y, c x + d y)` on the functions of two elements. -/
def op2 (a b c d : R) : Op R (Fin 2) where
  toFun f := ![a * f 0 + b * f 1, c * f 0 + d * f 1]
  map_add' f g := by ext x; fin_cases x <;> simp <;> ring
  map_smul' r f := by ext x; fin_cases x <;> simp <;> ring

theorem op2_apply (a b c d : R) (f : Sp R (Fin 2)) : op2 a b c d f = ![a * f 0 + b * f 1, c * f 0 + d * f 1] := rfl

theorem op2_congr {a b c d a' b' c' d' : R} (h1 : a = a') (h2 : b = b') (h3 : c = c') (h4 : d = d') : op2 a b c d = op2 a' b' c' d' := by
  rw [h1, h2, h3, h4]

theorem op2_one : op2 (1 : R) 0 0 1 = 1 := Op.ext fun f x => by fin_cases x <;> simp [op2_apply]

theorem op2_mul (a b c d a' b' c' d' : R) :
    op2 a b c d * op2 a' b' c' d' = op2 (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') :=
  Op.ext fun f x => by fin_cases x <;> simp [op2_apply] <;> ring

theorem op2_smul (r a b c d : R) : r • op2 a b c d = op2 (r * a) (r * b) (r * c) (r * d) :=
  Op.ext fun f x => by fin_cases x <;> simp [op2_apply] <;> ring

theorem op2_sub (a b c d a' b' c' d' : R) : op2 a b c d - op2 a' b' c' d' = op2 (a - a') (b - b') (c - c') (d - d') :=
  Op.ext fun f x => by fin_cases x <;> simp [op2_apply] <;> ring

theorem trace_op2 (a b c d : R) : LinearMap.trace R _ (op2 a b c d) = a + d := by
  rw [Op.trace_eq_sum, Fin.sum_univ_two]; simp [ent, op2_apply, Sp.single_apply]

theorem det_op2 (a b c d : R) : (op2 a b c d).det = a * d - b * c := by
  have h1 : (op2 a b c d).det = (LinearMap.toMatrix' (op2 a b c d : (Fin 2 → R) →ₗ[R] (Fin 2 → R))).det := (LinearMap.det_toMatrix' _).symm
  have h2 : ∀ x y, LinearMap.toMatrix' (op2 a b c d : (Fin 2 → R) →ₗ[R] (Fin 2 → R)) x y = ent (op2 a b c d) x y :=
    fun x y => toMatrix'_eq_ent _ _ _
  rw [h1, (LinearMap.toMatrix' (op2 a b c d : (Fin 2 → R) →ₗ[R] (Fin 2 → R))).det_fin_two, h2, h2, h2, h2]
  simp [ent, op2_apply, Sp.single_apply]

end QOU.LinkCarrier

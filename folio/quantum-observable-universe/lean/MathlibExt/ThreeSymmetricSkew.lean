import MathlibExt.ThreeSymmetric
import Mathlib.Algebra.Star.Module
import Mathlib.Tactic.NoncommRing

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# Real forms of the inner 3-symmetric Lie algebras

Let `A` be an algebra with an involution over a commutative ring `R`. The elements with
`x* = -x` are a Lie algebra `skew R A`; for the complex `n × n` matrices it is `𝔲(n)`, and for the
quaternionic ones it is `𝔰𝔭(n)`. Conjugation by a unitary `u` with `u³` central is an automorphism
of order 3 of it, so `skew R A` carries the structure of `MathlibExt.ThreeSymmetric`.

Two families of `u` are worked out, each from idempotents in `A` in place of matrices.

* `Flag.unit`: `u = e₀ + ω e₁ + ω² e₂` with `ω` central. The fixed elements are the diagonal ones
  and the complement is the elements with zero diagonal. For `A = M₃(ℂ)` this is the flag manifold
  `U(3)/U(1)³ = SU(3)/T²`.
* `Twistor.unit`: `u = w + f` with `w² + w + e = 0` in the corner of `e = 1 - f`. For `A = M₂(ℍ)`
  this is `Sp(2)/U(1)Sp(1)`, the projective space `ℂP³`.

In each case there is a condition for the structure to be strict, that is, not Kähler. The matrix
algebras are named as examples only: the hypotheses are not checked for them here.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3 and §4.
-/

namespace MathlibExt.ThreeSymmetric

variable {R : Type*} [CommRing R]

/-! ## When the structure of an invariant form is strict -/

section Strict

variable {L : Type*} [LieRing L] [LieAlgebra R L] {σ : L →ₗ⁅R⁆ L} [Invertible (3 : R)]

theorem proj_eq_zero_iff (hσ : ∀ x, σ (σ (σ x)) = x) {x : L} : proj hσ x = 0 ↔ x ∈ fixed σ := by
  refine ⟨fun h => ?_, fun h => Subtype.ext ?_⟩
  · have := sub_proj_mem hσ x
    rwa [h, Submodule.coe_zero, sub_zero] at this
  · rw [mem_fixed] at h
    rw [coe_proj, h, h, Submodule.coe_zero, sub_eq_zero]
    calc x = (⅟(3 : R) * 3) • x := by rw [invOf_mul_self, one_smul]
      _ = ⅟(3 : R) • (x + x + x) := by rw [mul_smul]; congr 1; module

/-- The structure of an invariant form is strict exactly when `[𝔪, 𝔪]` is not in the fixed
subalgebra, that is, when the pair is not a symmetric pair. -/
theorem strict_iff_of_invariantForm [Invertible (2 : R)] {B : LinearMap.BilinForm R L}
    (hσ : ∀ x, σ (σ (σ x)) = x)
    (hB : ∀ x y, B (σ x) (σ y) = B x y) (hsymm : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (hn : ∀ x, (∀ y, B x y = 0) → x = 0) :
    (∃ X Y, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X Y ≠ 0) ↔
      ∃ x ∈ compl σ, ∃ y ∈ compl σ, ⁅x, y⁆ ∉ fixed σ := by
  have hc : ∀ c : R, IsUnit c → ∀ r, c * r = 0 → r = 0 := fun c hc r => hc.mul_right_eq_zero.mp
  have hg := isMetric_restrict hσ hB hsymm hn
  have hr := isNaturallyReductive_restrict hσ hB hsymm hinv
  have hT := torsion_bracket hσ
  rw [hT.strict_iff (hc 2 (isUnit_of_invertible _)) (hc 3 (isUnit_of_invertible _)) hg
    (isLeviCivita_half hg.symm hT.self hr) hr]
  constructor
  · rintro ⟨X, Y, h⟩
    exact ⟨X, X.2, Y, Y.2, fun h' => h ((proj_eq_zero_iff hσ).mpr h')⟩
  · rintro ⟨x, hx, y, hy, h⟩
    exact ⟨⟨x, hx⟩, ⟨y, hy⟩, fun h' => h ((proj_eq_zero_iff hσ).mp h')⟩

end Strict

/-! ## The skew elements of an algebra with an involution -/

section Skew

variable (R) (A : Type*) [Ring A] [Algebra R A] [StarRing A] [Star R] [TrivialStar R]
  [StarModule R A]

/-- The Lie algebra of the elements with `x* = -x`. -/
def skew : LieSubalgebra R A where
  carrier := {x | star x = -x}
  add_mem' ha hb := by simp only [Set.mem_setOf_eq] at *; rw [star_add, ha, hb, neg_add]
  zero_mem' := by simp only [Set.mem_setOf_eq, star_zero, neg_zero]
  smul_mem' c x hx := by
    simp only [Set.mem_setOf_eq] at *; rw [star_smul, star_trivial, hx, smul_neg]
  lie_mem' ha hb := by
    simp only [Set.mem_setOf_eq] at *
    rw [Ring.lie_def, star_sub, star_mul, star_mul, ha, hb]; noncomm_ring

variable {R A}

theorem mem_skew {x : A} : x ∈ skew R A ↔ star x = -x := Iff.rfl

theorem sub_star_mem_skew (x : A) : x - star x ∈ skew R A := by
  rw [mem_skew, star_sub, star_star, neg_sub]

variable (R) in
/-- Conjugation by a unitary, on the skew elements. -/
def skewConj (u : Aˣ) (hu : star (u : A) = ↑u⁻¹) : skew R A →ₗ⁅R⁆ skew R A where
  toFun x := ⟨conj R u x, by
    have h : star (↑u⁻¹ : A) = u := by rw [← hu, star_star]
    rw [mem_skew, conj_apply, star_mul, star_mul, hu, h, mem_skew.mp x.2]
    noncomm_ring⟩
  map_add' x y := Subtype.ext (map_add (conj R u) (x : A) y)
  map_smul' c x := Subtype.ext (map_smul (conj R u) c (x : A))
  map_lie' {x y} := Subtype.ext (LieHom.map_lie (conj R u) (x : A) y)

variable {u : Aˣ} (hu : star (u : A) = ↑u⁻¹)

theorem coe_skewConj (x : skew R A) : (skewConj R u hu x : A) = conj R u x := rfl

theorem skewConj_cube (h3 : ∀ x : A, ↑(u ^ 3) * x = x * ↑(u ^ 3)) (x : skew R A) :
    skewConj R u hu (skewConj R u hu (skewConj R u hu x)) = x :=
  Subtype.ext (conj_cube R h3 (x : A))

theorem mem_fixed_skewConj {x : skew R A} :
    x ∈ fixed (skewConj R u hu) ↔ (x : A) ∈ fixed (conj R u) := Subtype.ext_iff

theorem mem_compl_skewConj {x : skew R A} :
    x ∈ compl (skewConj R u hu) ↔ (x : A) ∈ compl (conj R u) := Subtype.ext_iff

variable (R A) in
/-- The form `τ (x y)` on the skew elements. -/
def traceForm (τ : A →ₗ[R] R) : LinearMap.BilinForm R (skew R A) :=
  LinearMap.BilinForm.restrict ((LinearMap.mul R A).compr₂ τ) (skew R A).toSubmodule

variable {τ : A →ₗ[R] R}

theorem traceForm_apply (x y : skew R A) : traceForm R A τ x y = τ ((x : A) * y) := rfl

/-- A trace form that the involution preserves stays non-degenerate on the skew elements: a skew
element is orthogonal to every element with `x* = x`. -/
theorem traceForm_nondegenerate
    (h2 : ∀ x : A, (2 : R) • x = 0 → x = 0) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    (hs : ∀ x, τ (star x) = τ x) (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) (x : skew R A)
    (hx : ∀ y, traceForm R A τ x y = 0) : x = 0 := by
  refine Subtype.ext (h2 _ (hn _ fun y => ?_))
  have h : τ (x * star y) = -τ (x * y) := by
    rw [← hs, star_mul, star_star, mem_skew.mp x.2, mul_neg, map_neg, hτ]
  have h' := hx ⟨y - star y, sub_star_mem_skew y⟩
  rw [traceForm_apply, mul_sub, map_sub, h] at h'
  rw [smul_mul_assoc, map_smul, smul_eq_mul, two_mul]
  linear_combination h'

theorem traceForm_symm (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x y : skew R A) :
    traceForm R A τ x y = traceForm R A τ y x := hτ _ _

theorem traceForm_lie (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x y z : skew R A) :
    traceForm R A τ ⁅x, y⁆ z = -traceForm R A τ y ⁅x, z⁆ := by
  change τ (⁅(x : A), (y : A)⁆ * z) = -τ (y * ⁅(x : A), (z : A)⁆)
  simp only [Ring.lie_def, sub_mul, mul_sub, map_sub, mul_assoc]
  rw [hτ x (y * z), mul_assoc]; ring

theorem traceForm_skewConj (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x y : skew R A) :
    traceForm R A τ (skewConj R u hu x) (skewConj R u hu y) = traceForm R A τ x y := by
  change τ (u * x * ↑u⁻¹ * (u * y * ↑u⁻¹)) = τ (x * y)
  rw [hτ]
  simp only [mul_assoc, Units.inv_mul_cancel_left]
  rw [hτ]
  simp only [mul_assoc, Units.inv_mul, mul_one]
  rw [hτ]

variable [Invertible (2 : R)] [Invertible (3 : R)]

/-- **The real form of an inner 3-symmetric space.** Let `u` be a unitary with `u³` central, and `τ`
a trace that the involution preserves, with `τ (x y)` non-degenerate. The part of `skew R A` that is
complementary to the commutant of `u` has a nearly Kähler structure, and it is strict exactly when
two of its elements have a bracket that does not commute with `u`. -/
theorem nearlyKahler_skewConj (h3 : ∀ x : A, ↑(u ^ 3) * x = x * ↑(u ^ 3))
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    IsLeviCivita ((traceForm R A τ).restrict (compl (skewConj R u hu)))
        (bracket (skewConj_cube (R := R) hu h3))
        (⅟(2 : R) • bracket (skewConj_cube (R := R) hu h3)) ∧
      (∀ X, nabla (⅟(2 : R) • bracket (skewConj_cube (R := R) hu h3))
        (shiftCompl (skewConj_cube (R := R) hu h3)) X X = 0) ∧
      ((∃ X Y : compl (skewConj R u hu), nabla (⅟(2 : R) • bracket (skewConj_cube (R := R) hu h3))
          (shiftCompl (skewConj_cube (R := R) hu h3)) X Y ≠ 0) ↔
        ∃ x ∈ compl (skewConj R u hu), ∃ y ∈ compl (skewConj R u hu),
          (⁅(x : A), (y : A)⁆ : A) ∉ fixed (conj R u)) := by
  have hnd := traceForm_nondegenerate (R := R) (A := A) (τ := τ)
    (fun x hx => (isUnit_of_invertible (2 : R)).smul_eq_zero.mp hx) hτ hs hn
  have h := nearlyKahler_of_invariantForm (skewConj_cube (R := R) hu h3) (traceForm_skewConj hu hτ)
    (traceForm_symm hτ) (traceForm_lie hτ) hnd
  refine ⟨h.1, h.2, (strict_iff_of_invariantForm (skewConj_cube (R := R) hu h3)
    (traceForm_skewConj hu hτ) (traceForm_symm hτ) (traceForm_lie hτ) hnd).trans ?_⟩
  simp only [mem_fixed_skewConj, LieSubalgebra.coe_bracket]

end Skew

/-! ## Three idempotents and a central cube root of unity -/

section Flag

variable {A : Type*} [Ring A]

/-- Three orthogonal idempotents with sum `1`, and a central `ω` with `ω² + ω + 1 = 0`. -/
structure Flag (e : Fin 3 → A) (ω : A) : Prop where
  mul_eq : ∀ i j, e i * e j = if i = j then e i else 0
  sum_eq : e 0 + e 1 + e 2 = 1
  comm : ∀ x, ω * x = x * ω
  root : ω * ω + ω + 1 = 0

namespace Flag

variable {e : Fin 3 → A} {ω : A} (h : Flag e ω)
include h

theorem cube : ω * ω * ω = 1 := by
  have := congrArg (fun t => t * ω - t) h.root
  simp only [add_mul, one_mul, zero_mul, sub_zero] at this
  rw [← sub_eq_zero, ← this]; abel

theorem ext_corner {x y : A} (hxy : ∀ i j, e i * x * e j = e i * y * e j) : x = y := by
  have key : ∀ z : A, z = e 0 * z * e 0 + e 0 * z * e 1 + e 0 * z * e 2 +
      (e 1 * z * e 0 + e 1 * z * e 1 + e 1 * z * e 2) +
      (e 2 * z * e 0 + e 2 * z * e 1 + e 2 * z * e 2) := fun z => by
    simp only [← mul_add, h.sum_eq, mul_one, ← add_mul, one_mul]
  rw [key x, key y]; simp only [hxy]

theorem comm_left (i : Fin 3) : e i * ω = ω * e i := (h.comm _).symm

theorem comm_left_assoc (i : Fin 3) (x : A) : e i * (ω * x) = ω * (e i * x) := by
  rw [← mul_assoc, h.comm_left, mul_assoc]

theorem cube_mul (x : A) : ω * (ω * (ω * x)) = x := by
  rw [← mul_assoc, ← mul_assoc, h.cube, one_mul]

/-- The unit `e₀ + ω e₁ + ω² e₂`. -/
def unit : Aˣ where
  val := e 0 + ω * e 1 + ω * (ω * e 2)
  inv := e 0 + ω * (ω * e 1) + ω * e 2
  val_inv := by
    simp [add_mul, mul_add, mul_assoc, h.comm_left_assoc, h.mul_eq, h.cube_mul, h.sum_eq]
  inv_val := by
    simp [add_mul, mul_add, mul_assoc, h.comm_left_assoc, h.mul_eq, h.cube_mul, h.sum_eq]

theorem coe_unit : (h.unit : A) = e 0 + ω * e 1 + ω * (ω * e 2) := rfl

theorem coe_unit_inv : (↑h.unit⁻¹ : A) = e 0 + ω * (ω * e 1) + ω * e 2 := rfl

theorem unit_cube : h.unit ^ 3 = 1 := Units.ext (by
  rw [pow_succ, pow_two, Units.val_mul, Units.val_mul, Units.val_one, coe_unit]
  simp [add_mul, mul_add, mul_assoc, h.comm_left_assoc, h.mul_eq, h.cube_mul, h.sum_eq])

/-- The unit is unitary when the idempotents are self-adjoint and `ω* = ω²`. -/
theorem star_unit [StarRing A] (he : ∀ i, star (e i) = e i) (hω : star ω = ω * ω) :
    star (h.unit : A) = ↑h.unit⁻¹ := by
  rw [coe_unit, coe_unit_inv]
  simp only [star_add, star_mul, he, hω, mul_assoc, h.comm_left_assoc, h.comm_left, h.cube_mul]

theorem root_mul (y : A) : ω * ω * y + ω * y + y = 0 := by
  have := congrArg (· * y) h.root
  simpa only [add_mul, one_mul, zero_mul] using this

variable (R) [Algebra R A]

/-- Conjugation by the unit multiplies the entry in the row `i` and the column `j` by
`ω ^ (i - j)`. -/
theorem corner_conj (x : A) (i j : Fin 3) : e i * conj R h.unit x * e j =
    ![![1, ω * ω, ω], ![ω, 1, ω * ω], ![ω * ω, ω, 1]] i j * (e i * x * e j) := by
  rw [conj_apply, coe_unit, coe_unit_inv]
  have hx : ∀ y : A, x * (ω * y) = ω * (x * y) := fun y => by
    rw [← mul_assoc, ← h.comm, mul_assoc]
  have he : ∀ (i j : Fin 3) (y : A), e i * (e j * y) = if i = j then e i * y else 0 :=
    fun i j y => by rw [← mul_assoc, h.mul_eq]; split <;> simp
  fin_cases i <;> fin_cases j <;>
    simp [add_mul, mul_add, mul_assoc, h.comm_left_assoc, hx, he, h.mul_eq, h.cube_mul]

variable [Invertible (3 : R)]

include R in
theorem eq_zero_of_mul_eq {y : A} (hy : ω * y = y) : y = 0 := by
  have := h.root_mul y
  rw [mul_assoc, hy, hy] at this
  refine (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
  rw [← this]; module

include R in
theorem eq_zero_of_mul_mul_eq {y : A} (hy : ω * ω * y = y) : y = 0 :=
  h.eq_zero_of_mul_eq R (by conv_lhs => rw [← hy, mul_assoc, h.cube_mul])

/-- The fixed elements are the diagonal ones. -/
theorem mem_fixed_iff {x : A} :
    x ∈ fixed (conj R h.unit) ↔ ∀ i j, i ≠ j → e i * x * e j = 0 := by
  rw [mem_fixed]
  constructor
  · intro hx i j hij
    have hc := h.corner_conj R x i j
    rw [hx] at hc
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact h.eq_zero_of_mul_eq R hc.symm
      | exact h.eq_zero_of_mul_mul_eq R hc.symm
  · intro hx
    refine h.ext_corner fun i j => ?_
    rw [h.corner_conj R]
    by_cases hij : i = j
    · subst hij; fin_cases i <;> exact one_mul _
    · rw [hx i j hij, mul_zero]

/-- The complement is the elements with zero diagonal. -/
theorem mem_compl_iff {x : A} : x ∈ compl (conj R h.unit) ↔ ∀ i, e i * x * e i = 0 := by
  have hc : ∀ i j, e i * (conj R h.unit (conj R h.unit x) + conj R h.unit x + x) * e j =
      if i = j then (3 : R) • (e i * x * e j) else 0 := fun i j => by
    rw [mul_add, mul_add, add_mul, add_mul, h.corner_conj R, h.corner_conj R]
    have e1 := h.root_mul (e i * x * e j)
    have e2 : ω * (ω * (ω * (ω * (e i * x * e j)))) = ω * (e i * x * e j) := h.cube_mul _
    split
    · next hij => subst hij; fin_cases i <;> simp <;> module
    · next hij =>
        rw [mul_assoc] at e1
        fin_cases i <;> fin_cases j <;> first
          | exact absurd rfl hij
          | (simp only [mul_assoc] at e1 e2 ⊢; exact e1)
          | (simp [mul_assoc] at e1 e2 ⊢; rw [e2, add_comm (ω * _)]; exact e1)
  rw [mem_compl]
  constructor
  · intro hx i
    have := hc i i
    rw [hx, mul_zero, zero_mul, if_pos rfl] at this
    exact (isUnit_of_invertible (3 : R)).smul_eq_zero.mp this.symm
  · intro hx
    refine h.ext_corner fun i j => ?_
    rw [hc, mul_zero, zero_mul]
    split
    · next hij => subst hij; rw [hx, smul_zero]
    · rfl

end Flag

/-- **The flag manifold.** Let `e₀, e₁, e₂` be self-adjoint and `ω* = ω²`. The skew elements with
zero diagonal carry a nearly Kähler structure whose isotropy algebra is the diagonal skew elements.
It is strict as soon as there are `a = e₀ a e₁` and `b = e₁ b e₂` with `a b ≠ 0`; in a matrix
algebra these are the matrix units `E₀₁` and `E₁₂` (Butruille, §3). -/
theorem nearlyKahler_flag [Algebra R A] [StarRing A] [Star R] [TrivialStar R] [StarModule R A]
    [Invertible (2 : R)] [Invertible (3 : R)] {e : Fin 3 → A} {ω : A} (h : Flag e ω)
    (he : ∀ i, star (e i) = e i) (hω : star ω = ω * ω) {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    ∃ hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
        (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x,
      (∀ x : skew R A, x ∈ fixed (skewConj R h.unit (h.star_unit he hω)) ↔
        ∀ i j, i ≠ j → e i * x * e j = 0) ∧
      (∀ x : skew R A, x ∈ compl (skewConj R h.unit (h.star_unit he hω)) ↔
        ∀ i, e i * x * e i = 0) ∧
      IsLeviCivita ((traceForm R A τ).restrict _) (bracket hσ) (⅟(2 : R) • bracket hσ) ∧
      (∀ X, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X X = 0) ∧
      ((∃ a b, e 0 * a * e 1 * b * e 2 ≠ 0) →
        ∃ X Y, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X Y ≠ 0) := by
  have h3 : ∀ x : A, ↑(h.unit ^ 3) * x = x * ↑(h.unit ^ 3) := fun x => by
    rw [h.unit_cube, Units.val_one, one_mul, mul_one]
  obtain ⟨h1, h2, h4⟩ := nearlyKahler_skewConj (h.star_unit he hω) h3 hτ hs hn
  refine ⟨skewConj_cube _ h3, fun x => (mem_fixed_skewConj _).trans (h.mem_fixed_iff R),
    fun x => (mem_compl_skewConj _).trans (h.mem_compl_iff R), h1, h2, ?_⟩
  rintro ⟨a, b, hab⟩
  have hee : ∀ (i j : Fin 3) (y : A), e i * (e j * y) = if i = j then e i * y else 0 :=
    fun i j y => by rw [← mul_assoc, h.mul_eq]; split <;> simp
  refine h4.mpr ⟨⟨_, sub_star_mem_skew (e 0 * a * e 1)⟩, ?_,
    ⟨_, sub_star_mem_skew (e 1 * b * e 2)⟩, ?_, fun hf => hab ?_⟩
  · refine (mem_compl_skewConj _).trans (h.mem_compl_iff R) |>.mpr fun i => ?_
    fin_cases i <;> simp [mul_sub, mul_assoc, he, hee, h.mul_eq]
  · refine (mem_compl_skewConj _).trans (h.mem_compl_iff R) |>.mpr fun i => ?_
    fin_cases i <;> simp [mul_sub, mul_assoc, he, hee, h.mul_eq]
  · have := (h.mem_fixed_iff R).mp hf 0 2 (by decide)
    simpa [Ring.lie_def, mul_sub, sub_mul, mul_assoc, he, hee, h.mul_eq] using this

end Flag

/-! ## Two idempotents and a cube root of unity in one corner -/

section Twistor

variable {A : Type*} [Ring A]

/-- Two orthogonal idempotents with sum `1`, and an element `w` of the corner of the first one with
`w² + w + e = 0`. It need not be central in the corner. -/
structure Twistor (e f w : A) : Prop where
  sum_eq : e + f = 1
  ee : e * e = e
  ew : e * w = w
  we : w * e = w
  root : w * w + w + e = 0

namespace Twistor

variable {e f w : A} (h : Twistor e f w)
include h

theorem ef : e * f = 0 := by
  have := congrArg (e * ·) h.sum_eq
  simpa only [mul_add, h.ee, mul_one, add_eq_left] using this

theorem fe : f * e = 0 := by
  have := congrArg (· * e) h.sum_eq
  simpa only [add_mul, h.ee, one_mul, add_eq_left] using this

theorem ff : f * f = f := by
  have := congrArg (· * f) h.sum_eq
  simpa only [add_mul, h.ef, one_mul, zero_add] using this

theorem fw : f * w = 0 := by rw [← h.ew, ← mul_assoc, h.fe, zero_mul]

theorem wf : w * f = 0 := by rw [← h.we, mul_assoc, h.ef, mul_zero]

theorem cube : w * (w * w) = e := by
  have := congrArg (fun t => w * t - t) h.root
  simp only [mul_add, h.we, mul_zero, sub_zero] at this
  rw [← sub_eq_zero, ← this]; abel

theorem cube' : w * w * w = e := by rw [mul_assoc, h.cube]

theorem root_mul (y : A) : w * w * y + w * y + e * y = 0 := by
  rw [← add_mul, ← add_mul, h.root, zero_mul]

theorem mul_root (y : A) : y * (w * w) + y * w + y * e = 0 := by
  rw [← mul_add, ← mul_add, h.root, mul_zero]

theorem decomp (z : A) : z = e * z * e + e * z * f + (f * z * e + f * z * f) := by
  simp only [← mul_add, h.sum_eq, mul_one, ← add_mul, one_mul]

/-- The unit `w + f`. -/
def unit : Aˣ where
  val := w + f
  inv := w * w + f
  val_inv := by
    rw [mul_add, add_mul, add_mul, h.cube, h.wf, h.ff, ← mul_assoc, h.fw, zero_mul, add_zero,
      zero_add, h.sum_eq]
  inv_val := by
    rw [mul_add, add_mul, add_mul, h.cube', h.fw, h.ff, mul_assoc, h.wf, mul_zero, add_zero,
      zero_add, h.sum_eq]

theorem coe_unit : (h.unit : A) = w + f := rfl

theorem coe_unit_inv : (↑h.unit⁻¹ : A) = w * w + f := rfl

theorem unit_cube : h.unit ^ 3 = 1 := by
  have : h.unit * h.unit = h.unit⁻¹ := Units.ext (by
    rw [Units.val_mul, coe_unit, coe_unit_inv, mul_add, add_mul, add_mul, h.wf, h.fw, h.ff,
      add_zero, zero_add])
  rw [pow_succ, pow_two, this, inv_mul_cancel]

/-- The unit is unitary when `f` is self-adjoint and `w* = w²`. -/
theorem star_unit [StarRing A] (hf : star f = f) (hw : star w = w * w) :
    star (h.unit : A) = ↑h.unit⁻¹ := by
  rw [coe_unit, coe_unit_inv, star_add, hf, hw]

variable (R) [Algebra R A] [Invertible (3 : R)]

include R in
theorem eq_zero_of_mul_eq {y : A} (hy : w * y = y) : y = 0 := by
  have h1 := h.root_mul y
  have h2 : e * y = y := by rw [← hy, ← mul_assoc, h.ew]
  rw [mul_assoc, hy, hy, h2] at h1
  refine (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
  rw [← h1]; module

include R in
theorem eq_zero_of_eq_mul {y : A} (hy : y * w = y) : y = 0 := by
  have h1 := h.mul_root y
  have h2 : y * e = y := by rw [← hy, mul_assoc, h.we]
  rw [← mul_assoc, hy, hy, h2] at h1
  refine (isUnit_of_invertible (3 : R)).smul_eq_zero.mp ?_
  rw [← h1]; module

/-- The fixed elements are the block-diagonal ones whose first block commutes with `w`. -/
theorem mem_fixed_iff {x : A} : x ∈ fixed (conj R h.unit) ↔
    e * x * f = 0 ∧ f * x * e = 0 ∧ w * x * e = e * x * w := by
  rw [mem_fixed_conj, coe_unit]
  constructor
  · intro hx
    refine ⟨h.eq_zero_of_mul_eq R ?_, h.eq_zero_of_eq_mul R ?_, ?_⟩
    · have := congrArg (fun t => e * t * f) hx
      simp only [mul_add, add_mul, mul_assoc, h.wf, h.ff, mul_zero, zero_add] at this
      simp only [← mul_assoc, h.ew, h.ef, zero_mul, add_zero] at this
      rw [← mul_assoc, ← mul_assoc, h.we, this]
    · have := congrArg (fun t => f * t * e) hx
      simp only [mul_add, add_mul, mul_assoc, h.we, h.fe, mul_zero, add_zero] at this
      simp only [← mul_assoc, h.fw, h.ff, zero_mul, zero_add] at this
      rw [mul_assoc, h.ew, this]
    · have := congrArg (fun t => e * t * e) hx
      simp only [mul_add, add_mul, mul_assoc, h.we, h.fe, mul_zero, add_zero] at this
      simpa only [← mul_assoc, h.ew, h.ef, zero_mul, add_zero] using this
  · rintro ⟨h1, h2, h3⟩
    have hw : w * x = e * x * w := by
      rw [← h3, ← h.we, mul_assoc w e x]
      conv_lhs => rw [← mul_one (e * x), ← h.sum_eq, mul_add, h1, add_zero]
      simp only [← mul_assoc]
    have hw' : x * w = e * x * w := by
      conv_lhs => rw [← h.ew, ← mul_assoc, ← one_mul x, ← h.sum_eq, add_mul, add_mul, h2, add_zero,
        mul_assoc _ e w, h.ew]
    have hf : f * x = f * x * f := by
      conv_lhs => rw [← mul_one (f * x), ← h.sum_eq, mul_add, h2, zero_add]
    have hf' : x * f = f * x * f := by
      conv_lhs => rw [← one_mul x, ← h.sum_eq, add_mul, add_mul, h1, zero_add]
    rw [add_mul, mul_add, hw, hw', hf, ← hf']

/-- The complement: the second block vanishes, and the first block has no component that commutes
with `w`. The two blocks off the diagonal are arbitrary. -/
theorem mem_compl_iff {x : A} : x ∈ compl (conj R h.unit) ↔
    f * x * f = 0 ∧ e * x * e + w * x * (w * w) + w * w * x * w = 0 := by
  have key : conj R h.unit (conj R h.unit x) + conj R h.unit x + x =
      (e * x * e + w * x * (w * w) + w * w * x * w) + (3 : R) • (f * x * f) := by
    have hc : conj R h.unit x = w * x * (w * w) + w * x * f + (f * x * (w * w) + f * x * f) := by
      rw [conj_apply, coe_unit, coe_unit_inv, mul_add, add_mul, add_mul, add_mul]; abel
    have hcc : conj R h.unit (conj R h.unit x) =
        w * w * x * w + w * w * x * f + (f * x * w + f * x * f) := by
      have h5 : h.unit * h.unit = h.unit⁻¹ := by
        rw [eq_inv_iff_mul_eq_one, ← pow_two, ← pow_succ, h.unit_cube]
      have h6 : conj R h.unit (conj R h.unit x) =
          ↑(h.unit * h.unit) * x * ↑(h.unit * h.unit)⁻¹ := by
        simp only [conj_apply, mul_inv_rev, Units.val_mul, mul_assoc]
      rw [h6, h5, inv_inv, coe_unit, coe_unit_inv, mul_add, add_mul, add_mul, add_mul]; abel
    have h7 : w * w * x * f + w * x * f + e * x * f = 0 := by
      simpa only [← mul_assoc] using h.root_mul (x * f)
    have h8 := h.mul_root (f * x)
    calc conj R h.unit (conj R h.unit x) + conj R h.unit x + x
        = w * w * x * w + w * w * x * f + (f * x * w + f * x * f) +
          (w * x * (w * w) + w * x * f + (f * x * (w * w) + f * x * f)) +
          (e * x * e + e * x * f + (f * x * e + f * x * f)) := by rw [hcc, hc, ← h.decomp x]
      _ = (e * x * e + w * x * (w * w) + w * w * x * w) + (3 : R) • (f * x * f) +
          (w * w * x * f + w * x * f + e * x * f) + (f * x * (w * w) + f * x * w + f * x * e) := by
        module
      _ = _ := by rw [h7, h8, add_zero, add_zero]
  rw [mem_compl, key]
  constructor
  · intro hx
    have h1 := congrArg (fun t => f * t * f) hx
    have h2 : (3 : R) • (f * x * f) = 0 := by
      simp only [mul_add, add_mul, mul_assoc, h.ef, h.wf, h.ff, mul_zero, zero_add, zero_mul,
        mul_smul_comm, smul_mul_assoc] at h1
      simpa only [← mul_assoc, h.ff] using h1
    refine ⟨(isUnit_of_invertible (3 : R)).smul_eq_zero.mp h2, ?_⟩
    rwa [h2, add_zero] at hx
  · rintro ⟨h1, h2⟩
    rw [h1, h2, smul_zero, add_zero]

end Twistor

/-- **The projective space `Sp(2)/U(1)Sp(1)`.** Let `f` be self-adjoint and `w* = w²`. The skew
elements `x` with `f x f = 0` whose first block has no component that commutes with `w` carry a
nearly Kähler structure. It is strict as soon as there are a skew `p` in the first block, of this
kind, and a `q` with `p q f ≠ 0`; for `M₂(ℍ)` and `w = (-1 + √3 i)/2` one can take `p = j E₀₀` and
`q = E₀₁` (Butruille, §4). -/
theorem nearlyKahler_twistor [Algebra R A] [StarRing A] [Star R] [TrivialStar R] [StarModule R A]
    [Invertible (2 : R)] [Invertible (3 : R)] {e f w : A} (h : Twistor e f w)
    (hf : star f = f) (hw : star w = w * w) {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0) :
    ∃ hσ : ∀ x, skewConj R h.unit (h.star_unit hf hw)
        (skewConj R h.unit (h.star_unit hf hw) (skewConj R h.unit (h.star_unit hf hw) x)) = x,
      (∀ x : skew R A, x ∈ fixed (skewConj R h.unit (h.star_unit hf hw)) ↔
        e * x * f = 0 ∧ f * x * e = 0 ∧ w * x * e = e * x * w) ∧
      (∀ x : skew R A, x ∈ compl (skewConj R h.unit (h.star_unit hf hw)) ↔
        f * x * f = 0 ∧ e * x * e + w * x * (w * w) + w * w * x * w = 0) ∧
      IsLeviCivita ((traceForm R A τ).restrict _) (bracket hσ) (⅟(2 : R) • bracket hσ) ∧
      (∀ X, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X X = 0) ∧
      ((∃ p q, star p = -p ∧ e * p = p ∧ p * e = p ∧ p + w * p * (w * w) + w * w * p * w = 0 ∧
          p * q * f ≠ 0) →
        ∃ X Y, nabla (⅟(2 : R) • bracket hσ) (shiftCompl hσ) X Y ≠ 0) := by
  have h3 : ∀ x : A, ↑(h.unit ^ 3) * x = x * ↑(h.unit ^ 3) := fun x => by
    rw [h.unit_cube, Units.val_one, one_mul, mul_one]
  obtain ⟨h1, h2, h4⟩ := nearlyKahler_skewConj (h.star_unit hf hw) h3 hτ hs hn
  refine ⟨skewConj_cube _ h3, fun x => (mem_fixed_skewConj _).trans (h.mem_fixed_iff R),
    fun x => (mem_compl_skewConj _).trans (h.mem_compl_iff R), h1, h2, ?_⟩
  rintro ⟨p, q, hp, hep, hpe, hpw, hpq⟩
  have he : star e = e := by
    rw [eq_sub_of_add_eq h.sum_eq, star_sub, star_one, hf]
  have hpf : p * f = 0 := by rw [← hpe, mul_assoc, h.ef, mul_zero]
  have hfp : f * p = 0 := by rw [← hep, ← mul_assoc, h.fe, zero_mul]
  refine h4.mpr ⟨⟨p, hp⟩, ?_, ⟨_, sub_star_mem_skew (e * q * f)⟩, ?_, fun hf' => hpq ?_⟩
  · refine (mem_compl_skewConj _).trans (h.mem_compl_iff R) |>.mpr ⟨?_, ?_⟩
    · change f * p * f = 0
      rw [hfp, zero_mul]
    · change e * p * e + w * p * (w * w) + w * w * p * w = 0
      rw [hep, hpe, hpw]
  · refine (mem_compl_skewConj _).trans (h.mem_compl_iff R) |>.mpr ⟨?_, ?_⟩
    · change f * (e * q * f - star (e * q * f)) * f = 0
      simp only [star_mul, he, hf, mul_sub, sub_mul, mul_assoc, h.ef, mul_zero, sub_zero]
      rw [← mul_assoc, h.fe, zero_mul]
    · change e * (e * q * f - star (e * q * f)) * e + w * (e * q * f - star (e * q * f)) * (w * w) +
        w * w * (e * q * f - star (e * q * f)) * w = 0
      have h5 : ∀ y, e * (f * y) = 0 := fun y => by rw [← mul_assoc, h.ef, zero_mul]
      have h6 : ∀ y, w * (f * y) = 0 := fun y => by rw [← mul_assoc, h.wf, zero_mul]
      have h7 : ∀ y, f * (w * y) = 0 := fun y => by rw [← mul_assoc, h.fw, zero_mul]
      simp only [star_mul, he, hf, mul_sub, mul_assoc, h.fe, h.fw, h5, h6, h7, mul_zero, sub_zero,
        add_zero]
  · have := ((h.mem_fixed_iff R).mp hf').1
    change e * ⁅p, e * q * f - star (e * q * f)⁆ * f = 0 at this
    have h5 : ∀ y, e * (f * y) = 0 := fun y => by rw [← mul_assoc, h.ef, zero_mul]
    have h6 : ∀ y, p * (f * y) = 0 := fun y => by rw [← mul_assoc, hpf, zero_mul]
    have h8 : ∀ y, p * (e * y) = p * y := fun y => by rw [← mul_assoc, hpe]
    have h9 : ∀ y, e * (p * y) = p * y := fun y => by rw [← mul_assoc, hep]
    simpa only [Ring.lie_def, star_mul, he, hf, mul_sub, sub_mul, mul_assoc, hpf, h.ff, hfp, h5, h6,
      h8, h9, mul_zero, sub_zero] using this

end Twistor

end MathlibExt.ThreeSymmetric

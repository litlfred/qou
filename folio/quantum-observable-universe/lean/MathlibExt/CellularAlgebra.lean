import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.Module.Opposite
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Cellular algebras: the form on a cell module, and its simple head

Three results of A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*
(1999), Chapter 2, for an arbitrary cellular algebra in the sense of Graham and Lehrer.

* **Corollary 2.3** (`corollary_2_3`). The left-handed expansion, the two-sided ideals `A^λ` and
  `A^{>λ}`, and the products `c_{us} c_{tv}`.
* **Proposition 2.7** (`proposition_2_7`). The bilinear form on a cell module is symmetric and
  associative, and `x c_{uv} = ⟨x, c_u⟩ c_v`.
* **Proposition 2.9** (`proposition_2_9`, `proposition_2_9_field`). The quotient of the cell
  module by the radical of the form is absolutely irreducible when it is not zero, and the
  radical of the form is the Jacobson radical of the cell module.

## Ground ring

The source takes a domain in 2.3 and 2.7 and a field in 2.9. Here the ground ring `R` is any commutative
ring.

* 2.3 and 2.7 need no hypothesis.
* 2.9 is false as printed over a general ring: if `R` has an ideal `𝔞 ≠ 0, R`, then `𝔞 C` is a
  submodule of `C` that need not lie in the radical. What is true is one statement for each
  maximal ideal `𝔪` of `R`: put `rad_𝔪 C = {x | ⟨x, y⟩ ∈ 𝔪 for all y}` (`radMod`). If this is not
  all of `C`, then it is a maximal submodule, and `C / rad_𝔪 C` stays irreducible over every
  field that `R / 𝔪` maps to. If the values of the form generate the unit ideal, the Jacobson
  radical of `C` is `{x | ⟨x, y⟩ ∈ J(R) for all y}`, `J(R)` the Jacobson radical of `R`. For a
  field, `𝔪 = J(R) = 0` and this is the source's statement.

## The argument

By 2.7 (iii), a submodule that contains `x` contains `⟨x, y⟩ z` for all `y` and `z`
(`form_smul_mem`). All of 2.9 follows from this one line.

## Conventions

Modules are right modules, as in the source: a right `A`-module is a module over `Aᵐᵒᵖ`, and
`x · a` is `MulOpposite.op a • x`. The cell module `C^λ` is the free module of functions
`T λ → R`. The poset may be infinite; each `T λ` is finite.
-/

-- Ref: [mathas1999] 2.1, Corollary 2.3, (2.4), (2.6), Propositions 2.7 and 2.9 (pp. 9–11);
-- J. J. Graham and G. I. Lehrer, Cellular algebras, Invent. Math. 123 (1996).

open MulOpposite TensorProduct

namespace MathlibExt.CellularAlgebra

variable {R A Λ : Type*} [CommRing R] [Ring A] [Algebra R A] [PartialOrder Λ]
  {T : Λ → Type*}

/-- The linear map `c_{st} ↦ c_{ts}` attached to a basis indexed by pairs. -/
noncomputable def starOf (b : Module.Basis (Σ l, T l × T l) R A) : A →ₗ[R] A :=
  b.constr R fun x => b ⟨x.1, (x.2.2, x.2.1)⟩

/-- The span `A^{>λ}` of the basis elements above `λ`. -/
def aboveOf (b : Module.Basis (Σ l, T l × T l) R A) (l : Λ) : Submodule R A :=
  Submodule.span R {a | ∃ m, l < m ∧ ∃ u v : T m, a = b ⟨m, (u, v)⟩}

/-- **A cellular basis** (Mathas 2.1): a basis `c^λ_{st}`, with `λ` in a poset and `s`, `t` in a
finite set `T λ`, such that (i) the linear map `c_{st} ↦ c_{ts}` reverses products, and
(ii) `c_{st} a ≡ Σ_v r_v c_{sv}` modulo the span of the basis elements above `λ`, with
coefficients `r_v` that do not depend on `s`. -/
structure CellularBasis (R A : Type*) [CommRing R] [Ring A] [Algebra R A]
    {Λ : Type*} [PartialOrder Λ] (T : Λ → Type*) [∀ l, Fintype (T l)] where
  /-- the basis `c^λ_{st}` -/
  basis : Module.Basis (Σ l, T l × T l) R A
  star_mul : ∀ a b, starOf basis (a * b) = starOf basis b * starOf basis a
  mul_right : ∀ (l : Λ) (t : T l) (a : A), ∃ r : T l → R, ∀ s : T l,
    basis ⟨l, (s, t)⟩ * a - ∑ v, r v • basis ⟨l, (s, v)⟩ ∈ aboveOf basis l

variable [∀ l, Fintype (T l)]

namespace CellularBasis

variable (D : CellularBasis R A T) {l : Λ}

/-- `c^λ_{st}`. -/
noncomputable def c (s t : T l) : A := D.basis ⟨l, (s, t)⟩

/-- The anti-automorphism `*`. -/
noncomputable def star : A →ₗ[R] A := starOf D.basis

/-- `A^{>λ}`. -/
def above (l : Λ) : Submodule R A := aboveOf D.basis l

@[simp] theorem star_c (s t : T l) : D.star (D.c s t) = D.c t s := by
  simp [star, starOf, c]

theorem star_mul' (a b : A) : D.star (a * b) = D.star b * D.star a := D.star_mul a b

@[simp] theorem star_star (a : A) : D.star (D.star a) = a := by
  have : D.star ∘ₗ D.star = LinearMap.id := by
    refine D.basis.ext fun x => ?_
    obtain ⟨m, u, v⟩ := x
    exact (congrArg D.star (D.star_c u v)).trans (D.star_c v u)
  exact LinearMap.congr_fun this a

theorem c_mem_above {m : Λ} (h : l < m) (u v : T m) : D.c u v ∈ D.above l :=
  Submodule.subset_span ⟨m, h, u, v, rfl⟩

theorem above_mono {m : Λ} (h : l ≤ m) : D.above m ≤ D.above l := by
  refine Submodule.span_mono ?_
  rintro a ⟨k, hk, u, v, rfl⟩
  exact ⟨k, h.trans_lt hk, u, v, rfl⟩

theorem star_mem_above {a : A} (h : a ∈ D.above l) : D.star a ∈ D.above l := by
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨m, hm, u, v, rfl⟩ := h
    have := D.c_mem_above hm v u
    rwa [← D.star_c u v] at this
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h => rw [map_smul]; exact Submodule.smul_mem _ r h

/-- `A^{>λ}` is a right ideal (Mathas, Corollary 2.3 (ii)). -/
theorem above_mul_mem {a : A} (h : a ∈ D.above l) (b : A) : a * b ∈ D.above l := by
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨m, hm, u, v, rfl⟩ := h
    obtain ⟨r, hr⟩ := D.mul_right m v b
    have h1 := D.above_mono hm.le (hr u)
    have h2 : ∑ w, r w • D.basis ⟨m, (u, w)⟩ ∈ D.above l :=
      Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _ (D.c_mem_above hm u w)
    simpa using Submodule.add_mem _ h1 h2
  | zero => rw [zero_mul]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [add_mul]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h => rw [smul_mul_assoc]; exact Submodule.smul_mem _ r h

/-- `A^{>λ}` is a left ideal (Mathas, Corollary 2.3 (ii)). -/
theorem mul_above_mem {a : A} (h : a ∈ D.above l) (b : A) : b * a ∈ D.above l := by
  have := D.star_mem_above (D.above_mul_mem (D.star_mem_above h) (D.star b))
  rwa [D.star_mul', D.star_star, D.star_star] at this

/-! ### Coordinates of shape `λ` -/

/-- The coordinate of `a` at `c^λ_{st}`. -/
noncomputable def coord (s t : T l) : A →ₗ[R] R :=
  Finsupp.lapply ⟨l, (s, t)⟩ ∘ₗ D.basis.repr.toLinearMap

theorem coord_above (s t : T l) {a : A} (h : a ∈ D.above l) : D.coord s t a = 0 := by
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨m, hm, u, v, rfl⟩ := h
    have : (⟨m, (u, v)⟩ : Σ l, T l × T l) ≠ ⟨l, (s, t)⟩ := fun h =>
      hm.ne' (congrArg Sigma.fst h)
    simp [coord, Finsupp.single_eq_of_ne' this]
  | zero => rw [map_zero]
  | add _ _ _ _ h1 h2 => rw [map_add, h1, h2, add_zero]
  | smul r _ _ h => rw [map_smul, h, smul_zero]

theorem coord_sub {s t : T l} {a b : A} (h : a - b ∈ D.above l) :
    D.coord s t a = D.coord s t b := by
  have := D.coord_above s t h
  rwa [map_sub, sub_eq_zero] at this

variable [∀ l, DecidableEq (T l)]

theorem coord_c (s t u v : T l) : D.coord s t (D.c u v) = if u = s ∧ v = t then 1 else 0 := by
  rw [coord, c, LinearMap.comp_apply, LinearEquiv.coe_coe, Module.Basis.repr_self,
    Finsupp.lapply_apply]
  by_cases h : u = s ∧ v = t
  · obtain ⟨rfl, rfl⟩ := h
    rw [if_pos ⟨rfl, rfl⟩, Finsupp.single_eq_same]
  · rw [if_neg h, Finsupp.single_eq_of_ne']
    intro he
    have := eq_of_heq (Sigma.mk.inj he).2
    exact h ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

theorem coord_sum_row (s t u : T l) (r : T l → R) :
    D.coord s t (∑ v, r v • D.c u v) = if u = s then r t else 0 := by
  simp only [map_sum, map_smul, coord_c, smul_eq_mul]
  by_cases h : u = s <;> simp [h]

theorem coord_sum_col (s t v : T l) (r : T l → R) :
    D.coord s t (∑ u, r u • D.c u v) = if v = t then r s else 0 := by
  simp only [map_sum, map_smul, coord_c, smul_eq_mul]
  by_cases h : v = t <;> simp [h]

/-! ### The cell module -/

/-- The coefficient `r_v` of `c_{st} a ≡ Σ_v r_v c_{sv}`; it does not depend on `s`
(`mul_sub_mem`). -/
noncomputable def coeff (t : T l) (a : A) (v : T l) : R := D.coord t v (D.c t t * a)

theorem mul_sub_mem (s t : T l) (a : A) :
    D.c s t * a - ∑ v, D.coeff t a v • D.c s v ∈ D.above l := by
  obtain ⟨r, hr⟩ := D.mul_right l t a
  have : D.coeff t a = r := by
    funext v
    exact (D.coord_sub (hr t)).trans ((D.coord_sum_row t v t r).trans (if_pos rfl))
  rw [this]
  exact hr s

theorem coord_mul (s t u v : T l) (a : A) :
    D.coord s v (D.c u t * a) = if u = s then D.coeff t a v else 0 :=
  (D.coord_sub (D.mul_sub_mem u t a)).trans (D.coord_sum_row s v u _)

omit [∀ l, DecidableEq (T l)] in
theorem coeff_add (t : T l) (a b : A) (v : T l) :
    D.coeff t (a + b) v = D.coeff t a v + D.coeff t b v := by
  rw [coeff, mul_add, map_add]; rfl

omit [∀ l, DecidableEq (T l)] in
theorem coeff_smul (t : T l) (r : R) (a : A) (v : T l) :
    D.coeff t (r • a) v = r * D.coeff t a v := by
  rw [coeff, mul_smul_comm, map_smul]; rfl

omit [∀ l, DecidableEq (T l)] in
theorem coeff_zero (t v : T l) : D.coeff t 0 v = 0 := by
  rw [coeff, mul_zero, map_zero]

theorem coeff_one (t v : T l) : D.coeff t 1 v = if t = v then 1 else 0 := by
  rw [coeff, mul_one, coord_c]; simp

theorem coeff_mul (t : T l) (a b : A) (v : T l) :
    D.coeff t (a * b) v = ∑ u, D.coeff t a u * D.coeff u b v := by
  have h : D.c t t * (a * b) - (∑ u, D.coeff t a u • D.c t u) * b ∈ D.above l := by
    rw [← mul_assoc, ← sub_mul]
    exact D.above_mul_mem (D.mul_sub_mem t t a) b
  rw [coeff, D.coord_sub h, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [smul_mul_assoc, map_smul, coord_mul, if_pos rfl, smul_eq_mul]

/-- **The right cell module** `C^λ` (Mathas 2.4): the free `R`-module on `T λ`. -/
def Cell (_D : CellularBasis R A T) (l : Λ) : Type _ := T l → R

noncomputable instance : AddCommGroup (D.Cell l) := inferInstanceAs (AddCommGroup (T l → R))
noncomputable instance : Module R (D.Cell l) := inferInstanceAs (Module R (T l → R))

/-- The basis vector `c_t` of the cell module. -/
def e (t : T l) : D.Cell l := (Pi.single t 1 : T l → R)

theorem e_apply (t v : T l) : (D.e t : T l → R) v = if v = t then 1 else 0 := by
  simp [e, Pi.single_apply]

theorem eq_sum_e (x : D.Cell l) : x = ∑ t, (x : T l → R) t • D.e t := by
  funext v
  have : (∑ t, (x : T l → R) t • D.e t : D.Cell l) v
      = ∑ t, (x : T l → R) t * (D.e t : T l → R) v := by
    exact Finset.sum_apply v Finset.univ fun t => ((x : T l → R) t • D.e t : T l → R)
  rw [this]
  simp [e_apply]

/-- `c_t · a = Σ_v r_v c_v`, extended linearly. -/
noncomputable def act (x : D.Cell l) (a : A) : D.Cell l := fun v => ∑ t, (x : T l → R) t * D.coeff t a v

noncomputable instance : Module Aᵐᵒᵖ (D.Cell l) where
  smul a x := D.act x a.unop
  one_smul x := by
    funext v
    change ∑ t, (x : T l → R) t * D.coeff t 1 v = (x : T l → R) v
    simp [coeff_one]
  mul_smul a b x := by
    funext v
    change ∑ t, (x : T l → R) t * D.coeff t (b.unop * a.unop) v
      = ∑ u, (∑ t, (x : T l → R) t * D.coeff t b.unop u) * D.coeff u a.unop v
    simp only [coeff_mul, Finset.mul_sum, Finset.sum_mul, mul_assoc]
    exact Finset.sum_comm
  smul_zero a := by
    funext v
    change ∑ t, (0 : R) * D.coeff t a.unop v = 0
    simp
  smul_add a x y := by
    funext v
    change ∑ t, ((x : T l → R) t + (y : T l → R) t) * D.coeff t a.unop v
      = ∑ t, (x : T l → R) t * D.coeff t a.unop v + ∑ t, (y : T l → R) t * D.coeff t a.unop v
    simp only [add_mul, Finset.sum_add_distrib]
  add_smul a b x := by
    funext v
    change ∑ t, (x : T l → R) t * D.coeff t (a.unop + b.unop) v
      = ∑ t, (x : T l → R) t * D.coeff t a.unop v + ∑ t, (x : T l → R) t * D.coeff t b.unop v
    simp only [coeff_add, mul_add, Finset.sum_add_distrib]
  zero_smul x := by
    funext v
    change ∑ t, (x : T l → R) t * D.coeff t 0 v = 0
    simp [coeff_zero]

theorem op_smul_apply (a : A) (x : D.Cell l) (v : T l) :
    (op a • x : T l → R) v = ∑ t, (x : T l → R) t * D.coeff t a v := rfl

instance : IsScalarTower R Aᵐᵒᵖ (D.Cell l) where
  smul_assoc r a x := by
    funext v
    change ∑ t, (x : T l → R) t * D.coeff t (r • a.unop) v
      = r * ∑ t, (x : T l → R) t * D.coeff t a.unop v
    simp only [coeff_smul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun t _ => by ring

instance : SMulCommClass Aᵐᵒᵖ R (D.Cell l) := IsScalarTower.to_smulCommClass'

/-- `c_t · a = Σ_v r_v c_v` with the coefficients of the definition (Mathas 2.4). -/
theorem op_smul_e (a : A) (t : T l) : op a • D.e t = ∑ v, D.coeff t a v • D.e v := by
  rw [D.eq_sum_e (op a • D.e t)]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [op_smul_apply]
  simp [e_apply]

/-! ### The form -/

/-- The value `⟨c_s, c_t⟩`. -/
noncomputable def gram (s t : T l) : R := D.coeff s (D.c t t) t

/-- The two expansions of `c_{us} c_{tv}`, along its row and along its column. -/
theorem coeff_c_aux (s t u v a b : T l) :
    (if u = a then D.coeff s (D.c t v) b else 0)
      = if v = b then D.coeff t (D.c s u) a else 0 := by
  rw [← D.coord_mul a s u b]
  have h := D.star_mem_above (D.mul_sub_mem v t (D.c s u))
  rw [map_sub, D.star_mul', star_c, star_c, map_sum] at h
  simp only [map_smul, star_c] at h
  exact (D.coord_sub h).trans (D.coord_sum_col a b v _)

/-- `c_s · c_{tv} = ⟨c_s, c_t⟩ c_v`: the coefficients. -/
theorem coeff_c (s t v w : T l) : D.coeff s (D.c t v) w = if v = w then D.gram s t else 0 := by
  have h := D.coeff_c_aux s t t v t w
  rw [if_pos rfl] at h
  rw [h]
  have h2 := D.coeff_c_aux s t t t t t
  rw [if_pos rfl, if_pos rfl] at h2
  rw [gram, h2]

theorem gram_symm (s t : T l) : D.gram s t = D.gram t s := by
  have h := D.coeff_c_aux s t s t s t
  rwa [if_pos rfl, if_pos rfl, coeff_c, coeff_c, if_pos rfl, if_pos rfl] at h

/-- **The defining property of the form** (Mathas 2.6): `c_{us} c_{tv} ≡ ⟨c_s, c_t⟩ c_{uv}`
modulo `A^{>λ}`. -/
theorem c_mul_c (u s t v : T l) :
    D.c u s * D.c t v - D.gram s t • D.c u v ∈ D.above l := by
  have h := D.mul_sub_mem u s (D.c t v)
  simpa [coeff_c, ite_smul] using h

/-! ### Corollary 2.3 -/

/-- `A^λ`, the span of the basis elements `c^μ_{uv}` with `μ ≥ λ`. -/
def atLeast (l : Λ) : Submodule R A :=
  Submodule.span R {a | ∃ m, l ≤ m ∧ ∃ u v : T m, a = D.c u v}

omit [∀ l, DecidableEq (T l)] in
theorem above_le_atLeast (l : Λ) : D.above l ≤ D.atLeast l := by
  refine Submodule.span_mono ?_
  rintro a ⟨m, hm, u, v, rfl⟩
  exact ⟨m, hm.le, u, v, rfl⟩

omit [∀ l, DecidableEq (T l)] in
theorem star_mem_atLeast {a : A} (h : a ∈ D.atLeast l) : D.star a ∈ D.atLeast l := by
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨m, hm, u, v, rfl⟩ := h
    rw [star_c]
    exact Submodule.subset_span ⟨m, hm, v, u, rfl⟩
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h => rw [map_smul]; exact Submodule.smul_mem _ r h

theorem atLeast_mul_mem {a : A} (h : a ∈ D.atLeast l) (b : A) : a * b ∈ D.atLeast l := by
  induction h using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨m, hm, u, v, rfl⟩ := h
    have h1 : D.c u v * b - ∑ w, D.coeff v b w • D.c u w ∈ D.atLeast l :=
      Submodule.span_mono (R := R) (s := {a | ∃ k, m ≤ k ∧ ∃ u v : T k, a = D.c u v})
        (t := {a | ∃ k, l ≤ k ∧ ∃ u v : T k, a = D.c u v})
        (by rintro a ⟨k, hk, u, v, rfl⟩; exact ⟨k, hm.trans hk, u, v, rfl⟩)
        (D.above_le_atLeast m (D.mul_sub_mem u v b))
    have h2 : ∑ w, D.coeff v b w • D.c u w ∈ D.atLeast l :=
      Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _
        (Submodule.subset_span ⟨m, hm, u, w, rfl⟩)
    simpa using Submodule.add_mem _ h1 h2
  | zero => rw [zero_mul]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [add_mul]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h => rw [smul_mul_assoc]; exact Submodule.smul_mem _ r h

theorem mul_atLeast_mem {a : A} (h : a ∈ D.atLeast l) (b : A) : b * a ∈ D.atLeast l := by
  have := D.star_mem_atLeast (D.atLeast_mul_mem (D.star_mem_atLeast h) (D.star b))
  rwa [D.star_mul', D.star_star, D.star_star] at this

omit [∀ l, DecidableEq (T l)] in
/-- An element of `A^λ ∩ A^μ` lies in `A^{>μ}`, unless `μ ≥ λ`. -/
theorem mem_above_of_mem {m : Λ} (hlm : ¬ l ≤ m) {a : A} (h1 : a ∈ D.atLeast l)
    (h2 : a ∈ D.atLeast m) : a ∈ D.above m := by
  have hset : ∀ k, {a | ∃ m, k ≤ m ∧ ∃ u v : T m, a = D.c u v}
      = D.basis '' {x | k ≤ x.1} := by
    intro k
    ext a
    constructor
    · rintro ⟨m, hm, u, v, rfl⟩; exact ⟨⟨m, (u, v)⟩, hm, rfl⟩
    · rintro ⟨⟨m, u, v⟩, hm, rfl⟩; exact ⟨m, hm, u, v, rfl⟩
  rw [atLeast, hset, Module.Basis.mem_span_image] at h1 h2
  rw [← D.basis.linearCombination_repr a, Finsupp.linearCombination_apply]
  refine Submodule.sum_mem _ fun x hx => Submodule.smul_mem _ _ ?_
  obtain ⟨k, u, v⟩ := x
  have hk1 : l ≤ k := h1 hx
  have hk2 : m ≤ k := h2 hx
  exact D.c_mem_above (lt_of_le_of_ne hk2 (by rintro rfl; exact hlm hk1)) u v

/-- **Mathas (1999), Corollary 2.3.** In a cellular algebra over a commutative ring:

1. `a c_{st} ≡ Σ_u r_u c_{ut}` modulo `A^{>λ}`, with coefficients that do not depend on `t`;
2. `A^λ` and `A^{>λ}` are two-sided ideals;
3. if `x ∈ A^λ`, `a ∈ A^μ` and not `μ ≥ λ`, then `a x` and `x a` lie in `A^{>μ}`;
4. for `s`, `t` in `T λ` there is `r` with `c_{us} c_{tv} ≡ r c_{uv}` modulo `A^{>λ}` for all
   `u`, `v`.

Cited result: hecke-alg#corollary:2.3 -/
theorem corollary_2_3 (l : Λ) :
    (∀ (s : T l) (a : A), ∃ r : T l → R, ∀ t : T l,
      a * D.c s t - ∑ u, r u • D.c u t ∈ D.above l) ∧
    ((∀ x ∈ D.atLeast l, ∀ a, a * x ∈ D.atLeast l ∧ x * a ∈ D.atLeast l) ∧
      ∀ x ∈ D.above l, ∀ a, a * x ∈ D.above l ∧ x * a ∈ D.above l) ∧
    (∀ m : Λ, ¬ l ≤ m → ∀ x ∈ D.atLeast l, ∀ a ∈ D.atLeast m,
      a * x ∈ D.above m ∧ x * a ∈ D.above m) ∧
    ∀ s t : T l, ∃ r : R, ∀ u v : T l, D.c u s * D.c t v - r • D.c u v ∈ D.above l := by
  refine ⟨fun s a => ⟨D.coeff s (D.star a), fun t => ?_⟩,
    ⟨fun x hx a => ⟨D.mul_atLeast_mem hx a, D.atLeast_mul_mem hx a⟩,
      fun x hx a => ⟨D.mul_above_mem hx a, D.above_mul_mem hx a⟩⟩,
    fun m hm x hx a ha => ⟨D.mem_above_of_mem hm (D.mul_atLeast_mem hx a) (D.atLeast_mul_mem ha x),
      D.mem_above_of_mem hm (D.atLeast_mul_mem hx a) (D.mul_atLeast_mem ha x)⟩,
    fun s t => ⟨D.gram s t, fun u v => D.c_mul_c u s t v⟩⟩
  have h := D.star_mem_above (D.mul_sub_mem t s (D.star a))
  rw [map_sub, D.star_mul', star_c, star_star, map_sum] at h
  simpa only [map_smul, star_c] using h

/-! ### Proposition 2.7 -/

/-- The bilinear form `⟨ , ⟩` on the cell module. -/
noncomputable def form : D.Cell l →ₗ[R] D.Cell l →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => ∑ s, ∑ t, (x : T l → R) s * (y : T l → R) t * D.gram s t)
    (fun x x' y => by
      change ∑ s, ∑ t, ((x : T l → R) s + (x' : T l → R) s) * (y : T l → R) t * D.gram s t = _
      simp only [add_mul, Finset.sum_add_distrib])
    (fun r x y => by
      change ∑ s, ∑ t, (r * (x : T l → R) s) * (y : T l → R) t * D.gram s t = r * _
      simp only [Finset.mul_sum, mul_assoc])
    (fun x y y' => by
      change ∑ s, ∑ t, (x : T l → R) s * ((y : T l → R) t + (y' : T l → R) t) * D.gram s t = _
      simp only [mul_add, add_mul, Finset.sum_add_distrib])
    (fun r x y => by
      change ∑ s, ∑ t, (x : T l → R) s * (r * (y : T l → R) t) * D.gram s t = r * _
      simp only [Finset.mul_sum]
      exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ => by ring)

omit [∀ l, DecidableEq (T l)] in
theorem form_apply (x y : D.Cell l) :
    D.form x y = ∑ s, ∑ t, (x : T l → R) s * (y : T l → R) t * D.gram s t := rfl

theorem form_e (s t : T l) : D.form (D.e s) (D.e t) = D.gram s t := by
  simp [form_apply, e_apply]

theorem form_apply_e (x : D.Cell l) (t : T l) :
    D.form x (D.e t) = ∑ s, (x : T l → R) s * D.gram s t := by
  simp [form_apply, e_apply]

theorem form_symm (x y : D.Cell l) : D.form x y = D.form y x := by
  rw [form_apply, form_apply, Finset.sum_comm]
  refine Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun s _ => ?_
  rw [D.gram_symm s t, mul_comm ((x : T l → R) s)]

/-- `a* ` moves across the form, on basis vectors. -/
theorem gram_assoc (s t : T l) (a : A) :
    ∑ w, D.coeff s a w * D.gram w t = ∑ w, D.coeff t (D.star a) w * D.gram s w := by
  -- both sides are the coordinate of `c_{ss} a c_{tt}` at `c_{st}`
  have h1 : D.c s s * a * D.c t t - ∑ w, (D.coeff s a w * D.gram w t) • D.c s t
      ∈ D.above l := by
    have e1 := D.above_mul_mem (D.mul_sub_mem s s a) (D.c t t)
    have e2 : ∑ w, D.coeff s a w • (D.c s w * D.c t t - D.gram w t • D.c s t) ∈ D.above l :=
      Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _ (D.c_mul_c s w t t)
    have := Submodule.add_mem _ e1 e2
    simp only [sub_mul, Finset.sum_mul, smul_mul_assoc, smul_sub, Finset.sum_sub_distrib,
      smul_smul] at this
    simpa using this
  have h2 : D.c s s * a * D.c t t - ∑ w, (D.coeff t (D.star a) w * D.gram s w) • D.c s t
      ∈ D.above l := by
    have e0 := D.star_mem_above (D.mul_sub_mem t t (D.star a))
    rw [map_sub, D.star_mul', star_c, star_star, map_sum] at e0
    simp only [map_smul, star_c] at e0
    have e1 := D.mul_above_mem e0 (D.c s s)
    have e2 : ∑ w, D.coeff t (D.star a) w • (D.c s s * D.c w t - D.gram s w • D.c s t)
        ∈ D.above l :=
      Submodule.sum_mem _ fun w _ => Submodule.smul_mem _ _ (D.c_mul_c s s w t)
    have := Submodule.add_mem _ e1 e2
    simp only [mul_sub, Finset.mul_sum, mul_smul_comm, smul_sub, Finset.sum_sub_distrib,
      smul_smul, ← mul_assoc] at this
    simpa using this
  have h3 := (D.coord_sub (s := s) (t := t) h1).symm.trans (D.coord_sub h2)
  simpa [← Finset.sum_smul, coord_c] using h3

/-- **Mathas (1999), Proposition 2.7.** Let `x`, `y` be elements of the cell module `C^λ` of a
cellular algebra over a commutative ring. Then (i) `⟨x, y⟩ = ⟨y, x⟩`; (ii) `⟨x a, y⟩ = ⟨x, y a*⟩`
for all `a` in the algebra; (iii) `x c_{uv} = ⟨x, c_u⟩ c_v` for all `u`, `v` in `T λ`.
Cited result: hecke-alg#proposition:2.7 -/
theorem proposition_2_7 (x y : D.Cell l) :
    D.form x y = D.form y x ∧
    (∀ a : A, D.form (op a • x) y = D.form x (op (D.star a) • y)) ∧
    ∀ u v : T l, op (D.c u v) • x = D.form x (D.e u) • D.e v := by
  refine ⟨D.form_symm x y, fun a => ?_, fun u v => ?_⟩
  · have hx : D.form (op a • x) y
        = ∑ s, ∑ t, (x : T l → R) s * (y : T l → R) t * ∑ w, D.coeff s a w * D.gram w t := by
      simp only [form_apply, op_smul_apply, Finset.sum_mul, Finset.mul_sum]
      rw [Finset.sum_comm]
      rw [Finset.sum_congr rfl fun t _ => Finset.sum_comm]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ =>
        Finset.sum_congr rfl fun w _ => by ring
    have hy : D.form x (op (D.star a) • y)
        = ∑ s, ∑ t, (x : T l → R) s * (y : T l → R) t *
            ∑ w, D.coeff t (D.star a) w * D.gram s w := by
      simp only [form_apply, op_smul_apply, Finset.sum_mul, Finset.mul_sum]
      refine Finset.sum_congr rfl fun s _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun w _ => by ring
    rw [hx, hy]
    simp only [D.gram_assoc]
  · funext w
    change ∑ t, (x : T l → R) t * D.coeff t (D.c u v) w
      = D.form x (D.e u) * (D.e v : T l → R) w
    rw [form_apply_e, Finset.sum_mul]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [coeff_c, e_apply, mul_assoc]
    simp only [eq_comm]
    split_ifs <;> simp

/-! ### The radical and the simple head -/

/-- `{x ∈ C^λ | ⟨x, y⟩ ∈ 𝔞 for all y}`, a submodule of the cell module. For `𝔞 = 0` it is the
radical `rad C^λ` of Mathas 2.8. -/
def radMod (l : Λ) (𝔞 : Ideal R) : Submodule Aᵐᵒᵖ (D.Cell l) where
  carrier := {x | ∀ y, D.form x y ∈ 𝔞}
  add_mem' hx hy z := by rw [map_add, LinearMap.add_apply]; exact 𝔞.add_mem (hx z) (hy z)
  zero_mem' z := by rw [map_zero, LinearMap.zero_apply]; exact 𝔞.zero_mem
  smul_mem' a x hx z := by
    have := (D.proposition_2_7 x z).2.1 a.unop
    rw [op_unop] at this
    rw [this]; exact hx _

theorem mem_radMod {𝔞 : Ideal R} {x : D.Cell l} :
    x ∈ D.radMod l 𝔞 ↔ ∀ y, D.form x y ∈ 𝔞 := Iff.rfl

/-- The radical `rad C^λ = {x | ⟨x, y⟩ = 0 for all y}` (Mathas 2.8). -/
abbrev rad (l : Λ) : Submodule Aᵐᵒᵖ (D.Cell l) := D.radMod l ⊥

/-- The element `Σ_{s,t} y_s z_t c_{st}` of the algebra, which acts on the cell module as
`x ↦ ⟨x, y⟩ z`. -/
noncomputable def rankOne (y z : D.Cell l) : A :=
  ∑ s, ∑ t, ((y : T l → R) s * (z : T l → R) t) • D.c s t

theorem rankOne_smul (x y z : D.Cell l) : op (D.rankOne y z) • x = D.form x y • z := by
  have h1 : op (D.rankOne y z) • x
      = ∑ s, ∑ t, ((y : T l → R) s * (z : T l → R) t) • (D.form x (D.e s) • D.e t) := by
    simp only [rankOne, Finset.op_sum, op_smul, Finset.sum_smul, smul_assoc]
    exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ => by
      rw [(D.proposition_2_7 x x).2.2 s t]
  have h2 : D.form x y = ∑ s, (y : T l → R) s * D.form x (D.e s) := by
    conv_lhs => rw [D.eq_sum_e y]
    simp only [map_sum, map_smul, smul_eq_mul]
  rw [h1, h2, Finset.sum_smul]
  refine Finset.sum_congr rfl fun s _ => ?_
  conv_rhs => rw [D.eq_sum_e z]
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [smul_smul, smul_smul]
  congr 1
  ring

/-- **The one line behind 2.9**: a submodule that contains `x` contains `⟨x, y⟩ z`. -/
theorem form_smul_mem {N : Submodule Aᵐᵒᵖ (D.Cell l)} {x : D.Cell l} (hx : x ∈ N)
    (y z : D.Cell l) : D.form x y • z ∈ N := by
  rw [← rankOne_smul]; exact N.smul_mem _ hx

/-- A submodule that contains an `x` with some `⟨x, y⟩` a unit is the whole cell module. -/
theorem eq_top_of_isUnit {N : Submodule Aᵐᵒᵖ (D.Cell l)} {x y : D.Cell l} (hx : x ∈ N)
    (h : IsUnit (D.form x y)) : N = ⊤ := by
  obtain ⟨u, hu⟩ := h
  refine (Submodule.eq_top_iff' ).2 fun z => ?_
  have := D.form_smul_mem hx y ((↑u⁻¹ : R) • z)
  rwa [← hu, smul_smul, Units.mul_inv, one_smul] at this

theorem radMod_ne_top_iff {𝔞 : Ideal R} :
    D.radMod l 𝔞 ≠ ⊤ ↔ ∃ x y, D.form (l := l) x y ∉ 𝔞 := by
  rw [Ne, Submodule.eq_top_iff']
  simp only [mem_radMod, not_forall]

/-- For a maximal ideal `𝔪`, `rad_𝔪 C^λ` is a maximal submodule unless it is everything. -/
theorem isCoatom_radMod {𝔪 : Ideal R} (h𝔪 : 𝔪.IsMaximal) (h : D.radMod l 𝔪 ≠ ⊤) :
    IsCoatom (D.radMod l 𝔪) := by
  refine ⟨h, fun N hN => ?_⟩
  obtain ⟨x, hxN, hx⟩ := SetLike.exists_of_lt hN
  rw [mem_radMod] at hx
  push_neg at hx
  obtain ⟨y, hy⟩ := hx
  obtain ⟨r, hr⟩ := h𝔪.exists_inv hy
  obtain ⟨m, hm, hrm⟩ := hr
  refine (Submodule.eq_top_iff').2 fun z => ?_
  have h1 : (r * D.form x y) • z ∈ N := by
    have := D.form_smul_mem hxN y (r • z)
    rwa [smul_smul, mul_comm] at this
  have h2 : m • z ∈ N := hN.le fun w => by
    rw [map_smul, LinearMap.smul_apply, smul_eq_mul]
    exact 𝔪.mul_mem_right _ hm
  have := N.add_mem h1 h2
  rwa [← add_smul, hrm, one_smul] at this

/-- **The Jacobson radical of a cell module.** If the values of the form generate the unit ideal
of `R`, the intersection of the maximal submodules of `C^λ` is
`{x | ⟨x, y⟩ ∈ J(R) for all y}`. -/
theorem jacobson_eq_radMod
    (h : Ideal.span (Set.range fun p : D.Cell l × D.Cell l => D.form p.1 p.2) = ⊤) :
    Module.jacobson Aᵐᵒᵖ (D.Cell l) = D.radMod l (Ideal.jacobson ⊥) := by
  refine le_antisymm (fun x hx y => ?_) (le_sInf fun M hM => ?_)
  · rw [Ideal.jacobson, Submodule.mem_sInf]
    rintro 𝔪 ⟨-, h𝔪⟩
    have hne : D.radMod l 𝔪 ≠ ⊤ := by
      rw [radMod_ne_top_iff]
      by_contra hcon
      push_neg at hcon
      refine h𝔪.ne_top (top_le_iff.1 (h ▸ Ideal.span_le.2 ?_))
      rintro _ ⟨p, rfl⟩
      exact hcon p.1 p.2
    exact (sInf_le (D.isCoatom_radMod h𝔪 hne) : Module.jacobson _ _ ≤ _) hx y
  · by_contra hle
    -- `M + rad_J = C`, so the values of the form on `M` generate the unit ideal modulo `J(R)`
    have htop : M ⊔ D.radMod l (Ideal.jacobson ⊥) = ⊤ :=
      hM.2 _ (lt_of_le_of_ne le_sup_left fun he => hle (he ▸ le_sup_right))
    let I : Ideal R := Ideal.span {r | ∃ m ∈ M, ∃ y, D.form m y = r}
    have hI : I ⊔ Ideal.jacobson ⊥ = ⊤ := by
      refine top_le_iff.1 (h ▸ Ideal.span_le.2 ?_)
      rintro _ ⟨⟨x, y⟩, rfl⟩
      obtain ⟨m, hm, j, hj, rfl⟩ := Submodule.mem_sup.1 (htop ▸ Submodule.mem_top : x ∈ _)
      change D.form (m + j) y ∈ _
      rw [map_add, LinearMap.add_apply]
      exact Ideal.add_mem _ (Ideal.mem_sup_left (Ideal.subset_span ⟨m, hm, y, rfl⟩))
        (Ideal.mem_sup_right (hj y))
    have hIM : ∀ r ∈ I, ∀ z : D.Cell l, r • z ∈ M := by
      intro r hr
      induction hr using Submodule.span_induction with
      | mem _ hr => obtain ⟨m, hm, y, rfl⟩ := hr; exact D.form_smul_mem hm y
      | zero => intro z; rw [zero_smul]; exact M.zero_mem
      | add _ _ _ _ h1 h2 => intro z; rw [add_smul]; exact M.add_mem (h1 z) (h2 z)
      | smul a b _ hb => intro z; rw [smul_eq_mul, mul_comm, mul_smul]; exact hb _
    obtain ⟨i, hi, j, hj, hij⟩ :=
      Submodule.mem_sup.1 (hI ▸ Submodule.mem_top : (1 : R) ∈ _)
    have hu : IsUnit i := by
      have := Ideal.mem_jacobson_bot.1 hj (-1)
      rwa [show j * -1 + 1 = i by linear_combination -hij] at this
    obtain ⟨u, rfl⟩ := hu
    refine hM.1 ((Submodule.eq_top_iff').2 fun z => ?_)
    have := hIM _ hi ((↑u⁻¹ : R) • z)
    rwa [smul_smul, Units.mul_inv, one_smul] at this

/-! ### Absolute irreducibility -/

/-- An `R`-linear representation `M` of an algebra `B` **stays irreducible over `L`**, for a
commutative `R`-algebra `L`: `L ⊗ M` is not zero, and an `L`-submodule of `L ⊗ M` that is stable
under `B` is `0` or everything. If `R` is a field and this holds for every field `L` over `R`,
then `M` is absolutely irreducible. -/
def IrreducibleOver (R B M L : Type*) [CommRing R] [Ring B] [Algebra R B] [AddCommGroup M]
    [Module R M] [Module B M] [IsScalarTower R B M] [CommRing L] [Algebra R L] : Prop :=
  Nontrivial (TensorProduct R L M) ∧
    ∀ N : Submodule L (TensorProduct R L M),
      (∀ b : B, ∀ z ∈ N, (Algebra.lsmul R R M b).baseChange L z ∈ N) → N = ⊥ ∨ N = ⊤

/-- Modulo `𝔪`, the form has coordinates: vectors `h_t` with `x ≡ Σ_t ⟨x, c_t⟩ h_t`
modulo `rad_𝔪 C^λ`. -/
theorem exists_dual {𝔪 : Ideal R} (h𝔪 : 𝔪.IsMaximal) :
    ∃ h : T l → D.Cell l, ∀ x : D.Cell l, x - ∑ t, D.form x (D.e t) • h t ∈ D.radMod l 𝔪 := by
  letI : Field (R ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  let π := Ideal.Quotient.mk 𝔪
  let G : (T l → R ⧸ 𝔪) →ₗ[R ⧸ 𝔪] (T l → R ⧸ 𝔪) :=
    LinearMap.pi fun t => ∑ s, π (D.gram s t) • LinearMap.proj s
  have hG : ∀ z t, G z t = ∑ s, π (D.gram s t) * z s := fun z t => by
    simp [G, LinearMap.sum_apply]
  obtain ⟨P, hP⟩ := (LinearMap.ker G).liftQ G le_rfl |>.exists_leftInverse_of_injective
    (by rw [Submodule.ker_liftQ_eq_bot _ _ _ le_rfl])
  obtain ⟨S, hS⟩ := (LinearMap.ker G).mkQ.exists_rightInverse_of_surjective
    (Submodule.range_mkQ _)
  have hfix : ∀ z, G (S (P (G z))) = G z := by
    intro z
    have h1 : P (G z) = (LinearMap.ker G).mkQ z := by
      have := LinearMap.congr_fun hP ((LinearMap.ker G).mkQ z)
      simpa using this
    have h2 : (LinearMap.ker G).mkQ (S (P (G z))) = (LinearMap.ker G).mkQ z := by
      have := LinearMap.congr_fun hS (P (G z))
      rw [LinearMap.comp_apply, LinearMap.id_apply] at this
      rw [this, h1]
    have h3 := (Submodule.Quotient.eq _).1 h2
    rwa [LinearMap.mem_ker, map_sub, sub_eq_zero] at h3
  -- lift the entries of `S ∘ P` to `R`
  choose h' hh using fun (t w : T l) =>
    Ideal.Quotient.mk_surjective (I := 𝔪) (S (P (Pi.single t 1)) w)
  let h : T l → D.Cell l := h'
  refine ⟨h, fun x => ?_⟩
  -- it is enough to test against the basis vectors
  have key : ∀ t, D.form (x - ∑ u, D.form x (D.e u) • h u : D.Cell l) (D.e t) ∈ 𝔪 := by
    intro t
    have hx : ∀ y : D.Cell l, π (D.form y (D.e t)) = G (fun s => π ((y : T l → R) s)) t := by
      intro y
      rw [form_apply_e, hG, map_sum]
      exact Finset.sum_congr rfl fun s _ => by rw [map_mul, mul_comm]
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    change π _ = 0
    rw [map_sub, LinearMap.sub_apply, map_sub, sub_eq_zero, hx x, ← hfix]
    rw [hx]
    refine congrFun (congrArg G ?_) t
    funext w
    have e1 : G (fun s => π ((x : T l → R) s))
        = ∑ u, π (D.form x (D.e u)) • (Pi.single u 1 : T l → R ⧸ 𝔪) := by
      funext v
      have := form_apply_e D x v
      rw [Finset.sum_apply]
      simp only [Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
        Finset.sum_ite_eq, Finset.mem_univ, if_true]
      rw [this, hG, map_sum]
      exact Finset.sum_congr rfl fun s _ => by rw [map_mul, mul_comm]
    have e2 : ((∑ u, D.form x (D.e u) • h u : D.Cell l) : T l → R) w
        = ∑ u, D.form x (D.e u) * h' u w :=
      Finset.sum_apply w Finset.univ fun u => (D.form x (D.e u) • h u : T l → R)
    rw [e1, map_sum, map_sum, Finset.sum_apply]
    change _ = π (((∑ u, D.form x (D.e u) • h u : D.Cell l) : T l → R) w)
    rw [e2, map_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [map_smul, map_smul, Pi.smul_apply, smul_eq_mul, map_mul, hh]
  intro y
  rw [D.eq_sum_e y, map_sum]
  refine 𝔪.sum_mem fun t _ => ?_
  rw [map_smul, smul_eq_mul]
  exact 𝔪.mul_mem_left _ (key t)

/-- **`C^λ / rad_𝔪 C^λ` stays irreducible over every field that `R / 𝔪` maps to.** -/
theorem irreducibleOver_head {𝔪 : Ideal R} (h𝔪 : 𝔪.IsMaximal) (hne : D.radMod l 𝔪 ≠ ⊤)
    (L : Type*) [CommRing L] [Algebra R L] (hL : IsField L)
    (h0 : ∀ r ∈ 𝔪, algebraMap R L r = 0) :
    IrreducibleOver R Aᵐᵒᵖ (D.Cell l ⧸ D.radMod l 𝔪) L := by
  have hinv : ∀ r : L, r ≠ 0 → ∃ s, r * s = 1 := fun r hr => hL.mul_inv_cancel hr
  haveI : Nontrivial L := hL.nontrivial
  -- the functional `⟨·, y⟩` on the head, with values in `L`
  let f (y : D.Cell l) : (D.Cell l ⧸ D.radMod l 𝔪) →ₗ[R] L :=
    ((D.radMod l 𝔪).restrictScalars R).liftQ
      ((Algebra.linearMap R L) ∘ₗ (D.form.flip y)) (fun x hx => by
        rw [LinearMap.mem_ker]; exact h0 _ (hx y))
  have hf : ∀ x y, f y (Submodule.Quotient.mk x) = algebraMap R L (D.form x y) :=
    fun _ _ => rfl
  let F (y : D.Cell l) : TensorProduct R L (D.Cell l ⧸ D.radMod l 𝔪) →ₗ[L] L :=
    (Algebra.TensorProduct.lmul'' R (S := L)).toLinearMap ∘ₗ (f y).baseChange L
  have hF : ∀ (y : D.Cell l) (r : L) (x : D.Cell l),
      F y (r ⊗ₜ[R] Submodule.Quotient.mk x) = r * algebraMap R L (D.form x y) :=
    fun _ _ _ => rfl
  have hmove : ∀ (r : L) (a : R) (v : D.Cell l ⧸ D.radMod l 𝔪),
      r ⊗ₜ[R] (a • v) = (r * algebraMap R L a) • ((1 : L) ⊗ₜ[R] v) := by
    intro r a v
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one, ← TensorProduct.smul_tmul,
      Algebra.smul_def, mul_comm]
  -- the element `rankOne y w` acts on `L ⊗ C / rad` as `z ↦ F y z • (1 ⊗ w)`
  have hact : ∀ (y w : D.Cell l) (z : TensorProduct R L (D.Cell l ⧸ D.radMod l 𝔪)),
      (Algebra.lsmul R R (D.Cell l ⧸ D.radMod l 𝔪) (op (D.rankOne y w))).baseChange L z
        = F y z • ((1 : L) ⊗ₜ[R] Submodule.Quotient.mk w) := by
    intro y w z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add z₁ z₂ h1 h2 => rw [map_add, h1, h2, map_add, add_smul]
    | tmul r v =>
      obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ v
      have hx : op (D.rankOne y w) • (Submodule.Quotient.mk x : D.Cell l ⧸ D.radMod l 𝔪)
          = D.form x y • Submodule.Quotient.mk w := by
        rw [← Submodule.Quotient.mk_smul, rankOne_smul]; rfl
      rw [LinearMap.baseChange_tmul, hF, ← hmove, ← hx]
      rfl
  obtain ⟨h, hh⟩ := D.exists_dual (l := l) h𝔪
  have hid : ∀ z : TensorProduct R L (D.Cell l ⧸ D.radMod l 𝔪),
      z = ∑ t, F (D.e t) z • ((1 : L) ⊗ₜ[R] Submodule.Quotient.mk (h t)) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add z₁ z₂ h1 h2 =>
      simp only [map_add, add_smul, Finset.sum_add_distrib]
      rw [← h1, ← h2]
    | tmul r v =>
      obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ v
      have hx : (Submodule.Quotient.mk x : D.Cell l ⧸ D.radMod l 𝔪)
          = ∑ t, D.form x (D.e t) • Submodule.Quotient.mk (h t) := by
        rw [(Submodule.Quotient.eq _).2 (hh x)]
        exact map_sum ((D.radMod l 𝔪).mkQ.restrictScalars R) _ _
      conv_lhs => rw [hx]
      rw [TensorProduct.tmul_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [hF, hmove]
  have hne0 : ∀ r : R, r ∉ 𝔪 → algebraMap R L r ≠ 0 := by
    intro r hr h1
    obtain ⟨s, m, hm, hsm⟩ := h𝔪.exists_inv hr
    have := congrArg (algebraMap R L) hsm
    rw [map_add, map_mul, h1, h0 m hm, mul_zero, zero_add, map_one] at this
    exact zero_ne_one this
  refine ⟨?_, fun N hN => ?_⟩
  · obtain ⟨x, y, hxy⟩ := D.radMod_ne_top_iff.1 hne
    refine ⟨⟨(1 : L) ⊗ₜ[R] Submodule.Quotient.mk x, 0, fun h1 => hne0 _ hxy ?_⟩⟩
    have := congrArg (F y) h1
    rwa [hF, one_mul, map_zero] at this
  · by_cases hbot : N = ⊥
    · exact Or.inl hbot
    refine Or.inr ((Submodule.eq_top_iff').2 fun w => ?_)
    obtain ⟨z, hz, hz0⟩ := N.ne_bot_iff.1 hbot
    obtain ⟨t, ht⟩ : ∃ t, F (D.e t) z ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      exact hz0 (by rw [hid z]; simp [hcon])
    obtain ⟨r, hr⟩ := hinv _ ht
    have hone : ∀ v : D.Cell l, (1 : L) ⊗ₜ[R] Submodule.Quotient.mk v ∈ N := by
      intro v
      have := N.smul_mem r (hN (op (D.rankOne (D.e t) v)) z hz)
      rwa [hact, smul_smul, mul_comm r, hr, one_smul] at this
    rw [hid w]
    exact N.sum_mem fun u _ => N.smul_mem _ (hone _)

/-- **Mathas (1999), Proposition 2.9, over a commutative ring.** Let `C^λ` be a cell module of a
cellular algebra over a commutative ring `R`.

1. Let `𝔪` be a maximal ideal with `rad_𝔪 C^λ = {x | ⟨x, y⟩ ∈ 𝔪 for all y}` not all of `C^λ`.
   Then the right module `C^λ / rad_𝔪 C^λ` is irreducible, and it stays irreducible over every
   field `L` that `R / 𝔪` maps to.
2. If the values of the form generate the unit ideal, the Jacobson radical of `C^λ` is
   `{x | ⟨x, y⟩ ∈ J(R) for all y}`. -/
theorem proposition_2_9 (l : Λ) :
    (∀ 𝔪 : Ideal R, 𝔪.IsMaximal → D.radMod l 𝔪 ≠ ⊤ →
      IsSimpleModule Aᵐᵒᵖ (D.Cell l ⧸ D.radMod l 𝔪) ∧
      ∀ (L : Type*) [CommRing L] [Algebra R L], IsField L → (∀ r ∈ 𝔪, algebraMap R L r = 0) →
        IrreducibleOver R Aᵐᵒᵖ (D.Cell l ⧸ D.radMod l 𝔪) L) ∧
    (Ideal.span (Set.range fun p : D.Cell l × D.Cell l => D.form p.1 p.2) = ⊤ →
      Module.jacobson Aᵐᵒᵖ (D.Cell l) = D.radMod l (Ideal.jacobson ⊥)) :=
  ⟨fun _ h𝔪 hne => ⟨isSimpleModule_iff_isCoatom.2 (D.isCoatom_radMod h𝔪 hne),
    fun L _ _ hL h0 => D.irreducibleOver_head h𝔪 hne L hL h0⟩, D.jacobson_eq_radMod⟩

/-- **Mathas (1999), Proposition 2.9.** Suppose that `R` is a field and that
`D^λ = C^λ / rad C^λ` is not zero. Then (i) the right `A`-module `D^λ` is absolutely irreducible:
it is irreducible, and `L ⊗ D^λ` is irreducible for every field `L` over `R`; (ii) the Jacobson
radical of `C^λ` is `rad C^λ`.
Cited result: hecke-alg#proposition:2.9 -/
theorem proposition_2_9_field (hR : IsField R) (l : Λ)
    (hne : Nontrivial (D.Cell l ⧸ D.rad l)) :
    (IsSimpleModule Aᵐᵒᵖ (D.Cell l ⧸ D.rad l) ∧
      ∀ (L : Type*) [CommRing L] [Algebra R L], IsField L →
        IrreducibleOver R Aᵐᵒᵖ (D.Cell l ⧸ D.rad l) L) ∧
    Module.jacobson Aᵐᵒᵖ (D.Cell l) = D.rad l := by
  have hmax : (⊥ : Ideal R).IsMaximal := by
    letI := hR.toField
    exact Ideal.bot_isMaximal
  have hne' : D.radMod l ⊥ ≠ ⊤ := by
    intro htop
    haveI := Submodule.Quotient.subsingleton_iff.2 htop
    exact not_subsingleton _ this
  refine ⟨⟨isSimpleModule_iff_isCoatom.2 (D.isCoatom_radMod hmax hne'),
    fun L _ _ hL => D.irreducibleOver_head hmax hne' L hL fun r hr => ?_⟩, ?_⟩
  · rw [(Submodule.mem_bot R).1 hr, map_zero]
  · obtain ⟨x, y, hxy⟩ := D.radMod_ne_top_iff.1 hne'
    have hJ : Ideal.jacobson (⊥ : Ideal R) = ⊥ :=
      le_antisymm (sInf_le ⟨le_rfl, hmax⟩) bot_le
    rw [D.jacobson_eq_radMod, hJ]
    by_contra hcon
    have := hmax.eq_of_le hcon bot_le
    refine hxy ?_
    rw [this]
    exact Ideal.subset_span ⟨(x, y), rfl⟩

end CellularBasis

end MathlibExt.CellularAlgebra

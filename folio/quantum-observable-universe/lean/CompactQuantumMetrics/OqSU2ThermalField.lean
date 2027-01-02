import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import CompactQuantumMetrics.HaarMomentKernel
import QOU.Core.ThermalReflectionPositivity

/-!
# CompactQuantumMetrics.OqSU2ThermalField: a field on the thermal circle with a set of sites

The Haar state of `O_q(SU(2))` is reflection positive on the Reeb thermal circle
(`QOU.Core.ThermalReflectionPositivity`).  This file adds space: a set `Z` of sites with weights
`ν ≥ 0`.  The field of an observable `a` at a site is determined by its connected functions, which are
the thermal functions `h(φ_{u₁}(a₁) ⋯ φ_{u_n}(a_n))` of the quantum group at that one site.

**The construction.**  Let `B` be an algebra with a functional `μ` and a star, and a basis that is
orthogonal for `μ(x* y)`.  On the polynomial ring of the basis the operator of `b` is
`b + Γ(b) + μ(b ·) + μ(b)`: create `b`, multiply one element that is present by `b`, absorb one, or do
nothing (`field`).  The correlation function of a word is the constant term after its operators have
acted on `1` (`corr`).

* `corr_cons`: moments from connected parts, a sum over set partitions with products in word order.
* `corr_cyclic`: a twisted trace identity for `μ` gives the same identity for `corr`.
* `corr_append`: words with products zero are independent.
* `corr_nonneg`: `corr` is positive on squares, because the monomials are orthogonal with weights
  `∏ m_i! d_i^{m_i}`.  The factorials multiply; nothing is divided.

`thermal_field` is the statement for `O_q(SU(2))` with the Haar state, over an ordered commutative
ring in which every `q^n − 1`, `n > 0`, is a unit.

The moment formula and its positivity are known for von Neumann algebras, where the construction is
called Poissonization (Chen and Junge, arXiv:2303.14580: Lemma 3.5 for functionals, Section 3.5 for
weights, Theorem 1.1).

-- Ref: [chen-junge2023] Lemma 3.5, Section 3.5, Theorem 1.1
-/

set_option autoImplicit false

namespace CompactQuantumMetrics.OqSU2ThermalField

open MvPolynomial

section Core

variable {K B ι : Type*} [CommRing K] [NonUnitalRing B] [Module K B] [IsScalarTower K B B]
  [SMulCommClass K B B] (e : Module.Basis ι K B) (μ : B →ₗ[K] K)

/-- The linear polynomial of an element: creation of that element. -/
noncomputable def cr : B →ₗ[K] MvPolynomial ι K := e.constr K X

@[simp] theorem cr_basis (i : ι) : cr e (e i) = X i := e.constr_basis K _ i

/-- The linear polynomial of an element, plus the value of `μ`. -/
noncomputable def crv : B →ₗ[K] MvPolynomial ι K := cr e + Algebra.linearMap K _ ∘ₗ μ

theorem crv_apply (b : B) : crv e μ b = cr e b + C (μ b) := rfl

/-- The derivation `x ↦ b x + μ(b x)` on generators. -/
noncomputable def dl (b : B) : Derivation K (MvPolynomial ι K) (MvPolynomial ι K) :=
  mkDerivation K fun i => crv e μ (b * e i)

/-- The derivation `x ↦ x c + μ(x c)` on generators. -/
noncomputable def dr (c : B) : Derivation K (MvPolynomial ι K) (MvPolynomial ι K) :=
  mkDerivation K fun i => crv e μ (e i * c)

theorem dl_cr (b x : B) : dl e μ b (cr e x) = crv e μ (b * x) := by
  have : (dl e μ b).toLinearMap ∘ₗ cr e = crv e μ ∘ₗ LinearMap.mulLeft K b :=
    e.ext fun i => by simp [dl]
  exact LinearMap.congr_fun this x

theorem dr_cr (c x : B) : dr e μ c (cr e x) = crv e μ (x * c) := by
  have : (dr e μ c).toLinearMap ∘ₗ cr e = crv e μ ∘ₗ LinearMap.mulRight K c :=
    e.ext fun i => by simp [dr]
  exact LinearMap.congr_fun this x

theorem dl_crv (b x : B) : dl e μ b (crv e μ x) = crv e μ (b * x) := by
  rw [crv_apply, map_add, dl_cr, derivation_C, add_zero]

theorem dr_crv (c x : B) : dr e μ c (crv e μ x) = crv e μ (x * c) := by
  rw [crv_apply, map_add, dr_cr, derivation_C, add_zero]

/-- The field operator of `b`: create `b`, multiply a present element by `b`, absorb one, or do
nothing with weight `μ b`. -/
noncomputable def field (b : B) (x : MvPolynomial ι K) : MvPolynomial ι K :=
  crv e μ b * x + dl e μ b x

/-- The vector of a word. -/
noncomputable def vec : List B → MvPolynomial ι K
  | [] => 1
  | b :: v => field e μ b (vec v)

/-- The correlation function of a word. -/
noncomputable def corr (v : List B) : K := constantCoeff (vec e μ v)

/-- All ways to split a word in two subwords. -/
def splits {α : Type*} : List α → List (List α × List α)
  | [] => [([], [])]
  | c :: v => (splits v).map (fun p => (p.1, c :: p.2)) ++ (splits v).map (fun p => (c :: p.1, p.2))

theorem length_splits {α : Type*} (v : List α) : ∀ p ∈ splits v, p.2.length ≤ v.length := by
  induction v with
  | nil => simp [splits]
  | cons c v ih =>
    intro p hp
    simp only [splits, List.mem_append, List.mem_map] at hp
    rcases hp with ⟨r, hr, rfl⟩ | ⟨r, hr, rfl⟩
    · simpa using ih r hr
    · exact (ih r hr).trans (by simp)

theorem field_add (b : B) (x y : MvPolynomial ι K) :
    field e μ b (x + y) = field e μ b x + field e μ b y := by
  simp only [field, mul_add, map_add]; ring

theorem field_smul (b : B) (r : K) (x : MvPolynomial ι K) :
    field e μ b (r • x) = r • field e μ b x := by
  rw [field, field, mul_smul_comm, Derivation.map_smul, smul_add]

theorem field_sum (b : B) (F : List (K × List B)) :
    field e μ b (F.map fun p => p.1 • vec e μ p.2).sum =
      (F.map fun p => p.1 • vec e μ (b :: p.2)).sum := by
  induction F with
  | nil => simp [field]
  | cons p F ih => simp only [List.map_cons, List.sum_cons, field_add, field_smul, ih, vec]

/-- The absorbing part of a field operator. -/
noncomputable def ab (a : B) : Derivation K (MvPolynomial ι K) (MvPolynomial ι K) :=
  mkDerivation K fun i => C (μ (a * e i))

theorem ab_zero : ab e μ 0 = 0 := derivation_ext fun i => by simp [ab]

theorem ab_cr (a x : B) : ab e μ a (cr e x) = C (μ (a * x)) := by
  have : (ab e μ a).toLinearMap ∘ₗ cr e =
      Algebra.linearMap K _ ∘ₗ μ ∘ₗ LinearMap.mulLeft K a :=
    e.ext fun i => by simp [ab, algebraMap_eq]
  exact LinearMap.congr_fun this x

theorem ab_crv (a x : B) : ab e μ a (crv e μ x) = C (μ (a * x)) := by
  rw [crv_apply, map_add, ab_cr, derivation_C, add_zero]

theorem ab_field (a c : B) (x : MvPolynomial ι K) :
    ab e μ a (field e μ c x) =
      field e μ c (ab e μ a x) + ab e μ (a * c) x + C (μ (a * c)) * x := by
  have h : ⁅ab e μ a, dl e μ c⁆ = ab e μ (a * c) := by
    refine derivation_ext fun i => ?_
    rw [Derivation.commutator_apply]
    simp only [dl, ab, mkDerivation_X, derivation_C, sub_zero]
    exact (ab_crv e μ a _).trans (by rw [mul_assoc])
  have h1 := congrArg (fun D => D x) h
  simp only [Derivation.commutator_apply] at h1
  simp only [field, map_add, Derivation.leibniz, smul_eq_mul, ab_crv]
  linear_combination h1

/-- Absorption in a word: one subword is absorbed, in its order. -/
theorem ab_vec (v : List B) (a : B) :
    ab e μ a (vec e μ v) + C (μ a) * vec e μ v =
      ((splits v).map fun p => μ (p.1.foldl (· * ·) a) • vec e μ p.2).sum := by
  induction v generalizing a with
  | nil => simp [vec, splits, smul_eq_C_mul]
  | cons c v ih =>
    have h1 := ih a
    have h2 := ih (a * c)
    have h3 := congrArg (field e μ c) h1
    have h4 := field_sum e μ c ((splits v).map fun p => (μ (p.1.foldl (· * ·) a), p.2))
    simp only [List.map_map, Function.comp_def] at h4
    rw [h4, field_add, ← smul_eq_C_mul, field_smul] at h3
    simp only [splits, List.map_append, List.map_map, List.sum_append, Function.comp_def,
      List.foldl_cons]
    rw [← h3, ← h2]
    simp only [vec, ab_field, smul_eq_C_mul]
    ring

theorem constantCoeff_cr (b : B) : constantCoeff (cr e b) = 0 := by
  have : (constantCoeff (R := K) (σ := ι)).toAddMonoidHom.comp (cr e).toAddMonoidHom = 0 := by
    have h : (aeval (R := K) (fun _ : ι => (0 : K))).toLinearMap ∘ₗ cr e = 0 :=
      e.ext fun i => by simp
    ext x
    have := LinearMap.congr_fun h x
    simpa [aeval_zero', constantCoeff_eq] using this
  exact DFunLike.congr_fun this b

theorem constantCoeff_derivation (f g : ι → MvPolynomial ι K)
    (h : ∀ i, constantCoeff (f i) = constantCoeff (g i)) (x : MvPolynomial ι K) :
    constantCoeff (mkDerivation K f x) = constantCoeff (mkDerivation K g x) := by
  induction x using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp only [map_add, hp, hq]
  | mul_X p i hp =>
    simp only [Derivation.leibniz, mkDerivation_X, smul_eq_mul, map_add, map_mul, h, hp]

/-- **Moments from connected parts**: the first insertion is joined with one subword. -/
theorem corr_cons (b : B) (v : List B) :
    corr e μ (b :: v) =
      ((splits v).map fun p => μ (p.1.foldl (· * ·) b) * corr e μ p.2).sum := by
  have h := congrArg constantCoeff (ab_vec e μ v b)
  have h1 : constantCoeff (dl e μ b (vec e μ v)) = constantCoeff (ab e μ b (vec e μ v)) :=
    constantCoeff_derivation _ _ (fun i => by simp [crv_apply, constantCoeff_cr]) _
  have h2 : ∀ F : List (K × List B), constantCoeff (F.map fun p => p.1 • vec e μ p.2).sum =
      (F.map fun p => p.1 * corr e μ p.2).sum := by
    intro F
    induction F with
    | nil => simp
    | cons p F ih =>
      rw [List.map_cons, List.map_cons, List.sum_cons, List.sum_cons, map_add, ih, smul_eq_C_mul,
        map_mul, constantCoeff_C, corr]
  have h3 := h2 ((splits v).map fun p => (μ (p.1.foldl (· * ·) b), p.2))
  simp only [List.map_map, Function.comp_def] at h3
  rw [h3] at h
  rw [← h]
  simp only [corr, vec, field, map_add, map_mul, h1, crv_apply, constantCoeff_cr, constantCoeff_C]
  ring

theorem corr_nil : corr e μ ([] : List B) = 1 := by simp [corr, vec]

/-! ### Cyclicity -/

/-- Right insertion. -/
noncomputable def fieldR (c : B) (x : MvPolynomial ι K) : MvPolynomial ι K :=
  crv e μ c * x + dr e μ c x

theorem field_fieldR (b c : B) (x : MvPolynomial ι K) :
    field e μ b (fieldR e μ c x) = fieldR e μ c (field e μ b x) := by
  have h : ⁅dl e μ b, dr e μ c⁆ = 0 := by
    refine derivation_ext fun i => ?_
    rw [Derivation.commutator_apply]
    have h1 : dr e μ c (X i) = crv e μ (e i * c) := mkDerivation_X _ _ _
    have h2 : dl e μ b (X i) = crv e μ (b * e i) := mkDerivation_X _ _ _
    rw [h1, h2, dl_crv, dr_crv, mul_assoc, sub_self, Derivation.zero_apply]
  have h1 := congrArg (fun D => D x) h
  simp only [Derivation.commutator_apply, Derivation.zero_apply] at h1
  simp only [field, fieldR, map_add, Derivation.leibniz, smul_eq_mul, dl_crv, dr_crv]
  linear_combination h1

theorem vec_append_singleton (v : List B) (c : B) :
    vec e μ (v ++ [c]) = fieldR e μ c (vec e μ v) := by
  induction v with
  | nil => simp [vec, field, fieldR]
  | cons b v ih => simp only [List.cons_append, vec, ih, field_fieldR]

/-- **Cyclicity**: if `μ (b x) = μ (x c)` for all `x` and `μ b = μ c`, the first insertion `b` can be
moved to the end as `c`. -/
theorem corr_cyclic {b c : B} (h : ∀ x, μ (b * x) = μ (x * c)) (h0 : μ b = μ c) (v : List B) :
    corr e μ (b :: v) = corr e μ (v ++ [c]) := by
  have h1 : constantCoeff (dl e μ b (vec e μ v)) = constantCoeff (dr e μ c (vec e μ v)) :=
    constantCoeff_derivation _ _ (fun i => by simp [crv_apply, constantCoeff_cr, h]) _
  rw [corr, corr, vec_append_singleton]
  simp only [vec, field, fieldR, map_add, map_mul, h1, crv_apply, constantCoeff_cr,
    constantCoeff_C, h0]

/-! ### Independence -/

theorem dl_vec_eq_zero {b : B} {w : List B} (h : ∀ c ∈ w, b * c = 0 ∧ c * b = 0) :
    dl e μ b (vec e μ w) = 0 := by
  induction w with
  | nil => simp [vec]
  | cons c w ih =>
    have hc := h c List.mem_cons_self
    have hw := ih fun x hx => h x (List.mem_cons_of_mem _ hx)
    have hb : ⁅dl e μ b, dl e μ c⁆ = 0 := by
      refine derivation_ext fun i => ?_
      rw [Derivation.commutator_apply]
      have h1 : ∀ a, dl e μ a (X i) = crv e μ (a * e i) := fun a => mkDerivation_X _ _ _
      rw [h1, h1, dl_crv, dl_crv, ← mul_assoc, ← mul_assoc, hc.1, hc.2, sub_self,
        Derivation.zero_apply]
    have h1 := congrArg (fun D => D (vec e μ w)) hb
    simp only [Derivation.commutator_apply, Derivation.zero_apply, hw, map_zero, sub_zero] at h1
    simp only [vec, field, map_add, Derivation.leibniz, smul_eq_mul, dl_crv, hc.1, map_zero, hw, h1]
    ring

/-- **Independence**: words whose letters have product zero in both orders are independent. -/
theorem corr_append {v w : List B} (h : ∀ b ∈ v, ∀ c ∈ w, b * c = 0 ∧ c * b = 0) :
    corr e μ (v ++ w) = corr e μ v * corr e μ w := by
  have : vec e μ (v ++ w) = vec e μ v * vec e μ w := by
    induction v with
    | nil => simp [vec]
    | cons b v ih =>
      have h1 := dl_vec_eq_zero e μ (h b List.mem_cons_self)
      simp only [List.cons_append, vec, ih fun x hx => h x (List.mem_cons_of_mem _ hx), field,
        Derivation.leibniz, smul_eq_mul, h1]
      ring
  rw [corr, this, map_mul, corr, corr]

/-! ### Positivity -/

variable (s : B →ₗ[K] B) (d : ι → K)

/-- The weight of a monomial. -/
noncomputable def wt (m : ι →₀ ℕ) : K := m.prod fun i n => (n.factorial : K) * d i ^ n

/-- The form on polynomials in which the monomials are orthogonal. -/
noncomputable def form : MvPolynomial ι K →ₗ[K] MvPolynomial ι K →ₗ[K] K :=
  (basisMonomials ι K).constr K fun m => wt d m • lcoeff K m

theorem form_monomial (m : ι →₀ ℕ) (y : MvPolynomial ι K) :
    form d (monomial m 1) y = wt d m * y.coeff m := by
  have := (basisMonomials ι K).constr_basis K (fun m => wt d m • lcoeff K m) m
  rw [coe_basisMonomials] at this
  rw [form, this]; rfl

theorem form_one (y : MvPolynomial ι K) : form d 1 y = constantCoeff y := by
  have := form_monomial d 0 y
  simpa [wt, constantCoeff_eq] using this

theorem wt_add_single [DecidableEq ι] (m : ι →₀ ℕ) (i : ι) :
    wt d (m + Finsupp.single i 1) = wt d m * ((m i + 1 : ℕ) * d i) := by
  have h1 := Finsupp.mul_prod_erase' m i (fun i n => (n.factorial : K) * d i ^ n) (by simp)
  have h2 := Finsupp.mul_prod_erase' (m + Finsupp.single i 1) i
    (fun i n => (n.factorial : K) * d i ^ n) (by simp)
  have h3 : (m + Finsupp.single i 1).erase i = m.erase i := by
    ext j; by_cases h : j = i <;> simp [h]
  rw [wt, wt, ← h1, ← h2, h3]
  simp only [Finsupp.add_apply, Finsupp.single_eq_same, Nat.factorial_succ, Nat.cast_mul, pow_succ]
  ring

theorem form_X_mul [DecidableEq ι] (i : ι) (x y : MvPolynomial ι K) :
    form d (X i * x) y = form d x (d i • pderiv i y) := by
  induction x using MvPolynomial.induction_on' with
  | add p q hp hq => simp only [mul_add, map_add, LinearMap.add_apply, hp, hq]
  | monomial m a =>
    have h1 : X i * monomial m a = a • monomial (m + Finsupp.single i 1) (1 : K) := by
      rw [X, monomial_mul_monomial, one_mul, smul_monomial, smul_eq_mul, mul_one, add_comm]
    have h2 : monomial m a = a • monomial m (1 : K) := by
      rw [smul_monomial, smul_eq_mul, mul_one]
    rw [h1, h2]
    simp only [map_smul, LinearMap.smul_apply, form_monomial, wt_add_single, smul_eq_mul]
    rw [coeff_pderiv]
    push_cast; ring

variable (hs : ∀ a b, s (a * b) = s b * s a) (hss : ∀ a, s (s a) = a) (hμ : ∀ a, μ (s a) = μ a)
  (ho : ∀ i j, μ (s (e i) * e j) = Finsupp.single i (d i) j)

include ho in
/-- Creation is adjoint to absorption. -/
theorem form_cr_mul [DecidableEq ι] (c : B) (x y : MvPolynomial ι K) :
    form d (cr e c * x) y = form d x (ab e μ (s c) y) := by
  have h : ∀ i, ab e μ (s (e i)) = d i • pderiv i := by
    intro i
    refine derivation_ext fun j => ?_
    have : ab e μ (s (e i)) (X j) = C (μ (s (e i) * e j)) := mkDerivation_X _ _ _
    rw [this, ho, Derivation.smul_apply, pderiv_X, Finsupp.single_apply, Pi.single_apply]
    by_cases hij : i = j
    · subst hij; simp [smul_eq_C_mul]
    · simp [hij, Ne.symm hij]
  have hadd : ∀ a b : B, ab e μ (a + b) = ab e μ a + ab e μ b := fun a b =>
    derivation_ext fun j => by simp [ab, add_mul]
  have hsm : ∀ (r : K) (a : B), ab e μ (r • a) = r • ab e μ a := fun r a =>
    derivation_ext fun j => by simp [ab, smul_mul_assoc, smul_eq_C_mul]
  have hc : c ∈ Submodule.span K (Set.range e) := e.mem_span c
  induction hc using Submodule.span_induction with
  | mem a ha => obtain ⟨i, rfl⟩ := ha; rw [cr_basis, form_X_mul, h, Derivation.smul_apply]
  | zero => simp [ab_zero]
  | add a b _ _ ha hb => simp only [map_add, add_mul, LinearMap.add_apply, ha, hb, hadd,
      Derivation.add_apply]
  | smul r a _ ha => simp only [map_smul, smul_mul_assoc, LinearMap.smul_apply, ha, hsm,
      Derivation.smul_apply]

/-- Multiplication of the present elements by `c`. -/
noncomputable def ga (c : B) : Derivation K (MvPolynomial ι K) (MvPolynomial ι K) :=
  mkDerivation K fun i => cr e (c * e i)

theorem ga_cr (c x : B) : ga e c (cr e x) = cr e (c * x) := by
  have : (ga e c).toLinearMap ∘ₗ cr e = cr e ∘ₗ LinearMap.mulLeft K c :=
    e.ext fun i => by simp [ga]
  exact LinearMap.congr_fun this x

theorem dl_eq (c : B) : dl e μ c = ga e c + ab e μ c :=
  derivation_ext fun i => by simp [dl, ga, ab, crv_apply]

include hs ho in
/-- Multiplication by `c` is adjoint to multiplication by its star. -/
theorem form_ga [DecidableEq ι] (hss : ∀ a, s (s a) = a) (c : B) (x y : MvPolynomial ι K) :
    form d (ga e c x) y = form d x (ga e (s c) y) := by
  have hone : ∀ (a : K) (y : MvPolynomial ι K),
      form d (ga e c (C a)) y = form d (C a) (ga e (s c) y) := by
    intro a y
    have h0 : constantCoeff (ga e (s c) y) = 0 := by
      have := constantCoeff_derivation (K := K) (fun i => cr e (s c * e i)) (fun _ => 0)
        (fun i => by simp [constantCoeff_cr]) y
      have hz : mkDerivation K (fun _ : ι => (0 : MvPolynomial ι K)) = 0 :=
        derivation_ext fun i => by simp
      rw [hz] at this
      simpa [ga] using this
    have h1 : (C a : MvPolynomial ι K) = a • 1 := by rw [smul_eq_C_mul, mul_one]
    rw [derivation_C, h1, map_smul, LinearMap.smul_apply, form_one, h0]; simp
  induction x using MvPolynomial.induction_on generalizing y with
  | C a => exact hone a y
  | add p q hp hq => simp only [map_add, LinearMap.add_apply, hp, hq]
  | mul_X p i hp =>
    have h : ⁅ab e μ (s (e i)), ga e (s c)⁆ = ab e μ (s (c * e i)) := by
      refine derivation_ext fun j => ?_
      have h1 : ∀ a, ab e μ a (X j) = C (μ (a * e j)) := fun a => mkDerivation_X _ _ _
      have h2 : ga e (s c) (X j) = cr e (s c * e j) := mkDerivation_X _ _ _
      rw [Derivation.commutator_apply, h1, h1, h2, ab_cr, derivation_C, sub_zero, hs, mul_assoc]
    have h1 := congrArg (fun D : Derivation K (MvPolynomial ι K) (MvPolynomial ι K) => D y) h
    simp only [Derivation.commutator_apply] at h1
    have h2 : ga e c (X i) = cr e (c * e i) := mkDerivation_X _ _ _
    have h3 : ga e c (p * X i) = cr e (c * e i) * p + cr e (e i) * ga e c p := by
      rw [Derivation.leibniz, h2, cr_basis, smul_eq_mul, smul_eq_mul]; ring
    have h4 : p * X i = cr e (e i) * p := by rw [cr_basis, mul_comm]
    rw [h3, h4, map_add, LinearMap.add_apply, form_cr_mul e μ s d ho, form_cr_mul e μ s d ho,
      form_cr_mul e μ s d ho, hp, ← map_add, ← h1]
    congr 1; ring

theorem form_comm [DecidableEq ι] (x y : MvPolynomial ι K) : form d x y = form d y x := by
  have : form d = (form d).flip := by
    refine (basisMonomials ι K).ext fun m => (basisMonomials ι K).ext fun n => ?_
    simp only [coe_basisMonomials, LinearMap.flip_apply, form_monomial, coeff_monomial]
    by_cases h : m = n
    · subst h; rfl
    · simp [h, Ne.symm h]
  exact LinearMap.congr_fun (LinearMap.congr_fun this x) y

include hs hss hμ ho in
/-- **The field operator of `b` is adjoint to that of its star.** -/
theorem form_field [DecidableEq ι] (b : B) (x y : MvPolynomial ι K) :
    form d (field e μ b x) y = form d x (field e μ (s b) y) := by
  have h1 := form_cr_mul e μ s d ho b x y
  have h2 := form_cr_mul e μ s d ho (s b) y x
  rw [hss, form_comm d, form_comm d y] at h2
  have h3 := form_ga e μ s d hs ho hss b x y
  have h4 : ∀ z : MvPolynomial ι K, C (μ b) * z = μ b • z := fun z => (smul_eq_C_mul _ _).symm
  simp only [field, crv_apply, dl_eq, Derivation.add_apply, add_mul, map_add, LinearMap.add_apply,
    hμ, h4, map_smul, LinearMap.smul_apply, h1, h2, h3]
  ring

include hs hss hμ ho in
/-- The correlation function of a reflected word followed by a word is a value of the form. -/
theorem corr_star_append [DecidableEq ι] (w v : List B) :
    corr e μ ((w.map s).reverse ++ v) = form d (vec e μ w) (vec e μ v) := by
  induction w generalizing v with
  | nil => simp [corr, vec, form_one]
  | cons b w ih =>
    have : ((b :: w).map s).reverse ++ v = (w.map s).reverse ++ (s b :: v) := by simp
    rw [this, ih]
    simp only [vec]
    rw [form_field e μ s d hs hss hμ ho]

theorem form_self_nonneg [LinearOrder K] [IsStrictOrderedRing K] [DecidableEq ι]
    (hd : ∀ i, 0 ≤ d i) (x : MvPolynomial ι K) : 0 ≤ form d x x := by
  have h : ∀ y : MvPolynomial ι K, form d y x =
      ∑ m ∈ y.support, y.coeff m * (wt d m * x.coeff m) := by
    intro y
    conv_lhs => rw [y.as_sum]
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun m _ => ?_
    have h2 : monomial m (y.coeff m) = y.coeff m • monomial m (1 : K) := by
      rw [smul_monomial, smul_eq_mul, mul_one]
    rw [h2, map_smul, LinearMap.smul_apply, form_monomial, smul_eq_mul]
  rw [h]
  refine Finset.sum_nonneg fun m _ => ?_
  have hw : 0 ≤ wt d m :=
    Finset.prod_nonneg fun i _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (hd i) _)
  calc 0 ≤ wt d m * (x.coeff m * x.coeff m) := mul_nonneg hw (mul_self_nonneg _)
    _ = _ := by ring

include hs hss hμ ho in
/-- **Positivity of the correlation functions.** -/
theorem corr_nonneg [LinearOrder K] [IsStrictOrderedRing K] [DecidableEq ι] (hd : ∀ i, 0 ≤ d i)
    (F : List (K × List B)) :
    0 ≤ (F.map fun p => (F.map fun p' =>
      p.1 * p'.1 * corr e μ ((p.2.map s).reverse ++ p'.2)).sum).sum := by
  have h : (F.map fun p => (F.map fun p' =>
      p.1 * p'.1 * corr e μ ((p.2.map s).reverse ++ p'.2)).sum).sum =
      form d (F.map fun p => p.1 • vec e μ p.2).sum (F.map fun p => p.1 • vec e μ p.2).sum := by
    have h1 : ∀ (x : MvPolynomial ι K) (G : List (K × List B)),
        form d x (G.map fun p => p.1 • vec e μ p.2).sum =
          (G.map fun p => p.1 * form d x (vec e μ p.2)).sum := by
      intro x G
      induction G with
      | nil => simp
      | cons p G ih => simp only [List.map_cons, List.sum_cons, map_add, ih, map_smul, smul_eq_mul]
    have h2 : ∀ (y : MvPolynomial ι K) (G : List (K × List B)),
        form d (G.map fun p => p.1 • vec e μ p.2).sum y =
          (G.map fun p => p.1 * form d (vec e μ p.2) y).sum := by
      intro y G
      rw [form_comm d, h1]; simp only [form_comm d y]
    rw [h2]
    simp only [h1, corr_star_append e μ s d hs hss hμ ho, ← List.sum_map_mul_left, mul_assoc]
  rw [h]
  exact form_self_nonneg d hd _

/-- Invariance under a linear map that respects products and `μ`. -/
theorem corr_map (φ : B →ₗ[K] B) (hφ : ∀ a b, φ (a * b) = φ a * φ b) (h : ∀ a, μ (φ a) = μ a)
    (v : List B) : corr e μ (v.map φ) = corr e μ v := by
  have hsp : ∀ v : List B, splits (v.map φ) =
      (splits v).map fun p => (p.1.map φ, p.2.map φ) := by
    intro v
    induction v with
    | nil => rfl
    | cons c v ih => simp [splits, ih, Function.comp_def]
  have hf : ∀ (l : List B) (a : B), (l.map φ).foldl (· * ·) (φ a) = φ (l.foldl (· * ·) a) := by
    intro l
    induction l with
    | nil => intro a; rfl
    | cons c l ih => intro a; rw [List.map_cons, List.foldl_cons, ← hφ, ih, List.foldl_cons]
  have : ∀ n, ∀ v : List B, v.length ≤ n → corr e μ (v.map φ) = corr e μ v := by
    intro n
    induction n with
    | zero => intro v hv; rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hv)]; rfl
    | succ n ih =>
      intro v hv
      cases v with
      | nil => rfl
      | cons b v =>
        rw [List.map_cons, corr_cons, corr_cons, hsp, List.map_map]
        refine congrArg List.sum (List.map_congr_left fun p hp => ?_)
        simp only [Function.comp_apply, hf, h]
        rw [ih p.2 ((length_splits v p hp).trans (Nat.le_of_succ_le_succ hv))]
  exact this _ v le_rfl

end Core

/-! ## The field of the quantum group -/

section Thermal

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance
open QOU.Core.ThermalReflectionPositivity

variable {K : Type*} [CommRing K] (q : Kˣ) {Z : Type*}

instance : IsScalarTower K (Z →₀ OqSU2 K q) (Z →₀ OqSU2 K q) :=
  ⟨fun r f g => Finsupp.ext fun z => by simp [smul_mul_assoc]⟩

instance : SMulCommClass K (Z →₀ OqSU2 K q) (Z →₀ OqSU2 K q) :=
  ⟨fun r f g => Finsupp.ext fun z => by simp [mul_smul_comm]⟩

/-- An observable smeared over the sites and put at the point `u` of the thermal circle. -/
noncomputable def letter (p : Kˣ × (Z →₀ OqSU2 K q)) : Z →₀ OqSU2 K q :=
  Finsupp.mapRange.linearMap (torusScaleAlgHom q p.1 1).toLinearMap p.2

@[simp] theorem letter_apply (p : Kˣ × (Z →₀ OqSU2 K q)) (z : Z) :
    letter q p z = (reebFlow q).flow p.1 (p.2 z) := rfl

/-- The Haar state summed over the sites with weights `ν`. -/
noncomputable def total (ν : Z → K) : (Z →₀ OqSU2 K q) →ₗ[K] K :=
  Finsupp.lsum K fun z => ν z • haarState q

theorem total_apply (ν : Z → K) (f : Z →₀ OqSU2 K q) (t : Finset Z) (h : f.support ⊆ t) :
    total q ν f = ∑ z ∈ t, ν z * haarState q (f z) := by
  rw [total, Finsupp.lsum_apply, Finsupp.sum_of_support_subset f h _ (by simp)]
  rfl

theorem total_congr (ν : Z → K) {f g : Z →₀ OqSU2 K q}
    (h : ∀ z, haarState q (f z) = haarState q (g z)) : total q ν f = total q ν g := by
  have h1 : ∀ k : Z →₀ OqSU2 K q, total q ν k =
      k.sum fun z a => ν z * haarState q a := fun k => rfl
  have h2 : ∀ k : Z →₀ OqSU2 K q, total q ν k =
      (k.mapRange (haarState q) (map_zero _)).sum fun z a => ν z * a := fun k => by
    rw [Finsupp.sum_mapRange_index (by simp), h1]
  rw [h2, h2, show f.mapRange (haarState q) (map_zero _) = g.mapRange (haarState q) (map_zero _)
    from Finsupp.ext h]

/-- The star at each site. -/
noncomputable def siteStar : (Z →₀ OqSU2 K q) →ₗ[K] (Z →₀ OqSU2 K q) :=
  Finsupp.mapRange.linearMap (compactStar q)

@[simp] theorem siteStar_apply (f : Z →₀ OqSU2 K q) (z : Z) :
    siteStar q f z = compactStar q (f z) := rfl

/-- The reflection of a word of smeared insertions. -/
noncomputable def reflect (l : List (Kˣ × (Z →₀ OqSU2 K q))) : List (Kˣ × (Z →₀ OqSU2 K q)) :=
  (l.map fun p => (p.1⁻¹, siteStar q p.2)).reverse

/-- The word seen at the site `z`. -/
def atSite (z : Z) (l : List (Kˣ × (Z →₀ OqSU2 K q))) : List (Kˣ × OqSU2 K q) :=
  l.map fun p => (p.1, p.2 z)

theorem foldl_letter (l : List (Kˣ × (Z →₀ OqSU2 K q))) (f : Z →₀ OqSU2 K q) (z : Z) :
    (l.map (letter q)).foldl (· * ·) f z = f z * (reebFlow q).word (atSite q z l) := by
  induction l generalizing f with
  | nil => simp [atSite, ReflectedFlow.word]
  | cons p l ih =>
    rw [List.map_cons, List.foldl_cons, ih, Finsupp.mul_apply, letter_apply, mul_assoc]
    simp [atSite, ReflectedFlow.word]

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

/-- The Peter–Weyl basis at every site. -/
noncomputable def siteBasis : Module.Basis (Σ _ : Z, SpinIdx) K (Z →₀ OqSU2 K q) :=
  Finsupp.basis fun _ => spinBasis q hq

/-- **The Schwinger functions of the thermal field** with site weights `ν`. -/
noncomputable def schwinger (ν : Z → K) (l : List (Kˣ × (Z →₀ OqSU2 K q))) : K :=
  corr (siteBasis q hq) (total q ν) (l.map (letter q))

theorem siteStar_mul (f g : Z →₀ OqSU2 K q) :
    siteStar q (f * g) = siteStar q g * siteStar q f :=
  Finsupp.ext fun z => by simp [compactStar_mul]

theorem siteStar_siteStar (f : Z →₀ OqSU2 K q) : siteStar q (siteStar q f) = f :=
  Finsupp.ext fun z => compactStar_involutive q (f z)

include hq in
theorem haarState_star (x : OqSU2 K q) : haarState q (compactStar q x) = haarState q x := by
  have h := haarState_star_mul_comm q hq x 1
  rwa [mul_one, compactStar_one, one_mul] at h

include hq in
theorem total_siteStar (ν : Z → K) (f : Z →₀ OqSU2 K q) :
    total q ν (siteStar q f) = total q ν f :=
  total_congr q ν fun z => haarState_star q hq (f z)

theorem total_single (ν : Z → K) (z : Z) (a : OqSU2 K q) :
    total q ν (Finsupp.single z a) = ν z * haarState q a := by
  rw [total, Finsupp.lsum_single]; rfl

theorem single_mul_single_of_ne {z y : Z} (h : z ≠ y) (a b : OqSU2 K q) :
    Finsupp.single z a * Finsupp.single y b = 0 := by
  refine Finsupp.ext fun w => ?_
  rw [Finsupp.mul_apply, Finsupp.zero_apply]
  by_cases h1 : w = z
  · rw [Finsupp.single_eq_of_ne (fun h2 => h (h1.symm.trans h2)), mul_zero]
  · rw [Finsupp.single_eq_of_ne h1, zero_mul]

theorem siteBasis_orthogonal [DecidableEq Z] (ν : Z → K) (i j : Σ _ : Z, SpinIdx) :
    total q ν (siteStar q (siteBasis q hq i) * siteBasis q hq j) =
      Finsupp.single i (ν i.1 * sqLength q i.2) j := by
  obtain ⟨z, I⟩ := i
  obtain ⟨y, J⟩ := j
  have hb : ∀ (z : Z) (I : SpinIdx), siteBasis q hq ⟨z, I⟩ = Finsupp.single z (spinBasis q hq I) :=
    fun z I => by rw [siteBasis, Finsupp.coe_basis]
  rw [hb, hb, show siteStar q (Finsupp.single z (spinBasis q hq I)) =
    Finsupp.single z (compactStar q (spinBasis q hq I)) from
      Finsupp.mapRange_single (hf := map_zero (compactStar q)),
    Finsupp.single_apply]
  by_cases hzy : z = y
  · subst hzy
    rw [← Finsupp.single_mul, total_single, haarState_star_spinBasis]
    by_cases hIJ : I = J
    · subst hIJ; simp
    · simp [hIJ]
  · have h0 := single_mul_single_of_ne q hzy (compactStar q (spinBasis q hq I)) (spinBasis q hq J)
    rw [h0, map_zero, ite_eq_right fun h => hzy (congrArg Sigma.fst h)]

theorem letter_reflect (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    (reflect q l).map (letter q) = ((l.map (letter q)).map (siteStar q)).reverse := by
  rw [reflect, List.map_reverse, List.map_map, List.map_map]
  refine congrArg List.reverse (List.map_congr_left fun p _ => Finsupp.ext fun z => ?_)
  exact ((reebFlow q).refl_flow p.1 (p.2 z)).symm

/-- Words split before or after the letters are formed. -/
theorem splits_map {α β : Type*} (φ : α → β) (v : List α) :
    splits (v.map φ) = (splits v).map fun p => (p.1.map φ, p.2.map φ) := by
  induction v with
  | nil => rfl
  | cons c v ih => simp [splits, ih, Function.comp_def]

/-- The connected function of a non-empty word: the thermal function of the quantum group at one
site, summed over the sites. -/
noncomputable def connected (ν : Z → K) (p : Kˣ × (Z →₀ OqSU2 K q))
    (l : List (Kˣ × (Z →₀ OqSU2 K q))) : K :=
  ∑ z ∈ p.2.support, ν z * haarState q ((reebFlow q).word (atSite q z (p :: l)))

theorem connected_eq (ν : Z → K) (p : Kˣ × (Z →₀ OqSU2 K q)) (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    total q ν ((l.map (letter q)).foldl (· * ·) (letter q p)) = connected q ν p l := by
  have h : ∀ z, ((l.map (letter q)).foldl (· * ·) (letter q p)) z =
      (reebFlow q).word (atSite q z (p :: l)) := fun z => by
    rw [foldl_letter, letter_apply]; simp [atSite, ReflectedFlow.word]
  rw [total_apply q ν _ p.2.support, connected]
  · exact Finset.sum_congr rfl fun z _ => by rw [h]
  · intro z hz
    rw [Finsupp.mem_support_iff] at hz ⊢
    intro h0
    exact hz (by rw [foldl_letter, letter_apply, h0, map_zero, zero_mul])

theorem isUnit_qSqNum_of (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (k : ℕ) :
    IsUnit (qSqNum q k) := by
  have h : qSqNum q k * ((q : K) ^ 2 - 1) = (q : K) ^ (2 * (k + 1)) - 1 := by
    simp only [qSqNum, pow_mul]
    exact geom_sum_mul _ _
  exact isUnit_of_mul_isUnit_left (h ▸ hq _ (by positivity))

theorem schwinger_cyclic (ν : Z → K) (u : Kˣ) (f : Z →₀ OqSU2 K q) (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    schwinger q hq ν ((u, f) :: l) = schwinger q hq ν (l ++ [(q⁻¹ ^ 2 * u, f)]) := by
  have h : ∀ z, (reebFlow q).flow (q⁻¹ ^ 2 * u) (f z) =
      modularAut q ((reebFlow q).flow u (f z)) := fun z => (reebFlow q).flow_mul _ _ _
  have hm := haarState_modular q (isUnit_qSqNum_of q hq)
  rw [schwinger, schwinger, List.map_cons, List.map_append]
  refine corr_cyclic _ _ (fun x => total_congr q ν fun z => ?_) (total_congr q ν fun z => ?_) _
  · rw [Finsupp.mul_apply, Finsupp.mul_apply, letter_apply, letter_apply, h, hm]
  · rw [letter_apply, letter_apply, h, ← mul_one ((reebFlow q).flow u (f z)), hm, one_mul, mul_one]

/-- The Reeb step at every site. -/
noncomputable def siteFlow (v : Kˣ) : (Z →₀ OqSU2 K q) →ₗ[K] (Z →₀ OqSU2 K q) :=
  Finsupp.mapRange.linearMap (torusScaleAlgHom q v 1).toLinearMap

theorem siteFlow_apply (v : Kˣ) (f : Z →₀ OqSU2 K q) (z : Z) :
    siteFlow q v f z = torusScaleAlgHom q v 1 (f z) := rfl

theorem siteFlow_mul (v : Kˣ) (a b : Z →₀ OqSU2 K q) :
    siteFlow q v (a * b) = siteFlow q v a * siteFlow q v b :=
  Finsupp.ext fun z => by
    rw [Finsupp.mul_apply, siteFlow_apply, siteFlow_apply, siteFlow_apply, Finsupp.mul_apply, map_mul]

theorem total_siteFlow (ν : Z → K) (v : Kˣ) (a : Z →₀ OqSU2 K q) :
    total q ν (siteFlow q v a) = total q ν a :=
  total_congr q ν fun z => by rw [siteFlow_apply, haarState_torus]

theorem schwinger_flow (ν : Z → K) (v : Kˣ) (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    schwinger q hq ν (l.map fun p => (v * p.1, p.2)) = schwinger q hq ν l := by
  have h := corr_map (siteBasis q hq) (total q ν) (siteFlow q v) (siteFlow_mul q v)
    (total_siteFlow q ν v) (l.map (letter q))
  rw [schwinger, schwinger, ← h, List.map_map, List.map_map]
  refine congrArg _ (List.map_congr_left fun p _ => Finsupp.ext fun z => ?_)
  exact (reebFlow q).flow_mul v p.1 (p.2 z)

theorem domLCongr_mul (σ : Z ≃ Z) (a b : Z →₀ OqSU2 K q) :
    Finsupp.domLCongr (R := K) σ (a * b) =
      Finsupp.domLCongr (R := K) σ a * Finsupp.domLCongr (R := K) σ b :=
  Finsupp.ext fun z => by
    rw [Finsupp.mul_apply, Finsupp.domLCongr_apply, Finsupp.domLCongr_apply, Finsupp.domLCongr_apply]
    rfl

theorem total_domLCongr (ν : Z → K) (σ : Z ≃ Z) (hσ : ∀ z, ν (σ z) = ν z) (a : Z →₀ OqSU2 K q) :
    total q ν (Finsupp.domLCongr (R := K) σ a) = total q ν a := by
  have h : total q ν ∘ₗ (Finsupp.domLCongr (R := K) σ).toLinearMap = total q ν := by
    refine Finsupp.lhom_ext fun z x => ?_
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, Finsupp.domLCongr_single, total_single,
      total_single, hσ]
  exact LinearMap.congr_fun h a

theorem letter_domLCongr (σ : Z ≃ Z) (u : Kˣ) (f : Z →₀ OqSU2 K q) :
    letter q (u, Finsupp.domLCongr (R := K) σ f) = Finsupp.domLCongr (R := K) σ (letter q (u, f)) :=
  Finsupp.ext fun _ => rfl

theorem schwinger_symmetry (ν : Z → K) (σ : Z ≃ Z) (hσ : ∀ z, ν (σ z) = ν z) (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    schwinger q hq ν (l.map fun p => (p.1, Finsupp.domLCongr (R := K) σ p.2)) =
      schwinger q hq ν l := by
  have h := corr_map (siteBasis q hq) (total q ν) (Finsupp.domLCongr (R := K) σ).toLinearMap
    (domLCongr_mul q σ) (total_domLCongr q ν σ hσ) (l.map (letter q))
  rw [schwinger, schwinger, ← h, List.map_map, List.map_map]
  exact congrArg _ (List.map_congr_left fun p _ => letter_domLCongr q σ p.1 p.2)

theorem schwinger_independent (ν : Z → K) (l l' : List (Kˣ × (Z →₀ OqSU2 K q)))
    (hl : ∀ p ∈ l, ∀ p' ∈ l', Disjoint p.2.support p'.2.support) :
    schwinger q hq ν (l ++ l') = schwinger q hq ν l * schwinger q hq ν l' := by
  rw [schwinger, List.map_append]
  refine corr_append _ _ fun b hb c hc => ?_
  obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hb
  obtain ⟨p', hp', rfl⟩ := List.mem_map.1 hc
  have h : ∀ z, letter q p z = 0 ∨ letter q p' z = 0 := fun z => by
    by_cases h1 : p.2 z = 0
    · left; rw [letter_apply, h1, map_zero]
    · right
      have h2 := Finset.disjoint_left.1 (hl p hp p' hp') (Finsupp.mem_support_iff.2 h1)
      rw [letter_apply, Finsupp.notMem_support_iff.1 h2, map_zero]
  constructor <;> refine Finsupp.ext fun z => ?_ <;> rcases h z with h | h <;>
    simp [Finsupp.mul_apply, h, -letter_apply]

theorem schwinger_cons (ν : Z → K) (p : Kˣ × (Z →₀ OqSU2 K q)) (l : List (Kˣ × (Z →₀ OqSU2 K q))) :
    schwinger q hq ν (p :: l) =
      ((splits l).map fun r => connected q ν p r.1 * schwinger q hq ν r.2).sum := by
  rw [schwinger, List.map_cons, corr_cons, splits_map, List.map_map]
  refine congrArg List.sum (List.map_congr_left fun r _ => ?_)
  rw [Function.comp_apply, connected_eq]; rfl

theorem schwinger_unique (ν : Z → K) (S' : List (Kˣ × (Z →₀ OqSU2 K q)) → K) (h0 : S' [] = 1)
    (h1 : ∀ p l, S' (p :: l) = ((splits l).map fun r => connected q ν p r.1 * S' r.2).sum) :
    S' = schwinger q hq ν := by
  have : ∀ n, ∀ l : List (Kˣ × (Z →₀ OqSU2 K q)), l.length ≤ n → S' l = schwinger q hq ν l := by
    intro n
    induction n with
    | zero =>
      intro l hl
      rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hl), h0]; exact (corr_nil _ _).symm
    | succ n ih =>
      intro l hl
      cases l with
      | nil => rw [h0]; exact (corr_nil _ _).symm
      | cons p l =>
        rw [h1, schwinger_cons]
        refine congrArg List.sum (List.map_congr_left fun r hr => ?_)
        rw [ih r.2 ((length_splits l r hr).trans (Nat.le_of_succ_le_succ hl))]
  exact funext fun l => this _ l le_rfl

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem schwinger_nonneg [DecidableEq Z] (ν : Z → K) (hν : ∀ z, 0 ≤ ν z)
    (F : List (K × List (Kˣ × (Z →₀ OqSU2 K q)))) :
    0 ≤ (F.map fun p => (F.map fun p' =>
      p.1 * p'.1 * schwinger q hq ν (reflect q p.2 ++ p'.2)).sum).sum := by
  have h := corr_nonneg (siteBasis q hq) (total q ν) (siteStar q)
    (fun i => ν i.1 * sqLength q i.2) (siteStar_mul q) (siteStar_siteStar q)
    (total_siteStar q hq ν) (siteBasis_orthogonal q hq ν)
    (fun i => mul_nonneg (hν _) (sqLength_pos q hq _).le) (F.map fun p => (p.1, p.2.map (letter q)))
  simpa only [List.map_map, Function.comp_def, schwinger, List.map_append, letter_reflect] using h

/-- **The thermal field of `O_q(SU(2))`.**  Let `Z` be a set of sites with weights `ν ≥ 0`.  There is
exactly one family `S` of functions of words of smeared insertions whose connected parts are the
thermal functions of the quantum group at one site, summed over the sites (items 1 and 2).  It is
reflection positive (3), does not change when the first insertion goes once round the thermal circle
to the end of the word (4), is invariant under the Reeb flow (5) and under the symmetries of the
weighted sites (6), and is independent at separate sites (7). -/
theorem thermal_field [DecidableEq Z] (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (ν : Z → K) (hν : ∀ z, 0 ≤ ν z) :
    ∃ S : List (Kˣ × (Z →₀ OqSU2 K q)) → K,
      (S [] = 1 ∧ ∀ p l, S (p :: l) =
        ((splits l).map fun r => connected q ν p r.1 * S r.2).sum) ∧
      (∀ S' : List (Kˣ × (Z →₀ OqSU2 K q)) → K, (S' [] = 1 ∧ ∀ p l, S' (p :: l) =
        ((splits l).map fun r => connected q ν p r.1 * S' r.2).sum) → S' = S) ∧
      (∀ F : List (K × List (Kˣ × (Z →₀ OqSU2 K q))), 0 ≤ (F.map fun p => (F.map fun p' =>
        p.1 * p'.1 * S (reflect q p.2 ++ p'.2)).sum).sum) ∧
      (∀ u f l, S ((u, f) :: l) = S (l ++ [(q⁻¹ ^ 2 * u, f)])) ∧
      (∀ v l, S (l.map fun p => (v * p.1, p.2)) = S l) ∧
      (∀ σ : Z ≃ Z, (∀ z, ν (σ z) = ν z) →
        ∀ l, S (l.map fun p => (p.1, Finsupp.domLCongr (R := K) σ p.2)) = S l) ∧
      (∀ l l', (∀ p ∈ l, ∀ p' ∈ l', Disjoint p.2.support p'.2.support) →
        S (l ++ l') = S l * S l') := by
  exact ⟨schwinger q hq ν, ⟨corr_nil _ _, schwinger_cons q hq ν⟩,
    fun S' h => schwinger_unique q hq ν S' h.1 h.2, schwinger_nonneg q hq ν hν,
    schwinger_cyclic q hq ν, schwinger_flow q hq ν, schwinger_symmetry q hq ν,
    schwinger_independent q hq ν⟩

end Ordered

end Thermal

end CompactQuantumMetrics.OqSU2ThermalField

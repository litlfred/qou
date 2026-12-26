import MathlibExt.TwistedGroupAlgebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Module.Pi

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Matrices over a 3-cocycle, and representations of quasialgebras

Let `φ` be a normalised 3-cocycle on a group `G`, with values in the units of a commutative ring `R`,
and let `|i| ∈ G` for `i` in a finite set. The square arrays indexed by that set, with the product
`(α β)ᵢⱼ = ∑ₖ αᵢₖ βₖⱼ φ(|i|, |k|⁻¹, |k||j|⁻¹) / φ(|k|⁻¹, |k|, |j|⁻¹)`,
form a `G`-graded quasialgebra with unit `δᵢⱼ φ(|i|⁻¹, |i|, |i|⁻¹)`. The actions of a `G`-graded
quasialgebra `A` on the free module with this graded basis correspond bijectively to the
degree-preserving algebra maps from `A` to these arrays (`QuasiAction.equivMap`).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 7,
Proposition 7.3 (arXiv:math/9802116).
-/

set_option autoImplicit false

/-- A normalised 3-cocycle on `G` with values in the units of `R`: equation (9) of the paper. -/
structure UnitCocycle₃ (G R : Type*) [Monoid G] [CommMonoid R] where
  /-- The values. -/
  toFun : G → G → G → Rˣ
  pentagon' : ∀ x y z w, toFun y z w * toFun x (y * z) w * toFun x y z =
    toFun x y (z * w) * toFun (x * y) z w
  one_mid' : ∀ x y, toFun x 1 y = 1

namespace UnitCocycle₃

variable {G R : Type*}

section Monoid
variable [Monoid G] [CommMonoid R]

instance : CoeFun (UnitCocycle₃ G R) (fun _ => G → G → G → Rˣ) := ⟨UnitCocycle₃.toFun⟩

variable (φ : UnitCocycle₃ G R)

theorem pentagon (x y z w : G) :
    φ y z w * φ x (y * z) w * φ x y z = φ x y (z * w) * φ (x * y) z w := φ.pentagon' x y z w

@[simp] theorem one_mid (x y : G) : φ x 1 y = 1 := φ.one_mid' x y

@[simp] theorem one_left (z w : G) : φ 1 z w = 1 := by
  have := φ.pentagon 1 1 z w
  simp only [one_mul, mul_one, one_mid] at this
  exact mul_eq_right.1 this

@[simp] theorem one_right (x y : G) : φ x y 1 = 1 := by
  have := φ.pentagon x y 1 1
  simp only [mul_one, one_mid, one_mul] at this
  exact mul_eq_left.1 this

end Monoid

/-- The coboundary of a 2-cochain. -/
def ofCochain [Monoid G] [CommMonoid R] (F : UnitCochain G R) : UnitCocycle₃ G R where
  toFun := F.assoc
  pentagon' := F.assoc_cocycle
  one_mid' := F.assoc_one_mid

end UnitCocycle₃

/-- A `G`-graded quasialgebra (Definition 2.3): a ring, not assumed associative, that is the direct
sum of its homogeneous parts, whose product adds degrees and satisfies
`(a b) c = φ(|a|, |b|, |c|) a (b c)` on homogeneous elements. -/
structure IsGradedQuasialgebra {G R A : Type*} [Monoid G] [CommRing R] [NonAssocRing A] [Module R A]
    (φ : UnitCocycle₃ G R) (𝒜 : G → Submodule R A) : Prop where
  one_mem : (1 : A) ∈ 𝒜 1
  mul_mem : ∀ {g h : G} {a b : A}, a ∈ 𝒜 g → b ∈ 𝒜 h → a * b ∈ 𝒜 (g * h)
  span : ⨆ g, 𝒜 g = ⊤
  independent : ∀ (s : Finset G) (f : G → A), (∀ g, f g ∈ 𝒜 g) → ∑ g ∈ s, f g = 0 →
    ∀ g ∈ s, f g = 0
  assoc : ∀ {g h l : G} {a b c : A}, a ∈ 𝒜 g → b ∈ 𝒜 h → c ∈ 𝒜 l →
    a * b * c = (φ g h l : R) • (a * (b * c))

theorem IsGradedQuasialgebra.induction {G R A : Type*} [Monoid G] [CommRing R] [NonAssocRing A]
    [Module R A] {φ : UnitCocycle₃ G R} {𝒜 : G → Submodule R A} (h : IsGradedQuasialgebra φ 𝒜)
    {p : A → Prop} (a : A) (zero : p 0) (add : ∀ a b, p a → p b → p (a + b))
    (mem : ∀ g, ∀ a ∈ 𝒜 g, p a) : p a := by
  have ha : a ∈ ⨆ g, 𝒜 g := by rw [h.span]; trivial
  exact Submodule.iSup_induction 𝒜 (motive := p) ha mem zero add

namespace TwistedGroupAlgebra

/-- The homogeneous part of degree `x` of `R_F[G]`. -/
def gradedPart {G R : Type*} [Monoid G] [CommRing R] (F : UnitCochain G R) (x : G) :
    Submodule R (TwistedGroupAlgebra F) where
  carrier := {a | IsHomogeneous F x a}
  add_mem' := by
    rintro _ _ ⟨r, rfl⟩ ⟨s, rfl⟩
    exact ⟨r + s, (of_add _ _ _).symm⟩
  zero_mem' := ⟨0, (of_zero x).symm⟩
  smul_mem' := by
    rintro c _ ⟨r, rfl⟩
    exact ⟨c * r, smul_of c x r⟩

/-- **Albuquerque–Majid, Corollary 2.4**, as an instance of Definition 2.3: `R_F[G]` is a `G`-graded
quasialgebra for the coboundary of `F`.

Cited result: arxiv-math-9802116v1#corollary:2.4 -/
theorem isGradedQuasialgebra {G R : Type*} [Monoid G] [CommRing R] (F : UnitCochain G R) :
    IsGradedQuasialgebra (UnitCocycle₃.ofCochain F) (gradedPart F) where
  one_mem := ⟨1, rfl⟩
  mul_mem := fun ha hb => ha.mul hb
  span := by
    refine eq_top_iff.2 fun a _ => ?_
    induction a using induction_linear with
    | zero => exact zero_mem _
    | add a b ha hb => exact add_mem (ha trivial) (hb trivial)
    | of x r => exact Submodule.mem_iSup_of_mem x ⟨r, rfl⟩
  independent := fun s f hf h0 g hg => by
    have e : (∑ x ∈ s, f x) g = ∑ x ∈ s, f x g := Finsupp.finset_sum_apply s f g
    have h1 : f g g = 0 := by
      rw [h0, Finset.sum_eq_single g _ (fun hn => absurd hg hn)] at e
      · exact e.symm
      · intro x _ hx
        obtain ⟨r, hr⟩ := hf x
        rw [hr, of_ne hx.symm]
    obtain ⟨r, hr⟩ := hf g
    rw [hr, of_self] at h1
    rw [hr, h1, of_zero]
  assoc := fun ha hb hc => mul_assoc_of_homogeneous ha hb hc

end TwistedGroupAlgebra

/-- The square arrays over `R` with rows and columns graded by `|·| : ι → G`. -/
def QuasiMatrix {G R ι : Type*} [Monoid G] [CommRing R] (_φ : UnitCocycle₃ G R) (_deg : ι → G) :=
  ι → ι → R

namespace QuasiMatrix

variable {G R ι : Type*} [Group G] [CommRing R] (φ : UnitCocycle₃ G R) (deg : ι → G)

/-- The structure factor `φ(|i|, |k|⁻¹, |k||j|⁻¹) / φ(|k|⁻¹, |k|, |j|⁻¹)`, for degrees. -/
def factor (i k j : G) : Rˣ := φ i k⁻¹ (k * j⁻¹) / φ k⁻¹ k j⁻¹

theorem factor_mul (i k j : G) : factor φ i k j * φ k⁻¹ k j⁻¹ = φ i k⁻¹ (k * j⁻¹) :=
  div_mul_cancel _ _

private theorem combine_assoc {M : Type*} [CommGroup M] {a x y p t z v w u : M}
    (h₁ : a * x * y = p * t) (h₂ : z * a * v = w) : x / u * (y / v) = t * (z / u * (p / w)) := by
  subst h₂
  have h₃ : t = p⁻¹ * (a * x * y) := by rw [h₁, inv_mul_cancel_left]
  subst h₃
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_inv]
  abel

/-- The cocycle identity behind quasi-associativity: the display before the last one in the proof of
Proposition 7.3. -/
theorem factor_assoc (i k m n : G) :
    factor φ i m n * factor φ i k m =
      φ (i * k⁻¹) (k * m⁻¹) (m * n⁻¹) * (factor φ k m n * factor φ i k n) := by
  have p1 := φ.pentagon i k⁻¹ (k * m⁻¹) (m * n⁻¹)
  have p2 := φ.pentagon k⁻¹ k m⁻¹ (m * n⁻¹)
  rw [inv_mul_cancel_left, mul_assoc k, inv_mul_cancel_left] at p1
  rw [inv_mul_cancel_left, inv_mul_cancel, φ.one_left, mul_one] at p2
  exact combine_assoc p1 p2

/-- The value `φ(|i|⁻¹, |i|, |i|⁻¹)` on the diagonal of the unit. -/
def unitFactor (i : G) : Rˣ := φ i⁻¹ i i⁻¹

theorem unitFactor_mul_factor (i j : G) : unitFactor φ i * factor φ i i j = 1 := by
  have p := φ.pentagon i⁻¹ i i⁻¹ (i * j⁻¹)
  rw [inv_mul_cancel_left, mul_inv_cancel, inv_mul_cancel, φ.one_left, φ.one_mid, mul_one,
    mul_one] at p
  rw [factor, unitFactor, mul_div_assoc', div_eq_one, mul_comm, p]

theorem factor_mul_unitFactor (i j : G) : factor φ i j j * unitFactor φ j = 1 := by
  rw [factor, unitFactor, mul_inv_cancel, φ.one_right, one_div, inv_mul_cancel]

/-- The factor `1 / (φ(|j|, |j|⁻¹, |j|) φ(|i||j|⁻¹, |j|, |j|⁻¹))` between structure constants of an
action and entries of the corresponding array. -/
def repFactor (i j : G) : Rˣ := (φ j j⁻¹ j * φ (i * j⁻¹) j j⁻¹)⁻¹

theorem repFactor_self (i : G) : repFactor φ i i = unitFactor φ i := by
  have p := φ.pentagon i i⁻¹ i i⁻¹
  rw [inv_mul_cancel, mul_inv_cancel, φ.one_left, φ.one_mid, φ.one_right, mul_one, mul_one] at p
  rw [repFactor, unitFactor, mul_inv_cancel, φ.one_left, mul_one]
  exact (eq_inv_of_mul_eq_one_left p).symm

private theorem combine_rep {M : Type*} [CommGroup M] {a b c d e h k l n x : M}
    (h₁ : a * b = c * d) (h₂ : e * d * x = h) (h₃ : k * l = b) :
    (n * h)⁻¹ * x = (k * l)⁻¹ * (n * e)⁻¹ * (c / a) := by
  subst h₂ h₃
  have h₄ : c = a * (k * l) * d⁻¹ := by rw [h₁, mul_inv_cancel_right]
  subst h₄
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_div, ofMul_inv]
  abel

/-- The cocycle identity behind the correspondence of Proposition 7.3: its last display. -/
theorem repFactor_mul (i k n : G) :
    repFactor φ i n * φ (i * k⁻¹) (k * n⁻¹) n =
      repFactor φ i k * repFactor φ k n * factor φ i k n := by
  have p1 : φ k⁻¹ k n⁻¹ * φ i k⁻¹ k = φ i k⁻¹ (k * n⁻¹) * φ (i * k⁻¹) k n⁻¹ := by
    have p := φ.pentagon i k⁻¹ k n⁻¹
    rwa [inv_mul_cancel, φ.one_mid, mul_one] at p
  have p2 : φ (k * n⁻¹) n n⁻¹ * φ (i * k⁻¹) k n⁻¹ * φ (i * k⁻¹) (k * n⁻¹) n =
      φ (i * n⁻¹) n n⁻¹ := by
    have p := φ.pentagon (i * k⁻¹) (k * n⁻¹) n n⁻¹
    rwa [inv_mul_cancel_right, mul_inv_cancel, φ.one_right, one_mul, mul_assoc i,
      inv_mul_cancel_left] at p
  have p3 : φ k k⁻¹ k * φ (i * k⁻¹) k k⁻¹ = φ i k⁻¹ k := by
    have p := φ.pentagon (i * k⁻¹) k k⁻¹ k
    rwa [mul_inv_cancel, inv_mul_cancel, φ.one_right, φ.one_mid, mul_one, one_mul,
      inv_mul_cancel_right] at p
  exact combine_rep p1 p2 p3

/-! ### The algebra of arrays -/

instance : AddCommGroup (QuasiMatrix φ deg) := inferInstanceAs (AddCommGroup (ι → ι → R))
instance : Module R (QuasiMatrix φ deg) := inferInstanceAs (Module R (ι → ι → R))

variable {φ deg}

@[ext] theorem ext {α β : QuasiMatrix φ deg} (h : ∀ i j, α i j = β i j) : α = β :=
  funext fun i => funext (h i)

@[simp] theorem add_apply (α β : QuasiMatrix φ deg) (i j : ι) : (α + β) i j = α i j + β i j := rfl
@[simp] theorem neg_apply (α : QuasiMatrix φ deg) (i j : ι) : (-α) i j = -α i j := rfl
@[simp] theorem zero_apply (i j : ι) : (0 : QuasiMatrix φ deg) i j = 0 := rfl
@[simp] theorem smul_apply (r : R) (α : QuasiMatrix φ deg) (i j : ι) : (r • α) i j = r * α i j := rfl

variable (φ deg)

/-- The arrays that are homogeneous of degree `g`: the entry in row `i` and column `j` has degree
`|i||j|⁻¹`. -/
def homogeneous (g : G) : Submodule R (QuasiMatrix φ deg) where
  carrier := {α | ∀ i j, deg i * (deg j)⁻¹ ≠ g → α i j = 0}
  add_mem' := fun ha hb i j h => by rw [add_apply, ha i j h, hb i j h, add_zero]
  zero_mem' := fun _ _ _ => rfl
  smul_mem' := fun r α ha i j h => by rw [smul_apply, ha i j h, mul_zero]

variable {φ deg}

theorem mem_homogeneous {g : G} {α : QuasiMatrix φ deg} :
    α ∈ homogeneous φ deg g ↔ ∀ i j, deg i * (deg j)⁻¹ ≠ g → α i j = 0 := Iff.rfl

theorem sum_apply {κ : Type*} (s : Finset κ) (f : κ → QuasiMatrix φ deg) (i j : ι) :
    (∑ k ∈ s, f k) i j = ∑ k ∈ s, f k i j := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s h ih => rw [Finset.sum_insert h, Finset.sum_insert h, add_apply, ih]

variable [Fintype ι]

instance : Mul (QuasiMatrix φ deg) :=
  ⟨fun α β i j => ∑ k, α i k * β k j * factor φ (deg i) (deg k) (deg j)⟩

/-- **Albuquerque–Majid, Proposition 7.3**, the product. -/
theorem mul_apply (α β : QuasiMatrix φ deg) (i j : ι) :
    (α * β) i j = ∑ k, α i k * β k j *
      (φ (deg i) (deg k)⁻¹ (deg k * (deg j)⁻¹) / φ (deg k)⁻¹ (deg k) (deg j)⁻¹ : Rˣ) := rfl

theorem mul_apply' (α β : QuasiMatrix φ deg) (i j : ι) :
    (α * β) i j = ∑ k, α i k * β k j * factor φ (deg i) (deg k) (deg j) := rfl

variable [DecidableEq ι]

instance : One (QuasiMatrix φ deg) :=
  ⟨fun i j => if i = j then (unitFactor φ (deg i) : R) else 0⟩

omit [Fintype ι] in
theorem one_apply (i j : ι) :
    (1 : QuasiMatrix φ deg) i j = if i = j then (unitFactor φ (deg i) : R) else 0 := rfl

instance : NonAssocRing (QuasiMatrix φ deg) where
  __ := (inferInstance : AddCommGroup (QuasiMatrix φ deg))
  left_distrib a b c := by
    ext i j
    simp only [mul_apply', add_apply, mul_add, add_mul, Finset.sum_add_distrib]
  right_distrib a b c := by
    ext i j
    simp only [mul_apply', add_apply, add_mul, Finset.sum_add_distrib]
  zero_mul a := by ext i j; simp [mul_apply']
  mul_zero a := by ext i j; simp [mul_apply']
  one_mul a := by
    ext i j
    have h := congrArg Units.val (unitFactor_mul_factor φ (deg i) (deg j))
    rw [Units.val_mul, Units.val_one] at h
    rw [mul_apply', Finset.sum_eq_single i (fun k _ hk => by simp [one_apply, hk.symm])
      (fun hi => absurd (Finset.mem_univ i) hi), one_apply, if_pos rfl, mul_right_comm, h, one_mul]
  mul_one a := by
    ext i j
    have h := congrArg Units.val (factor_mul_unitFactor φ (deg i) (deg j))
    rw [Units.val_mul, Units.val_one] at h
    rw [mul_apply', Finset.sum_eq_single j (fun k _ hk => by simp [one_apply, hk])
      (fun hi => absurd (Finset.mem_univ j) hi), one_apply, if_pos rfl, mul_assoc, mul_comm _
      (factor φ (deg i) (deg j) (deg j) : R), h, mul_one]

instance : IsScalarTower R (QuasiMatrix φ deg) (QuasiMatrix φ deg) where
  smul_assoc r α β := by
    ext i j
    simp only [smul_eq_mul, mul_apply', smul_apply, Finset.mul_sum, mul_assoc]

instance : SMulCommClass R (QuasiMatrix φ deg) (QuasiMatrix φ deg) where
  smul_comm r α β := by
    ext i j
    simp only [smul_eq_mul, mul_apply', smul_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring

/-- Quasi-associativity, for homogeneous arrays. -/
theorem mul_assoc_of_mem {g h l : G} {α β γ : QuasiMatrix φ deg} (ha : α ∈ homogeneous φ deg g)
    (hb : β ∈ homogeneous φ deg h) (hc : γ ∈ homogeneous φ deg l) :
    α * β * γ = (φ g h l : R) • (α * (β * γ)) := by
  ext i n
  simp only [mul_apply', smul_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun m _ => ?_
  by_cases h1 : deg i * (deg k)⁻¹ = g
  swap
  · simp [ha i k h1]
  by_cases h2 : deg k * (deg m)⁻¹ = h
  swap
  · simp [hb k m h2]
  by_cases h3 : deg m * (deg n)⁻¹ = l
  swap
  · simp [hc m n h3]
  subst h1 h2 h3
  have p := congrArg Units.val (factor_assoc φ (deg i) (deg k) (deg m) (deg n))
  simp only [Units.val_mul] at p
  linear_combination (α i k * β k m * γ m n) * p

/-- **Albuquerque–Majid, Proposition 7.3** (and the algebra of Proposition 7.2 in a basis): the
arrays, with the product twisted by `φ`, form a `G`-graded quasialgebra.

Cited result: arxiv-math-9802116v1#proposition:7.3 -/
theorem isGradedQuasialgebra :
    IsGradedQuasialgebra (A := QuasiMatrix φ deg) φ (homogeneous φ deg) where
  one_mem := fun i j h => by
    rw [one_apply, if_neg]
    rintro rfl
    exact h (mul_inv_cancel _)
  mul_mem := fun {g h α β} ha hb i j hij => by
    rw [mul_apply']
    refine Finset.sum_eq_zero fun k _ => ?_
    by_cases h1 : deg i * (deg k)⁻¹ = g
    · by_cases h2 : deg k * (deg j)⁻¹ = h
      · exact absurd (by rw [← h1, ← h2, mul_assoc, inv_mul_cancel_left]) hij
      · rw [hb k j h2, mul_zero, zero_mul]
    · rw [ha i k h1, zero_mul, zero_mul]
  span := by
    refine eq_top_iff.2 fun α _ => ?_
    let E : ι → ι → QuasiMatrix φ deg := fun i j i' j' => if i = i' ∧ j = j' then α i j else 0
    have h : α = ∑ i, ∑ j, E i j := by
      ext i j
      rw [sum_apply, Finset.sum_eq_single i, sum_apply, Finset.sum_eq_single j]
      · simp [E]
      · intro k _ hk; simp [E, hk]
      · intro hj; exact absurd (Finset.mem_univ j) hj
      · intro k _ hk; rw [sum_apply]; exact Finset.sum_eq_zero fun l _ => by simp [E, hk]
      · intro hj; exact absurd (Finset.mem_univ i) hj
    rw [h]
    refine sum_mem fun i _ => sum_mem fun j _ => Submodule.mem_iSup_of_mem
      (deg i * (deg j)⁻¹) fun i' j' h' => if_neg ?_
    rintro ⟨rfl, rfl⟩
    exact h' rfl
  independent := fun s f hf h0 g hg => by
    ext i j
    by_cases h : deg i * (deg j)⁻¹ = g
    · have h1 := congrFun (congrFun h0 i) j
      rw [sum_apply, Finset.sum_eq_single g (fun x _ hx => hf x i j fun e => hx (e.symm.trans h))
        (fun hn => absurd hg hn)] at h1
      exact h1
    · exact hf g i j h
  assoc := fun ha hb hc => mul_assoc_of_mem ha hb hc

end QuasiMatrix

/-! ### Actions -/

/-- **Definition 7.1**: a representation, or action, of a `G`-graded quasialgebra `A` on the free
module with basis `e_i` in degree `|i|`. It is bilinear, it adds degrees, the unit acts as the
identity, and `(a b) ▷ v = φ(|a|, |b|, |v|) a ▷ (b ▷ v)` on homogeneous elements. -/
@[ext] structure QuasiAction {G R A ι : Type*} [Group G] [CommRing R] [NonAssocRing A] [Module R A]
    (φ : UnitCocycle₃ G R) (𝒜 : G → Submodule R A) (deg : ι → G) where
  /-- The action. -/
  act : A → (ι → R) → ι → R
  add_act : ∀ a b v, act (a + b) v = act a v + act b v
  smul_act : ∀ (r : R) a v, act (r • a) v = r • act a v
  act_add : ∀ a v w, act a (v + w) = act a v + act a w
  act_smul : ∀ (r : R) a v, act a (r • v) = r • act a v
  degree : ∀ {g l : G} {a : A} {v : ι → R}, a ∈ 𝒜 g → (∀ i, deg i ≠ l → v i = 0) →
    ∀ i, deg i ≠ g * l → act a v i = 0
  one_act : ∀ v, act 1 v = v
  mul_act : ∀ {g h l : G} {a b : A} {v : ι → R}, a ∈ 𝒜 g → b ∈ 𝒜 h → (∀ i, deg i ≠ l → v i = 0) →
    act (a * b) v = (φ g h l : R) • act a (act b v)

/-- A map of `G`-graded quasialgebras into the arrays: linear, multiplicative, unital and
degree-preserving. -/
@[ext] structure QuasiRep {G R A ι : Type*} [Group G] [CommRing R] [NonAssocRing A] [Module R A]
    [Fintype ι] [DecidableEq ι]
    (φ : UnitCocycle₃ G R) (𝒜 : G → Submodule R A) (deg : ι → G) where
  /-- The map. -/
  toFun : A → QuasiMatrix φ deg
  map_add : ∀ a b, toFun (a + b) = toFun a + toFun b
  map_smul : ∀ (r : R) a, toFun (r • a) = r • toFun a
  map_one : toFun 1 = 1
  map_mul : ∀ a b, toFun (a * b) = toFun a * toFun b
  map_mem : ∀ {g a}, a ∈ 𝒜 g → toFun a ∈ QuasiMatrix.homogeneous φ deg g

namespace QuasiAction

open QuasiMatrix

variable {G R A ι : Type*} [Group G] [CommRing R] [NonAssocRing A] [Module R A]
  [Fintype ι] [DecidableEq ι] {φ : UnitCocycle₃ G R} {𝒜 : G → Submodule R A} {deg : ι → G}

theorem act_eq_sum (V : QuasiAction φ 𝒜 deg) (a : A) (v : ι → R) (i : ι) :
    V.act a v i = ∑ j, v j * V.act a (Pi.single j 1) i := by
  have h0 : V.act a 0 = 0 := by simpa using V.act_smul 0 a 0
  have hs : ∀ s : Finset ι, V.act a (∑ j ∈ s, v j • (Pi.single j (1 : R) : ι → R)) =
      ∑ j ∈ s, v j • V.act a (Pi.single j 1) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simpa using h0
    | insert j s hj ih => rw [Finset.sum_insert hj, Finset.sum_insert hj, V.act_add, V.act_smul, ih]
  have hv : v = ∑ j, v j • (Pi.single j (1 : R) : ι → R) := by
    ext k
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hv, hs]
  simp [Finset.sum_apply]

omit [Fintype ι] [Group G] in
theorem single_homogeneous (j : ι) (i : ι) (h : deg i ≠ deg j) :
    (Pi.single j (1 : R) : ι → R) i = 0 :=
  Pi.single_eq_of_ne (fun e => h (by rw [e])) _

omit [Fintype ι] in
theorem act_single_eq_zero (V : QuasiAction φ 𝒜 deg) {g : G} {a : A} (ha : a ∈ 𝒜 g) {i j : ι}
    (h : deg i * (deg j)⁻¹ ≠ g) : V.act a (Pi.single j 1) i = 0 :=
  V.degree ha (single_homogeneous j) i fun e => h (by rw [e, mul_inv_cancel_right])

/-- The array of an action: `ρ(a)ᵢⱼ = (a ▷ eⱼ)ᵢ / (φ(|j|, |j|⁻¹, |j|) φ(|i||j|⁻¹, |j|, |j|⁻¹))`. -/
def toRep (h𝒜 : IsGradedQuasialgebra φ 𝒜) (V : QuasiAction φ 𝒜 deg) : QuasiRep φ 𝒜 deg where
  toFun a i j := V.act a (Pi.single j 1) i * repFactor φ (deg i) (deg j)
  map_add a b := by ext i j; simp [V.add_act, add_mul]
  map_smul r a := by ext i j; simp [V.smul_act, mul_assoc]
  map_one := by
    ext i j
    rw [V.one_act, one_apply]
    by_cases h : i = j
    · subst h; rw [if_pos rfl, Pi.single_eq_same, one_mul, repFactor_self]
    · rw [if_neg h, Pi.single_eq_of_ne h, zero_mul]
  map_mem ha i j h := by
    change V.act _ _ i * _ = 0
    rw [V.act_single_eq_zero ha h, zero_mul]
  map_mul a b := by
    induction a using h𝒜.induction with
    | zero =>
      have h0 : ∀ v, V.act 0 v = 0 := fun v => by simpa using V.smul_act 0 0 v
      ext i j; simp [h0, mul_apply']
    | add a a' ha ha' =>
      ext i j
      have h1 := congrFun (congrFun ha i) j
      have h2 := congrFun (congrFun ha' i) j
      simp only [mul_apply'] at h1 h2 ⊢
      simp only [add_mul, V.add_act, Pi.add_apply, Finset.sum_add_distrib, h1, h2]
    | mem g a ha =>
      induction b using h𝒜.induction with
      | zero =>
        have h0 : ∀ v, V.act 0 v = 0 := fun v => by simpa using V.smul_act 0 0 v
        ext i j; simp [h0, mul_apply']
      | add b b' hb hb' =>
        ext i j
        have h1 := congrFun (congrFun hb i) j
        have h2 := congrFun (congrFun hb' i) j
        simp only [mul_apply'] at h1 h2 ⊢
        simp only [mul_add, add_mul, V.add_act, Pi.add_apply, Finset.sum_add_distrib, h1, h2]
      | mem h b hb =>
        ext i n
        rw [V.mul_act ha hb (single_homogeneous n), Pi.smul_apply, smul_eq_mul, V.act_eq_sum a,
          mul_apply', Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun k _ => ?_
        by_cases h1 : deg i * (deg k)⁻¹ = g
        swap
        · rw [V.act_single_eq_zero ha h1]; ring
        by_cases h2 : deg k * (deg n)⁻¹ = h
        swap
        · rw [V.act_single_eq_zero hb h2]; ring
        subst h1 h2
        have p := congrArg Units.val (repFactor_mul φ (deg i) (deg k) (deg n))
        simp only [Units.val_mul] at p
        linear_combination (V.act a (Pi.single k 1) i * V.act b (Pi.single n 1) k) * p

/-- The action of a map into the arrays. -/
def ofRep (ρ : QuasiRep φ 𝒜 deg) : QuasiAction φ 𝒜 deg where
  act a v i := ∑ j, v j * (ρ.toFun a i j * ((repFactor φ (deg i) (deg j))⁻¹ : Rˣ))
  add_act a b v := by
    ext i; simp only [ρ.map_add, add_apply, add_mul, mul_add, Finset.sum_add_distrib, Pi.add_apply]
  smul_act r a v := by
    ext i
    simp only [ρ.map_smul, smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  act_add a v w := by ext i; simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
  act_smul r a v := by
    ext i; simp only [Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
  degree {g l a v} ha hv i hi := by
    refine Finset.sum_eq_zero fun j _ => ?_
    by_cases h1 : deg j = l
    · have h2 : deg i * (deg j)⁻¹ ≠ g := fun e => hi (by rw [← e, h1, inv_mul_cancel_right])
      rw [ρ.map_mem ha i j h2, zero_mul, mul_zero]
    · rw [hv j h1, zero_mul]
  one_act v := by
    ext i
    rw [Finset.sum_eq_single i (fun j _ hj => by rw [ρ.map_one, one_apply, if_neg hj.symm]; ring)
      (fun hi => absurd (Finset.mem_univ i) hi), ρ.map_one, one_apply, if_pos rfl, repFactor_self,
      Units.mul_inv, mul_one]
  mul_act {g h l a b v} ha hb hv := by
    ext i
    simp only [ρ.map_mul, mul_apply', Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun n _ => ?_
    by_cases h1 : deg i * (deg k)⁻¹ = g
    swap
    · rw [ρ.map_mem ha i k h1]; ring
    by_cases h2 : deg k * (deg n)⁻¹ = h
    swap
    · rw [ρ.map_mem hb k n h2]; ring
    by_cases h3 : deg n = l
    swap
    · rw [hv n h3]; ring
    subst h1 h2 h3
    have p : factor φ (deg i) (deg k) (deg n) * (repFactor φ (deg i) (deg n))⁻¹ =
        φ (deg i * (deg k)⁻¹) (deg k * (deg n)⁻¹) (deg n) *
          ((repFactor φ (deg i) (deg k))⁻¹ * (repFactor φ (deg k) (deg n))⁻¹) := by
      rw [mul_inv_eq_iff_eq_mul, mul_right_comm, ← mul_inv, eq_mul_inv_iff_mul_eq, mul_comm,
        ← repFactor_mul, mul_comm]
    have p := congrArg Units.val p
    simp only [Units.val_mul] at p
    linear_combination (v n * ρ.toFun a i k * ρ.toFun b k n) * p

/-- **Albuquerque–Majid, Proposition 7.3** (and the last clause of Proposition 7.2): the actions of a
`G`-graded quasialgebra on the free module with basis in degrees `|i|` correspond bijectively to its
degree-preserving algebra maps into the arrays with the product twisted by `φ`.

Cited result: arxiv-math-9802116v1#proposition:7.3 -/
def equivRep (h𝒜 : IsGradedQuasialgebra φ 𝒜) : QuasiAction φ 𝒜 deg ≃ QuasiRep φ 𝒜 deg where
  toFun := toRep h𝒜
  invFun := ofRep
  left_inv V := by
    ext a v i
    rw [V.act_eq_sum]
    exact Finset.sum_congr rfl fun j _ => by
      change v j * (V.act a (Pi.single j 1) i * _ * _) = _
      rw [Units.mul_inv_cancel_right]
  right_inv ρ := by
    ext a i j
    change (∑ k, (Pi.single j (1 : R) : ι → R) k * _) * _ = _
    rw [Finset.sum_eq_single j (fun k _ hk => by rw [Pi.single_eq_of_ne hk, zero_mul])
      (fun hj => absurd (Finset.mem_univ j) hj), Pi.single_eq_same, one_mul,
      Units.inv_mul_cancel_right]

omit [Group G] [DecidableEq ι] in
/-- The coordinates of a homogeneous element in a homogeneous basis are supported in its degree. -/
theorem _root_.IsGradedQuasialgebra.coord_eq_zero [Monoid G] [DecidableEq G]
    {φ : UnitCocycle₃ G R} (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A)
    (hb : ∀ i, b i ∈ 𝒜 (deg i)) {m : G} {x : A} (hx : x ∈ 𝒜 m) {i : ι} (hi : deg i ≠ m) :
    b.equivFun x i = 0 := by
  let c := b.equivFun x
  let f : G → A := fun h => (∑ j, if deg j = h then c j • b j else 0) - if m = h then x else 0
  have hf : ∀ h, f h ∈ 𝒜 h := by
    intro h
    refine sub_mem (sum_mem fun j _ => ?_) ?_
    · split_ifs with e
      · exact e ▸ (𝒜 _).smul_mem _ (hb j)
      · exact zero_mem _
    · split_ifs with e
      · exact e ▸ hx
      · exact zero_mem _
  let s : Finset G := insert m (Finset.univ.image deg)
  have hs : ∑ h ∈ s, f h = 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_comm, Finset.sum_ite_eq, if_pos (Finset.mem_insert_self _ _),
      sub_eq_zero]
    conv_rhs => rw [← b.sum_equivFun x]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_ite_eq, if_pos (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ (Finset.mem_univ j)))]
  have h1 := h𝒜.independent s f hf hs (deg i)
    (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ i)))
  have h2 : ∑ j, (if deg j = deg i then c j else 0) • b j = 0 := by
    rw [← h1]
    change _ = _ - ite _ _ _
    rw [if_neg hi.symm, sub_zero]
    exact Finset.sum_congr rfl fun j _ => by split_ifs <;> simp
  rw [← b.equivFun_symm_apply, map_eq_zero_iff _ b.equivFun.symm.injective] at h2
  have h3 := congrFun h2 i
  rwa [if_pos rfl] at h3

/-- The regular representation: a `G`-graded quasialgebra with a finite homogeneous basis acts on
itself by its product. -/
noncomputable def regular [DecidableEq G] [IsScalarTower R A A] [SMulCommClass R A A]
    (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) :
    QuasiAction φ 𝒜 deg :=
  have hv : ∀ {l : G} {v : ι → R}, (∀ i, deg i ≠ l → v i = 0) → b.equivFun.symm v ∈ 𝒜 l := by
    intro l v hv
    rw [b.equivFun_symm_apply]
    refine sum_mem fun j _ => ?_
    by_cases h : deg j = l
    · exact h ▸ (𝒜 _).smul_mem _ (hb j)
    · rw [hv j h, zero_smul]; exact zero_mem _
  { act := fun a v => b.equivFun (a * b.equivFun.symm v)
    add_act := fun a a' v => by rw [add_mul, map_add]
    smul_act := fun r a v => by rw [smul_mul_assoc, map_smul]
    act_add := fun a v w => by rw [map_add, mul_add, map_add]
    act_smul := fun r a v => by rw [map_smul, mul_smul_comm, map_smul]
    one_act := fun v => by rw [one_mul, LinearEquiv.apply_symm_apply]
    degree := fun ha h _ hi => h𝒜.coord_eq_zero b hb (h𝒜.mul_mem ha (hv h)) hi
    mul_act := fun ha ha' h => by
      rw [LinearEquiv.symm_apply_apply, h𝒜.assoc ha ha' (hv h), map_smul] }

/-- The array representation of a quasialgebra on itself is faithful. -/
theorem regular_toRep_injective [DecidableEq G] [IsScalarTower R A A] [SMulCommClass R A A]
    (h𝒜 : IsGradedQuasialgebra φ 𝒜) (b : Module.Basis ι R A) (hb : ∀ i, b i ∈ 𝒜 (deg i)) :
    Function.Injective ((regular h𝒜 b hb).toRep h𝒜).toFun := by
  intro a a' h
  have h1 : ∀ v, (regular h𝒜 b hb).act a v = (regular h𝒜 b hb).act a' v := by
    intro v
    ext i
    rw [act_eq_sum, act_eq_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h2 := congrFun (congrFun h i) j
    exact congrArg (v j * ·) ((Units.mul_left_inj _).1 h2)
  have h2 := h1 (b.equivFun 1)
  change b.equivFun (a * b.equivFun.symm (b.equivFun 1)) =
    b.equivFun (a' * b.equivFun.symm (b.equivFun 1)) at h2
  rwa [LinearEquiv.symm_apply_apply, mul_one, mul_one, b.equivFun.injective.eq_iff] at h2

end QuasiAction

namespace TwistedGroupAlgebra

/-- The regular representation of `R_F[G]`, for finite `G`, by arrays with rows and columns indexed
by `G`. For the octonions these are the `8 × 8` quasi-matrices of the closing remark of section 7. -/
theorem exists_regular_rep {G R : Type*} [Group G] [Fintype G] [DecidableEq G] [CommRing R]
    (F : UnitCochain G R) :
    ∃ ρ : QuasiRep (UnitCocycle₃.ofCochain F) (gradedPart F) (fun x : G => x),
      Function.Injective ρ.toFun :=
  ⟨_, QuasiAction.regular_toRep_injective (isGradedQuasialgebra F)
    (Module.Basis.ofRepr (LinearEquiv.refl R (G →₀ R))) fun _ => ⟨1, rfl⟩⟩

end TwistedGroupAlgebra

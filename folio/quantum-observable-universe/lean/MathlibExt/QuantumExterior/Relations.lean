import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.SuccPred
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# The quantum exterior algebra of `R^n ⊗ R^m`

`QExt q n m` is the algebra on `z_{ij}`, `i ≤ n`, `j ≤ m`, with the relations printed before
Theorem 4.2.2 of Cautis–Kamnitzer–Morrison (`IsQExt`, `Rel`). `mulEquiv` is the isomorphism

  `QExt q n m ⊗ QExt q n 1 ≅ QExt q n (m+1)`, `a ⊗ y ↦ a y`,

for the last column. It is the inductive step for part (4) of that theorem and for flatness.

**Proof.** A generator of the last column moves past the other columns by
`z_{l,m+1} a = Σ_b L_{lb}(a) z_{b,m+1}`. The operators `L_{lb}` are the entries of an algebra
homomorphism `φ` to the operators on `n`-tuples (`phi`, `IsQExt.phi`). So
`ζ_l (a ⊗ y) = Σ_b L_{lb}(a) ⊗ x_b y` (`new`) and left multiplication on `a` (`old`) are operators on
the tensor product. They satisfy the relations again (`isQExt_arr`): the relations between two `ζ`
hold on `1 ⊗ y`, and they pass from `w` to `z_{ij} w` (`new_new`). The action on `1 ⊗ 1` inverts the
multiplication.

## Base ring (§7c)

Every commutative ring with a unit `q`, roots of unity and `q = 1` included.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ) {n m : ℕ}

/-- The relations of the quantum exterior algebra of `R^n ⊗ R^m`, for an array `z`. -/
structure IsQExt {A : Type*} [Ring A] [Algebra R A] (z : Fin n → Fin m → A) : Prop where
  sq : ∀ i j, z i j * z i j = 0
  col : ∀ {i l} j, i < l → z i j * z l j = (-(q : R)) • (z l j * z i j)
  row : ∀ i {j p}, j < p → z i j * z i p = (-(q : R)) • (z i p * z i j)
  comm : ∀ {i l j p}, i < l → j < p → z i j * z l p = -(z l p * z i j)
  cross : ∀ {i l j p}, i < l → p < j →
    z i j * z l p = -(z l p * z i j) + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (z i p * z l j)

variable {A : Type*} [Ring A] [Algebra R A]

/-- The operator on `A^n` of the generator `z_{ij}`. -/
def phiGen (z : Fin n → Fin m → A) (i : Fin n) (j : Fin m) : Module.End R (Fin n → A) where
  toFun v l := (if i = l then -((q⁻¹ : Rˣ) : R) else -1) • (z i j * v l)
    + if l < i then ((q : R) - ((q⁻¹ : Rˣ) : R)) • (z l j * v i) else 0
  map_add' v w := by
    funext l; simp only [Pi.add_apply, mul_add]; split_ifs <;> module
  map_smul' r v := by
    funext l; simp only [Pi.smul_apply, mul_smul_comm, RingHom.id_apply]; split_ifs <;> module

theorem phiGen_apply (z : Fin n → Fin m → A) (i : Fin n) (j : Fin m) (v : Fin n → A) (l : Fin n) :
    phiGen q z i j v l = (if i = l then -((q⁻¹ : Rˣ) : R) else -1) • (z i j * v l)
      + if l < i then ((q : R) - ((q⁻¹ : Rˣ) : R)) • (z l j * v i) else 0 := rfl

variable {q} {z : Fin n → Fin m → A}

/-- Brings a combination of products of two generators to the normal order (the larger row first,
then the larger column) and compares coefficients. -/
local macro "normal" h:ident : tactic => `(tactic| (
  simp only [*, if_true, if_false, lt_irrefl, not_lt_of_gt, ne_of_lt, ne_of_gt, mul_add,
    mul_smul_comm, ← mul_assoc, ($h).sq, ($h).col, ($h).row, ($h).comm, ($h).cross, smul_mul_assoc,
    zero_mul, smul_zero, zero_add, add_zero, smul_smul, neg_mul, add_mul, smul_add, smul_neg,
    mul_neg, mul_zero, neg_neg, neg_add]
  try
    have e : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
    generalize ((q⁻¹ : Rˣ) : R) = p at *
    match_scalars <;> grind))

theorem IsQExt.phi_sq (h : IsQExt q z) (i : Fin n) (j : Fin m) :
    phiGen q z i j * phiGen q z i j = 0 := by
  refine LinearMap.ext fun v => funext fun r => ?_
  simp only [Module.End.mul_apply, phiGen_apply, LinearMap.zero_apply, Pi.zero_apply]
  rcases lt_trichotomy r i with hr | rfl | hr <;> normal h

theorem IsQExt.phi_col (h : IsQExt q z) {i l : Fin n} (j : Fin m) (hil : i < l) :
    phiGen q z i j * phiGen q z l j = (-(q : R)) • (phiGen q z l j * phiGen q z i j) := by
  refine LinearMap.ext fun v => funext fun r => ?_
  simp only [Module.End.mul_apply, phiGen_apply, LinearMap.smul_apply, Pi.smul_apply]
  rcases lt_trichotomy r i with hr | rfl | hr
  · have := hr.trans hil
    normal h
  · normal h
  · rcases lt_trichotomy r l with hr' | rfl | hr'
    · normal h
    · normal h
    · normal h

theorem IsQExt.phi_row (h : IsQExt q z) (i : Fin n) {j p : Fin m} (hjp : j < p) :
    phiGen q z i j * phiGen q z i p = (-(q : R)) • (phiGen q z i p * phiGen q z i j) := by
  refine LinearMap.ext fun v => funext fun r => ?_
  simp only [Module.End.mul_apply, phiGen_apply, LinearMap.smul_apply, Pi.smul_apply]
  rcases lt_trichotomy r i with hr | rfl | hr <;> normal h

theorem IsQExt.phi_comm (h : IsQExt q z) {i l : Fin n} {j p : Fin m} (hil : i < l) (hjp : j < p) :
    phiGen q z i j * phiGen q z l p = -(phiGen q z l p * phiGen q z i j) := by
  refine LinearMap.ext fun v => funext fun r => ?_
  simp only [Module.End.mul_apply, phiGen_apply, LinearMap.neg_apply, Pi.neg_apply]
  rcases lt_trichotomy r i with hr | rfl | hr
  · have := hr.trans hil
    normal h
  · normal h
  · rcases lt_trichotomy r l with hr' | rfl | hr' <;> normal h

theorem IsQExt.phi_cross (h : IsQExt q z) {i l : Fin n} {j p : Fin m} (hil : i < l) (hjp : p < j) :
    phiGen q z i j * phiGen q z l p = -(phiGen q z l p * phiGen q z i j)
      + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (phiGen q z i p * phiGen q z l j) := by
  refine LinearMap.ext fun v => funext fun r => ?_
  simp only [Module.End.mul_apply, phiGen_apply, LinearMap.neg_apply, Pi.neg_apply,
    LinearMap.add_apply, Pi.add_apply, LinearMap.smul_apply, Pi.smul_apply]
  rcases lt_trichotomy r i with hr | rfl | hr
  · have := hr.trans hil
    normal h
  · normal h
  · rcases lt_trichotomy r l with hr' | rfl | hr' <;> normal h

/-- The operators `phiGen` satisfy the relations again. -/
theorem IsQExt.phi (h : IsQExt q z) : IsQExt q (phiGen q z) :=
  ⟨h.phi_sq, h.phi_col, h.phi_row, h.phi_comm, h.phi_cross⟩

/-! ## The algebra -/

variable (q n m) in
/-- The relations printed before Theorem 4.2.2 of Cautis–Kamnitzer–Morrison. -/
inductive Rel : FreeAlgebra R (Fin n × Fin m) → FreeAlgebra R (Fin n × Fin m) → Prop
  | sq (i j) : Rel (.ι R (i, j) * .ι R (i, j)) 0
  | col {i l} (j) (h : i < l) : Rel (.ι R (i, j) * .ι R (l, j))
      ((-(q : R)) • (.ι R (l, j) * .ι R (i, j)))
  | row (i) {j p} (h : j < p) : Rel (.ι R (i, j) * .ι R (i, p))
      ((-(q : R)) • (.ι R (i, p) * .ι R (i, j)))
  | comm {i l j p} (h : i < l) (h' : j < p) : Rel (.ι R (i, j) * .ι R (l, p))
      (-(.ι R (l, p) * .ι R (i, j)))
  | cross {i l j p} (h : i < l) (h' : p < j) : Rel (.ι R (i, j) * .ι R (l, p))
      (-(.ι R (l, p) * .ι R (i, j))
        + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (.ι R (i, p) * .ι R (l, j)))

variable (q n m) in
/-- **The quantum exterior algebra** of `R^n ⊗ R^m`. -/
def QExt : Type _ := RingQuot (Rel q n m)

noncomputable instance : Ring (QExt q n m) := inferInstanceAs (Ring (RingQuot (Rel q n m)))

noncomputable instance : Algebra R (QExt q n m) :=
  inferInstanceAs (Algebra R (RingQuot (Rel q n m)))

variable (q n m) in
/-- The quotient map from the free algebra. -/
noncomputable def mk : FreeAlgebra R (Fin n × Fin m) →ₐ[R] QExt q n m :=
  RingQuot.mkAlgHom R (Rel q n m)

theorem mk_rel {x y : FreeAlgebra R (Fin n × Fin m)} (h : Rel q n m x y) :
    mk q n m x = mk q n m y := RingQuot.mkAlgHom_rel R h

theorem mk_surjective : Function.Surjective (mk q n m) := RingQuot.mkAlgHom_surjective R _

variable (q) in
/-- The generator `z_{ij} = x_i ⊗ y_j`. -/
noncomputable def gen (i : Fin n) (j : Fin m) : QExt q n m := mk q n m (.ι R (i, j))

theorem isQExt_gen : IsQExt q (gen q (n := n) (m := m)) where
  sq i j := by simpa [gen] using mk_rel (Rel.sq (q := q) i j)
  col j h := by
    simpa only [gen, map_mul, map_smul] using mk_rel (Rel.col (q := q) j h)
  row i _ _ h := by
    simpa only [gen, map_mul, map_smul] using mk_rel (Rel.row (q := q) i h)
  comm h h' := by simpa [gen] using mk_rel (Rel.comm (q := q) h h')
  cross h h' := by simpa [gen] using mk_rel (Rel.cross (q := q) h h')

/-- The universal property. -/
noncomputable def lift (h : IsQExt q z) : QExt q n m →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun p => z p.1 p.2, fun _ _ r => by
    cases r with
    | sq i j => simpa using h.sq i j
    | col j h' => simpa using h.col j h'
    | row i h' => simpa using h.row i h'
    | comm h' h'' => simpa using h.comm h' h''
    | cross h' h'' => simpa using h.cross h' h''⟩

@[simp] theorem lift_gen (h : IsQExt q z) (i : Fin n) (j : Fin m) :
    lift h (gen q i j) = z i j := by
  refine (RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _).trans ?_
  simp

theorem induction {P : QExt q n m → Prop} (hs : ∀ r : R, P (algebraMap R _ r))
    (hg : ∀ i j, P (gen q i j)) (hm : ∀ a b, P a → P b → P (a * b))
    (ha : ∀ a b, P a → P b → P (a + b)) (x : QExt q n m) : P x := by
  obtain ⟨f, rfl⟩ := mk_surjective x
  induction f using FreeAlgebra.induction with
  | grade0 r => simpa using hs r
  | grade1 x => exact hg x.1 x.2
  | mul a b h1 h2 => rw [map_mul]; exact hm _ _ h1 h2
  | add a b h1 h2 => rw [map_add]; exact ha _ _ h1 h2

/-- An induction that multiplies by generators on the left. -/
theorem induction_left {S : Submodule R (QExt q n m)} (h₁ : 1 ∈ S)
    (hg : ∀ i j, ∀ a ∈ S, gen q i j * a ∈ S) (x : QExt q n m) : x ∈ S := by
  suffices H : ∀ a ∈ S, x * a ∈ S by simpa using H 1 h₁
  induction x using induction with
  | hs r => intro a ha; rw [← Algebra.smul_def]; exact S.smul_mem r ha
  | hg i j => exact hg i j
  | hm x y hx hy => intro a ha; rw [mul_assoc]; exact hx _ (hy _ ha)
  | ha x y hx hy => intro a ha; rw [add_mul]; exact S.add_mem (hx _ ha) (hy _ ha)

/-- The homomorphism `φ` to operators on `n`-tuples. It describes how a new column is moved past
the algebra. -/
noncomputable def phi : QExt q n m →ₐ[R] Module.End R (Fin n → QExt q n m) := lift isQExt_gen.phi

/-- The entry `(l, b)` of `φ(a)`, as an operator in `a`. -/
noncomputable def ell (l b : Fin n) : Module.End R (QExt q n m) where
  toFun a := phi a (Pi.single b 1) l
  map_add' a b := by rw [map_add]; rfl
  map_smul' r a := by rw [map_smul]; rfl

theorem ell_apply (l b : Fin n) (a : QExt q n m) : ell l b a = phi a (Pi.single b 1) l := rfl

theorem ell_one (l b : Fin n) : ell l b (1 : QExt q n m) = if l = b then 1 else 0 := by
  rw [ell_apply, map_one, Module.End.one_apply, Pi.single_apply]

/-- Moving `L_{lb}` past a generator. -/
theorem ell_gen_mul (l b i : Fin n) (j : Fin m) (a : QExt q n m) :
    ell l b (gen q i j * a) = (if i = l then -((q⁻¹ : Rˣ) : R) else -1) • (gen q i j * ell l b a)
      + if l < i then ((q : R) - ((q⁻¹ : Rˣ) : R)) • (gen q l j * ell i b a) else 0 := by
  rw [ell_apply, map_mul, Module.End.mul_apply, phi, lift_gen, phiGen_apply]
  rfl

/-! ## Adding a column -/

open scoped TensorProduct

/-- The generator of the algebra of one column. -/
noncomputable abbrev colGen (l : Fin n) : QExt q n 1 := gen q l 0

/-- The old generators, on the first factor. -/
noncomputable def old (i : Fin n) (j : Fin m) : Module.End R (QExt q n m ⊗[R] QExt q n 1) :=
  TensorProduct.map (LinearMap.mulLeft R (gen q i j)) LinearMap.id

/-- The generators of the new column. -/
noncomputable def new (l : Fin n) : Module.End R (QExt q n m ⊗[R] QExt q n 1) :=
  ∑ b, TensorProduct.map (ell l b) (LinearMap.mulLeft R (colGen b))

theorem old_tmul (i : Fin n) (j : Fin m) (a : QExt q n m) (y : QExt q n 1) :
    old i j (a ⊗ₜ y) = (gen q i j * a) ⊗ₜ y := rfl

theorem new_tmul (l : Fin n) (a : QExt q n m) (y : QExt q n 1) :
    new l (a ⊗ₜ y) = ∑ b, ell l b a ⊗ₜ (colGen b * y) := by
  simp [new, LinearMap.sum_apply]

theorem new_one_tmul (l : Fin n) (y : QExt q n 1) :
    new l ((1 : QExt q n m) ⊗ₜ[R] y) = 1 ⊗ₜ (colGen l * y) := by
  rw [new_tmul, sum_eq_single l]
  · rw [ell_one, if_pos rfl]
  · intro b _ hb; rw [ell_one, if_neg hb.symm, TensorProduct.zero_tmul]
  · simp

/-- Moving a new generator past an old one. -/
theorem new_old (l i : Fin n) (j : Fin m) (w : QExt q n m ⊗[R] QExt q n 1) :
    new l (old i j w) = (if i = l then -((q⁻¹ : Rˣ) : R) else -1) • old i j (new l w)
      + if l < i then ((q : R) - ((q⁻¹ : Rˣ) : R)) • old l j (new i w) else 0 := by
  induction w with
  | add x y hx hy =>
    simp only [map_add, hx, hy, smul_add]
    split_ifs <;> abel
  | tmul a y =>
    simp only [old_tmul, new_tmul, ell_gen_mul, map_sum, smul_sum, TensorProduct.add_tmul,
      sum_add_distrib, TensorProduct.smul_tmul']
    congr 1
    split_ifs with h
    · rfl
    · simp

/-- The vectors `1 ⊗ y` generate everything under the old generators. -/
theorem old_induction (S : Submodule R (QExt q n m ⊗[R] QExt q n 1)) (h₁ : ∀ y, 1 ⊗ₜ y ∈ S)
    (hg : ∀ i j, ∀ w ∈ S, old i j w ∈ S) (w : QExt q n m ⊗[R] QExt q n 1) : w ∈ S := by
  induction w with
  | zero => exact S.zero_mem
  | add x y hx hy => exact S.add_mem hx hy
  | tmul a y =>
    exact induction_left (S := S.comap ((TensorProduct.mk R _ _).flip y)) (h₁ y)
      (fun i j a ha => hg i j _ ha) a

/-- Moves the new generators past the old ones and compares coefficients. -/
local macro "past" h₁:ident h₂:ident : tactic => `(tactic| (
  simp only [*, new_old, map_add, map_smul, if_true, if_false, lt_irrefl, not_lt_of_gt, ne_of_lt,
    ne_of_gt, add_zero, zero_add, map_zero, smul_zero, smul_add, smul_smul, $h₁:ident, $h₂:ident]
  try (match_scalars <;> grind)))

/-- The relations between two new generators, on all vectors. -/
theorem new_new (w : QExt q n m ⊗[R] QExt q n 1) : (∀ l, new l (new l w) = 0) ∧
    ∀ i l, i < l → new i (new l w) = (-(q : R)) • new l (new i w) := by
  let S : Submodule R (QExt q n m ⊗[R] QExt q n 1) :=
    { carrier := {w | (∀ l, new l (new l w) = 0) ∧
        ∀ i l, i < l → new i (new l w) = (-(q : R)) • new l (new i w)}
      zero_mem' := by simp
      add_mem' := fun {x y} hx hy => ⟨fun l => by rw [map_add, map_add, hx.1, hy.1, add_zero],
        fun i l h => by simp only [map_add, hx.2 i l h, hy.2 i l h, smul_add]⟩
      smul_mem' := fun r x hx => ⟨fun l => by rw [map_smul, map_smul, hx.1, smul_zero],
        fun i l h => by simp only [map_smul, hx.2 i l h, smul_comm r]⟩ }
  refine old_induction S (fun y => ⟨fun l => ?_, fun i l h => ?_⟩) (fun k j w hw => ?_) w
  · rw [new_one_tmul, new_one_tmul, ← mul_assoc, isQExt_gen.sq, zero_mul, TensorProduct.tmul_zero]
  · simp only [new_one_tmul, ← mul_assoc]
    rw [isQExt_gen.col 0 h, smul_mul_assoc, TensorProduct.tmul_smul]
  · obtain ⟨h₁, h₂⟩ := hw
    have e : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
    generalize hp : ((q⁻¹ : Rˣ) : R) = p at *
    constructor
    · intro l
      rcases lt_trichotomy l k with h | rfl | h <;> past h₁ h₂
    · intro i l hil
      rcases lt_trichotomy k i with h | rfl | h
      · have h' := h.trans hil
        past h₁ h₂
      · past h₁ h₂
      · rcases lt_trichotomy k l with h' | rfl | h' <;> past h₁ h₂

/-- The array of operators on `A ⊗ Λ`: the old columns, then the new one. -/
noncomputable def arr (i : Fin n) (j : Fin (m + 1)) :
    Module.End R (QExt q n m ⊗[R] QExt q n 1) :=
  Fin.lastCases (new i) (old i) j

@[simp] theorem arr_last (i : Fin n) :
    arr i (Fin.last m) = (new i : Module.End R (QExt q n m ⊗[R] QExt q n 1)) := by simp [arr]

@[simp] theorem arr_castSucc (i : Fin n) (j : Fin m) :
    arr i j.castSucc = (old i j : Module.End R (QExt q n m ⊗[R] QExt q n 1)) := by simp [arr]

/-- Left multiplication on the first factor. -/
noncomputable def leftMul :
    QExt q n m →ₐ[R] Module.End R (QExt q n m ⊗[R] QExt q n 1) :=
  AlgHom.ofLinearMap
    { toFun := fun a => TensorProduct.map (LinearMap.mulLeft R a) LinearMap.id
      map_add' := fun a b => TensorProduct.ext' fun x y => by simp [add_mul, TensorProduct.add_tmul]
      map_smul' := fun r a => TensorProduct.ext' fun x y => by simp [TensorProduct.smul_tmul'] }
    (TensorProduct.ext' fun x y => by simp)
    (fun a b => TensorProduct.ext' fun x y => by simp)

theorem leftMul_tmul (a b : QExt q n m) (y : QExt q n 1) :
    leftMul a (b ⊗ₜ y) = (a * b) ⊗ₜ y := rfl

theorem isQExt_old : IsQExt q (old (q := q) (n := n) (m := m)) := by
  have e : ∀ i j, old i j = leftMul (gen q (n := n) (m := m) i j) := fun _ _ => rfl
  have h := isQExt_gen (q := q) (n := n) (m := m)
  constructor
  · intro i j; rw [e, ← map_mul, h.sq, map_zero]
  · intro i l j hil; simp only [e, ← map_mul]; rw [h.col j hil, map_smul]
  · intro i j p hjp; simp only [e, ← map_mul]; rw [h.row i hjp, map_smul]
  · intro i l j p hil hjp; simp only [e, ← map_mul]; rw [h.comm hil hjp, map_neg]
  · intro i l j p hil hjp; simp only [e, ← map_mul]
    rw [h.cross hil hjp, map_add, map_neg, map_smul]

/-- **The array of `m + 1` columns satisfies the relations.** -/
theorem isQExt_arr : IsQExt q (arr (q := q) (n := n) (m := m)) := by
  have h := isQExt_old (q := q) (n := n) (m := m)
  have e : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  constructor
  · intro i j
    induction j using Fin.lastCases with
    | last => rw [arr_last]; exact LinearMap.ext fun w => (new_new w).1 i
    | cast j => rw [arr_castSucc]; exact h.sq i j
  · intro i l j hil
    induction j using Fin.lastCases with
    | last => simp only [arr_last]; exact LinearMap.ext fun w => (new_new w).2 i l hil
    | cast j => simp only [arr_castSucc]; exact h.col j hil
  · intro i j p hjp
    induction p using Fin.lastCases with
    | last =>
      induction j using Fin.lastCases with
      | last => exact absurd hjp (lt_irrefl _)
      | cast j =>
        rw [arr_last, arr_castSucc]
        refine LinearMap.ext fun w => ?_
        rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, new_old, if_pos rfl,
          if_neg (lt_irrefl _), add_zero, smul_smul, neg_mul_neg, mul_comm, e, one_smul]
    | cast p =>
      induction j using Fin.lastCases with
      | last => exact absurd hjp (Fin.castSucc_lt_last p).not_gt
      | cast j => simp only [arr_castSucc]; exact h.row i (Fin.castSucc_lt_castSucc_iff.1 hjp)
  · intro i l j p hil hjp
    induction p using Fin.lastCases with
    | last =>
      induction j using Fin.lastCases with
      | last => exact absurd hjp (lt_irrefl _)
      | cast j =>
        rw [arr_last, arr_castSucc]
        refine LinearMap.ext fun w => ?_
        rw [LinearMap.neg_apply, Module.End.mul_apply, Module.End.mul_apply, new_old,
          if_neg hil.ne, if_neg hil.not_gt, add_zero]
        module
    | cast p =>
      induction j using Fin.lastCases with
      | last => exact absurd hjp (Fin.castSucc_lt_last p).not_gt
      | cast j => simp only [arr_castSucc]; exact h.comm hil (Fin.castSucc_lt_castSucc_iff.1 hjp)
  · intro i l j p hil hjp
    induction j using Fin.lastCases with
    | last =>
      induction p using Fin.lastCases with
      | last => exact absurd hjp (lt_irrefl _)
      | cast p =>
        simp only [arr_last, arr_castSucc]
        refine LinearMap.ext fun w => ?_
        simp only [LinearMap.add_apply, LinearMap.neg_apply, LinearMap.smul_apply,
          Module.End.mul_apply, new_old, if_neg hil.ne', if_pos hil]
        module
    | cast j =>
      induction p using Fin.lastCases with
      | last => exact absurd hjp (Fin.castSucc_lt_last j).not_gt
      | cast p => simp only [arr_castSucc]; exact h.cross hil (Fin.castSucc_lt_castSucc_iff.1 hjp)

/-! ## The isomorphism `A(n, m+1) ≅ A(n, m) ⊗ A(n, 1)` -/

/-- An array restricted along an order embedding of the columns satisfies the relations. -/
theorem IsQExt.comp (h : IsQExt q z) {m' : ℕ} {f : Fin m' → Fin m} (hf : StrictMono f) :
    IsQExt q fun i j => z i (f j) :=
  ⟨fun i _ => h.sq i _, fun _ hil => h.col _ hil, fun i _ _ hjp => h.row i (hf hjp),
    fun hil hjp => h.comm hil (hf hjp), fun hil hjp => h.cross hil (hf hjp)⟩

/-- The first `m` columns. -/
noncomputable def incl : QExt q n m →ₐ[R] QExt q n (m + 1) :=
  lift (isQExt_gen.comp (Fin.strictMono_castSucc (n := m)))

/-- The last column. -/
noncomputable def last : QExt q n 1 →ₐ[R] QExt q n (m + 1) :=
  lift (isQExt_gen.comp (f := fun _ => Fin.last m) fun a b h =>
    absurd h (by rw [Subsingleton.elim a b]; exact lt_irrefl _))

@[simp] theorem incl_gen (i : Fin n) (j : Fin m) : incl (gen q i j) = gen q i j.castSucc := by
  simp [incl]

@[simp] theorem last_gen (i : Fin n) (j : Fin 1) :
    last (m := m) (gen q i j) = gen q i (Fin.last m) := by simp [last]

/-- Moving a generator of the last column past the other columns, in the algebra. -/
theorem gen_last_mul_incl (a : QExt q n m) : ∀ l : Fin n, gen q l (Fin.last m) * incl a
    = ∑ b, incl (ell l b a) * gen q b (Fin.last m) := by
  let S : Submodule R (QExt q n m) :=
    { carrier := {a | ∀ l : Fin n, gen q l (Fin.last m) * incl a
        = ∑ b, incl (ell l b a) * gen q b (Fin.last m)}
      zero_mem' := by simp
      add_mem' := fun {x y} hx hy l => by
        simp only [map_add, mul_add, add_mul, sum_add_distrib, hx l, hy l]
      smul_mem' := fun r x hx l => by
        simp only [map_smul, mul_smul_comm, smul_mul_assoc, hx l, smul_sum] }
  refine induction_left (S := S) (fun l => ?_) (fun i j a ha l => ?_) a
  · simp [ell_one]
  · have h := isQExt_gen (q := q) (n := n) (m := m + 1)
    have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have hl := Fin.castSucc_lt_last j
    have key : gen q l (Fin.last m) * gen q i j.castSucc
        = (if i = l then -((q⁻¹ : Rˣ) : R) else -1) • (gen q i j.castSucc * gen q l (Fin.last m))
          + if l < i then ((q : R) - ((q⁻¹ : Rˣ) : R)) •
            (gen q l j.castSucc * gen q i (Fin.last m)) else 0 := by
      rcases lt_trichotomy l i with hi | rfl | hi
      · rw [if_neg hi.ne', if_pos hi, neg_one_smul R, h.cross hi hl]
      · rw [if_pos rfl, if_neg (lt_irrefl _), add_zero, h.row l hl, smul_smul, neg_mul_neg,
          mul_comm, e, one_smul]
      · rw [if_neg hi.ne, if_neg hi.not_gt, add_zero, neg_one_smul R, h.comm hi hl, neg_neg]
    rw [map_mul, incl_gen, ← mul_assoc, key, add_mul, smul_mul_assoc, mul_assoc, ha l]
    simp only [ell_gen_mul, map_add, map_smul, map_mul, incl_gen, add_mul, sum_add_distrib,
      smul_mul_assoc, mul_assoc, ← mul_sum, ← smul_sum]
    congr 1
    split_ifs with hi
    · rw [smul_mul_assoc, mul_assoc, ha i]
      simp only [map_smul, map_mul, incl_gen, smul_mul_assoc, mul_assoc, ← mul_sum, ← smul_sum]
    · simp

/-- The multiplication `a ⊗ y ↦ a y`. -/
noncomputable def mulMap : QExt q n m ⊗[R] QExt q n 1 →ₗ[R] QExt q n (m + 1) :=
  TensorProduct.lift ((LinearMap.mul R _).compl₁₂ incl.toLinearMap last.toLinearMap)

theorem mulMap_tmul (a : QExt q n m) (y : QExt q n 1) :
    mulMap (a ⊗ₜ y) = incl a * last y := by simp [mulMap]

theorem mulMap_arr (i : Fin n) (j : Fin (m + 1)) (w : QExt q n m ⊗[R] QExt q n 1) :
    mulMap (arr i j w) = gen q i j * mulMap w := by
  induction w with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy, mul_add]
  | tmul a y =>
    induction j using Fin.lastCases with
    | last =>
      rw [arr_last, new_tmul, map_sum, mulMap_tmul, ← mul_assoc, gen_last_mul_incl, sum_mul]
      exact sum_congr rfl fun b _ => by rw [mulMap_tmul, map_mul, last_gen, mul_assoc]
    | cast j => rw [arr_castSucc, old_tmul, mulMap_tmul, mulMap_tmul, map_mul, incl_gen, mul_assoc]

/-- The action of `A(n, m+1)` on `A(n, m) ⊗ A(n, 1)`. -/
noncomputable def act : QExt q n (m + 1) →ₐ[R] Module.End R (QExt q n m ⊗[R] QExt q n 1) :=
  lift isQExt_arr

theorem mulMap_act (x : QExt q n (m + 1)) : ∀ w, mulMap (act x w) = x * mulMap w := by
  induction x using induction with
  | hs r => intro w; simp [Algebra.algebraMap_eq_smul_one]
  | hg i j => intro w; rw [act, lift_gen, mulMap_arr]
  | hm a b ha hb => intro w; rw [map_mul, Module.End.mul_apply, ha, hb, mul_assoc]
  | ha a b ha hb => intro w; rw [map_add, LinearMap.add_apply, map_add, ha, hb, add_mul]

theorem act_incl (a : QExt q n m) : act (incl a) = leftMul a := by
  have : (act (q := q) (n := n) (m := m)).comp incl = leftMul := by
    refine RingQuot.ringQuot_ext' (S := R) (s := Rel q n m) _ _ (FreeAlgebra.hom_ext (funext fun p => ?_))
    change act (incl (gen q p.1 p.2)) = leftMul (gen q p.1 p.2)
    rw [incl_gen, act, lift_gen, arr_castSucc]
    rfl
  exact AlgHom.congr_fun this a

theorem act_last (x : QExt q n 1) : ∀ y : QExt q n 1,
    act (last x) ((1 : QExt q n m) ⊗ₜ[R] y) = 1 ⊗ₜ (x * y) := by
  induction x using induction with
  | hs r => intro y; simp [Algebra.algebraMap_eq_smul_one]
  | hg i j =>
    intro y
    obtain rfl : j = 0 := Subsingleton.elim _ _
    rw [last_gen, act, lift_gen, arr_last, new_one_tmul]
  | hm a b ha hb => intro y; rw [map_mul, map_mul, Module.End.mul_apply, hb, ha, mul_assoc]
  | ha a b ha hb =>
    intro y
    rw [map_add, map_add, LinearMap.add_apply, ha, hb, add_mul, TensorProduct.tmul_add]

/-- **Flatness: `A(n, m) ⊗ A(n, 1) ≅ A(n, m+1)` by multiplication.** -/
noncomputable def mulEquiv : (QExt q n m ⊗[R] QExt q n 1) ≃ₗ[R] QExt q n (m + 1) :=
  LinearEquiv.ofLinear mulMap
    ((LinearMap.applyₗ ((1 : QExt q n m) ⊗ₜ[R] (1 : QExt q n 1))).comp act.toLinearMap)
    (LinearMap.ext fun x => by
      change mulMap (act x (1 ⊗ₜ 1)) = x
      rw [mulMap_act, mulMap_tmul, map_one, map_one, mul_one, mul_one])
    (TensorProduct.ext' fun a y => by
      change act (mulMap (a ⊗ₜ y)) (1 ⊗ₜ 1) = a ⊗ₜ y
      rw [mulMap_tmul, map_mul, Module.End.mul_apply, act_last, act_incl, leftMul_tmul, mul_one,
        mul_one])

theorem mulEquiv_tmul (a : QExt q n m) (y : QExt q n 1) :
    mulEquiv (a ⊗ₜ y) = incl a * last y := mulMap_tmul a y

end MathlibExt.QuantumExterior

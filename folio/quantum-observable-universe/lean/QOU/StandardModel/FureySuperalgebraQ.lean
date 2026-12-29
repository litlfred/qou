import QOU.PreTranscription.T2FureyRoadmapCore
import QOU.PreTranscription.T2FureySuperalgebraPeirce
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.BigOperators.Fin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# Furey superalgebra (2505.07923), part 1: operator products and the five cleared idempotents

See `FureySuperalgebra` for the overview.
-/

set_option autoImplicit false
set_option maxRecDepth 4000

namespace QOU.StandardModel.FureySuperalgebra

open QOU.PreTranscription.T2FureyRoadmapCore
open QOU.PreTranscription.T2FureySuperalgebraPeirce

/-! ## 1. Products of combinations -/

def mulLC (a b : LC) : LC := a.flatMap fun s => b.map fun t => (s.1 * t.1, comp s.2 t.2)

def scaleLC (c : Int) (a : LC) : LC := a.map fun t => (c * t.1, t.2)

section Sem
variable {R : Type*} [CommRing R]

theorem evalLC_map_left (s : Int × SP) (b : LC) (x : V R) :
    evalLC (b.map fun t => (s.1 * t.1, comp s.2 t.2)) x = (s.1 : R) • act s.2 (evalLC b x) := by
  induction b with
  | nil => funext j; simp [evalLC, act_zero]
  | cons t l ih =>
    simp only [List.map_cons, evalLC, ih, act_add, act_smul, act_comp]
    funext j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Int.cast_mul]; ring

theorem evalLC_mulLC (a b : LC) (x : V R) : evalLC (mulLC a b) x = evalLC a (evalLC b x) := by
  induction a with
  | nil => rfl
  | cons s l ih =>
    simp only [mulLC, List.flatMap_cons] at ih ⊢
    rw [evalLC_append, evalLC_map_left, ih]; rfl

theorem evalLC_scaleLC (c : Int) (a : LC) (x : V R) :
    evalLC (scaleLC c a) x = (c : R) • evalLC a x := by
  induction a with
  | nil => funext j; simp [scaleLC, evalLC]
  | cons t l ih =>
    simp only [scaleLC, List.map_cons, evalLC] at ih ⊢
    rw [ih]; funext j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Int.cast_mul]; ring

/-- The ring of additive endomorphisms of `R⁶⁴` (composition as product). All operators
below are moreover `R`-linear (`smulE_comm_op`). -/
abbrev EndV (R : Type*) [CommRing R] := AddMonoid.End (V R)

/-- The operator of a combination, as an additive endomorphism of `R⁶⁴`. -/
def op (l : LC) : EndV R where
  toFun := evalLC l
  map_zero' := by
    have h1 : (0 : R) • (0 : V R) = 0 := funext fun _ => mul_zero _
    have h2 : ∀ y : V R, (0 : R) • y = 0 := fun y => funext fun _ => zero_mul _
    have := evalLC_smul l (0 : R) 0
    rwa [h1, h2] at this
  map_add' := evalLC_add l

/-- Scalar multiplication by `c : R`, as an endomorphism. -/
def smulE (c : R) : EndV R where
  toFun := fun x => c • x
  map_zero' := funext fun _ => mul_zero c
  map_add' := fun x y => funext fun j => mul_add c (x j) (y j)

theorem smulE_mul (a b : R) : (smulE (a * b) : EndV R) = smulE a * smulE b :=
  AddMonoidHom.ext fun x => funext fun j => mul_assoc a b (x j)

theorem smulE_one : (smulE 1 : EndV R) = 1 := AddMonoidHom.ext fun x => funext fun j => one_mul (x j)

/-- Every `op l` is `R`-linear: it commutes with the scalar endomorphisms. -/
theorem smulE_comm_op (c : R) (l : LC) : (smulE c : EndV R) * op l = op l * smulE c :=
  AddMonoidHom.ext fun x =>
    show c • evalLC l x = evalLC l (c • x) from (evalLC_smul l c x).symm

theorem ofNat_eq_smulE (n : ℕ) [n.AtLeastTwo] :
    (OfNat.ofNat n : EndV R) = smulE (OfNat.ofNat n) :=
  AddMonoidHom.ext fun x => by
    rw [show (OfNat.ofNat n : EndV R) = ((OfNat.ofNat n : ℕ) : EndV R) from
      (Nat.cast_ofNat).symm, AddMonoid.End.natCast_apply]
    funext j
    show ((OfNat.ofNat n : ℕ) • x) j = (OfNat.ofNat n : R) * x j
    simp [nsmul_eq_mul]

theorem op_mulLC (a b : LC) : (op (mulLC a b) : EndV R) = op a * op b :=
  AddMonoidHom.ext fun x => evalLC_mulLC a b x

theorem op_scaleLC (c : Int) (a : LC) : (op (scaleLC c a) : EndV R) = smulE (c : R) * op a :=
  AddMonoidHom.ext fun x =>
    show evalLC (scaleLC c a) x = (c : R) • evalLC a x from evalLC_scaleLC c a x

theorem op_append (a b : LC) : (op (a ++ b) : EndV R) = op a + op b :=
  AddMonoidHom.ext fun x => evalLC_append a b x

theorem op_eq_of_lcEq {a b : LC} (h : lcEq a b = true) : (op a : EndV R) = op b :=
  AddMonoidHom.ext fun x => congrFun (evalLC_eq_of_lcEq h) x

theorem op_nil : (op [] : EndV R) = 0 := AddMonoidHom.ext fun _ => rfl

theorem op_id (c : Int) : (op [(c, idSP)] : EndV R) = smulE (c : R) :=
  AddMonoidHom.ext fun x => by
    show evalLC [(c, idSP)] x = _
    simp only [evalLC, act_idSP, add_zero]; rfl

end Sem

/-! ## 2. The five idempotents -/

/-- `ιL₇`, `ιR₇`, `K = L₂L₆L₇`. -/
def iL7 : SP := comp Ci (Lo 7)
def iR7 : SP := comp Ci (Ro 7)
def Kop : SP := cprod [Lo 2, Lo 6, Lo 7]

/-- `1 ± m`. -/
def onePlus (m : SP) : LC := [(1, idSP), (1, m)]
def oneMinus (m : SP) : LC := [(1, idSP), (-1, m)]

/-- Cleared idempotents `Q a = 8 s_a`:
`Q₁ = 2(1+ιL₇)(1+ιR₇)`, `Q₂ = 2(1+ιL₇)(1−ιR₇)`, `Q₃ = (1−ιL₇)(1+ιR₇)(1+K)`,
`Q₄ = (1−ιL₇)(1+ιR₇)(1−K)`, `Q₅ = 2(1−ιL₇)(1−ιR₇)`. -/
def Q : Fin 5 → LC
  | 0 => scaleLC 2 (mulLC (onePlus iL7) (onePlus iR7))
  | 1 => scaleLC 2 (mulLC (onePlus iL7) (oneMinus iR7))
  | 2 => mulLC (mulLC (oneMinus iL7) (onePlus iR7)) (onePlus Kop)
  | 3 => mulLC (mulLC (oneMinus iL7) (onePlus iR7)) (oneMinus Kop)
  | 4 => scaleLC 2 (mulLC (oneMinus iL7) (oneMinus iR7))

theorem K_sq : comp Kop Kop = idSP := by decide +kernel
theorem K_L7 : comp Kop (Lo 7) = comp (Lo 7) Kop := by decide +kernel
theorem K_R7 : comp Kop (Ro 7) = comp (Ro 7) Kop := by decide +kernel
theorem Ci_L7 : comp Ci (Lo 7) = comp (Lo 7) Ci := by decide +kernel
theorem Ci_R7 : comp Ci (Ro 7) = comp (Ro 7) Ci := by decide +kernel
theorem iL7_sq : comp iL7 iL7 = idSP := by decide +kernel
theorem iR7_sq : comp iR7 iR7 = idSP := by decide +kernel

theorem iL7_iR7 : comp iL7 iR7 = comp iR7 iL7 := by decide +kernel
theorem iL7_K : comp iL7 Kop = comp Kop iL7 := by decide +kernel
theorem iR7_K : comp iR7 Kop = comp Kop iR7 := by decide +kernel

/-- Real traces `tr Q_a` (`gramZ idSP lc = tr`, see `trace_meaning`);
`tr s_a = tr Q_a / 8 = (8, 24, 16, 8, 8)`, i.e. complex ranks `(4, 12, 8, 4, 4)` of `s_a` on
`A ≅ ℂ³²` — two copies of ranks `(2, 6, 4, 2, 2)`. -/
theorem Q_traces :
    (gramZ idSP (Q 0), gramZ idSP (Q 1), gramZ idSP (Q 2), gramZ idSP (Q 3), gramZ idSP (Q 4)) =
      (64, 192, 128, 64, 64) := by decide +kernel

theorem trace_meaning {R : Type*} [CommRing R] (lc : LC) :
    pairT idSP (evalLC (R := R) lc) = (gramZ idSP lc : R) := pairT_evalLC idSP lc

/-! ### Abstract idempotent algebra: three commuting involutions -/

/-- The cleared idempotents as polynomials in three elements `u, v, w`. -/
def QP {A : Type*} [Ring A] (u v w : A) : Fin 5 → A
  | 0 => 2 * ((1 + u) * (1 + v))
  | 1 => 2 * ((1 + u) * (1 - v))
  | 2 => (1 - u) * (1 + v) * (1 + w)
  | 3 => (1 - u) * (1 + v) * (1 - w)
  | 4 => 2 * ((1 - u) * (1 - v))

/-- For three pairwise commuting involutions `u, v, w` in any ring:
`Q_a Q_b = 8 δ_ab Q_a` and `Σ Q_a = 8`. -/
theorem QP_rel {A : Type*} [Ring A] (u v w : A) (hu : u * u = 1) (hv : v * v = 1)
    (hw : w * w = 1) (huv : u * v = v * u) (huw : u * w = w * u) (hvw : v * w = w * v) :
    (∀ a b, QP u v w a * QP u v w b = if a = b then 8 * QP u v w a else 0) ∧
      QP u v w 0 + QP u v w 1 + QP u v w 2 + QP u v w 3 + QP u v w 4 = 8 := by
  have hc : ∀ x ∈ ({u, v, w} : Set A), ∀ y ∈ ({u, v, w} : Set A), x * y = y * x := by
    intro x hx y hy
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
      first | rfl | exact huv | exact huv.symm | exact huw | exact huw.symm | exact hvw | exact hvw.symm
  letI : CommRing (Subring.closure ({u, v, w} : Set A)) :=
    { (inferInstance : Ring (Subring.closure ({u, v, w} : Set A))) with
      mul_comm := (Subring.isMulCommutative_closure (s := ({u, v, w} : Set A))
        fun x hx y hy _ => hc x hx y hy).is_comm.comm }
  let U : Subring.closure ({u, v, w} : Set A) := ⟨u, Subring.subset_closure (by simp)⟩
  let V : Subring.closure ({u, v, w} : Set A) := ⟨v, Subring.subset_closure (by simp)⟩
  let W : Subring.closure ({u, v, w} : Set A) := ⟨w, Subring.subset_closure (by simp)⟩
  have hU : U * U = 1 := Subtype.ext hu
  have hV : V * V = 1 := Subtype.ext hv
  have hW : W * W = 1 := Subtype.ext hw
  have h00 : QP U V W 0 * QP U V W 0 = 8 * QP U V W 0 := by
    simp only [QP]; linear_combination (4*V^2 + 8*V + 4) * hU + (8*U + 8) * hV
  have h01 : QP U V W 0 * QP U V W 1 = 0 := by
    simp only [QP]; linear_combination (4 - 4*V^2) * hU + (-8*U - 8) * hV
  have h02 : QP U V W 0 * QP U V W 2 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W - 2*V^2 - 4*V*W - 4*V - 2*W - 2) * hU
  have h03 : QP U V W 0 * QP U V W 3 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W - 2*V^2 + 4*V*W - 4*V + 2*W - 2) * hU
  have h04 : QP U V W 0 * QP U V W 4 = 0 := by
    simp only [QP]; linear_combination (4*V^2 - 4) * hU
  have h10 : QP U V W 1 * QP U V W 0 = 0 := by
    simp only [QP]; linear_combination (4 - 4*V^2) * hU + (-8*U - 8) * hV
  have h11 : QP U V W 1 * QP U V W 1 = 8 * QP U V W 1 := by
    simp only [QP]; linear_combination (4*V^2 - 8*V + 4) * hU + (8*U + 8) * hV
  have h12 : QP U V W 1 * QP U V W 2 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W + 2*V^2 - 2*W - 2) * hU
  have h13 : QP U V W 1 * QP U V W 3 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W + 2*V^2 + 2*W - 2) * hU
  have h14 : QP U V W 1 * QP U V W 4 = 0 := by
    simp only [QP]; linear_combination (-4*V^2 + 8*V - 4) * hU
  have h20 : QP U V W 2 * QP U V W 0 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W - 2*V^2 - 4*V*W - 4*V - 2*W - 2) * hU
  have h21 : QP U V W 2 * QP U V W 1 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W + 2*V^2 - 2*W - 2) * hU
  have h22 : QP U V W 2 * QP U V W 2 = 8 * QP U V W 2 := by
    simp only [QP]; linear_combination (V^2*W^2 + 2*V^2*W + V^2 + 2*V*W^2 + 4*V*W + 2*V + W^2 + 2*W + 1) * hU + (-2*U*W^2 - 4*U*W - 2*U + 2*W^2 + 4*W + 2) * hV + (-4*U*V - 4*U + 4*V + 4) * hW
  have h23 : QP U V W 2 * QP U V W 3 = 0 := by
    simp only [QP]; linear_combination (-V^2*W^2 + V^2 - 2*V*W^2 + 2*V - W^2 + 1) * hU + (2*U*W^2 - 2*U - 2*W^2 + 2) * hV + (4*U*V + 4*U - 4*V - 4) * hW
  have h24 : QP U V W 2 * QP U V W 4 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W - 2*V^2 + 2*W + 2) * hU + (4*U*W + 4*U - 4*W - 4) * hV
  have h30 : QP U V W 3 * QP U V W 0 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W - 2*V^2 + 4*V*W - 4*V + 2*W - 2) * hU
  have h31 : QP U V W 3 * QP U V W 1 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W + 2*V^2 + 2*W - 2) * hU
  have h32 : QP U V W 3 * QP U V W 2 = 0 := by
    simp only [QP]; linear_combination (-V^2*W^2 + V^2 - 2*V*W^2 + 2*V - W^2 + 1) * hU + (2*U*W^2 - 2*U - 2*W^2 + 2) * hV + (4*U*V + 4*U - 4*V - 4) * hW
  have h33 : QP U V W 3 * QP U V W 3 = 8 * QP U V W 3 := by
    simp only [QP]; linear_combination (V^2*W^2 - 2*V^2*W + V^2 + 2*V*W^2 - 4*V*W + 2*V + W^2 - 2*W + 1) * hU + (-2*U*W^2 + 4*U*W - 2*U + 2*W^2 - 4*W + 2) * hV + (-4*U*V - 4*U + 4*V + 4) * hW
  have h34 : QP U V W 3 * QP U V W 4 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W - 2*V^2 - 2*W + 2) * hU + (-4*U*W + 4*U + 4*W - 4) * hV
  have h40 : QP U V W 4 * QP U V W 0 = 0 := by
    simp only [QP]; linear_combination (4*V^2 - 4) * hU
  have h41 : QP U V W 4 * QP U V W 1 = 0 := by
    simp only [QP]; linear_combination (-4*V^2 + 8*V - 4) * hU
  have h42 : QP U V W 4 * QP U V W 2 = 0 := by
    simp only [QP]; linear_combination (-2*V^2*W - 2*V^2 + 2*W + 2) * hU + (4*U*W + 4*U - 4*W - 4) * hV
  have h43 : QP U V W 4 * QP U V W 3 = 0 := by
    simp only [QP]; linear_combination (2*V^2*W - 2*V^2 - 2*W + 2) * hU + (-4*U*W + 4*U + 4*W - 4) * hV
  have h44 : QP U V W 4 * QP U V W 4 = 8 * QP U V W 4 := by
    simp only [QP]; linear_combination (4*V^2 - 8*V + 4) * hU + (8 - 8*U) * hV
  have hs : QP U V W 0 + QP U V W 1 + QP U V W 2 + QP U V W 3 + QP U V W 4 = 8 := by
    simp only [QP]; ring
  refine ⟨fun a b => ?_, congrArg Subtype.val hs⟩
  fin_cases a <;> fin_cases b <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    Fin.isValue, if_true, Fin.reduceEq, if_false]
  exacts [congrArg Subtype.val h00, congrArg Subtype.val h01, congrArg Subtype.val h02,
    congrArg Subtype.val h03, congrArg Subtype.val h04,
    congrArg Subtype.val h10, congrArg Subtype.val h11, congrArg Subtype.val h12,
    congrArg Subtype.val h13, congrArg Subtype.val h14,
    congrArg Subtype.val h20, congrArg Subtype.val h21, congrArg Subtype.val h22,
    congrArg Subtype.val h23, congrArg Subtype.val h24,
    congrArg Subtype.val h30, congrArg Subtype.val h31, congrArg Subtype.val h32,
    congrArg Subtype.val h33, congrArg Subtype.val h34,
    congrArg Subtype.val h40, congrArg Subtype.val h41, congrArg Subtype.val h42,
    congrArg Subtype.val h43, congrArg Subtype.val h44]

/-! ### The concrete operators -/

section Concrete
variable {R : Type*} [CommRing R]

theorem op_single_mul (m n : SP) :
    (op [(1, m)] : EndV R) * op [(1, n)] = op [(1, comp m n)] := by
  rw [← op_mulLC]; rfl

theorem op_single_id : (op [(1, idSP)] : EndV R) = 1 := by
  rw [op_id, Int.cast_one, smulE_one]

theorem op_onePlus (m : SP) :
    (op (onePlus m) : EndV R) = 1 + op [(1, m)] := by
  rw [show onePlus m = [(1, idSP)] ++ [(1, m)] from rfl, op_append, op_single_id]

theorem op_oneMinus (m : SP) :
    (op (oneMinus m) : EndV R) = 1 - op [(1, m)] := AddMonoidHom.ext fun x => by
  funext j
  show evalLC (oneMinus m) x j = x j - evalLC [(1, m)] x j
  simp only [oneMinus, evalLC, act_idSP, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    Pi.zero_apply]
  push_cast; ring

theorem op_two (X : EndV R) : smulE ((2 : Int) : R) * X = 2 * X := by
  rw [Int.cast_ofNat, ofNat_eq_smulE]

/-- `u = ιL₇`, `v = ιR₇`, `w = K` as operators. -/
def uu : EndV R := op [(1, iL7)]
def vv : EndV R := op [(1, iR7)]
def ww : EndV R := op [(1, Kop)]

theorem op_Q (a : Fin 5) : (op (Q a) : EndV R) = QP uu vv ww a := by
  fin_cases a <;>
  simp only [Q, QP, op_scaleLC, op_mulLC, op_onePlus, op_oneMinus, op_two, uu, vv, ww]

theorem QP_concrete :
    (∀ a b, QP (uu (R := R)) vv ww a * QP uu vv ww b = if a = b then 8 * QP uu vv ww a else 0) ∧
      QP (uu (R := R)) vv ww 0 + QP uu vv ww 1 + QP uu vv ww 2 + QP uu vv ww 3 + QP uu vv ww 4
        = 8 := by
  apply QP_rel
  · rw [uu, op_single_mul, iL7_sq, op_single_id]
  · rw [vv, op_single_mul, iR7_sq, op_single_id]
  · rw [ww, op_single_mul, K_sq, op_single_id]
  · rw [uu, vv, op_single_mul, op_single_mul, iL7_iR7]
  · rw [uu, ww, op_single_mul, op_single_mul, iL7_K]
  · rw [vv, ww, op_single_mul, op_single_mul, iR7_K]

end Concrete

/-! ## 3. The `ℤ₂⁵` grading over any ring with `8` invertible -/

section Grading
variable {R : Type*} [CommRing R] [Invertible (8 : R)]

/-- Furey's idempotents `s_a = Q_a / 8` (`R`-linear: `smulE_comm_op`). -/
noncomputable def s (a : Fin 5) : EndV R := smulE (⅟8 : R) * op (Q a)

omit [Invertible (8 : R)] in
theorem eight_smul (X : EndV R) : (8 : EndV R) * X = smulE (8 : R) * X := by
  rw [ofNat_eq_smulE]

omit [Invertible (8 : R)] in
theorem smulE_comm_QP (c : R) (a : Fin 5) :
    QP (uu (R := R)) vv ww a * smulE c = smulE c * QP uu vv ww a := by
  rw [← op_Q, smulE_comm_op]

theorem complete_s : Complete (s (R := R)) where
  idem a := by
    unfold s
    have := (QP_concrete (R := R)).1 a a
    rw [if_pos rfl] at this
    rw [op_Q, show smulE (⅟8 : R) * QP uu vv ww a * (smulE (⅟8 : R) * QP uu vv ww a)
        = smulE (⅟8 : R) * ((QP uu vv ww a * smulE (⅟8 : R)) * QP uu vv ww a) by
          simp only [mul_assoc],
      smulE_comm_QP, mul_assoc, this, eight_smul, ← mul_assoc, ← mul_assoc, ← smulE_mul,
      ← smulE_mul, mul_assoc (⅟8 : R), invOf_mul_self, mul_one]
  orth a b h := by
    unfold s
    have := (QP_concrete (R := R)).1 a b
    rw [if_neg h] at this
    rw [op_Q, op_Q, show smulE (⅟8 : R) * QP uu vv ww a * (smulE (⅟8 : R) * QP uu vv ww b)
        = smulE (⅟8 : R) * ((QP uu vv ww a * smulE (⅟8 : R)) * QP uu vv ww b) by
          simp only [mul_assoc],
      smulE_comm_QP, mul_assoc, this, mul_zero, mul_zero]
  sum_one := by
    rw [Fin.sum_univ_five]
    unfold s
    rw [← mul_add, ← mul_add, ← mul_add, ← mul_add, op_Q, op_Q, op_Q, op_Q, op_Q,
      (QP_concrete (R := R)).2, ofNat_eq_smulE, ← smulE_mul, invOf_mul_self, smulE_one]

/-- **The `ℤ₂⁵` grading is respected by the Jordan product** (Furey 2505.07923). -/
theorem grading_jordan {d d' : Fin 5 → ZMod 2} {x y : EndV R}
    (hx : IsHom s d x) (hy : IsHom s d' y) : IsHom s (d + d') (x * y + y * x) :=
  isHom_jordan complete_s hx hy

/-- Every operator is the sum of its `32` homogeneous components. -/
theorem grading_decomp (x : EndV R) : ∑ d, comp s d x = x := sum_comp complete_s x

/-- The grading-preserving (degree-`0`) part is the commutant of `s₁,…,s₅`. -/
theorem grading_zero_iff (x : EndV R) :
    (∀ a, s a * x = x * s a) ↔ IsHom s 0 x := commute_iff_isHom_zero complete_s x

end Grading

end QOU.StandardModel.FureySuperalgebra

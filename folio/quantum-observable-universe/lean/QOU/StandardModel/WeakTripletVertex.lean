import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Commute.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Pi

/-!
# The weak triplet and its vertex

`def:w-boson`. `V` has basis `u, d` (index `0, 1`) and `σ` is the crossing on two strands.

**A word is neutral.** An operator that commutes with the crossing commutes with every power of it
(`charge_commutes_word`), so `σ⁴` cannot raise charge. On the triplet channel `σ⁴` is the scalar
`q⁴` and on the singlet channel `q⁻⁴` (`word_on_triplet`, `word_on_singlet`), and `σ⁴ = 1` when
`q² = 1` (`word_at_one`).

**The two crossings contain the same `X`.** With `e = q - σ` and `X = (q + q⁻¹) e - 1`, both
crossings are a scalar minus `X` (`crossing_exchange`, `crossing_inv_exchange`). `X` is `-1` on the
triplet and `[2]² - 1` on the singlet (`exchange_values`). That it is the exchange of one triplet
between the strands is a reading, not a theorem here.

**The two strands.** `cross` is the crossing on the states of two strands. The triplet is the kernel
of `q - σ` (`triplet_iff`) and the singlet is the eigenvector for `-q⁻¹` (`cross_cup`).

**The vertex.** `vertex q` maps two strands and a third to one strand. It commutes with the raising
and lowering operators of the isospin quantum group (`vertex_raise`, `vertex_lower`), conserves
charge (`vertex_neutral`) and vanishes on the singlet of the first two strands (`vertex_cup`), so
it factors through their triplet. It is the only such map up to scale (`vertex_unique`, over any
commutative ring with `q` a unit). It takes `W⁺ ⊗ d` to `u` and `W⁻ ⊗ u` to `d` (`absorb_plus`,
`absorb_minus`). There is no such map to a singlet (`no_singlet_vertex`).

The first two strands stand for `V ⊗ V*`, with `V*` identified with `V` as a module of the isospin
quantum group. The hypercharge of `V*` is not visible here. That the triplet is the W boson is a
reading, not a theorem. The scale of the vertex is not fixed.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeakTripletVertex

section Word

variable {A : Type*} [Ring A]

/-- What commutes with the crossing commutes with the word `σ⁴`. -/
theorem charge_commutes_word (σ k : A) (h : Commute k σ) : Commute k (σ ^ 4) :=
  h.pow_right 4

variable {R : Type*} [CommRing R] [Algebra R A]

/-- On the triplet channel, the image of `σ + q⁻¹`, the word `σ⁴` is the scalar `q⁴`. -/
theorem word_on_triplet (q qi : R) (hq : q * qi = 1) (σ : A)
    (hecke : σ * σ = (q - qi) • σ + 1) :
    σ ^ 4 * (σ + qi • 1) = q ^ 4 • (σ + qi • 1) := by
  have h1 : σ * (σ + qi • 1) = q • (σ + qi • 1) := by
    rw [mul_add, hecke, mul_smul_comm, mul_one, smul_add, smul_smul, hq, one_smul, sub_smul]
    abel
  simp only [pow_succ, pow_zero, one_mul, mul_assoc, h1, mul_smul_comm, smul_smul]

/-- On the singlet channel, the image of `e = q - σ`, the word `σ⁴` is the scalar `q⁻⁴`. -/
theorem word_on_singlet (q qi : R) (hq : q * qi = 1) (σ : A)
    (hecke : σ * σ = (q - qi) • σ + 1) :
    σ ^ 4 * (q • 1 - σ) = qi ^ 4 • (q • 1 - σ) := by
  have h1 : σ * (q • 1 - σ) = (-qi) • (q • 1 - σ) := by
    rw [mul_sub, hecke, mul_smul_comm, mul_one, smul_sub, smul_smul, neg_mul, mul_comm qi, hq,
      sub_smul, neg_smul, neg_smul, one_smul]
    abel
  simp only [pow_succ, pow_zero, one_mul, mul_assoc, h1, mul_smul_comm, smul_smul,
    neg_mul, mul_neg, neg_neg]

/-- When `q = q⁻¹` the word `σ⁴` is the identity. -/
theorem word_at_one (q qi : R) (h : q = qi) (σ : A) (hecke : σ * σ = (q - qi) • σ + 1) :
    σ ^ 4 = 1 := by
  have h2 : σ * σ = 1 := by rw [hecke, h, sub_self, zero_smul, zero_add]
  rw [show (4 : ℕ) = 2 + 2 from rfl, pow_add, pow_two, h2, one_mul]

/-- The element `X = [2] e - 1`, with `e = q - σ`. It is read as a triplet exchange. -/
def exchange (q qi : R) (σ : A) : A := (q + qi) • (q • 1 - σ) - 1

/-- A crossing, times `[2]`, is a scalar minus `X`. -/
theorem crossing_exchange (q qi : R) (hq : q * qi = 1) (σ : A) :
    (q + qi) • σ = q ^ 2 • (1 : A) - exchange q qi σ := by
  have h : (q + qi) * q = q ^ 2 + 1 := by linear_combination hq
  rw [exchange, smul_sub, smul_smul, h]
  module

/-- The inverse crossing `σ - (q - q⁻¹)` is a scalar minus the same `X`. -/
theorem crossing_inv_exchange (q qi : R) (hq : q * qi = 1) (σ : A) :
    (q + qi) • (σ - (q - qi) • 1) = qi ^ 2 • (1 : A) - exchange q qi σ := by
  have h : (q + qi) * (q - qi) = q ^ 2 - qi ^ 2 := by ring
  rw [smul_sub, crossing_exchange q qi hq, smul_smul, h]
  module

end Word

section Vertex

variable {R : Type*} [CommRing R]

/-- States of one, two and three strands. -/
abbrev V1 (R : Type*) := Fin 2 → R
abbrev V2 (R : Type*) := Fin 2 → Fin 2 → R
abbrev V3 (R : Type*) := Fin 2 → Fin 2 → Fin 2 → R

/-- Basis states. -/
def b1 (i : Fin 2) : V1 R := fun a => if a = i then 1 else 0
def b2 (i j : Fin 2) : V2 R := fun a b => if a = i ∧ b = j then 1 else 0
def b3 (i j k : Fin 2) : V3 R := fun a b c => if a = i ∧ b = j ∧ c = k then 1 else 0

/-- The inverse of the charge operator: `u ↦ q⁻¹ u`, `d ↦ q d`. -/
def ki (q qi : R) : Fin 2 → R := ![qi, q]
/-- The charge operator: `u ↦ q u`, `d ↦ q⁻¹ d`. -/
def kk (q qi : R) : Fin 2 → R := ![q, qi]

/-- Raising `d ↦ u` and lowering `u ↦ d` on one strand. -/
def raise (f : V1 R) : V1 R := ![f 1, 0]
def lower (f : V1 R) : V1 R := ![0, f 0]

/-- Raising on two and three strands, by the coproduct `E ⊗ 1 + K⁻¹ ⊗ E`. -/
def raise2 (q qi : R) (f : V2 R) : V2 R := fun i j =>
  raise (fun a => f a j) i + ki q qi i * raise (fun b => f i b) j
def raise3 (q qi : R) (f : V3 R) : V3 R := fun i j k =>
  raise (fun a => f a j k) i + ki q qi i * raise (fun b => f i b k) j
    + ki q qi i * ki q qi j * raise (fun c => f i j c) k

/-- Lowering on two and three strands, by the coproduct `F ⊗ K + 1 ⊗ F`. -/
def lower2 (q qi : R) (f : V2 R) : V2 R := fun i j =>
  lower (fun a => f a j) i * kk q qi j + lower (fun b => f i b) j
def lower3 (q qi : R) (f : V3 R) : V3 R := fun i j k =>
  lower (fun a => f a j k) i * kk q qi j * kk q qi k + lower (fun b => f i b k) j * kk q qi k
    + lower (fun c => f i j c) k

/-- The singlet `q·ud - du` of two strands, and beside a third strand. -/
def cup (q : R) : V2 R := fun i j => q * b2 0 1 i j - b2 1 0 i j
def cup3 (q : R) (v : V1 R) : V3 R := fun i j k => cup q i j * v k

/-- The crossing of two strands: `uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + (q - q⁻¹) du`, `dd ↦ q dd`. -/
def cross (q qi : R) (f : V2 R) : V2 R :=
  ![![q * f 0 0, f 1 0], ![f 0 1 + (q - qi) * f 1 0, q * f 1 1]]

/-- The crossing satisfies the Hecke relation and commutes with raising and lowering. -/
theorem cross_hecke (q qi : R) (hq : q * qi = 1) (f : V2 R) :
    cross q qi (cross q qi f) = (q - qi) • cross q qi f + f := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross]
  · linear_combination f 0 0 * hq
  · ring
  · ring
  · linear_combination f 1 1 * hq

theorem cross_raise (q qi : R) (hq : q * qi = 1) (f : V2 R) :
    cross q qi (raise2 q qi f) = raise2 q qi (cross q qi f) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross, raise2, raise, ki]
  · linear_combination f 0 1 * hq
  · linear_combination -f 1 1 * hq

theorem cross_lower (q qi : R) (hq : q * qi = 1) (f : V2 R) :
    cross q qi (lower2 q qi f) = lower2 q qi (cross q qi f) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross, lower2, lower, kk]
  all_goals first
    | ring1
    | linear_combination -f 0 0 * hq
    | linear_combination f 0 1 * hq

/-- The **triplet** is the kernel of `q - σ`: the combinations of `uu`, `ud + q·du` and `dd`. -/
theorem triplet_iff (q qi : R) (hq : q * qi = 1) (f : V2 R) :
    cross q qi f = q • f ↔ f 1 0 = q * f 0 1 := by
  constructor
  · intro h
    simpa [cross] using congrFun (congrFun h 0) 1
  · intro h
    funext i j
    fin_cases i <;> fin_cases j <;> simp [cross]
    · exact h
    · linear_combination -qi * h - f 0 1 * hq

/-- The singlet is the eigenvector of the crossing for `-q⁻¹`. -/
theorem cross_cup (q qi : R) (hq : q * qi = 1) : cross q qi (cup q) = -qi • cup q := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross, cup, b2]
  linear_combination -hq

theorem cross_smul (q qi c : R) (f : V2 R) : cross q qi (c • f) = c • cross q qi f := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross] <;> ring

/-- The word `σ⁴` on the triplet and on the singlet of two strands. -/
theorem cross_word (q qi : R) (hq : q * qi = 1) :
    (∀ f, cross q qi f = q • f → (cross q qi)^[4] f = q ^ 4 • f) ∧
      (cross q qi)^[4] (cup q) = qi ^ 4 • cup q := by
  constructor
  · intro f h
    simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, h, cross_smul,
      smul_smul]
    congr 1
    ring
  · simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, cross_cup q qi hq,
      cross_smul, smul_smul]
    congr 1
    ring

/-- The total charge operator `K ⊗ K` of two strands. -/
def charge2 (q qi : R) (f : V2 R) : V2 R := fun i j => kk q qi i * kk q qi j * f i j

/-- The crossing commutes with the total charge. -/
theorem cross_charge (q qi : R) (f : V2 R) :
    cross q qi (charge2 q qi f) = charge2 q qi (cross q qi f) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [cross, charge2, kk] <;> ring

/-- So the word `σ⁴` commutes with the total charge. -/
theorem cross_word_charge (q qi : R) (f : V2 R) :
    (cross q qi)^[4] (charge2 q qi f) = charge2 q qi ((cross q qi)^[4] f) := by
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, cross_charge]

/-- `X = [2] (q - σ) - 1` is `-1` on the triplet and `[2]² - 1` on the singlet. -/
theorem exchange_values (q qi : R) (hq : q * qi = 1) :
    (∀ f : V2 R, cross q qi f = q • f → (q + qi) • (q • f - cross q qi f) - f = -f) ∧
      (q + qi) • (q • cup q - cross q qi (cup q)) - cup q = ((q + qi) ^ 2 - 1) • cup q := by
  constructor
  · intro f h
    rw [h]; simp
  · rw [cross_cup q qi hq]; module

/-- When `q + q⁻¹` is a unit, two strands are the sum of the triplet and the singlet: every state is
in one way a state of the triplet plus a multiple of the singlet. -/
theorem triplet_add_singlet (q qi : R) (hq : q * qi = 1) (h2 : IsUnit (q + qi)) (f : V2 R) :
    ∃! c : R, cross q qi (f - c • cup q) = q • (f - c • cup q) := by
  obtain ⟨n, hn⟩ := h2.exists_right_inv
  have key : ∀ c : R, cross q qi (f - c • cup q) = q • (f - c • cup q) ↔
      q * (q + qi) * c = q * f 0 1 - f 1 0 := by
    intro c
    rw [triplet_iff q qi hq]
    simp [cup, b2]
    constructor <;> intro h
    · linear_combination h + c * hq
    · linear_combination h - c * hq
  refine ⟨qi * n * (q * f 0 1 - f 1 0), (key _).2 ?_, fun c hc => ?_⟩
  · linear_combination (q * f 0 1 - f 1 0) * ((q + qi) * n * hq + hn)
  · have := (key c).1 hc
    linear_combination qi * n * this - c * ((q + qi) * n * hq + hn)

/-- The vertex: two strands in the triplet are absorbed by a third. -/
def vertex (q : R) : V3 R →+ V1 R where
  toFun f := ![-(q * (q ^ 2 + 1)) * f 0 0 1 + f 0 1 0 + q * f 1 0 0,
    -q ^ 2 * f 0 1 1 - q ^ 3 * f 1 0 1 + (q ^ 2 + 1) * f 1 1 0]
  map_zero' := by ext i; fin_cases i <;> simp
  map_add' f g := by ext i; fin_cases i <;> simp <;> ring

/-- The vertex commutes with scalars. -/
theorem vertex_smul (q c : R) (f : V3 R) : vertex q (c • f) = c • vertex q f := by
  ext i
  fin_cases i <;> simp [vertex] <;> ring

theorem vertex_raise (q qi : R) (hq : q * qi = 1) (f : V3 R) :
    vertex q (raise3 q qi f) = raise (vertex q f) := by
  ext i
  fin_cases i <;> simp [vertex, raise3, raise, ki]
  · linear_combination (q * f 1 0 1 - q ^ 2 * f 0 1 1) * hq
  · ring

theorem vertex_lower (q qi : R) (hq : q * qi = 1) (f : V3 R) :
    vertex q (lower3 q qi f) = lower (vertex q f) := by
  ext i
  fin_cases i <;> simp [vertex, lower3, lower, kk]
  · ring
  · linear_combination ((q ^ 2 + 1) * f 0 1 0 - (q + q ^ 3) * f 0 0 1) * hq

/-- The vertex vanishes when the first two strands are in the singlet. -/
theorem vertex_cup (q : R) (v : V1 R) : vertex q (cup3 q v) = 0 := by
  ext i
  fin_cases i <;> simp [vertex, cup3, cup, b2]
  all_goals ring

/-- `W⁺` is `uu`: with `d` it gives `u`. -/
theorem absorb_plus (q : R) : vertex q (b3 0 0 1) = -(q * (q ^ 2 + 1)) • b1 0 := by
  ext i
  fin_cases i <;> simp [vertex, b3, b1]

/-- `W⁻` is `dd`: with `u` it gives `d`. -/
theorem absorb_minus (q : R) : vertex q (b3 1 1 0) = (q ^ 2 + 1) • b1 1 := by
  ext i
  fin_cases i <;> simp [vertex, b3, b1]

/-- Charge conservation: a map from three strands to one that keeps the number of `d`s, less the
one pair absorbed. -/
def Neutral (φ : V3 R →+ V1 R) : Prop :=
  ∀ i j k l : Fin 2, (i : ℕ) + j + k ≠ l + 1 → φ (b3 i j k) l = 0

theorem vertex_neutral (q : R) : Neutral (vertex q) := by
  intro i j k l h
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp_all [vertex, b3]

/-- Every state of three strands is the sum of its basis states. -/
theorem expand (f : V3 R) : f = ∑ i, ∑ j, ∑ k, f i j k • b3 i j k := by
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Fin.sum_univ_two, b3]

/-- **The vertex is unique up to scale.** A charge-conserving map from three strands to one that
commutes with raising and lowering and vanishes on the singlet of the first two strands is a
multiple of `vertex q`. -/
theorem vertex_unique (q qi : R) (hq : q * qi = 1) (φ : V3 R →+ V1 R)
    (hs : ∀ (c : R) f, φ (c • f) = c • φ f) (hn : Neutral φ)
    (hE : ∀ f, φ (raise3 q qi f) = raise (φ f)) (hF : ∀ f, φ (lower3 q qi f) = lower (φ f))
    (hc : ∀ v, φ (cup3 q v) = 0) :
    φ = φ (b3 0 1 0) 0 • vertex q := by
  have hqi : qi * q = 1 := by rw [mul_comm, hq]
  have c0 : q * φ (b3 0 1 0) 0 - φ (b3 1 0 0) 0 = 0 := by
    have h := congrFun (hc (b1 0)) 0
    rw [show cup3 q (b1 0) = q • b3 0 1 0 - b3 1 0 0 from by
      funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;>
        simp [cup3, cup, b1, b2, b3]] at h
    simpa [hs] using h
  have e0 : q * q * φ (b3 1 0 0) 0 + q * φ (b3 0 1 0) 0 + φ (b3 0 0 1) 0 = 0 := by
    have h := congrFun (hF (b3 0 0 0)) 0
    rw [show lower3 q qi (b3 0 0 0) = (q * q) • b3 1 0 0 + q • b3 0 1 0 + b3 0 0 1 from by
      funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;>
        simp [lower3, lower, kk, b3]] at h
    simpa [lower, hs] using h
  have e1 : qi * φ (b3 0 0 1) 0 + φ (b3 0 1 0) 0 = φ (b3 0 1 1) 1 := by
    have h := congrFun (hE (b3 0 1 1)) 0
    rw [show raise3 q qi (b3 0 1 1) = qi • b3 0 0 1 + b3 0 1 0 from by
      funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;>
        simp [raise3, raise, ki, b3, hqi]] at h
    simpa [raise, hs] using h
  have e2 : φ (b3 0 0 1) 0 + φ (b3 1 0 0) 0 = φ (b3 1 0 1) 1 := by
    have h := congrFun (hE (b3 1 0 1)) 0
    rw [show raise3 q qi (b3 1 0 1) = b3 0 0 1 + b3 1 0 0 from by
      funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;>
        simp [raise3, raise, ki, b3, hq]] at h
    simpa [raise, hs] using h
  have e3 : φ (b3 0 1 0) 0 + q * φ (b3 1 0 0) 0 = φ (b3 1 1 0) 1 := by
    have h := congrFun (hE (b3 1 1 0)) 0
    rw [show raise3 q qi (b3 1 1 0) = b3 0 1 0 + q • b3 1 0 0 from by
      funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;>
        simp [raise3, raise, ki, b3]] at h
    simpa [raise, hs] using h
  have key : ∀ i j k l, φ (b3 i j k) l = φ (b3 0 1 0) 0 * vertex q (b3 i j k) l := by
    intro i j k l
    by_cases h : (i : ℕ) + j + k ≠ l + 1
    · rw [hn i j k l h, vertex_neutral q i j k l h, mul_zero]
    · fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp at h ⊢ <;>
        simp [vertex, b3]
      · linear_combination e0 + q * q * c0
      · linear_combination -e1 + qi * e0 + qi * q * q * c0
          - (q ^ 2 * φ (b3 0 1 0) 0 + φ (b3 0 1 0) 0) * hqi
      · linear_combination -c0
      · linear_combination -e2 + e0 + (q * q - 1) * c0
      · linear_combination -e3 - q * c0
  generalize φ (b3 0 1 0) 0 = c at key ⊢
  refine AddMonoidHom.ext fun f => funext fun l => ?_
  rw [expand f]
  simp only [map_sum, hs, vertex_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, key,
    AddMonoidHom.smul_apply]
  simp only [Fin.sum_univ_two]
  ring

/-- A functional on two strands that conserves charge, commutes with raising and vanishes on the
singlet is zero, when `q² + 1` is not a zero divisor. So a weak singlet does not absorb the
triplet. -/
theorem no_singlet_vertex (q qi : R) (hr : IsRegular (q ^ 2 + 1))
    (ψ : V2 R →+ R) (hs : ∀ (c : R) f, ψ (c • f) = c * ψ f)
    (h0 : ψ (b2 0 0) = 0) (h1 : ψ (b2 1 1) = 0)
    (hE : ∀ f, ψ (raise2 q qi f) = 0) (hc : ψ (cup q) = 0) : ψ = 0 := by
  have a : ψ (b2 0 1) + q * ψ (b2 1 0) = 0 := by
    have h := hE (b2 1 1)
    rw [show raise2 q qi (b2 1 1) = b2 0 1 + q • b2 1 0 from by
      funext a b; fin_cases a <;> fin_cases b <;> simp [raise2, raise, ki, b2]] at h
    simpa [hs] using h
  have c : q * ψ (b2 0 1) - ψ (b2 1 0) = 0 := by
    rw [show cup q = q • b2 0 1 - b2 1 0 from by
      funext a b; fin_cases a <;> fin_cases b <;> simp [cup, b2]] at hc
    simpa [hs] using hc
  have h01 : ψ (b2 0 1) = 0 := hr.left (by simp only; linear_combination a + q * c)
  have h10 : ψ (b2 1 0) = 0 := by linear_combination q * h01 - c
  refine AddMonoidHom.ext fun f => ?_
  have hf : f = f 0 0 • b2 0 0 + f 0 1 • b2 0 1 + f 1 0 • b2 1 0 + f 1 1 • b2 1 1 := by
    funext a b; fin_cases a <;> fin_cases b <;> simp [b2]
  rw [hf]
  simp [hs, h0, h1, h01, h10]

end Vertex

/-- `prop:weak-triplet-vertex`: the items of the proposition together. -/
theorem weak_triplet_vertex {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (q qi : R) (hq : q * qi = 1) (σ : A) (hecke : σ * σ = (q - qi) • σ + 1) :
    ((∀ (c : R) f, vertex q (c • f) = c • vertex q f) ∧
      (∀ f, vertex q (raise3 q qi f) = raise (vertex q f)) ∧
      (∀ f, vertex q (lower3 q qi f) = lower (vertex q f)) ∧ Neutral (vertex q) ∧
      (∀ v, vertex q (cup3 q v) = 0) ∧
      vertex q (b3 0 0 1) = -(q * (q ^ 2 + 1)) • b1 0 ∧
      vertex q (b3 1 1 0) = (q ^ 2 + 1) • b1 1) ∧
    (∀ φ : V3 R →+ V1 R, (∀ (c : R) f, φ (c • f) = c • φ f) → Neutral φ →
      (∀ f, φ (raise3 q qi f) = raise (φ f)) →
      (∀ f, φ (lower3 q qi f) = lower (φ f)) → (∀ v, φ (cup3 q v) = 0) →
      φ = φ (b3 0 1 0) 0 • vertex q) ∧
    (IsRegular (q ^ 2 + 1) → ∀ ψ : V2 R →+ R, (∀ (c : R) f, ψ (c • f) = c * ψ f) →
      ψ (b2 0 0) = 0 → ψ (b2 1 1) = 0 →
      (∀ f, ψ (raise2 q qi f) = 0) → ψ (cup q) = 0 → ψ = 0) ∧
    ((q + qi) • σ = q ^ 2 • (1 : A) - exchange q qi σ ∧
      (q + qi) • (σ - (q - qi) • 1) = qi ^ 2 • (1 : A) - exchange q qi σ) ∧
    ((∀ k, Commute k σ → Commute k (σ ^ 4)) ∧
      σ ^ 4 * (σ + qi • 1) = q ^ 4 • (σ + qi • 1) ∧
      σ ^ 4 * (q • 1 - σ) = qi ^ 4 • (q • 1 - σ) ∧ (q ^ 2 = 1 → σ ^ 4 = 1)) ∧
    ((∀ f : V2 R, cross q qi (cross q qi f) = (q - qi) • cross q qi f + f) ∧
      (∀ f : V2 R, cross q qi f = q • f ↔ f 1 0 = q * f 0 1) ∧
      cross q qi (cup q) = -qi • cup q ∧
      (∀ f : V2 R, cross q qi (raise2 q qi f) = raise2 q qi (cross q qi f)) ∧
      (∀ f : V2 R, cross q qi (lower2 q qi f) = lower2 q qi (cross q qi f)) ∧
      (∀ f : V2 R, cross q qi f = q • f → (cross q qi)^[4] f = q ^ 4 • f) ∧
      (cross q qi)^[4] (cup q) = qi ^ 4 • cup q ∧
      (∀ f : V2 R, (cross q qi)^[4] (charge2 q qi f) = charge2 q qi ((cross q qi)^[4] f)) ∧
      ((∀ f : V2 R, cross q qi f = q • f → (q + qi) • (q • f - cross q qi f) - f = -f) ∧
        (q + qi) • (q • cup q - cross q qi (cup q)) - cup q = ((q + qi) ^ 2 - 1) • cup q) ∧
      (IsUnit (q + qi) → ∀ f : V2 R,
        ∃! c : R, cross q qi (f - c • cup q) = q • (f - c • cup q))) := by
  refine ⟨⟨vertex_smul q, vertex_raise q qi hq, vertex_lower q qi hq, vertex_neutral q, vertex_cup q,
    absorb_plus q, absorb_minus q⟩, vertex_unique q qi hq, no_singlet_vertex q qi,
    ⟨crossing_exchange q qi hq σ, crossing_inv_exchange q qi hq σ⟩,
    ⟨charge_commutes_word σ, word_on_triplet q qi hq σ hecke, word_on_singlet q qi hq σ hecke,
      fun h => word_at_one q qi ?_ σ hecke⟩,
    cross_hecke q qi hq, triplet_iff q qi hq, cross_cup q qi hq, cross_raise q qi hq,
    cross_lower q qi hq, (cross_word q qi hq).1, (cross_word q qi hq).2,
    cross_word_charge q qi, exchange_values q qi hq, triplet_add_singlet q qi hq⟩
  linear_combination -q * hq + qi * h

end QOU.StandardModel.WeakTripletVertex

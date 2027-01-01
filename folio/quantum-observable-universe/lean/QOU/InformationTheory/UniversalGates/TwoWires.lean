import QOU.InformationTheory.UniversalGates.PauliKernels
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A controlled NOT and a rotation on two wires

The skew kernels on two wires form a space of dimension six. Conjugation by the controlled NOT
permutes the six skew Pauli strings up to sign, and conjugation by a rotation of one wire turns
them in pairs. No proper nonzero subspace is stable under both.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R]

/-- The controlled NOT with control `c` and target `t` on basis states. -/
def cnotPerm {k : ℕ} (c t : Fin k) (x : BitVec k) : BitVec k := if x c then flipBit t x else x

/-- The rotation `c + s J` of the wire `i`, where `J` turns `|0⟩` into `|1⟩` and `|1⟩` into
`-|0⟩`. -/
def rotKernel {k : ℕ} (c s : R) (i : Fin k) : BitVec k → BitVec k → R := fun x y =>
  if ∀ j, j ≠ i → x j = y j then
    if x i = y i then c else if y i then -s else s
  else 0

/-- The two bits `p`, `q`. -/
def b2 (p q : Bool) : BitVec 2 := fun i => if i = 0 then p else q

@[simp] lemma b2_zero (p q : Bool) : b2 p q 0 = p := rfl

@[simp] lemma b2_one (p q : Bool) : b2 p q 1 = q := rfl

/-- The Pauli string on two wires with flips `a₀`, `a₁` and signs `b₀`, `b₁`. -/
def str (a₀ a₁ b₀ b₁ : Bool) : BitVec 2 → BitVec 2 → R := pauli (b2 a₀ a₁) (b2 b₀ b₁)

lemma sum_two (f : BitVec 2 → R) : ∑ y, f y =
    f (b2 true true) + f (b2 true false) + (f (b2 false true) + f (b2 false false)) := by
  rw [← (finTwoArrowEquiv Bool).symm.sum_comp, Fintype.sum_prod_type]
  have h : ∀ p q, (finTwoArrowEquiv Bool).symm (p, q) = b2 p q := fun p q => by
    funext i; fin_cases i <;> rfl
  simp only [h, Fintype.sum_bool]

lemma eq_vec (x : BitVec 2) : x = (b2 (x 0) (x 1)) := by
  funext i; fin_cases i <;> rfl

/-- The combination of the six skew Pauli strings on two wires. -/
def six (α β γ δ ε ζ : R) : BitVec 2 → BitVec 2 → R :=
  α • str true false true false + β • str false true false true + γ • str true true false true +
    δ • str false true true true + ε • str true true true false + ζ • str true false true true

lemma exists_six {t : R} (ht : 2 * t = 1) {κ : BitVec 2 → BitVec 2 → R}
    (hκ : ∀ x y, κ x y = -κ y x) : ∃ α β γ δ ε ζ, κ = six α β γ δ ε ζ := by
  have hd : ∀ x, κ x x = 0 := fun x => by linear_combination t * hκ x x - κ x x * ht
  refine ⟨t * (κ (b2 true false) (b2 false false) + κ (b2 true true) (b2 false true)),
    t * (κ (b2 false true) (b2 false false) + κ (b2 true true) (b2 true false)),
    t * (κ (b2 true true) (b2 false false) - κ (b2 true false) (b2 false true)),
    t * (κ (b2 false true) (b2 false false) - κ (b2 true true) (b2 true false)),
    t * (κ (b2 true true) (b2 false false) + κ (b2 true false) (b2 false true)),
    t * (κ (b2 true false) (b2 false false) - κ (b2 true true) (b2 false true)), ?_⟩
  funext x y
  rw [eq_vec x, eq_vec y]
  generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
  have h1 := hκ (b2 false false) (b2 true false)
  have h2 := hκ (b2 false false) (b2 false true)
  have h3 := hκ (b2 false false) (b2 true true)
  have h4 := hκ (b2 false true) (b2 true false)
  have h5 := hκ (b2 false true) (b2 true true)
  have h6 := hκ (b2 true false) (b2 true true)
  cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;>
    simp only [hd, h1, h2, h3, h4, h5, h6, six, str, pauli, sgn, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Fin.prod_univ_two, b2_zero, b2_one, Bool.xor_true,
      Bool.xor_false, Bool.not_true, Bool.not_false, Bool.and_true, Bool.and_false, if_true,
      if_false, reduceCtorEq] <;>
    first
    | ring1
    | linear_combination (-(κ (b2 true false) (b2 false false))) * ht
    | linear_combination (-(κ (b2 false true) (b2 false false))) * ht
    | linear_combination (-(κ (b2 true true) (b2 false false))) * ht
    | linear_combination (-(κ (b2 true false) (b2 false true))) * ht
    | linear_combination (-(κ (b2 true true) (b2 false true))) * ht
    | linear_combination (-(κ (b2 true true) (b2 true false))) * ht
    | linear_combination (κ (b2 true false) (b2 false false)) * ht
    | linear_combination (κ (b2 false true) (b2 false false)) * ht
    | linear_combination (κ (b2 true true) (b2 false false)) * ht
    | linear_combination (κ (b2 true false) (b2 false true)) * ht
    | linear_combination (κ (b2 true true) (b2 false true)) * ht
    | linear_combination (κ (b2 true true) (b2 true false)) * ht

lemma bits_ne (x0 x1 y0 y1 : Bool) (i : Fin 2) (h : ∀ j, j ≠ i → b2 x0 x1 j = b2 y0 y1 j) :
    b2 x0 x1 (1 - i) = b2 y0 y1 (1 - i) := h _ (by fin_cases i <;> decide)

lemma rotKernel_zero (c s : R) (x0 x1 y0 y1 : Bool) :
    rotKernel c s (0 : Fin 2) (b2 x0 x1) (b2 y0 y1) =
      if x1 = y1 then if x0 = y0 then c else if y0 then -s else s else 0 := by
  have : (∀ j : Fin 2, j ≠ 0 → b2 x0 x1 j = b2 y0 y1 j) ↔ x1 = y1 :=
    ⟨fun h => h 1 (by decide), fun h j hj => by
      obtain rfl : j = 1 := by omega
      exact h⟩
  simp only [rotKernel, this, b2_zero]

set_option maxHeartbeats 2000000 in
/-- Conjugating by a rotation of the first wire. -/
lemma conj_rot_zero (c s α β γ δ ε ζ : R) :
    kmul (kmul (rotKernel c s 0) (six α β γ δ ε ζ)) (rotKernel c (-s) 0) =
      six ((c ^ 2 + s ^ 2) * α) ((c ^ 2 + s ^ 2) * β)
        ((c ^ 2 - s ^ 2) * γ + 2 * c * s * δ) ((c ^ 2 - s ^ 2) * δ - 2 * c * s * γ)
        ((c ^ 2 + s ^ 2) * ε) ((c ^ 2 + s ^ 2) * ζ) := by
  funext x y
  rw [eq_vec x, eq_vec y]
  generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
  simp only [kmul, sum_two, rotKernel_zero]
  cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;>
    simp only [six, str, pauli, sgn, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Fin.prod_univ_two, b2_zero, b2_one, Bool.xor_true,
      Bool.xor_false, Bool.not_true, Bool.not_false, Bool.and_true, Bool.and_false,
      if_true, if_false, reduceCtorEq] <;> ring1

lemma cnot_b2_01 (p q : Bool) : cnotPerm (0 : Fin 2) 1 (b2 p q) = b2 p (xor p q) := by
  cases p <;> cases q <;> decide

lemma cnot_b2_10 (p q : Bool) : cnotPerm (1 : Fin 2) 0 (b2 p q) = b2 (xor p q) q := by
  cases p <;> cases q <;> decide

/-- Conjugating by the controlled NOT from the first wire to the second. -/
lemma conj_cnot_01 (α β γ δ ε ζ : R) :
    (fun x y => six α β γ δ ε ζ (cnotPerm 0 1 x) (cnotPerm 0 1 y)) = six ε δ ζ β α γ := by
  funext x y
  rw [eq_vec x, eq_vec y, cnot_b2_01, cnot_b2_01]
  generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
  cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;>
    simp only [six, str, pauli, sgn, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Fin.prod_univ_two, b2_zero, b2_one, Bool.xor_true,
      Bool.xor_false, Bool.not_true, Bool.not_false, Bool.and_true, Bool.and_false,
      if_true, if_false, reduceCtorEq] <;> ring1

/-- Conjugating by the controlled NOT from the second wire to the first. -/
lemma conj_cnot_10 (α β γ δ ε ζ : R) :
    (fun x y => six α β γ δ ε ζ (cnotPerm 1 0 x) (cnotPerm 1 0 y)) = six ζ γ β ε δ α := by
  funext x y
  rw [eq_vec x, eq_vec y, cnot_b2_10, cnot_b2_10]
  generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
  cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;>
    simp only [six, str, pauli, sgn, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, Fin.prod_univ_two, b2_zero, b2_one, Bool.xor_true,
      Bool.xor_false, Bool.not_true, Bool.not_false, Bool.and_true, Bool.and_false,
      if_true, if_false, reduceCtorEq] <;> ring1

lemma six_add (α β γ δ ε ζ α' β' γ' δ' ε' ζ' : R) :
    six α β γ δ ε ζ + six α' β' γ' δ' ε' ζ' =
      six (α + α') (β + β') (γ + γ') (δ + δ') (ε + ε') (ζ + ζ') := by
  funext x y; simp only [six, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma smul_six (r α β γ δ ε ζ : R) :
    (r • six α β γ δ ε ζ : BitVec 2 → BitVec 2 → R) =
      six (r * α) (r * β) (r * γ) (r * δ) (r * ε) (r * ζ) := by
  funext x y; simp only [six, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

/-- **Controlled NOT and a rotation act irreducibly.** A space of skew kernels on two wires that is
stable under the two controlled NOTs and a rotation `c + s J` of the first wire, with `c` and `s`
units, holds every skew Pauli string times a sum of squares that is positive unless the space is
zero. -/
theorem two_wire_irreducible [LinearOrder R] [IsStrictOrderedRing R] {t c s c' s' : R}
    (ht : 2 * t = 1) (hc : c * c' = 1) (hs : s * s' = 1) (hcs : c ^ 2 + s ^ 2 = 1)
    (T : AddSubgroup (BitVec 2 → BitVec 2 → R)) (hsmul : ∀ (r : R), ∀ κ ∈ T, r • κ ∈ T)
    (hrot : ∀ κ ∈ T, kmul (kmul (rotKernel c s 0) κ) (rotKernel c (-s) 0) ∈ T)
    (hrot' : ∀ κ ∈ T, kmul (kmul (rotKernel c (-s) 0) κ) (rotKernel c s 0) ∈ T)
    (h01 : ∀ κ ∈ T, (fun x y => κ (cnotPerm 0 1 x) (cnotPerm 0 1 y)) ∈ T)
    (h10 : ∀ κ ∈ T, (fun x y => κ (cnotPerm 1 0 x) (cnotPerm 1 0 y)) ∈ T)
    {κ : BitVec 2 → BitVec 2 → R} (hκT : κ ∈ T) (hκ : ∀ x y, κ x y = -κ y x) (h0 : κ ≠ 0) :
    ∃ N : R, 0 < N ∧ ∀ a b, dot a b = 1 → N • pauli a b ∈ T := by
  have key : ∀ α β γ δ ε ζ : R, six α β γ δ ε ζ ∈ T →
      six 0 0 (γ ^ 2 + δ ^ 2) 0 0 0 ∈ T ∧ six 0 0 0 (γ ^ 2 + δ ^ 2) 0 0 ∈ T := by
    intro α β γ δ ε ζ h
    have h1 := hrot _ h
    have h2 := hrot' _ h
    have h3 : (rotKernel c s (0 : Fin 2)) = rotKernel c (-(-s)) 0 := by rw [neg_neg]
    rw [conj_rot_zero] at h1
    rw [h3, conj_rot_zero] at h2
    have u1 := T.add_mem (T.add_mem h1 h2) (hsmul (-2) _ h)
    have u2 := T.add_mem h1 (hsmul (-1) _ h2)
    rw [smul_six, six_add, six_add] at u1
    rw [smul_six, six_add] at u2
    have v1 := hsmul (-(t ^ 2 * s' ^ 2)) _ u1
    have v2 := hsmul (t ^ 2 * c' * s') _ u2
    rw [smul_six] at v1 v2
    have e1 : six 0 0 γ δ 0 0 ∈ T := by
      convert v1 using 2
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * α) * hcs
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * β) * hcs
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * γ) * hcs - γ * (2 * t + 1) * (s * s') ^ 2 * ht -
          γ * (s * s' + 1) * hs
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * δ) * hcs - δ * (2 * t + 1) * (s * s') ^ 2 * ht -
          δ * (s * s' + 1) * hs
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * ε) * hcs
      · linear_combination (t ^ 2 * s' ^ 2 * 2 * ζ) * hcs
    have e2 : six 0 0 δ (-γ) 0 0 ∈ T := by
      convert v2 using 2
      · ring
      · ring
      · linear_combination (-δ * (2 * t + 1) * (c * c') * (s * s')) * ht
          - δ * (s * s') * hc - δ * hs
      · linear_combination (γ * (2 * t + 1) * (c * c') * (s * s')) * ht + γ * (s * s') * hc + γ * hs
      · ring
      · ring
    have w1 := T.add_mem (hsmul γ _ e1) (hsmul δ _ e2)
    have w2 := T.add_mem (hsmul δ _ e1) (hsmul (-γ) _ e2)
    rw [smul_six, smul_six, six_add] at w1 w2
    constructor
    · convert w1 using 2 <;> ring
    · convert w2 using 2 <;> ring
  have key2 : ∀ N : R, six 0 0 N 0 0 0 ∈ T → six 0 0 0 N 0 0 ∈ T →
      ∀ a b, dot a b = 1 → N • pauli a b ∈ T := by
    intro N hXY hZY
    have hIY := h01 _ hZY
    have hYZ := h01 _ hXY
    rw [conj_cnot_01] at hIY hYZ
    have hYI := h10 _ hYZ
    rw [conj_cnot_10] at hYI
    have hYX := h01 _ hYI
    rw [conj_cnot_01] at hYX
    intro a b hab
    rw [eq_vec a, eq_vec b] at hab ⊢
    have e1 : six N 0 0 0 0 0 = N • str true false true false := by
      funext x y; simp [six]
    have e2 : six 0 N 0 0 0 0 = N • str false true false true := by
      funext x y; simp [six]
    have e3 : six 0 0 N 0 0 0 = N • str true true false true := by
      funext x y; simp [six]
    have e4 : six 0 0 0 N 0 0 = N • str false true true true := by
      funext x y; simp [six]
    have e5 : six 0 0 0 0 N 0 = N • str true true true false := by
      funext x y; simp [six]
    have e6 : six 0 0 0 0 0 N = N • str true false true true := by
      funext x y; simp [six]
    rw [e1] at hYI; rw [e2] at hIY; rw [e3] at hXY; rw [e4] at hZY; rw [e5] at hYX; rw [e6] at hYZ
    revert hab
    generalize a 0 = a0; generalize a 1 = a1; generalize b 0 = b0; generalize b 1 = b1
    cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> intro hab <;>
      first
      | assumption
      | exact absurd hab (by decide)
  obtain ⟨α, β, γ, δ, ε, ζ, rfl⟩ := exists_six ht hκ
  have g1 := h01 _ hκT
  rw [conj_cnot_01] at g1
  have g2 := h10 _ hκT
  rw [conj_cnot_10] at g2
  have g3 := h10 _ g1
  rw [conj_cnot_10] at g3
  have a1 := key _ _ _ _ _ _ hκT
  have a2 := key _ _ _ _ _ _ g1
  have a3 := key _ _ _ _ _ _ g2
  have a4 := key _ _ _ _ _ _ g3
  by_cases h1 : 0 < γ ^ 2 + δ ^ 2
  · exact ⟨_, h1, key2 _ a1.1 a1.2⟩
  by_cases h2 : 0 < ζ ^ 2 + β ^ 2
  · exact ⟨_, h2, key2 _ a2.1 a2.2⟩
  by_cases h3 : 0 < β ^ 2 + ε ^ 2
  · exact ⟨_, h3, key2 _ a3.1 a3.2⟩
  by_cases h4 : 0 < δ ^ 2 + α ^ 2
  · exact ⟨_, h4, key2 _ a4.1 a4.2⟩
  have z : ∀ u v : R, ¬ 0 < u ^ 2 + v ^ 2 → u = 0 ∧ v = 0 := fun u v h => by
    have h1 := sq_nonneg u
    have h2 := sq_nonneg v
    exact ⟨pow_eq_zero_iff two_ne_zero |>.1 (by linarith),
      pow_eq_zero_iff two_ne_zero |>.1 (by linarith)⟩
  refine absurd ?_ h0
  rw [(z _ _ h1).1, (z _ _ h1).2, (z _ _ h2).1, (z _ _ h2).2, (z _ _ h3).2, (z _ _ h4).2]
  funext x y; simp [six]

end QOU.InformationTheory.ToffoliHadamard.Universal

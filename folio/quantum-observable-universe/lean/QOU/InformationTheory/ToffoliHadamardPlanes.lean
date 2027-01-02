import QOU.InformationTheory.ToffoliHadamardUniversality
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Toffoli and Hadamard conjugations move one plane to every coordinate plane

The algebra behind the density of the Toffoli–Hadamard group on three wires, over a commutative
ring with `2 s² = 1`. A variant of Shi's circuit rotates the plane of `u₃ = |111⟩` and `w₃` and fixes the
orthogonal complement (`four_mul_aharonov`). The generators of rotations in the planes of all pairs
of basis states follow from that single plane by conjugation with circuits and linear combinations
(`wedge_ket_mem`). No limit is taken here.

Y. Shi, *Both Toffoli and controlled-NOT need little help to do universal quantum computation*,
arXiv:quant-ph/0205115.
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.InformationTheory.ToffoliHadamard

/-- A Toffoli gate with two different control wires. With equal controls `THGate.toffoli` is a
controlled NOT, which is not in the gate set of the theorem. -/
def THGate.IsProper {k : Nat} : THGate k → Prop
  | .hadamard _ => True
  | .toffoli c1 c2 _ _ _ => c1 ≠ c2

/-- The kernel `U κ Uᵀ`, where `U` is the operator of the circuit `C`. -/
def conjKernel {R : Type*} [CommRing R] (s : R) (C : THCircuit 3) (κ : BitVec 3 → BitVec 3 → R) :
    BitVec 3 → BitVec 3 → R :=
  fun x y => evalTHCircuit s C (fun x' => evalTHCircuit s C (κ x') y) x

/-- The kernel `a bᵀ - b aᵀ`. -/
def wedge {R : Type*} [CommRing R] (a b : RealQState R 3) : BitVec 3 → BitVec 3 → R :=
  fun x y => a x * b y - b x * a y

/-- The basis state `|p q r⟩` on three wires. -/
def ket {R : Type*} [CommRing R] (p q r : Bool) : RealQState R 3 :=
  fun x => if x 0 = p ∧ x 1 = q ∧ x 2 = r then 1 else 0

/-- The sign `(-1) ^ p`. -/
def sg {R : Type*} [CommRing R] (p : Bool) : R := if p then -1 else 1

section
variable {R : Type*} [CommRing R] {s : R}

lemma evalTHCircuit_smul (C : THCircuit 3) (c : R) (Φ : RealQState R 3) :
    evalTHCircuit s C (fun x => c * Φ x) = fun x => c * evalTHCircuit s C Φ x := by
  have := evalTHCircuit_linear s C c 0 Φ Φ
  simpa using this

lemma conjKernel_wedge (C : THCircuit 3) (a b : RealQState R 3) :
    conjKernel s C (wedge a b) = wedge (evalTHCircuit s C a) (evalTHCircuit s C b) := by
  funext x y
  have h1 : ∀ x', evalTHCircuit s C (wedge a b x') y =
      evalTHCircuit s C b y * a x' + -(evalTHCircuit s C a y) * b x' := by
    intro x'
    have := congrFun (evalTHCircuit_linear s C (a x') (-(b x')) b a) y
    have e : wedge a b x' = fun x => a x' * b x + -(b x') * a x := by
      funext z; simp only [wedge]; ring
    rw [e, this]; ring
  simp only [conjKernel, h1]
  rw [congrFun (evalTHCircuit_linear s C _ _ a b) x]
  simp only [wedge]; ring

lemma conjKernel_add (C : THCircuit 3) (κ κ' : BitVec 3 → BitVec 3 → R) :
    conjKernel s C (κ + κ') = conjKernel s C κ + conjKernel s C κ' := by
  funext x y
  have h1 : ∀ x', evalTHCircuit s C ((κ + κ') x') y =
      1 * evalTHCircuit s C (κ x') y + 1 * evalTHCircuit s C (κ' x') y := by
    intro x'
    have := congrFun (evalTHCircuit_linear s C 1 1 (κ x') (κ' x')) y
    rw [← this]; congr 1; funext z; simp
  have h2 : (fun x' => evalTHCircuit s C ((κ + κ') x') y) =
      fun x' => 1 * evalTHCircuit s C (κ x') y + 1 * evalTHCircuit s C (κ' x') y := funext h1
  change evalTHCircuit s C (fun x' => evalTHCircuit s C ((κ + κ') x') y) x = _
  rw [h2, congrFun (evalTHCircuit_linear s C 1 1 _ _) x]
  simp only [conjKernel, Pi.add_apply]; ring

lemma conjKernel_smul (C : THCircuit 3) (c : R) (κ : BitVec 3 → BitVec 3 → R) :
    conjKernel s C (c • κ) = c • conjKernel s C κ := by
  funext x y
  have h1 : ∀ x', evalTHCircuit s C ((c • κ) x') y = c * evalTHCircuit s C (κ x') y := by
    intro x'
    rw [← congrFun (evalTHCircuit_smul C c (κ x')) y]; rfl
  have h2 : (fun x' => evalTHCircuit s C ((c • κ) x') y) =
      fun x' => c * evalTHCircuit s C (κ x') y := funext h1
  change evalTHCircuit s C (fun x' => evalTHCircuit s C ((c • κ) x') y) x = _
  rw [h2, congrFun (evalTHCircuit_smul C c _) x]; rfl

lemma hadamard_ket0 (p q r : Bool) : evalTHCircuit s [.hadamard 0] (ket (R := R) p q r) =
    fun x => s * (ket false q r x + sg p * ket true q r x) := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalHadamard, ket, sg]
  cases x 0 <;> cases p <;> simp

lemma hadamard_ket1 (p q r : Bool) : evalTHCircuit s [.hadamard 1] (ket (R := R) p q r) =
    fun x => s * (ket p false r x + sg q * ket p true r x) := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalHadamard, ket, sg]
  cases x 1 <;> cases q <;> simp

lemma hadamard_ket2 (p q r : Bool) : evalTHCircuit s [.hadamard 2] (ket (R := R) p q r) =
    fun x => s * (ket p q false x + sg r * ket p q true x) := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalHadamard, ket, sg]
  cases x 2 <;> cases r <;> simp

lemma toffoli_ket2 (p q r : Bool) :
    evalTHCircuit s [.toffoli 0 1 2 (by decide) (by decide)] (ket (R := R) p q r) =
      ket p q (xor r (p && q)) := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalToffoli, ket, toffoliPerm, flipBit]
  cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> cases p <;> cases q <;> cases r <;> simp [h0, h1, h2]

lemma toffoli_ket1 (p q r : Bool) :
    evalTHCircuit s [.toffoli 0 2 1 (by decide) (by decide)] (ket (R := R) p q r) =
      ket p (xor q (p && r)) r := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalToffoli, ket, toffoliPerm, flipBit]
  cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> cases p <;> cases q <;> cases r <;> simp [h0, h1, h2]

lemma toffoli_ket0 (p q r : Bool) :
    evalTHCircuit s [.toffoli 1 2 0 (by decide) (by decide)] (ket (R := R) p q r) =
      ket (xor p (q && r)) q r := by
  funext x
  simp only [evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalToffoli, ket, toffoliPerm, flipBit]
  cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> cases p <;> cases q <;> cases r <;> simp [h0, h1, h2]

lemma ccz_ket (hs : 2 * s ^ 2 = 1) (p q r : Bool) :
    evalTHCircuit s cczCircuit3 (ket (R := R) p q r) = fun x => sg (p && q && r) * ket p q r x := by
  funext x
  rw [evalCCZ3 hs]
  simp only [ket, sg]
  cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> cases p <;> cases q <;> cases r <;> simp

lemma wedge_swap (a b : RealQState R 3) : wedge b a = -wedge a b := by
  funext x y; simp [wedge]

lemma wedge_comb (a a' b b' : RealQState R 3) (c d : R) :
    wedge (fun x => s * (a x + c * a' x)) (fun x => s * (b x + d * b' x)) =
      (s ^ 2) • (wedge a b + d • wedge a b' + c • wedge a' b + (c * d) • wedge a' b') := by
  funext x y; simp only [wedge, Pi.smul_apply, Pi.add_apply, smul_eq_mul]; ring

lemma wedge_scale (a b : RealQState R 3) (c d : R) :
    wedge (fun x => c * a x) (fun x => d * b x) = (c * d) • wedge a b := by
  funext x y; simp only [wedge, Pi.smul_apply, smul_eq_mul]; ring

lemma wedge_mul_right (a b : RealQState R 3) (d : R) :
    wedge a (fun x => d * b x) = d • wedge a b := by
  funext x y; simp only [wedge, Pi.smul_apply, smul_eq_mul]; ring

lemma wedge_mul_left (a b : RealQState R 3) (d : R) :
    wedge (fun x => d * a x) b = d • wedge a b := by
  funext x y; simp only [wedge, Pi.smul_apply, smul_eq_mul]; ring

lemma wedge_self (a : RealQState R 3) : wedge a a = 0 := by
  funext x y; simp only [wedge, Pi.zero_apply]; ring

end

set_option maxHeartbeats 2000000 in
/-- **From one plane to all.** An additive group of kernels on three wires, closed under scalars and
under conjugation by Toffoli–Hadamard circuits, that contains the plane `u₃ ∧ w₃` contains
the plane of every pair of basis states. Controlled signs isolate the summands of `u₃ ∧ w₃`, and
Hadamard gates then reach the remaining basis states one bit at a time. -/
theorem wedge_ket_mem {R : Type*} [CommRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    (T : AddSubgroup (BitVec 3 → BitVec 3 → R)) (hsmul : ∀ (c : R), ∀ κ ∈ T, c • κ ∈ T)
    (hconj : ∀ C : THCircuit 3, (∀ g ∈ C, g.IsProper) → ∀ κ ∈ T, conjKernel s C κ ∈ T)
    (h0 : wedge u3 w3 ∈ T) (p q r p' q' r' : Bool) : wedge (ket p q r) (ket p' q' r') ∈ T := by
  have half : ∀ κ, (2 : R) • κ ∈ T → κ ∈ T := fun κ h => by
    have := hsmul (s ^ 2) _ h
    rwa [smul_smul, mul_comm, hs, one_smul] at this
  have hsw : ∀ {a b}, wedge a b ∈ T → wedge b a ∈ T := fun h => by
    rw [wedge_swap]; exact T.neg_mem h
  have rule : ∀ {κ}, (s ^ 2) • κ ∈ T → κ ∈ T := fun {κ} h => by
    have := hsmul 2 _ h
    rwa [smul_smul, hs, one_smul] at this
  have r0 : ∀ {p q r p' q' r' : Bool}, wedge (ket p q r) (ket p' q' r') ∈ T →
      wedge (ket false q r) (ket false q' r') + (sg p' : R) • wedge (ket false q r) (ket true q' r') +
        (sg p : R) • wedge (ket true q r) (ket false q' r') +
        ((sg p : R) * sg p') • wedge (ket true q r) (ket true q' r') ∈ T := by
    intro p q r p' q' r' h
    have := hconj [.hadamard 0] (by simp [THGate.IsProper]) _ h
    rw [conjKernel_wedge, hadamard_ket0, hadamard_ket0, wedge_comb] at this
    exact rule this
  have r1 : ∀ {p q r p' q' r' : Bool}, wedge (ket p q r) (ket p' q' r') ∈ T →
      wedge (ket p false r) (ket p' false r') + (sg q' : R) • wedge (ket p false r) (ket p' true r') +
        (sg q : R) • wedge (ket p true r) (ket p' false r') +
        ((sg q : R) * sg q') • wedge (ket p true r) (ket p' true r') ∈ T := by
    intro p q r p' q' r' h
    have := hconj [.hadamard 1] (by simp [THGate.IsProper]) _ h
    rw [conjKernel_wedge, hadamard_ket1, hadamard_ket1, wedge_comb] at this
    exact rule this
  have r2 : ∀ {p q r p' q' r' : Bool}, wedge (ket p q r) (ket p' q' r') ∈ T →
      wedge (ket p q false) (ket p' q' false) + (sg r' : R) • wedge (ket p q false) (ket p' q' true) +
        (sg r : R) • wedge (ket p q true) (ket p' q' false) +
        ((sg r : R) * sg r') • wedge (ket p q true) (ket p' q' true) ∈ T := by
    intro p q r p' q' r' h
    have := hconj [.hadamard 2] (by simp [THGate.IsProper]) _ h
    rw [conjKernel_wedge, hadamard_ket2, hadamard_ket2, wedge_comb] at this
    exact rule this
  have t2 := hconj [.toffoli 0 1 2 (by decide) (by decide)] (by simp [THGate.IsProper])
  have t1 := hconj [.toffoli 0 2 1 (by decide) (by decide)] (by simp [THGate.IsProper])
  have t0 := hconj [.toffoli 1 2 0 (by decide) (by decide)] (by simp [THGate.IsProper])
  have z := hconj cczCircuit3 (by simp [THGate.IsProper, cczCircuit3])
  have w2 : ∀ {p q r p' q' r' : Bool}, wedge (ket (R := R) p q r) (ket p' q' r') ∈ T →
      wedge (ket (R := R) p q (xor r (p && q))) (ket p' q' (xor r' (p' && q'))) ∈ T := by
    intro p q r p' q' r' h
    simpa only [conjKernel_wedge, toffoli_ket2] using t2 _ h
  have w1 : ∀ {p q r p' q' r' : Bool}, wedge (ket (R := R) p q r) (ket p' q' r') ∈ T →
      wedge (ket (R := R) p (xor q (p && r)) r) (ket p' (xor q' (p' && r')) r') ∈ T := by
    intro p q r p' q' r' h
    simpa only [conjKernel_wedge, toffoli_ket1] using t1 _ h
  have w0 : ∀ {p q r p' q' r' : Bool}, wedge (ket (R := R) p q r) (ket p' q' r') ∈ T →
      wedge (ket (R := R) (xor p (q && r)) q r) (ket (xor p' (q' && r')) q' r') ∈ T := by
    intro p q r p' q' r' h
    simpa only [conjKernel_wedge, toffoli_ket0] using t0 _ h
  have w3e : (w3 : RealQState R 3) = ket false false false - ket true false false -
      ket false true false - ket false false true + ket true true false + ket true false true +
      ket false true true := by
    funext x
    simp only [w3, paritySign3, ket, Pi.add_apply, Pi.sub_apply]
    cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> simp
  have u3e : (u3 : RealQState R 3) = ket true true true := by
    funext x
    simp only [u3, ket]
    cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;> simp
  have wa : ∀ a b c : RealQState R 3, wedge a (b + c) = wedge a b + wedge a c := by
    intros; funext x y; simp only [wedge, Pi.add_apply]; ring
  have ws : ∀ a b c : RealQState R 3, wedge a (b - c) = wedge a b - wedge a c := by
    intros; funext x y; simp only [wedge, Pi.sub_apply]; ring
  have kadd := fun C => conjKernel_add (R := R) (s := s) C
  have kneg : ∀ (C : THCircuit 3) (κ : BitVec 3 → BitVec 3 → R),
      conjKernel s C (-κ) = -conjKernel s C κ := by
    intro C κ
    have := conjKernel_smul (s := s) C (-1) κ
    simpa using this
  have ksub : ∀ (C : THCircuit 3) (κ κ' : BitVec 3 → BitVec 3 → R),
      conjKernel s C (κ - κ') = conjKernel s C κ - conjKernel s C κ' := by
    intro C κ κ'
    rw [sub_eq_add_neg, kadd, kneg, sub_eq_add_neg]
  have kz : ∀ p q r p' q' r' : Bool, conjKernel s cczCircuit3 (wedge (ket (R := R) p q r)
      (ket p' q' r')) = ((sg (p && q && r) : R) * sg (p' && q' && r')) •
        wedge (ket p q r) (ket p' q' r') := by
    intros; rw [conjKernel_wedge, ccz_ket hs, ccz_ket hs, wedge_scale]
  rw [u3e, w3e] at h0
  simp only [wa, ws] at h0
  -- flips at `110`, `101`, `011`
  have f6 := t2 _ (z _ (t2 _ h0))
  have f5 := t1 _ (z _ (t1 _ h0))
  have f3 := t0 _ (z _ (t0 _ h0))
  simp only [kadd, ksub, kneg, conjKernel_smul, conjKernel_wedge, toffoli_ket2, toffoli_ket1,
    toffoli_ket0, ccz_ket hs, evalTHCircuit_smul, wedge_mul_left, wedge_mul_right, Bool.and_true, Bool.and_false, Bool.true_and,
    Bool.false_and, Bool.xor_true, Bool.xor_false, Bool.false_xor, Bool.true_xor, Bool.not_true,
    Bool.not_false, Bool.and_self, Bool.xor_self, sg, if_true, Bool.false_eq_true, if_false, mul_one, one_mul,
    one_smul, neg_smul, mul_neg, neg_neg] at f6 f5 f3
  have m76 : wedge (ket true true true) (ket true true false) ∈ T := by
    apply half; convert T.sub_mem h0 f6 using 1; module
  have m75 : wedge (ket true true true) (ket true false true) ∈ T := by
    apply half; convert T.sub_mem h0 f5 using 1; module
  have m73 : wedge (ket true true true) (ket false true true) ∈ T := by
    apply half; convert T.sub_mem h0 f3 using 1; module
  -- the flip at `011`, applied to a combination of basis wedges
  have flip3 := fun κ (h : κ ∈ T) => t0 _ (z _ (t0 _ h))
  have flip5 := fun κ (h : κ ∈ T) => t1 _ (z _ (t1 _ h))
  have flip6 := fun κ (h : κ ∈ T) => t2 _ (z _ (t2 _ h))
  -- `H₀` on `111 ∧ 110`, `H₁` on `111 ∧ 110`, `H₀` on `111 ∧ 101`
  have a1 := r0 m76
  have a2 := r1 m76
  have a3 := r0 m75
  have b1 := flip3 _ a1
  have b2 := flip5 _ a2
  have b3 := flip3 _ a3
  have c1 := flip6 _ a1
  have c2 := flip6 _ a2
  have c3 := flip5 _ a3
  simp only [kadd, ksub, kneg, conjKernel_smul, conjKernel_wedge, toffoli_ket2, toffoli_ket1,
    toffoli_ket0, ccz_ket hs, evalTHCircuit_smul, wedge_mul_left, wedge_mul_right, Bool.and_true, Bool.and_false, Bool.true_and,
    Bool.false_and, Bool.xor_true, Bool.xor_false, Bool.false_xor, Bool.true_xor, Bool.not_true,
    Bool.not_false, Bool.and_self, Bool.xor_self, sg, if_true, Bool.false_eq_true, if_false, mul_one, one_mul,
    one_smul, neg_smul, mul_neg, neg_neg] at a1 a2 a3 b1 b2 b3 c1 c2 c3
  have m72 : wedge (ket true true true) (ket false true false) ∈ T := by
    apply half; convert T.sub_mem (hsmul 2 _ m76) (T.add_mem a1 b1) using 1; module
  have m71 : wedge (ket true true true) (ket true false false) ∈ T := by
    apply half; convert T.sub_mem (hsmul 2 _ m76) (T.add_mem a2 b2) using 1; module
  have m74 : wedge (ket true true true) (ket false false true) ∈ T := by
    apply half; convert T.sub_mem (hsmul 2 _ m75) (T.add_mem a3 b3) using 1; module
  have m70 : wedge (ket true true true) (ket false false false) ∈ T := by
    convert T.sub_mem (T.sub_mem (T.sub_mem (T.add_mem (T.add_mem (T.add_mem h0 m71) m72) m74) m76) m75) m73 using 1
    module
  have m60 := w2 m70
  have m61 := w2 m71
  have m62 := w2 m72
  have m64 := w2 m74
  have m65 := w2 m75
  have m63 := w2 m73
  have m50 := w1 m70
  have m51 := w1 m71
  have m52 := w1 m72
  have m54 := w1 m74
  have m53 := w1 m73
  have m30 := w0 m70
  have m31 := w0 m71
  have m32 := w0 m72
  have m34 := w0 m74
  simp only [Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and, Bool.xor_true,
    Bool.xor_false, Bool.false_xor, Bool.not_true, Bool.not_false, Bool.and_self]
    at m60 m61 m62 m64 m65 m63 m50 m51 m52 m54 m53 m30 m31 m32 m34
  -- pairs of weight at most one
  have d1 := r1 m62
  have d2 := r1 m60
  have d3 := r0 m61
  have d4 := r2 m34
  have d5 := r1 m32
  have d6 := r0 m51
  simp only [sg, if_true, Bool.false_eq_true, if_false, mul_one, one_mul, one_smul, neg_smul,
    mul_neg, neg_neg] at d1 d2 d3 d4 d5 d6
  have n12 : wedge (ket true false false) (ket false true false) ∈ T := by
    apply half; convert T.add_mem (T.sub_mem d2 d1) (hsmul 2 _ m62) using 1; module
  have n10 : wedge (ket true false false) (ket false false false) ∈ T := by
    apply half; convert T.add_mem (T.add_mem d1 d2) (hsmul 2 _ m60) using 1; module
  have n20 : wedge (ket false true false) (ket false false false) ∈ T := by
    convert T.sub_mem (T.add_mem (T.add_mem d3 (hsw n12)) m60) m61 using 1; module
  have n24 : wedge (ket false true false) (ket false false true) ∈ T := by
    convert T.add_mem (T.sub_mem (T.sub_mem n20 d4) m30) m34 using 1; module
  have n40 : wedge (ket false false true) (ket false false false) ∈ T := by
    convert T.sub_mem (T.add_mem (T.add_mem d5 (hsw n24)) m30) m32 using 1; module
  have n41 : wedge (ket false false true) (ket true false false) ∈ T := by
    convert T.add_mem (T.sub_mem (T.sub_mem n40 d6) m50) m51 using 1; module
  have hself : ∀ a : RealQState R 3, wedge a a ∈ T := fun a => by
    rw [wedge_self]; exact T.zero_mem
  cases p <;> cases q <;> cases r <;> cases p' <;> cases q' <;> cases r' <;>
    first | assumption | exact hself _ | (apply hsw; assumption)

section
variable {R : Type*} [CommRing R] {s : R}

/-- A sum over the eight basis states. -/
lemma sum_bitVec3 (F : BitVec 3 → R) : ∑ y, F y =
    F (mkBit3 false false false) + F (mkBit3 true false false) + F (mkBit3 false true false) +
      F (mkBit3 false false true) + F (mkBit3 true true false) + F (mkBit3 true false true) +
      F (mkBit3 false true true) + F (mkBit3 true true true) := by
  have h : (Finset.univ : Finset (BitVec 3)) = {mkBit3 false false false, mkBit3 true false false,
      mkBit3 false true false, mkBit3 false false true, mkBit3 true true false,
      mkBit3 true false true, mkBit3 false true true, mkBit3 true true true} := by decide
  rw [h]
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]; ring

/-- The kernel of `H^{⊗3}`. -/
lemma hadamardAll3_apply (Φ : RealQState R 3) (x : BitVec 3) :
    evalTHCircuit s hadamardAll3 Φ x = s ^ 3 *
      ∑ y, ((if x 0 && y 0 then -1 else 1) * (if x 1 && y 1 then -1 else 1) *
        (if x 2 && y 2 then -1 else 1)) * Φ y := by
  have hu : ∀ a b c : Bool, Function.update (Function.update (Function.update x 2 a) 1 b) 0 c =
      mkBit3 c b a := by
    intro a b c; funext i; fin_cases i <;> simp [mkBit3, Function.update]
  rw [sum_bitVec3]
  simp only [hadamardAll3, evalTHCircuit_cons, evalTHCircuit_nil, evalTHGate, evalHadamard, hu]
  cases h0 : x 0 <;> cases h1 : x 1 <;> cases h2 : x 2 <;>
    simp [mkBit3, Function.update, h0, h1] <;> ring

/-- `H^{⊗3}` is an involution. -/
lemma hadamardAll3_involutive (hs : 2 * s ^ 2 = 1) (Φ : RealQState R 3) :
    evalTHCircuit s hadamardAll3 (evalTHCircuit s hadamardAll3 Φ) = Φ := by
  have h6 : 8 * s ^ 6 = 1 := by linear_combination (4 * s ^ 4 + 2 * s ^ 2 + 1) * hs
  funext x
  rw [hadamardAll3_apply]
  simp only [hadamardAll3_apply]
  rw [bitVec3_eq_mkBit3 x]
  generalize x 0 = a
  generalize x 1 = b
  generalize x 2 = c
  simp only [sum_bitVec3]
  cases a <;> cases b <;> cases c <;> simp [mkBit3] <;>
  · ring_nf
    first
    | linear_combination Φ (mkBit3 false false false) * h6
    | linear_combination Φ (mkBit3 true false false) * h6
    | linear_combination Φ (mkBit3 false true false) * h6
    | linear_combination Φ (mkBit3 false false true) * h6
    | linear_combination Φ (mkBit3 true true false) * h6
    | linear_combination Φ (mkBit3 true false true) * h6
    | linear_combination Φ (mkBit3 false true true) * h6
    | linear_combination Φ (mkBit3 true true true) * h6

/-- **The rotation circuit on every state.** Four times the circuit `W = H^{⊗3} CCZ H^{⊗3} CCZ` is
four times the identity plus the rotation part in the plane of `u₃` and `w₃`: `W` fixes the
orthogonal complement of that plane. -/
theorem four_mul_aharonov (hs : 2 * s ^ 2 = 1) (Φ : RealQState R 3) (x : BitVec 3) :
    4 * evalTHCircuit s aharonovCircuit3 Φ x = 4 * Φ x +
      (u3 x * ∑ y, w3 y * Φ y - w3 x * ∑ y, u3 y * Φ y) -
        (7 * u3 x * ∑ y, u3 y * Φ y + w3 x * ∑ y, w3 y * Φ y) := by
  set au := ∑ y, u3 y * Φ y with hau
  set aw := ∑ y, w3 y * Φ y with haw
  have e1 : evalTHCircuit s cczCircuit3 Φ = fun y => 1 * Φ y + (-2 * au) * u3 y := by
    funext y
    rw [evalCCZ3 hs, hau, sum_bitVec3, bitVec3_eq_mkBit3 y]
    generalize y 0 = a
    generalize y 1 = b
    generalize y 2 = c
    cases a <;> cases b <;> cases c <;> simp [mkBit3, u3] <;> ring
  have e2 : ∀ Ψ : RealQState R 3, evalTHCircuit s cczCircuit3 (evalTHCircuit s hadamardAll3 Ψ) =
      fun y => 1 * evalTHCircuit s hadamardAll3 Ψ y +
        (-(s * (∑ y, w3 y * Ψ y - ∑ y, u3 y * Ψ y))) * u3 y := by
    intro Ψ
    funext y
    rw [evalCCZ3 hs]
    have h3 : 2 * evalTHCircuit s hadamardAll3 Ψ (mkBit3 true true true) =
        s * (∑ y, w3 y * Ψ y - ∑ y, u3 y * Ψ y) := by
      rw [hadamardAll3_apply]
      simp only [sum_bitVec3]
      simp [mkBit3, u3, w3, paritySign3]
      linear_combination (s * (Ψ (mkBit3 false false false) - Ψ (mkBit3 true false false) -
        Ψ (mkBit3 false true false) - Ψ (mkBit3 false false true) + Ψ (mkBit3 true true false) +
        Ψ (mkBit3 true false true) + Ψ (mkBit3 false true true) - Ψ (mkBit3 true true true))) * hs
    generalize ∑ y, w3 y * Ψ y = p at h3 ⊢
    generalize ∑ y, u3 y * Ψ y = p' at h3 ⊢
    rw [bitVec3_eq_mkBit3 y]
    generalize y 0 = a
    generalize y 1 = b
    generalize y 2 = c
    cases a <;> cases b <;> cases c <;> simp only [mkBit3, u3, Fin.val_zero, Fin.val_one,
      Fin.val_two, Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
      Bool.false_eq_true, if_true, if_false, mul_zero, mul_one, add_zero, one_mul]
    linear_combination -h3
  unfold aharonovCircuit3
  simp only [evalTHCircuit_append]
  rw [e1, e2, evalTHCircuit_linear, hadamardAll3_involutive hs]
  have hu := two_mul_hadamardAll3_u3 (R := R) hs x
  have s1 : ∑ y, w3 y * (1 * Φ y + (-2 * au) * u3 y) = aw := by
    rw [haw]; refine Finset.sum_congr rfl fun y _ => ?_
    have : w3 (R := R) y * u3 y = 0 := by
      unfold w3 u3; cases y 0 <;> cases y 1 <;> cases y 2 <;> simp
    linear_combination (-2 * au) * this
  have s2 : ∑ y, u3 y * (1 * Φ y + (-2 * au) * u3 y) = -au := by
    have h1 : ∑ y, u3 (R := R) y * u3 y = 1 := by rw [sum_bitVec3]; simp [mkBit3, u3]
    have h2 : ∀ k : R, ∑ y, u3 y * (1 * Φ y + k * u3 y) = au + k * ∑ y, u3 (R := R) y * u3 y := by
      intro k
      rw [hau, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun y _ => by ring
    rw [h2, h1]; ring
  rw [s1, s2]
  linear_combination (-2 * s * (aw + au)) * hu - ((aw + au) * (w3 x - u3 x)) * hs
end

end QOU.InformationTheory.ToffoliHadamard

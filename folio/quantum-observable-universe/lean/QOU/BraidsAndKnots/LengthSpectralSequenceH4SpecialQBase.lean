import QOU.BraidsAndKnots.LengthSpectralSequenceH4Survival

/-!
# Reduction modulo `h² + k` for the `H₄(q)` special-`q` certificates

Machinery for `LengthSpectralSequenceH4SpecialQ` (bean `qou-533j`): reduce an integer
polynomial in `h` modulo `h² + k` (`r0`, `r1`, `pEval_red`), and turn a kernel check that
every entry of `d c` reduces to zero into the statement that a witness cochain with leading
part `N ε` lies in every `Z_r` (`epsClass_survives_all_of_check`). The witnesses themselves
are in `LengthSpectralSequenceH4SpecialQ2`, `…3`, `…4`, one module per value of `k`, so that
each kernel run fits in memory. No `sorry`, no numerics.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

variable {R : Type*} [CommRing R]

/-! ## Reduction modulo `h² + k` -/

/-- Constant part of `p mod (h² + k)`. -/
def r0 (k : ℤ) : IPoly → ℤ
  | [] => 0
  | [a] => a
  | a :: _ :: l => a - k * r0 k l

/-- Linear part of `p mod (h² + k)`. -/
def r1 (k : ℤ) : IPoly → ℤ
  | [] => 0
  | _ :: l => r0 k l

theorem r0_cons (k b : ℤ) (l : IPoly) : r0 k (b :: l) = b - k * r1 k l := by
  cases l with
  | nil => simp [r0, r1]
  | cons c l => simp [r0, r1]

theorem pEval_red (k : ℤ) (h : R) (hk : h ^ 2 + k = 0) :
    ∀ l : IPoly, pEval h l = (r0 k l : R) + h * (r1 k l : R)
  | [] => by simp [pEval, r0, r1]
  | a :: l => by
      rw [pEval, pEval_red k h hk l, r0_cons, r1]
      push_cast
      linear_combination ((r1 k l : ℤ) : R) * hk

/-- Kernel check, one first argument `x` at a time (so that each kernel run stays small):
every entry `(x, y, v)` of `d c` vanishes modulo `h² + k`. -/
def checkCocycleRow (k : ℤ) (c : Fin 24 → Fin 24 → IPoly) (x : Fin 24) : Bool :=
  allFin fun y => allFin fun v =>
    (r0 k (d1P c x y v) == 0) && (r1 k (d1P c x y v) == 0)

theorem cocycle_of_checkRows (k : ℤ) (h : R) (hk : h ^ 2 + k = 0) (c : Fin 24 → Fin 24 → IPoly)
    (hc : ∀ x, checkCocycleRow k c x = true) (x y v : Fin 24) :
    d1 (heckeTbl h) (fun w z => pEval h (c w z)) x y v = 0 := by
  rw [d1_pEval, pEval_red k h hk]
  have := allFin_eq_true (allFin_eq_true (hc x) y) v
  simp only [Bool.and_eq_true, beq_iff_eq] at this
  rw [this.1, this.2]; simp

/-- Kernel check that `c` and `N D` agree on every entry of weight `≤ p`. -/
def checkLeadN (c D : Fin 24 → Fin 24 → IPoly) (p N : ℤ) : Bool :=
  allFin fun w => allFin fun v =>
    !(decide (len w - len v ≤ p)) || pIsZero (pAdd (c w v) (pScale (-N) (D w v)))

theorem leadN_of_check (h a : R) (c D : Fin 24 → Fin 24 → IPoly) (p N : ℤ)
    (hc : checkLeadN c D p N = true) (w v : Fin 24) (hw : len w - len v ≤ p) :
    a * pEval h (c w v) = N * a * pEval h (D w v) := by
  have := allFin_eq_true (allFin_eq_true hc w) v
  have hz : pIsZero (pAdd (c w v) (pScale (-N) (D w v))) = true := by simpa [hw] using this
  have e := pEval_of_pIsZero h _ hz
  rw [pEval_add, pEval_scale] at e
  push_cast at e
  linear_combination a * e

/-- A cochain whose coboundary vanishes and whose leading part is `N ε` puts `N a ε` in every
`Z_r`. -/
theorem epsClass_survives_all_of_check (k N : ℤ) (h : R) (hk : h ^ 2 + k = 0)
    (c : Fin 24 → Fin 24 → IPoly) (hc : ∀ x, checkCocycleRow k c x = true)
    (hl : checkLeadN c (fun w v => polyOfCode (codeE w v)) (-4) N = true) (a : R) (r : ℕ) :
    SurvivesTo h (-4) epsDer ((N : R) * a) r := by
  refine ⟨fun w z => a * pEval h (c w z), ?_, ?_⟩
  · intro w v hw
    beta_reduce
    rw [leadN_of_check h a _ _ (-4) N hl w v hw, epsDer_eq h]
  · intro x y v _
    rw [d1_smul, cocycle_of_checkRows k h hk c hc x y v, mul_zero]

end QOU.BraidKnot.LengthSpectralSequence.H4

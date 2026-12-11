/-
F18 (M6): the antisymmetric over/under count ε between strands, read from a braid word, is blind to
crossing signs. Each letter at gap k adds +1 to ε[left][right] and −1 to ε[right][left], then swaps
the two strands. Core Lean only (no Mathlib), sorry-free.

* `epsTwo_val`  on two strands, ε₀₁ after any word of length n is n % 2 (1 if odd, 0 if even),
                whatever the signs of the letters; so ε = 0 on every pure 2-strand braid σ^{2m}.
* `eps3_*`      on three strands, ε vanishes on the full twist (σ₁σ₂)³, on the Borromean word
                (σ₁σ₂⁻¹)³ and on σ₁²; it agrees on σ₁σ₂σ₁ and σ₂σ₁σ₂ (braid relation). By `decide`.
Hence a nontrivial quantum-torus exchange matrix for pure (nuclear) couplers is NOT fixed by the word
through over/under data; it needs a further choice (e.g. the symmetric linking matrix).
-/
namespace F18

/-- State on two strands: (swapped?, ε₀₁). Letters are processed from the right; ε depends only on
the number of letters, so the direction does not matter. -/
def epsTwo : List Int → Bool × Int
  | [] => (false, 0)
  | _ :: w =>
    let s := epsTwo w
    (!s.1, if s.1 then s.2 - 1 else s.2 + 1)

theorem epsTwo_val (w : List Int) :
    epsTwo w = (decide (w.length % 2 = 1), if w.length % 2 = 1 then 1 else 0) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [epsTwo, ih, List.length_cons]
    by_cases h : w.length % 2 = 1
    · have h' : (w.length + 1) % 2 = 0 := by omega
      simp [h, h']
    · have h' : (w.length + 1) % 2 = 1 := by omega
      simp [h, h']

theorem epsTwo_pure (w : List Int) (hw : w.length % 2 = 0) : (epsTwo w).2 = 0 := by
  rw [epsTwo_val]; simp [hw]

/-- Three strands: positions → strand labels, and ε as a function on ordered pairs (as a list of
the three independent entries ε₀₁, ε₀₂, ε₁₂). Letters: ±1 = σ₁^±, ±2 = σ₂^±. -/
def addE (e : Int × Int × Int) (a b : Nat) (v : Int) : Int × Int × Int :=
  -- entry (a,b) with a < b gets v; (b,a) gets −v, stored as (a,b) with −v
  let (e01, e02, e12) := e
  if a = 0 ∧ b = 1 then (e01 + v, e02, e12)
  else if a = 1 ∧ b = 0 then (e01 - v, e02, e12)
  else if a = 0 ∧ b = 2 then (e01, e02 + v, e12)
  else if a = 2 ∧ b = 0 then (e01, e02 - v, e12)
  else if a = 1 ∧ b = 2 then (e01, e02, e12 + v)
  else (e01, e02, e12 - v)

def step3 (st : (Nat × Nat × Nat) × (Int × Int × Int)) (g : Int) :
    (Nat × Nat × Nat) × (Int × Int × Int) :=
  let ((p0, p1, p2), e) := st
  if g.natAbs = 1 then ((p1, p0, p2), addE e p0 p1 1)
  else ((p0, p2, p1), addE e p1 p2 1)

def eps3 (w : List Int) : (Nat × Nat × Nat) × (Int × Int × Int) :=
  w.foldl step3 ((0, 1, 2), (0, 0, 0))

theorem eps3_fulltwist : (eps3 [1, 2, 1, 2, 1, 2]).2 = (0, 0, 0) := by decide
theorem eps3_borromean : (eps3 [1, -2, 1, -2, 1, -2]).2 = (0, 0, 0) := by decide
theorem eps3_sq : (eps3 [1, 1]).2 = (0, 0, 0) := by decide
theorem eps3_braid_rel : eps3 [1, 2, 1] = eps3 [2, 1, 2] := by decide
theorem eps3_R2 : (eps3 [1, -1]).2 = (0, 0, 0) := by decide

end F18

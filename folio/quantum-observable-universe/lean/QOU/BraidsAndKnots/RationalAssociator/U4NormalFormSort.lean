import QOU.BraidsAndKnots.RationalAssociator.U4NormalFormFast

/-!
# Kernel-friendly collection for the `U(𝔱₄)` normal-form checker

Bean `qou-rat8`. Companion of `U4NormalFormFast.lean`, whose tree collection `norm` is correct but
slow in the Lean kernel: collecting 2697 terms takes ten minutes and 12 GB there, while forming them
takes six seconds. This file collects with number keys instead.

* `keyM`: a monomial as one natural number (its words read in base 4), so that comparing two
  monomials is one comparison of numbers, which the kernel does natively.
* `mergeK`, `sortK`: merge sort on keys. Terms with equal keys are added only when their monomials
  are also equal (`beqM`), so soundness never needs the keys to be injective.
* `normS`, `mulS`: collection and truncated product. `ev_normS`, `ev_mulS`: they do not change
  the value.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.U4NF

/-- `canonT` written with Boolean tests only. -/
def canonK (x : List (Fin 3)) : List (Fin 3) :=
  x.filter (fun g => !(g.val == 2)) ++ List.replicate (x.countP (fun g => g.val == 2)) 2

theorem canonK_eq (x : List (Fin 3)) : canonK x = canonT x := by
  unfold canonK canonT
  congr 1
  all_goals first
    | (congr 1; funext g; fin_cases g <;> rfl)
    | (congr 1; rw [List.count]; congr 1; funext g; fin_cases g <;> rfl)

/-- A word as a number in base 4 (letters are the digits `1, 2, 3`). -/
def keyW (w : List (Fin 3)) : ℕ := w.foldl (fun a i => 4 * a + i.val + 1) 0

/-- A monomial as a number. -/
def keyM (m : Mono) : ℕ := keyW m.1 * 4294967296 + keyW m.2

/-- Boolean equality of words. -/
def beqW : List (Fin 3) → List (Fin 3) → Bool
  | [], [] => true
  | a :: s, b :: t => Nat.beq a.val b.val && beqW s t
  | _, _ => false

theorem eq_of_beqW : ∀ {u v : List (Fin 3)}, beqW u v = true → u = v
  | [], [], _ => rfl
  | a :: s, b :: t, h => by
    simp only [beqW, Bool.and_eq_true, Nat.beq_eq] at h
    rw [Fin.ext h.1, eq_of_beqW h.2]
  | [], _ :: _, h => by simp [beqW] at h
  | _ :: _, [], h => by simp [beqW] at h

/-- Boolean equality of monomials. -/
def beqM (m m' : Mono) : Bool := beqW m.1 m'.1 && beqW m.2 m'.2

theorem eq_of_beqM {m m' : Mono} (h : beqM m m' = true) : m = m' := by
  simp only [beqM, Bool.and_eq_true] at h
  exact Prod.ext (eq_of_beqW h.1) (eq_of_beqW h.2)

/-- A keyed term. -/
abbrev KT := ℕ × Mono × ℤ

/-- Merge two key-sorted lists, adding terms with equal monomials. `fuel` only bounds the
recursion; whatever it is, no term is lost. -/
def mergeK : ℕ → List KT → List KT → List KT
  | 0, a, b => a ++ b
  | _ + 1, [], b => b
  | _ + 1, x :: a, [] => x :: a
  | n + 1, x :: a, y :: b =>
    if Nat.blt x.1 y.1 then x :: mergeK n a (y :: b)
    else if Nat.blt y.1 x.1 then y :: mergeK n (x :: a) b
    else if beqM x.2.1 y.2.1 then (x.1, x.2.1, x.2.2 + y.2.2) :: mergeK n a b
    else x :: y :: mergeK n a b

/-- Merge neighbouring runs. -/
def mergePairs : List (List KT) → List (List KT)
  | a :: b :: rs => mergeK (a.length + b.length) a b :: mergePairs rs
  | rs => rs

/-- Merge all runs into one. -/
def sortK : ℕ → List (List KT) → List KT
  | 0, rs => rs.flatten
  | _ + 1, [] => []
  | _ + 1, [r] => r
  | n + 1, a :: b :: rs => sortK n (mergePairs (a :: b :: rs))

/-- One run per term, with its `T`-word made canonical. -/
def runs : Poly → List (List KT)
  | [] => []
  | ((u, x), c) :: p => let m := (u, canonK x); [(keyM m, m, c)] :: runs p

/-- Read back, dropping zero coefficients. -/
def unK : List KT → Poly
  | [] => []
  | (_, m, c) :: l => if c == 0 then unK l else (m, c) :: unK l

/-- **Collect like terms** (kernel-friendly). -/
def normS (p : Poly) : Poly := unK (sortK 64 (runs p))

/-- The truncated product, collected with `normS`. -/
def mulS (N : ℕ) (p q : Poly) : Poly := normS (mulPT N p q)

section Eval

variable {R : Type*} [Ring R] {A T : Fin 3 → R}

/-- Value of a keyed list. -/
def evK (A T : Fin 3 → R) : List KT → R
  | [] => 0
  | (_, m, c) :: l => (c : R) * evM A T m + evK A T l

theorem evK_append (a b : List KT) : evK A T (a ++ b) = evK A T a + evK A T b := by
  induction a with
  | nil => simp [evK]
  | cons x a ih => obtain ⟨k, m, c⟩ := x; simp [evK, ih, add_assoc]

theorem evK_mergeK : ∀ (n : ℕ) (a b : List KT), evK A T (mergeK n a b) = evK A T a + evK A T b
  | 0, a, b => by simp [mergeK, evK_append]
  | n + 1, [], b => by simp [mergeK, evK]
  | n + 1, x :: a, [] => by simp [mergeK, evK]
  | n + 1, x :: a, y :: b => by
    obtain ⟨k, m, c⟩ := x
    obtain ⟨k', m', c'⟩ := y
    simp only [mergeK]
    split
    · simp only [evK, evK_mergeK n]; abel
    · split
      · simp only [evK, evK_mergeK n]; abel
      · split
        · rename_i h; have := eq_of_beqM h; subst this
          simp only [evK, evK_mergeK n, Int.cast_add, add_mul]; abel
        · simp only [evK, evK_mergeK n]; abel

theorem evK_mergePairs : ∀ rs : List (List KT),
    ((mergePairs rs).map (evK A T)).sum = (rs.map (evK A T)).sum
  | a :: b :: rs => by
    simp only [mergePairs, List.map_cons, List.sum_cons, evK_mergeK, evK_mergePairs rs, add_assoc]
  | [] => rfl
  | [_] => rfl

theorem evK_flatten (rs : List (List KT)) : evK A T rs.flatten = (rs.map (evK A T)).sum := by
  induction rs with
  | nil => simp [evK]
  | cons r rs ih => simp [evK_append, ih]

theorem evK_sortK : ∀ (n : ℕ) (rs : List (List KT)),
    evK A T (sortK n rs) = (rs.map (evK A T)).sum
  | 0, rs => by simp [sortK, evK_flatten]
  | n + 1, [] => by simp [sortK, evK]
  | n + 1, [r] => by simp [sortK]
  | n + 1, a :: b :: rs => by
    rw [sortK, evK_sortK n, evK_mergePairs]

theorem ev_unK (l : List KT) : ev A T (unK l) = evK A T l := by
  induction l with
  | nil => simp [unK, ev, evK]
  | cons x l ih =>
    obtain ⟨k, m, c⟩ := x
    simp only [unK, evK]
    split
    · rename_i h; have : c = 0 := by simpa using h
      simp [this, ih]
    · simp [ev, ih]

theorem evK_runs (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (p : Poly) :
    ((runs p).map (evK A T)).sum = ev A T p := by
  induction p with
  | nil => simp [runs, ev]
  | cons q p ih =>
    obtain ⟨⟨u, x⟩, c⟩ := q
    simp [runs, evK, ev, ih, evM, canonK_eq, wordA_canonT hc]

/-- **Collecting does not change the value.** -/
theorem ev_normS (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (p : Poly) :
    ev A T (normS p) = ev A T p := by
  rw [normS, ev_unK, evK_sortK, evK_runs hc]

theorem ev_mulS (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
    (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) {N : ℕ}
    (hz : ∀ m₁ m₂ : Mono, N ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
    (p q : Poly) : ev A T (mulS N p q) = ev A T p * ev A T q := by
  rw [mulS, ev_normS hc, ev_mulPT hT hz]

end Eval

end QOU.BraidsAndKnots.RationalAssociator.U4NF

import QOU.BraidsAndKnots.RationalAssociator.U4NormalFormProduct

/-!
# Fast collection and truncated products for the `U(𝔱₄)` normal-form checker

Bean `qou-rat8`, step 3 of the Lean pentagon checker. Companion of `U4NormalFormProduct.lean`.

* `PTree`, `tinsert`, `norm`: collect like terms in a binary search tree, so that collecting costs
  `n log n` instead of `n²`. `ev_norm`: collecting does not change the value.
* `mulPT N`: the product, skipping pairs of monomials whose degrees add to at least `N`.
  `ev_mulPT`: sound wherever such products vanish (as in `U4 N`).
* `mulN N p q = norm (mulPT N p q)`: products are collected right away, so intermediate results
  stay the size of the truncated normal-form space.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.U4NF

/-- Lexicographic comparison of words (shorter first). -/
def cmpW : List (Fin 3) → List (Fin 3) → Ordering
  | [], [] => .eq
  | [], _ :: _ => .lt
  | _ :: _, [] => .gt
  | a :: s, b :: t => if a.val < b.val then .lt else if b.val < a.val then .gt else cmpW s t

/-- Comparison of monomials. -/
def cmpM (m m' : Mono) : Ordering :=
  match cmpW m.1 m'.1 with
  | .eq => cmpW m.2 m'.2
  | o => o

/-- A binary search tree of monomials with coefficients. -/
inductive PTree
  | leaf
  | node (l : PTree) (m : Mono) (c : ℤ) (r : PTree)

/-- Insert `c · m`, merging with an equal monomial. -/
def tinsert (m : Mono) (c : ℤ) : PTree → PTree
  | .leaf => .node .leaf m c .leaf
  | .node l m' c' r =>
    match cmpM m m' with
    | .lt => .node (tinsert m c l) m' c' r
    | .gt => .node l m' c' (tinsert m c r)
    | .eq => if m = m' then .node l m' (c + c') r else .node (tinsert m c l) m' c' r

/-- Read a tree back as a polynomial, dropping zero coefficients. -/
def toPoly : PTree → Poly
  | .leaf => []
  | .node l m c r => toPoly l ++ ((if c = 0 then [] else [(m, c)]) ++ toPoly r)

/-- Insert every term of a polynomial (with its `T`-word made canonical). -/
def insertAll : PTree → Poly → PTree
  | t, [] => t
  | t, ((u, x), c) :: p => insertAll (tinsert (u, canonT x) c t) p

/-- **Collect like terms.** -/
def norm (p : Poly) : Poly := toPoly (insertAll .leaf p)

/-- The degree of a monomial. -/
def degM (m : Mono) : ℕ := m.1.length + m.2.length

/-- The product of a monomial and a polynomial, skipping pairs of total degree `≥ N`. -/
def mulMPT (N : ℕ) (m : Mono) (c : ℤ) : Poly → Poly
  | [] => []
  | (m₂, d) :: q =>
    (if degM m + degM m₂ < N then mulM m m₂ (c * d) else []) ++ mulMPT N m c q

/-- **The truncated product.** -/
def mulPT (N : ℕ) : Poly → Poly → Poly
  | [], _ => []
  | (m, c) :: p, q => mulMPT N m c q ++ mulPT N p q

/-- The truncated product, collected. -/
def mulN (N : ℕ) (p q : Poly) : Poly := norm (mulPT N p q)

/-- Scale a polynomial. -/
def scaleP (k : ℤ) : Poly → Poly
  | [] => []
  | (m, c) :: p => (m, k * c) :: scaleP k p

section Eval

variable {R : Type*} [Ring R] {A T : Fin 3 → R}

/-- Evaluate a tree. -/
def evT (A T : Fin 3 → R) : PTree → R
  | .leaf => 0
  | .node l m c r => evT A T l + (c : R) * evM A T m + evT A T r

theorem evT_tinsert (m : Mono) (c : ℤ) (t : PTree) :
    evT A T (tinsert m c t) = (c : R) * evM A T m + evT A T t := by
  induction t with
  | leaf => simp [tinsert, evT]
  | node l m' c' r ihl ihr =>
    unfold tinsert
    split
    · simp only [evT, ihl]; abel
    · simp only [evT, ihr]; abel
    · split
      · rename_i h; subst h; simp only [evT, Int.cast_add, add_mul]; abel
      · simp only [evT, ihl]; abel

theorem ev_toPoly (t : PTree) : ev A T (toPoly t) = evT A T t := by
  induction t with
  | leaf => simp [toPoly, ev, evT]
  | node l m c r ihl ihr =>
    simp only [toPoly, ev_append, ihl, ihr, evT]
    by_cases hc : c = 0
    · simp [hc, ev]
    · simp [hc, ev, add_assoc]

theorem evT_insertAll (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (t : PTree) (p : Poly) :
    evT A T (insertAll t p) = evT A T t + ev A T p := by
  induction p generalizing t with
  | nil => simp [insertAll, ev]
  | cons q p ih =>
    obtain ⟨⟨u, x⟩, c⟩ := q
    simp only [insertAll, ih, evT_tinsert, ev, evM, wordA_canonT hc]
    abel

/-- **Collecting does not change the value.** -/
theorem ev_norm (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (p : Poly) :
    ev A T (norm p) = ev A T p := by
  simp [norm, ev_toPoly, evT_insertAll hc, evT]

theorem ev_scaleP (k : ℤ) (p : Poly) : ev A T (scaleP k p) = (k : R) * ev A T p := by
  induction p with
  | nil => simp [scaleP, ev]
  | cons q p ih => obtain ⟨m, c⟩ := q; simp [scaleP, ev, ih, mul_add, mul_assoc]

theorem ev_mulMPT (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i)) {N : ℕ}
    (hz : ∀ m₁ m₂ : Mono, N ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
    (m : Mono) (c : ℤ) (q : Poly) :
    ev A T (mulMPT N m c q) = (c : R) * evM A T m * ev A T q := by
  induction q with
  | nil => simp [mulMPT, ev]
  | cons m₂ q ih =>
    obtain ⟨m₂, d⟩ := m₂
    simp only [mulMPT, ev_append, ih, ev, mul_add]
    congr 1
    have key : (c : R) * evM A T m * ((d : R) * evM A T m₂) =
        ((c * d : ℤ) : R) * (evM A T m * evM A T m₂) := by
      rw [Int.cast_mul, mul_assoc (c : R), ← mul_assoc (evM A T m) (d : R),
        ← (Int.cast_commute d (evM A T m)).eq, mul_assoc, mul_assoc]
    rw [key]
    split
    · exact ev_mulM hT m m₂ (c * d)
    · rename_i h
      rw [hz m m₂ (by omega), mul_zero]; simp [ev]

/-- **Soundness of the truncated product.** -/
theorem ev_mulPT (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i)) {N : ℕ}
    (hz : ∀ m₁ m₂ : Mono, N ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
    (p q : Poly) : ev A T (mulPT N p q) = ev A T p * ev A T q := by
  induction p with
  | nil => simp [mulPT, ev]
  | cons m p ih =>
    obtain ⟨m, c⟩ := m
    simp only [mulPT, ev_append, ev_mulMPT hT hz, ih, ev, add_mul]

theorem ev_mulN (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
    (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) {N : ℕ}
    (hz : ∀ m₁ m₂ : Mono, N ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
    (p q : Poly) : ev A T (mulN N p q) = ev A T p * ev A T q := by
  rw [mulN, ev_norm hc, ev_mulPT hT hz]

end Eval

end QOU.BraidsAndKnots.RationalAssociator.U4NF

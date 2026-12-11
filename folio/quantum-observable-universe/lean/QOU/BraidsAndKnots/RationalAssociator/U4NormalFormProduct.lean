import QOU.BraidsAndKnots.RationalAssociator.U4NormalForm

/-!
# A computable product on normal forms of `U(𝔱₄)`, with its soundness proof

Bean `qou-rat8`, step 2 of the Lean pentagon checker. Companion of `U4NormalForm.lean`.

A monomial is a pair `(u, x)`: `u` a word in `a₀ = t₁₄, a₁ = t₂₄, a₂ = t₃₄` and `x` a word in
`T₀ = t₁₃, T₁ = t₂₃, T₂ = c = t₁₂ + t₁₃ + t₂₃`, read as `a_u · T_x`. A polynomial is a list of
monomials with integer coefficients. `mulP` multiplies polynomials by moving the `T`-letters of
the left factor to the right past the `a`-word of the right factor, with the derivation rules of
`U4NormalForm.lean`. Everything is computable (lists, `ℤ`), so equalities of normal forms can be
decided by the kernel.

**Soundness (`ev_mulP`)**: in any ring with a Drinfeld–Kohno family, the evaluation of `mulP p q`
is the product of the evaluations. So an identity checked on normal forms holds in every such
ring, in particular in the universal algebra `U4 N`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.U4NF

/-- A normal-form monomial `a_u · T_x`. -/
abbrev Mono := List (Fin 3) × List (Fin 3)

/-- A polynomial: a list of monomials with integer coefficients. -/
abbrev Poly := List (Mono × ℤ)

/-- A combination of `a`-words. -/
abbrev WPoly := List (List (Fin 3) × ℤ)

/-! ### The derivation rules as data -/

/-- The image of the letter `a_i` under the derivation of `T_g`, as a combination of words. -/
def dLetter : Fin 3 → Fin 3 → WPoly
  | 0, 0 => [([0, 2], 1), ([2, 0], -1)]
  | 0, 1 => []
  | 0, 2 => [([2, 0], 1), ([0, 2], -1)]
  | 1, 0 => []
  | 1, 1 => [([1, 2], 1), ([2, 1], -1)]
  | 1, 2 => [([2, 1], 1), ([1, 2], -1)]
  | 2, 0 => [([0, 1], 1), ([1, 0], -1), ([0, 2], 1), ([2, 0], -1)]
  | 2, 1 => [([1, 0], 1), ([0, 1], -1), ([1, 2], 1), ([2, 1], -1)]
  | 2, 2 => [([2, 0], 1), ([0, 2], -1), ([2, 1], 1), ([1, 2], -1)]

/-- Prefix every word of a combination by a letter. -/
def consW (i : Fin 3) : WPoly → WPoly
  | [] => []
  | (w, c) :: l => (i :: w, c) :: consW i l

/-- Suffix every word of a combination by a word. -/
def appW (u : List (Fin 3)) : WPoly → WPoly
  | [] => []
  | (w, c) :: l => (w ++ u, c) :: appW u l

/-- The derivation of `T_g` applied to the word `a_u` (Leibniz rule). -/
def dWord (g : Fin 3) : List (Fin 3) → WPoly
  | [] => []
  | i :: u => appW u (dLetter g i) ++ consW i (dWord g u)

/-- Attach a `T`-word to every word of a combination, scaling by `c`. -/
def attach (x : List (Fin 3)) (c : ℤ) : WPoly → Poly
  | [] => []
  | (w, d) :: l => ((w, x), c * d) :: attach x c l

/-- Prepend a `T`-letter to the `T`-word of every monomial (used after moving it past `a_u`). -/
def pushStep (g : Fin 3) : Poly → Poly
  | [] => []
  | ((u, x), c) :: p => ((u, g :: x), c) :: (attach x c (dWord g u) ++ pushStep g p)

/-- `T_x · a_u` in normal form. -/
def push : List (Fin 3) → List (Fin 3) → Poly
  | [], u => [((u, []), 1)]
  | g :: x, u => pushStep g (push x u)

/-- Put `a_v` in front and `T_y` behind every monomial, scaling by `c`. -/
def frame (v y : List (Fin 3)) (c : ℤ) : Poly → Poly
  | [] => []
  | ((u, x), d) :: p => ((v ++ u, x ++ y), c * d) :: frame v y c p

/-- The product of two monomials. -/
def mulM (m₁ m₂ : Mono) (c : ℤ) : Poly := frame m₁.1 m₂.2 c (push m₁.2 m₂.1)

/-- The product of a monomial and a polynomial. -/
def mulMP (m : Mono) (c : ℤ) : Poly → Poly
  | [] => []
  | (m₂, d) :: q => mulM m m₂ (c * d) ++ mulMP m c q

/-- **The product of two polynomials.** -/
def mulP : Poly → Poly → Poly
  | [], _ => []
  | (m, c) :: p, q => mulMP m c q ++ mulP p q

/-! ### Evaluation -/

section Eval

variable {R : Type*} [Ring R] (A T : Fin 3 → R)

/-- Evaluate a combination of `a`-words. -/
def evW : WPoly → R
  | [] => 0
  | (w, c) :: l => (c : R) * wordA A w + evW l

/-- Evaluate a monomial `a_u · T_x`. -/
def evM (m : Mono) : R := wordA A m.1 * wordA T m.2

/-- Evaluate a polynomial. -/
def ev : Poly → R
  | [] => 0
  | (m, c) :: p => (c : R) * evM A T m + ev p

theorem wordA_append {ι : Type*} (a : ι → R) (u v : List ι) :
    wordA a (u ++ v) = wordA a u * wordA a v := by
  induction u with
  | nil => simp [wordA]
  | cons i u ih => simp [wordA, ih, mul_assoc]

theorem evW_append (l l' : WPoly) : evW A (l ++ l') = evW A l + evW A l' := by
  induction l with
  | nil => simp [evW]
  | cons p l ih => obtain ⟨w, c⟩ := p; simp [evW, ih, add_assoc]

theorem ev_append (p q : Poly) : ev A T (p ++ q) = ev A T p + ev A T q := by
  induction p with
  | nil => simp [ev]
  | cons m p ih => obtain ⟨m, c⟩ := m; simp [ev, ih, add_assoc]

theorem evW_consW (i : Fin 3) (l : WPoly) : evW A (consW i l) = A i * evW A l := by
  induction l with
  | nil => simp [consW, evW]
  | cons p l ih =>
    obtain ⟨w, c⟩ := p
    simp only [consW, evW, wordA, ih, mul_add]
    rw [← mul_assoc, ← mul_assoc, (Int.cast_commute c (A i)).eq]

theorem evW_appW (u : List (Fin 3)) (l : WPoly) : evW A (appW u l) = evW A l * wordA A u := by
  induction l with
  | nil => simp [appW, evW]
  | cons p l ih =>
    obtain ⟨w, c⟩ := p
    simp only [appW, evW, wordA_append, ih, add_mul, mul_assoc]

/-- The derivation of a word, evaluated, is the Leibniz extension of the letter images. -/
theorem evW_dWord (g : Fin 3) (u : List (Fin 3)) :
    evW A (dWord g u) = derW A (fun i => evW A (dLetter g i)) u := by
  induction u with
  | nil => simp [dWord, derW, evW]
  | cons i u ih => simp only [dWord, derW, evW_append, evW_appW, evW_consW, ih]

theorem ev_attach (x : List (Fin 3)) (c : ℤ) (l : WPoly) :
    ev A T (attach x c l) = (c : R) * (evW A l * wordA T x) := by
  induction l with
  | nil => simp [attach, ev, evW]
  | cons p l ih =>
    obtain ⟨w, d⟩ := p
    simp only [attach, ev, evW, ih, evM, Int.cast_mul, add_mul, mul_add, mul_assoc]

variable {A T}

/-- **Soundness of one step**: if moving `T_g` past each letter obeys the derivation rule, then
`pushStep g` multiplies by `T_g` on the left. -/
theorem ev_pushStep (g : Fin 3)
    (hg : ∀ i, T g * A i - A i * T g = evW A (dLetter g i)) (p : Poly) :
    ev A T (pushStep g p) = T g * ev A T p := by
  induction p with
  | nil => simp [pushStep, ev]
  | cons m p ih =>
    obtain ⟨⟨u, x⟩, c⟩ := m
    have hmove := mul_wordA A (fun i => evW A (dLetter g i)) (T g) hg u
    rw [← evW_dWord] at hmove
    simp only [pushStep, ev, ev_append, ev_attach, ih, evM, wordA, mul_add]
    have : T g * ((c : R) * (wordA A u * wordA T x)) =
        (c : R) * ((T g * wordA A u) * wordA T x) := by
      rw [← mul_assoc, (Int.cast_commute c (T g)).symm.eq, mul_assoc, mul_assoc]
    rw [this, hmove]
    simp only [add_mul, mul_add, mul_assoc]
    abel

theorem ev_push (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
    (x u : List (Fin 3)) : ev A T (push x u) = wordA T x * wordA A u := by
  induction x with
  | nil => simp [push, ev, evM, wordA]
  | cons g x ih => simp only [push, ev_pushStep g (hT g), ih, wordA, mul_assoc]

theorem ev_frame (v y : List (Fin 3)) (c : ℤ) (p : Poly) :
    ev A T (frame v y c p) = (c : R) * (wordA A v * ev A T p * wordA T y) := by
  induction p with
  | nil => simp [frame, ev]
  | cons m p ih =>
    obtain ⟨⟨u, x⟩, d⟩ := m
    simp only [frame, ev, ih, evM, wordA_append, Int.cast_mul, mul_add, add_mul]
    congr 1
    rw [show wordA A v * ((d : R) * (wordA A u * wordA T x)) =
        (d : R) * (wordA A v * (wordA A u * wordA T x)) by
      rw [← mul_assoc, ← (Int.cast_commute d _).eq, mul_assoc]]
    simp only [mul_assoc]

theorem ev_mulM (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i)) (m₁ m₂ : Mono)
    (c : ℤ) : ev A T (mulM m₁ m₂ c) = (c : R) * (evM A T m₁ * evM A T m₂) := by
  simp only [mulM, ev_frame, ev_push hT, evM, mul_assoc]

theorem ev_mulMP (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i)) (m : Mono)
    (c : ℤ) (q : Poly) : ev A T (mulMP m c q) = (c : R) * evM A T m * ev A T q := by
  induction q with
  | nil => simp [mulMP, ev]
  | cons m₂ q ih =>
    obtain ⟨m₂, d⟩ := m₂
    simp only [mulMP, ev_append, ev_mulM hT, ih, ev, Int.cast_mul, mul_add]
    congr 1
    rw [mul_assoc (c : R) (evM A T m), ← mul_assoc (evM A T m) (d : R),
      ← (Int.cast_commute d (evM A T m)).eq, mul_assoc, mul_assoc]

/-- **Soundness of the product.** -/
theorem ev_mulP (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i)) (p q : Poly) :
    ev A T (mulP p q) = ev A T p * ev A T q := by
  induction p with
  | nil => simp [mulP, ev]
  | cons m p ih =>
    obtain ⟨m, c⟩ := m
    simp only [mulP, ev_append, ev_mulMP hT, ih, ev, add_mul]

end Eval


/-! ### Collecting terms -/

/-- Move the central letter `c = T₂` to the right end of a `T`-word. -/
def canonT (x : List (Fin 3)) : List (Fin 3) :=
  x.filter (fun g => g ≠ 2) ++ List.replicate (x.count 2) 2

/-- Add `c · m` to a polynomial, merging with an equal monomial. -/
def addTerm (m : Mono) (c : ℤ) : Poly → Poly
  | [] => if c = 0 then [] else [(m, c)]
  | (m', c') :: p =>
    if m = m' then (if c + c' = 0 then p else (m, c + c') :: p) else (m', c') :: addTerm m c p

/-- Canonical form: every `T`-word canonical, equal monomials merged, zero terms dropped. -/
def collect : Poly → Poly
  | [] => []
  | ((u, x), c) :: p => addTerm (u, canonT x) c (collect p)

/-- Negate a polynomial. -/
def negP : Poly → Poly
  | [] => []
  | (m, c) :: p => (m, -c) :: negP p

section Collect

variable {R : Type*} [Ring R] {A T : Fin 3 → R}

theorem ev_addTerm (m : Mono) (c : ℤ) (p : Poly) :
    ev A T (addTerm m c p) = (c : R) * evM A T m + ev A T p := by
  induction p with
  | nil => by_cases hc : c = 0 <;> simp [addTerm, ev, hc]
  | cons q p ih =>
    obtain ⟨m', c'⟩ := q
    by_cases hm : m = m'
    · subst hm
      by_cases hc : c + c' = 0
      · have : (c : R) + c' = 0 := by rw [← Int.cast_add, hc, Int.cast_zero]
        simp only [addTerm, if_true, hc, ev]
        rw [← add_assoc, ← add_mul, this, zero_mul, zero_add]
      · simp only [addTerm, if_true, hc, if_false, ev, Int.cast_add, add_mul, add_assoc]
    · simp only [addTerm, hm, if_false, ev, ih]; abel

theorem ev_negP (p : Poly) : ev A T (negP p) = - ev A T p := by
  induction p with
  | nil => simp [negP, ev]
  | cons q p ih => obtain ⟨m, c⟩ := q; simp [negP, ev, ih, neg_mul]; abel

/-- If `c = T₂` commutes with `T₀` and `T₁`, it commutes with every word avoiding itself. -/
theorem commute_wordA_filter (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (x : List (Fin 3)) :
    Commute (T 2) (wordA T (x.filter (fun g => g ≠ 2))) := by
  induction x with
  | nil => simp [wordA]
  | cons g x ih =>
    by_cases hg : g = 2
    · subst hg; simpa using ih
    · simp only [List.filter_cons, hg, ne_eq, not_false_eq_true, decide_true, if_true, wordA]
      exact (hc g hg).mul_right ih

theorem wordA_replicate_two (k : ℕ) : wordA T (List.replicate k 2) = T 2 ^ k := by
  induction k with
  | zero => simp [wordA]
  | succ k ih => rw [List.replicate_succ, wordA, ih, pow_succ']

theorem wordA_split (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (x : List (Fin 3)) :
    wordA T x = wordA T (x.filter (fun g => g ≠ 2)) * T 2 ^ (x.count 2) := by
  induction x with
  | nil => simp [wordA]
  | cons g x ih =>
    by_cases hg : g = 2
    · subst hg
      have hf : (List.filter (fun g => g ≠ 2) ((2 : Fin 3) :: x)) =
          List.filter (fun g => g ≠ 2) x := by simp
      rw [hf, List.count_cons_self, wordA, ih, ← mul_assoc,
        (commute_wordA_filter hc x).eq, mul_assoc, ← pow_succ']
    · have hf : (List.filter (fun g => g ≠ 2) (g :: x)) =
          g :: List.filter (fun g => g ≠ 2) x := by simp [hg]
      have hcnt : List.count 2 (g :: x) = List.count 2 x := by
        simp [hg]
      rw [hf, hcnt, wordA, wordA, ih, mul_assoc]

theorem wordA_canonT (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (x : List (Fin 3)) :
    wordA T (canonT x) = wordA T x := by
  rw [canonT, wordA_append, wordA_replicate_two, ← wordA_split hc]

theorem ev_collect (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (p : Poly) :
    ev A T (collect p) = ev A T p := by
  induction p with
  | nil => simp [collect, ev]
  | cons q p ih =>
    obtain ⟨⟨u, x⟩, c⟩ := q
    simp only [collect, ev_addTerm, ih, ev, evM, wordA_canonT hc]

/-- **The checker**: if `collect (p ++ negP q)` is empty, `p` and `q` evaluate alike. -/
theorem ev_eq_of_collect (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g)) (p q : Poly)
    (h : collect (p ++ negP q) = []) : ev A T p = ev A T q := by
  have := ev_collect (A := A) hc (p ++ negP q)
  rw [h, ev_append, ev_negP] at this
  simp only [ev] at this
  exact (sub_eq_zero.mp (by rw [sub_eq_add_neg]; exact this.symm))

end Collect

/-! ### The Drinfeld–Kohno families satisfy the rules -/

section DK

variable {R : Type*} [Ring R] {t12 t13 t14 t23 t24 t34 : R}
  (h : DK4 t12 t13 t14 t23 t24 t34)
include h

/-- The `T`-letters `t₁₃, t₂₃, c`. -/
def Tgen (_h : DK4 t12 t13 t14 t23 t24 t34) : Fin 3 → R := ![t13, t23, t12 + t13 + t23]

/-- **The rules hold for every Drinfeld–Kohno family.** -/
theorem rules (g i : Fin 3) :
    Tgen h g * a h i - a h i * Tgen h g = evW (a h) (dLetter g i) := by
  fin_cases g
  · have := comm_b0 h i
    fin_cases i <;> simp_all [Tgen, a, dLetter, evW, wordA] <;> noncomm_ring
  · have := comm_b1 h i
    fin_cases i <;> simp_all [Tgen, a, dLetter, evW, wordA] <;> noncomm_ring
  · have := comm_c h i
    fin_cases i <;> simp_all [Tgen, a, dLetter, evW, wordA] <;> noncomm_ring

/-- **Soundness in a Drinfeld–Kohno family**: normal-form products evaluate to products. -/
theorem ev_mulP_DK (p q : Poly) :
    ev (a h) (Tgen h) (mulP p q) = ev (a h) (Tgen h) p * ev (a h) (Tgen h) q :=
  ev_mulP (rules h) p q

/-- `c` commutes with `t₁₃` and `t₂₃`. -/
theorem Tgen_central (g : Fin 3) (hg : g ≠ 2) : Commute (Tgen h 2) (Tgen h g) := by
  fin_cases g
  · simpa [Tgen] using c_comm_t13 h
  · simpa [Tgen] using c_comm_t23 h
  · exact absurd rfl hg

/-- **The checker in a Drinfeld–Kohno family.** -/
theorem eq_of_collect_DK (p q : Poly) (hpq : collect (p ++ negP q) = []) :
    ev (a h) (Tgen h) p = ev (a h) (Tgen h) q :=
  ev_eq_of_collect (Tgen_central h) p q hpq

end DK

end QOU.BraidsAndKnots.RationalAssociator.U4NF

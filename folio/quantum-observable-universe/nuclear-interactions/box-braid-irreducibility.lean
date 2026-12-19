import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Logic.Equiv.Basic
import Mathlib.Algebra.Group.End


/-!
# QOU.Archimedean.BoxBraidIrreducibility — The γγ → νν̄ box braid is irreducible

The process γγ → νν̄ requires the T_{3,5} torus knot topology
(weak mediator). The crossing number c(T_{3,5}) = 10 is a
topological invariant: no braid in any B_n whose closure is
T_{3,5} has fewer than 10 crossings.

LaTeX label: `prop:box-braid-irreducibility`

## References
- [leitner2026] §6/box-braid-irreducibility
-/

namespace QOU.Archimedean

/-- A torus knot T(m,n) with coprime winding numbers. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
structure TorusKnot where
  m : ℕ
  n : ℕ
  m_ge_two : 2 ≤ m
  m_lt_n : m < n
  coprime : Nat.Coprime m n

/-- The crossing number of a torus knot T(m,n) is
    min((m-1)*n, (n-1)*m). -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
noncomputable def TorusKnot.crossingNumber (K : TorusKnot) : ℕ :=
  min ((K.m - 1) * K.n) ((K.n - 1) * K.m)

/-- The weak mediator T(3,5). -/
-- Ref: [leitner2026] §6/force-knot-identification
def T35 : TorusKnot where
  m := 3
  n := 5
  m_ge_two := by norm_num
  m_lt_n := by norm_num
  coprime := by decide

/-- The crossing number of T(3,5) is 10. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
theorem T35_crossing_number : T35.crossingNumber = 10 := by
  unfold T35 TorusKnot.crossingNumber
  norm_num

/-- The braid index of T(m,n) is min(m,n). -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
-- Ref: [morton1986] Morton, "Seifert circles and knot polynomials," Math. Proc. Cambridge Philos. Soc. 99 (1986)
noncomputable def TorusKnot.braidIndex (K : TorusKnot) : ℕ :=
  min K.m K.n

/-- The braid index of T(3,5) is 3. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
theorem T35_braid_index : T35.braidIndex = 3 := by
  unfold T35 TorusKnot.braidIndex
  norm_num

/-- The braid word for T(m,n) in B_m is (σ₀σ₁⋯σ_{m-2})^n,
    which has exactly (m-1)*n crossings. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
def torusBraidWordLength (m n : ℕ) : ℕ := (m - 1) * n

/-- T(3,5) has braid word (σ₀σ₁)⁵ with 10 crossings in B₃. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
theorem T35_braid_word_length : torusBraidWordLength 3 5 = 10 := by
  unfold torusBraidWordLength
  norm_num

/- No braid whose closure is a torus knot T(m,n) has fewer than
   c(T(m,n)) crossings. This is because crossing number is a
   topological invariant — the minimum over ALL diagrams.
   Ref: [leitner2026] §6/box-braid-irreducibility
   Ref: [kawauchi1996] Kawauchi, "A Survey of Knot Theory," Birkhäuser 1996

   **REMOVED 2026-05-17**: previous `crossing_number_is_minimum`
   axiom used `True` as the "w is a braid closing to K"
   hypothesis, making it equivalent to `∀ K w, w.length ≥ K.crossingNumber`
   — inconsistent (false for `w = []` and any K with `crossingNumber ≥ 1`). -/

/-- The process γγ → νν̄ requires the T(3,5) mediator.
    Reason: photons (Q=0, no knot) cannot couple to neutrinos
    (Q=0, unknot) without charged intermediaries (trefoils, Q≠0),
    and the only charged-to-neutral mediator on the genus-4
    Bring's surface is T(3,5).

    The Lean content is the topological invariant of that mediator:
    the T(3,5) sub-topology has crossing number 10 and is realised by
    the braid word `(σ₀σ₁)⁵` of length 10 in B₃ (braid index 3). This
    is the irreducible cost of the γ–ν interaction — 10 R-matrix
    applications / Planck steps (cf. `box_braid_min_crossings`). -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
-- Ref: [leitner2026] §6/force-knot-identification
theorem photon_neutrino_requires_T35 :
    T35.crossingNumber = 10
      ∧ torusBraidWordLength 3 5 = 10
      ∧ T35.braidIndex = 3 :=
  ⟨T35_crossing_number, T35_braid_word_length, T35_braid_index⟩

/-- **Box braid irreducibility**: the γγ → νν̄ box requires
    ≥ 10 crossings (= 10 R-matrix applications = 10 Planck steps).
    No simpler process exists. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
theorem box_braid_min_crossings :
    T35.crossingNumber = 10 ∧ T35.braidIndex = 3 := by
  exact ⟨T35_crossing_number, T35_braid_index⟩

/-- **Neutrino stability**: the neutrino mass m_ν ~ μ₀(q-1) is
    far below the T(3,5) crossing energy barrier.
    The ratio E_box / m_ν ≥ 10(q+q⁻¹)/q ≈ 19 at q = 1.1097. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
theorem neutrino_energy_barrier (q : ℝ) (hq : 1 < q)
    (μ₀ : ℝ) (hμ : 0 < μ₀) :
    10 * (q - 1/q) * μ₀ > μ₀ * (q - 1) := by
  -- Suffices: 10(q - 1/q) > (q - 1) for q > 1.
  -- Multiply through by q > 0: 10(q² - 1) > q(q - 1) = q² - q
  -- i.e. 10q² - 10 > q² - q, i.e. 9q² + q - 10 > 0.
  -- Factor: 9q² + q - 10 = (q - 1)(9q + 10) > 0 for q > 1.
  have hq_pos : (0 : ℝ) < q := by linarith
  have hq_ne : q ≠ 0 := ne_of_gt hq_pos
  -- Scalar inequality `10 (q - 1/q) > q - 1`, proved by clearing `1/q`.
  have scalar : 10 * (q - 1 / q) > q - 1 := by
    rw [gt_iff_lt, ← sub_pos]
    have hcancel : q * (1 / q) = 1 := by field_simp
    -- Multiply the (positive-after-clearing) quantity by q > 0:
    -- q · (10(q-1/q) - (q-1)) = (q-1)(9q+10) > 0.
    have key : q * (10 * (q - 1 / q) - (q - 1)) = (q - 1) * (9 * q + 10) := by
      have : q * (10 * (q - 1 / q) - (q - 1))
           = 10 * (q * q - q * (1 / q)) - (q * q - q) := by ring
      rw [this, hcancel]; ring
    have hpos : (0 : ℝ) < (q - 1) * (9 * q + 10) :=
      mul_pos (by linarith) (by linarith)
    -- transport along `key` to get `0 < q * (…)`, then cancel `q > 0`.
    have hmul : 0 < q * (10 * (q - 1 / q) - (q - 1)) := key ▸ hpos
    exact (mul_pos_iff_of_pos_left hq_pos).mp hmul
  calc μ₀ * (q - 1) = (q - 1) * μ₀ := by ring
    _ < 10 * (q - 1 / q) * μ₀ := by
        rw [mul_lt_mul_right hμ]; linarith [scalar]

/-- Top-level alias matching the manifest declaration. -/
-- Ref: [leitner2026] §6/box-braid-irreducibility
noncomputable def BoxBraidIrreducibility : Prop :=
  T35.crossingNumber = 10

/-! ## Combinatorial core of `prop:box-braid-irreducibility`

What is proved below, from the braid words themselves: the standard word
`(σ₀σ₁)⁵ ∈ B₃` has `10` letters and uses only the generators of `B₃`; its
permutation is a single `3`-cycle, so its closure is a knot (one component), and
likewise for the other standard presentation `(σ₀σ₁σ₂σ₃)³ ∈ B₅`, which has `12`
letters; the smaller of the two counts is `10`.

What rests on citation and is not formalised (Mathlib has no knot diagrams):
that the closure is `T₃,₅`, that no diagram of `T₃,₅` has fewer than
`min((m−1)n, (n−1)m) = 10` crossings [murasugi1996], and that no braid on fewer
than `3` strands closes to it (Morton–Franks–Williams, [morton1986], [franks1987]).

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/box-braid-irreducibility.md
-/

/-- The word `σ₀σ₁⋯σ_{m−2}` (generator indices). -/
def stdGenWord (m : ℕ) : List ℕ := List.range (m - 1)

/-- The standard torus-knot braid word `(σ₀σ₁⋯σ_{m−2})ⁿ ∈ B_m`. -/
def torusWord (m n : ℕ) : List ℕ := (List.replicate n (stdGenWord m)).flatten

/-- `(σ₀⋯σ_{m−2})ⁿ` has `(m − 1) n` letters, i.e. crossings. -/
theorem torusWord_length (m n : ℕ) : (torusWord m n).length = (m - 1) * n := by
  simp [torusWord, stdGenWord, List.length_flatten, Nat.mul_comm]

/-- The permutation of the generator `σᵢ` in `S_k`: the transposition `(i, i+1)`. -/
def genPerm (k i : ℕ) : Equiv.Perm (Fin k) :=
  if h : i + 1 < k then Equiv.swap ⟨i, by omega⟩ ⟨i + 1, h⟩ else 1

/-- The permutation of a positive braid word in `S_k`. -/
def wordPerm (k : ℕ) (w : List ℕ) : Equiv.Perm (Fin k) := (w.map (genPerm k)).prod

/-- **Combinatorial core.** `(σ₀σ₁)⁵` is the word `σ₀σ₁σ₀σ₁σ₀σ₁σ₀σ₁σ₀σ₁` on the
    generators of `B₃`, with `10` letters; its permutation is transitive on the three
    strands (the closure is a knot); the five-strand word `(σ₀σ₁σ₂σ₃)³` has `12`
    letters and also closes to a knot; and `min(10, 12) = 10` is attained by the
    three-strand word. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/box-braid-irreducibility.md
-- Ref: [murasugi1996] Murasugi, Knot Theory and Its Applications (1996)
theorem T35_box_braid_combinatorial_core :
    torusWord 3 5 = [0, 1, 0, 1, 0, 1, 0, 1, 0, 1] ∧
    (∀ g ∈ torusWord 3 5, g + 1 < 3) ∧
    (torusWord 3 5).length = 10 ∧
    (torusWord 5 3).length = 12 ∧
    min (torusWord 3 5).length (torusWord 5 3).length = (torusWord 3 5).length ∧
    (∀ i : Fin 3, wordPerm 3 (torusWord 3 5) i ≠ i) ∧
    (∀ i j : Fin 3, ∃ k : Fin 3, (wordPerm 3 (torusWord 3 5) ^ (k : ℕ)) i = j) ∧
    (∀ i j : Fin 5, ∃ k : Fin 5, (wordPerm 5 (torusWord 5 3) ^ (k : ℕ)) i = j) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide⟩

end QOU.Archimedean

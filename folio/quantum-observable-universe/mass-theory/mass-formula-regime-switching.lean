import Mathlib.Tactic

/-!
# Mass formula regime switching (symbolic dispatch)

`conj:mass-formula-regime-switching` conjectures a single `A`-uniform
evaluation of the binding energy `B(Z, N)` whose dominant term changes
character at the pair-graph regime boundaries `A = 2 | 3` and `4 | 5`
(`prop:pair-graph-regime-trichotomy`).  Since 2026-12-11 that conjecture is
stated, not proved, as the proposition `RegimeSwitchConjecture` at the end of
this file, relative to a class of admissible `A`-uniform contributions; the
file proves that without a uniformity constraint the statement is trivially
true (`regimeSwitch_trivial_without_uniformity`), so the class carries all of
its content.  The file also states the piecewise description: the dispatch on
`A = Z + N` among three evaluations, with the evaluations as free
functions `bSW`, `bBW`, `bShell` into an arbitrary type.  No measured
binding energy enters any statement (owner ruling 2026-12-11, "Symbolic +
remark (Recommended)").

The AME 2020 values that the previous file hard-coded as the three
evaluations (one per canonical isotope) and the per-isotope error table
are in `rem:mass-formula-regime-switching-measured-comparison`.  The old
file is kept byte-identical in the Recycle Bin at
`fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/mass-formula-regime-switching.lean`
(fsh-guts commit 7726067ad).

Ref: [leitner2026] Chapter 6, §Nuclear Binding and Beta Stability
LaTeX label: `conj:mass-formula-regime-switching`
-/


namespace QOU.BraidKnot

variable {α : Type*}

/-- **Regime-switched binding** for three given evaluations:
    the Schur–Weyl + Frobenius evaluation `bSW` on regime I (`A ≤ 2`),
    the Bethe–Weizsäcker + chirality evaluation `bBW` on regime II
    (`3 ≤ A ≤ 4`) and the Bethe–Weizsäcker + shell evaluation `bShell` on
    regime III (`A ≥ 5`), where `A = Z + N`. -/
def regimeSwitchedBinding (bSW bBW bShell : ℕ → ℕ → α) (Z N : ℕ) : α :=
  if Z + N ≤ 2 then bSW Z N
  else if Z + N ≤ 4 then bBW Z N
  else bShell Z N

/-- Regime I: for `A ≤ 2` the dispatch returns the Schur–Weyl evaluation. -/
theorem regimeSwitchedBinding_regimeI (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h : Z + N ≤ 2) :
    regimeSwitchedBinding bSW bBW bShell Z N = bSW Z N := by
  simp [regimeSwitchedBinding, h]

/-- Regime II: for `3 ≤ A ≤ 4` the dispatch returns the
    Bethe–Weizsäcker + chirality evaluation. -/
theorem regimeSwitchedBinding_regimeII (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h3 : 3 ≤ Z + N) (h4 : Z + N ≤ 4) :
    regimeSwitchedBinding bSW bBW bShell Z N = bBW Z N := by
  have h2 : ¬ Z + N ≤ 2 := by omega
  simp [regimeSwitchedBinding, h2, h4]

/-- Regime III: for `A ≥ 5` the dispatch returns the
    Bethe–Weizsäcker + shell evaluation. -/
theorem regimeSwitchedBinding_regimeIII (bSW bBW bShell : ℕ → ℕ → α)
    {Z N : ℕ} (h5 : 5 ≤ Z + N) :
    regimeSwitchedBinding bSW bBW bShell Z N = bShell Z N := by
  have h2 : ¬ Z + N ≤ 2 := by omega
  have h4 : ¬ Z + N ≤ 4 := by omega
  simp [regimeSwitchedBinding, h2, h4]

/-- Deuteron (`A = 2`) uses the Schur–Weyl evaluation. -/
theorem deuteron_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 1 1 = bSW 1 1 :=
  regimeSwitchedBinding_regimeI _ _ _ (by norm_num)

/-- Tritium (`A = 3`) uses the Bethe–Weizsäcker + chirality evaluation. -/
theorem tritium_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 1 2 = bBW 1 2 :=
  regimeSwitchedBinding_regimeII _ _ _ (by norm_num) (by norm_num)

/-- Helium-4 (`A = 4`) uses the Bethe–Weizsäcker + chirality evaluation. -/
theorem helium4_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 2 2 = bBW 2 2 :=
  regimeSwitchedBinding_regimeII _ _ _ (by norm_num) (by norm_num)

/-- Lithium-6 (`A = 6`) uses the Bethe–Weizsäcker + shell evaluation. -/
theorem lithium6_regime (bSW bBW bShell : ℕ → ℕ → α) :
    regimeSwitchedBinding bSW bBW bShell 3 3 = bShell 3 3 :=
  regimeSwitchedBinding_regimeIII _ _ _ (by norm_num)

/-- The dispatch boundaries are those of the pair-graph regimes: the
    integer `(A − 3)(A − 4)` (twice the pair-graph excess
    `binom A 2 − (3A − 6)` of `prop:pair-graph-regime-trichotomy`) is
    positive in regimes I and III and zero exactly in regime II. -/
theorem regime_boundaries_pair_graph (A : ℕ) :
    ((A : ℤ) - 3) * ((A : ℤ) - 4) = 0 ↔ (3 ≤ A ∧ A ≤ 4) := by
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h <;> omega
  · rintro ⟨h3, h4⟩
    interval_cases A <;> norm_num


/-! ## The conjectured `A`-uniform evaluation (stated 2026-12-11, not proved)

An `A`-uniform evaluation is a fixed finite family of contributions
`c₀, c₁, c₂ : ℕ → ℕ → ℝ`, each drawn from an admissible class `Uniform` of
evaluations that do not branch on `A`, whose sum is the binding.  Its dominant
contribution at `(Z, N)` is the one of strictly largest absolute value.  The
conjecture asks that the dominant index be the pair-graph regime of `A = Z + N`
for every `A ≥ 2`.

The class `Uniform` is a parameter.  Lean cannot see whether a function
"branches on `A`", so the paper's class (evaluations built uniformly from the
Hecke data, such as polynomials in `A` and `Z` with `q`-integer coefficients and
the Markov traces of fixed elements) has to be supplied.  The theorem
`regimeSwitch_trivial_without_uniformity` shows why it cannot be dropped: with
every function admissible, any binding has such a decomposition. -/

/-- The pair-graph regime of `A` as an index: `0` for `A ≤ 2`, `1` for
    `3 ≤ A ≤ 4`, `2` for `A ≥ 5`. -/
def regimeIndex (A : ℕ) : Fin 3 :=
  if A ≤ 2 then 0 else if A ≤ 4 then 1 else 2

/-- The regime index changes between `A` and `A + 1` (for `A ≥ 2`) exactly at
    the pair-graph boundaries `A = 2` and `A = 4`. -/
theorem regimeIndex_change_iff (A : ℕ) (hA : 2 ≤ A) :
    regimeIndex A ≠ regimeIndex (A + 1) ↔ (A = 2 ∨ A = 4) := by
  unfold regimeIndex
  by_cases h2 : A ≤ 2
  · have : A = 2 := by omega
    subst this; decide
  · by_cases h4 : A ≤ 4
    · have h' : A = 3 ∨ A = 4 := by omega
      rcases h' with rfl | rfl <;> decide
    · have hA1 : ¬ A + 1 ≤ 2 := by omega
      have hA2 : ¬ A + 1 ≤ 4 := by omega
      simp only [h2, h4, hA1, hA2, if_false]
      omega

/-- Contribution `i` dominates the family `c` if its absolute value is
    strictly larger than that of every other contribution. -/
def Dominates (c : Fin 3 → ℝ) (i : Fin 3) : Prop :=
  ∀ j, j ≠ i → |c j| < |c i|

/-- **The conjecture, as a proposition (not proved).**  For an admissible class
    `Uniform` and a binding `B`, there are three admissible contributions whose
    sum is `B(Z, N)` for every `A = Z + N ≥ 2` and whose dominant contribution is
    the pair-graph regime of `A`. -/
def RegimeSwitchConjecture (Uniform : (ℕ → ℕ → ℝ) → Prop) (B : ℕ → ℕ → ℝ) : Prop :=
  ∃ c : Fin 3 → ℕ → ℕ → ℝ, (∀ i, Uniform (c i)) ∧
    (∀ Z N, 2 ≤ Z + N → B Z N = ∑ i, c i Z N) ∧
    (∀ Z N, 2 ≤ Z + N → Dominates (fun i => c i Z N) (regimeIndex (Z + N)))

/-- The conjecture for the model binding, with its three regime evaluations
    combined by the piecewise dispatch. -/
def ModelRegimeSwitchConjecture (Uniform : (ℕ → ℕ → ℝ) → Prop)
    (bSW bBW bShell : ℕ → ℕ → ℝ) : Prop :=
  RegimeSwitchConjecture Uniform (regimeSwitchedBinding bSW bBW bShell)

/-- For contributions with the conjectured dominance pattern, the dominant
    contribution is unique and is the regime index; with
    `regimeIndex_change_iff` it changes between `A` and `A + 1` exactly at the
    pair-graph boundaries `A = 2` and `A = 4`. -/
theorem regimeSwitch_dominant_unique {c : Fin 3 → ℕ → ℕ → ℝ}
    (hc : ∀ Z N, 2 ≤ Z + N → Dominates (fun i => c i Z N) (regimeIndex (Z + N)))
    {Z N : ℕ} (hA : 2 ≤ Z + N) (i : Fin 3) (hi : Dominates (fun j => c j Z N) i) :
    i = regimeIndex (Z + N) := by
  by_contra hne
  have h1 := hi (regimeIndex (Z + N)) (Ne.symm hne)
  have h2 := hc Z N hA i hne
  exact absurd (lt_trans h1 h2) (lt_irrefl _)

/-- **Without a uniformity constraint the statement is trivial.**  If every
    function is admissible, every binding `B` admits contributions with the
    required dominance: put `B + 2t` on the regime index and `−t` on the other
    two, with `t = |B| + 1`.  So the content of the conjecture lies entirely in
    the admissible class. -/
theorem regimeSwitch_trivial_without_uniformity (B : ℕ → ℕ → ℝ) :
    RegimeSwitchConjecture (fun _ => True) B := by
  let t : ℕ → ℕ → ℝ := fun Z N => |B Z N| + 1
  let c : Fin 3 → ℕ → ℕ → ℝ := fun i Z N =>
    if i = regimeIndex (Z + N) then B Z N + 2 * t Z N else -t Z N
  refine ⟨c, fun _ => trivial, ?_, ?_⟩
  · intro Z N _
    simp only [c, t]
    generalize regimeIndex (Z + N) = r
    fin_cases r <;> simp [Fin.sum_univ_three] <;> ring
  · intro Z N _ j hj
    simp only [c, t, hj, if_true, if_false]
    have hb := neg_abs_le (B Z N)
    have hb0 := abs_nonneg (B Z N)
    have h1 : |-(|B Z N| + 1)| = |B Z N| + 1 := by
      rw [abs_neg]; exact abs_of_pos (by positivity)
    have h2 : 0 < B Z N + 2 * (|B Z N| + 1) := by linarith
    rw [h1, abs_of_pos h2]; linarith

end QOU.BraidKnot

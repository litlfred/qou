import Mathlib.Tactic

/-!
# The only 3-dimensional multiplicity space of `V^{⊗n}` is the gluon block `(3,1)`

Stability epic `qou-5vkl`, sibling S1, the `N = 3` front.  With `dim V = 2` (forced by
`Λ²V ≅ 𝟙`), Schur–Weyl / Temperley–Lieb duality splits
`V^{⊗n} = ⊕_k V_{n/2−k} ⊗ M_{(n−k,k)}`, and the multiplicity space `M_{(n−k,k)}` (the TL block)
has dimension the ballot number `C(n,k) − C(n,k−1)` (`2k ≤ n`).  A framework-native
3-dimensional flavour space carried by a commutant `U(3)` would have to be such a block.

`spinMult_eq_three_iff`: the ballot number is `3` **only** at `n = 4`, `k = 1`, the `(3,1)`
block of TL₄, which the corpus already reads as the gluon block (owner ruling 2026-12-01).
Owner card 2026-12-04 (16:21Z), *"Keep as a lead, W stays postulated"*: this is recorded as a
lead; flavour `W` stays an axiom datum and is not identified with this block.

Tier: standard combinatorics (ballot numbers).  Proof: Pascal recursion, monotonicity in `n`,
the diagonal (Catalan) bound `≥ 5` from `k = 3`, and `k = 2` by `C(4,2) − C(4,1) = 2`,
`C(5,2) − C(5,1) = 5`.
-/

namespace QOU.EightfoldWay.SpinMultiplicityThreeUnique

/-- Multiplicity of spin `n/2 − k` in `V^{⊗n}`, `dim V = 2`, for `1 ≤ k`, `2k ≤ n`: the ballot
number `C(n,k) − C(n,k−1)` (the size of the Temperley–Lieb block `(n−k, k)`). -/
def spinMult (n k : ℕ) : ℕ := n.choose k - n.choose (k - 1)

theorem spinMult_add (n k : ℕ) (hk : 1 ≤ k) (h : 2 * k ≤ n) :
    spinMult n k + n.choose (k - 1) = n.choose k := by
  unfold spinMult
  have : n.choose (k - 1) ≤ n.choose k := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    exact Nat.choose_le_succ_of_lt_half_left (by omega)
  omega

/-- Pascal recursion for the multiplicities. -/
theorem spinMult_succ (n k : ℕ) (hk : 2 ≤ k) (h : 2 * k ≤ n) :
    spinMult (n + 1) k = spinMult n k + spinMult n (k - 1) := by
  have h1 := spinMult_add n k (by omega) h
  have h2 := spinMult_add n (k - 1) (by omega) (by omega)
  have h3 := spinMult_add (n + 1) k (by omega) (by omega)
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  have e1 : j + 2 - 1 = j + 1 := by omega
  have e2 : j + 1 - 1 = j := by omega
  rw [e1] at h1 h3 ⊢
  rw [e1, e2] at h2
  have p1 : (n + 1).choose (j + 2) = n.choose (j + 1) + n.choose (j + 2) :=
    Nat.choose_succ_succ' n (j + 1)
  have p2 : (n + 1).choose (j + 1) = n.choose j + n.choose (j + 1) := Nat.choose_succ_succ' n j
  omega

theorem spinMult_mono (n k : ℕ) (hk : 2 ≤ k) (h : 2 * k ≤ n) :
    spinMult n k ≤ spinMult (n + 1) k := by
  rw [spinMult_succ n k hk h]; omega

theorem spinMult_mono' (n k : ℕ) (hk : 2 ≤ k) (h : 2 * k ≤ n) :
    ∀ m, spinMult n k ≤ spinMult (n + m) k := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    calc spinMult n k ≤ spinMult (n + m) k := ih
      _ ≤ spinMult (n + m + 1) k := spinMult_mono _ k hk (by omega)

/-- On the diagonal (Catalan numbers): `spinMult (2k+2) (k+1) = spinMult (2k+1) k`. -/
theorem spinMult_diag (k : ℕ) (hk : 1 ≤ k) :
    spinMult (2 * k + 2) (k + 1) = spinMult (2 * k + 1) k := by
  have h1 := spinMult_add (2 * k + 2) (k + 1) (by omega) (by omega)
  have h2 := spinMult_add (2 * k + 1) k hk (by omega)
  simp only [Nat.add_sub_cancel] at h1
  have p1 : (2 * k + 2).choose (k + 1) = (2 * k + 1).choose k + (2 * k + 1).choose (k + 1) :=
    Nat.choose_succ_succ' (2 * k + 1) k
  have p2 : (2 * k + 2).choose k = (2 * k + 1).choose (k - 1) + (2 * k + 1).choose k := by
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    exact Nat.choose_succ_succ' (2 * (j + 1) + 1) j
  have p3 : (2 * k + 1).choose (k + 1) = (2 * k + 1).choose k := by
    rw [Nat.choose_symm_of_eq_add]; omega
  omega

/-- The diagonal multiplicities are `≥ 5` from `k = 3` on. -/
theorem spinMult_diag_ge (k : ℕ) (hk : 3 ≤ k) : 5 ≤ spinMult (2 * k) k := by
  induction k, hk using Nat.le_induction with
  | base => decide
  | succ k hk ih =>
    have e : 2 * (k + 1) = 2 * k + 2 := by ring
    rw [e, spinMult_diag k (by omega)]
    exact le_trans ih (spinMult_mono (2 * k) k (by omega) le_rfl)

theorem spinMult_ge_five (n k : ℕ) (hk : 2 ≤ k) (h : 2 * k ≤ n) (h42 : (n, k) ≠ (4, 2)) :
    5 ≤ spinMult n k := by
  rcases Nat.lt_or_ge k 3 with hk3 | hk3
  · have hk2 : k = 2 := by omega
    subst hk2
    have hn : 5 ≤ n := by
      rcases Nat.lt_or_ge n 5 with h' | h'
      · exfalso; apply h42; have : n = 4 := by omega
        subst this; rfl
      · exact h'
    have := spinMult_mono' 5 2 le_rfl (by norm_num) (n - 5)
    rw [show 5 + (n - 5) = n by omega] at this
    have h5 : spinMult 5 2 = 5 := by decide
    omega
  · have := spinMult_mono' (2 * k) k hk le_rfl (n - 2 * k)
    rw [show 2 * k + (n - 2 * k) = n by omega] at this
    exact le_trans (spinMult_diag_ge k hk3) this

/-- **The only 3-dimensional multiplicity space** in any `V^{⊗n}` (`dim V = 2`) is spin 1 at
`n = 4`, i.e. the Temperley–Lieb block `(3,1)`. -/
theorem spinMult_eq_three_iff (n k : ℕ) (hk : 1 ≤ k) (h : 2 * k ≤ n) :
    spinMult n k = 3 ↔ n = 4 ∧ k = 1 := by
  constructor
  · intro h3
    rcases Nat.lt_or_ge k 2 with hk2 | hk2
    · have : k = 1 := by omega
      subst this
      simp [spinMult] at h3
      omega
    · by_cases h42 : (n, k) = (4, 2)
      · simp only [Prod.mk.injEq] at h42
        obtain ⟨rfl, rfl⟩ := h42
        revert h3; decide
      · have := spinMult_ge_five n k hk2 h h42
        omega
  · rintro ⟨rfl, rfl⟩; decide

end QOU.EightfoldWay.SpinMultiplicityThreeUnique

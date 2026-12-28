import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.Data.Int.Interval
import Mathlib.Tactic

/-!
# Counting Fourier modes on circles

`R` is a nontrivial commutative ring. A Fourier polynomial on the circle is a finitely supported
function `ℤ → R`, with `k` the frequency of `z^k`; over `ℂ` these are the trigonometric polynomials.
`ι` is a finite set that indexes scalar components: for sections of a trivialised bundle of rank `r`
over `c` circles it has `r c` elements.

* `finrank_modes`: the sections with frequencies `|k| < n` have rank `|ι| (2 n - 1)`.
* `finrank_modes_ne`: for `n ≥ 2` this is neither `n²` nor `2 n²`, for any `ι`.
* `finrank_exact`: the sections with frequencies `|k| = ℓ`, `ℓ ≥ 1`, have rank `2 |ι|`, an even
  number, so it is not `2 ℓ + 1` (`finrank_exact_ne`).
* `mode_cutoff_iff`: `ℓ (ℓ + 1) ≤ n (n - 1)` exactly when `ℓ ≤ n - 1`, the cut-off by eigenvalue.
-/

set_option autoImplicit false

namespace MathlibExt.CircleModeCount

open Module

variable (R : Type*) [CommRing R] [Nontrivial R] (ι : Type*) [Fintype ι]

/-- Sections, with components indexed by `ι`, whose frequencies lie in the finite set `S`. -/
abbrev Modes (S : Finset ℤ) : Type _ := ι → Finsupp.supported R R (S : Set ℤ)

theorem finrank_Modes (S : Finset ℤ) : finrank R (Modes R ι S) = Fintype.card ι * S.card := by
  have h : finrank R (Finsupp.supported R R (S : Set ℤ)) = S.card := by
    rw [(Finsupp.supportedEquivFinsupp (M := R) (R := R) (S : Set ℤ)).finrank_eq,
      finrank_finsupp_self]
    simp
  haveI : Module.Free R (Finsupp.supported R R (S : Set ℤ)) :=
    Module.Free.of_equiv (Finsupp.supportedEquivFinsupp (M := R) (R := R) (S : Set ℤ)).symm
  haveI : Module.Finite R (Finsupp.supported R R (S : Set ℤ)) :=
    Module.Finite.equiv (Finsupp.supportedEquivFinsupp (M := R) (R := R) (S : Set ℤ)).symm
  rw [finrank_pi_fintype, Finset.sum_const, h, Finset.card_univ, smul_eq_mul]

/-- The frequencies `k` with `|k| < n`. -/
def below (n : ℕ) : Finset ℤ := Finset.Ioo (-(n : ℤ)) n

theorem mem_below {n : ℕ} {k : ℤ} : k ∈ below n ↔ |k| < n := by
  rw [below, Finset.mem_Ioo, abs_lt]

theorem finrank_modes (n : ℕ) :
    finrank R (Modes R ι (below n)) = Fintype.card ι * (2 * n - 1) := by
  rw [finrank_Modes, below, Int.card_Ioo]
  congr 1
  omega

/-- `2 n - 1` divides neither `n²` nor `2 n²` for `n ≥ 2`. -/
theorem not_dvd {n : ℕ} (hn : 2 ≤ n) : ¬ (2 * n - 1) ∣ 2 * n ^ 2 := by
  intro h
  have h1 : (2 * n - 1) ∣ 2 * (2 * n ^ 2) := h.mul_left 2
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have e : 2 * (2 * (m + 1) ^ 2) = (2 * (m + 1) - 1) * (2 * m + 3) + 1 := by
    have : 2 * (m + 1) - 1 = 2 * m + 1 := by omega
    rw [this]; ring
  rw [e] at h1
  have := Nat.dvd_one.mp ((Nat.dvd_add_right (dvd_mul_right _ _)).mp h1)
  omega

/-- **For `n ≥ 2` the modes with frequencies below `n` number neither `n²` nor `2 n²`**, whatever
the number of circles and the rank of the bundle. -/
theorem finrank_modes_ne {n : ℕ} (hn : 2 ≤ n) :
    finrank R (Modes R ι (below n)) ≠ n ^ 2 ∧ finrank R (Modes R ι (below n)) ≠ 2 * n ^ 2 := by
  rw [finrank_modes]
  exact ⟨fun h => not_dvd hn (h ▸ (dvd_mul_left _ _).mul_left 2),
    fun h => not_dvd hn (h ▸ dvd_mul_left _ _)⟩

/-- The two frequencies `ℓ` and `-ℓ`. -/
def exact (l : ℕ) : Finset ℤ := {(l : ℤ), -(l : ℤ)}

theorem finrank_exact {l : ℕ} (hl : 1 ≤ l) :
    finrank R (Modes R ι (exact l)) = 2 * Fintype.card ι := by
  rw [finrank_Modes, exact, Finset.card_pair (by omega), mul_comm]

/-- The modes of frequency `ℓ ≥ 1` are even in number, so they do not number `2 ℓ + 1`. -/
theorem finrank_exact_ne {l : ℕ} (hl : 1 ≤ l) :
    finrank R (Modes R ι (exact l)) ≠ 2 * l + 1 := by
  rw [finrank_exact R ι hl]; omega

/-- For `n ≥ 1` the eigenvalue bound `ℓ (ℓ + 1) ≤ n (n - 1)` is the bound `ℓ ≤ n - 1`. -/
theorem mode_cutoff_iff {n l : ℕ} (hn : 1 ≤ n) : l * (l + 1) ≤ n * (n - 1) ↔ l ≤ n - 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  constructor <;> intro h <;> nlinarith

/-- **Fourier modes on circles do not fill the shells of an atom.**

1. The sections of a trivialised bundle over circles with frequencies `|k| < n` have rank
   `|ι| (2 n - 1)`.
2. For `n ≥ 2` this is neither `n²` nor `2 n²`.
3. The sections of frequency `ℓ ≥ 1` have rank `2 |ι|`, which is not `2 ℓ + 1`. -/
-- Ref: [leitner2026] prop:circle-modes-miss-atomic-shells
theorem circle_modes_miss_shells :
    (∀ n, finrank R (Modes R ι (below n)) = Fintype.card ι * (2 * n - 1)) ∧
    (∀ n, 2 ≤ n → finrank R (Modes R ι (below n)) ≠ n ^ 2 ∧
      finrank R (Modes R ι (below n)) ≠ 2 * n ^ 2) ∧
    ∀ l, 1 ≤ l → finrank R (Modes R ι (exact l)) = 2 * Fintype.card ι ∧
      finrank R (Modes R ι (exact l)) ≠ 2 * l + 1 :=
  ⟨finrank_modes R ι, fun _ => finrank_modes_ne R ι,
    fun _ hl => ⟨finrank_exact R ι hl, finrank_exact_ne R ι hl⟩⟩

end MathlibExt.CircleModeCount

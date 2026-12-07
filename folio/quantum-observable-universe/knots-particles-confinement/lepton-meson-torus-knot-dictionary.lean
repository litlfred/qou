/-
  Generation dictionary: leptons vs mesons.

  Formalizes the label arithmetic between the lepton generations
  (crossing counts n = 3, 5, 7) and the meson tower (Hopf-bound
  quark-antiquark pairs in H₃(q)). Under the owner ruling of 2026-11-21
  the electron is σ₀σ₁σ₀ ∈ B₃ (closure: the Hopf link, 3 crossings); the
  trefoil T(2,3) is the backup reading. The muon and tau labels 5 and 7
  are the crossing counts of T(2,5) and T(2,7); no three-strand word has
  been derived for them yet. The theorems below are integer arithmetic
  on these labels only.

  Reading (owner rulings 2026-11-20 and 2026-11-21): a quark is an
  unknot strand carrying one crossing letter, not a torus knot. The
  index n attached to a quark is the crossing count of its lepton
  partner T(2,n), a generation label. A meson's "crossing count" below
  is the sum of its two constituents' partner labels.

  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  -- Ref: [kashaev1997] https://doi.org/10.1007/s100529801020
-/

import Mathlib.Tactic.FinCases
import Mathlib.Tactic

namespace QOU.ParticleInteractions

/-- Lepton generation label: the crossing counts 3, 5, 7 of the
  electron (σ₀σ₁σ₀, Hopf-link closure), the muon and the tau. -/
def leptonTorusKnotIndex : Fin 3 → ℕ
  | 0 => 3   -- electron: σ₀σ₁σ₀ (3 crossings); backup trefoil T(2,3)
  | 1 => 5   -- muon: cinquefoil T(2,5)
  | 2 => 7   -- tau: septafoil T(2,7)

/-- Meson crossing count: n₁ + n₂, where n₁, n₂ are the generation
  labels of the two constituents (each the crossing count of the
  quark's lepton partner T(2,n); the quarks are unknot strands). -/
def mesonCrossingCount : Fin 3 → ℕ
  | 0 => 6   -- pion: ū(3) + d(3) = 6
  | 1 => 8   -- kaon: ū(3) + s(5) = 8
  | 2 => 10  -- eta/phi: s̄(5) + s(5) = 10

/-- The lepton torus-knot index of row g equals that row's meson count
  minus the first-generation label 3 (an arithmetic offset; for the third
  row, φ = 5 + 5, it is not a constituent's label). -/
theorem lepton_meson_crossing_match (g : Fin 3) :
    leptonTorusKnotIndex g = mesonCrossingCount g - leptonTorusKnotIndex 0 := by
  fin_cases g <;> rfl

/-- Meson crossing count = sum of two lepton-partner indices. -/
theorem meson_crossing_is_sum :
    mesonCrossingCount 0 = leptonTorusKnotIndex 0 + leptonTorusKnotIndex 0 ∧
    mesonCrossingCount 1 = leptonTorusKnotIndex 0 + leptonTorusKnotIndex 1 ∧
    mesonCrossingCount 2 = leptonTorusKnotIndex 1 + leptonTorusKnotIndex 1 := by
  refine ⟨rfl, rfl, rfl⟩

/-! ## The labels read off the words

The generation labels are crossing counts of explicit braid words, and the closure type
(knot or two-component link) is the cycle structure of the word's permutation. A braid word
is a list of generator indices; its crossing count is its length; its permutation is the
product of the adjacent transpositions. -/

open Equiv

/-- The permutation of a positive braid word on `n` strands. -/
def wordPerm {n : ℕ} (w : List (Fin n × Fin n)) : Perm (Fin n) :=
  (w.map fun p => swap p.1 p.2).prod

/-- The electron word `σ₀σ₁σ₀ ∈ B₃`. -/
def electronWord : List (Fin 3 × Fin 3) := [(0, 1), (1, 2), (0, 1)]

/-- The two-strand torus word `σ₁^m ∈ B₂`. -/
def torusWord (m : ℕ) : List (Fin 2 × Fin 2) := List.replicate m (0, 1)

/-- **Electron label.** `σ₀σ₁σ₀` has 3 crossings, and its permutation is the transposition
`(0 2)` with `1` fixed: two cycles, so the closure has two components (the Hopf link). -/
theorem electron_label : electronWord.length = leptonTorusKnotIndex 0 ∧
    wordPerm electronWord = swap 0 2 := by
  refine ⟨rfl, ?_⟩
  decide

/-- **Muon and tau labels.** `σ₁^{2k+1}` has `2k+1` crossings, and its permutation is the
transposition of the two strands, a single cycle: the closure `T(2, 2k+1)` is a knot. The
labels 5 and 7 are `k = 2, 3`. -/
theorem torus_label (k : ℕ) : (torusWord (2 * k + 1)).length = 2 * k + 1 ∧
    wordPerm (torusWord (2 * k + 1)) = swap 0 1 := by
  refine ⟨by simp [torusWord], ?_⟩
  simp only [wordPerm, torusWord, List.map_replicate, List.prod_replicate]
  rw [pow_succ, pow_mul, sq, swap_mul_self, one_pow, one_mul]

theorem muon_tau_labels :
    (torusWord 5).length = leptonTorusKnotIndex 1 ∧ (torusWord 7).length = leptonTorusKnotIndex 2 :=
  ⟨by simp [torusWord, leptonTorusKnotIndex], by simp [torusWord, leptonTorusKnotIndex]⟩

end QOU.ParticleInteractions

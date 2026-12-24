/-
# The free strand of `4₁ ⊔ ○` carries one forced Brunnian bond

Front `8f-ew` (S4), 2026-12-04, Carl: "but split links... can they still be entangled through
attractive forces / quantum pressure? look at the full q-tower". Audit:
`docs/audits/2026-12-04-electroweak-gap-map.md` §7d. Beans `qou-pgzo`, `qou-ukqh`.

Braid words act on positions; the state `π` sends a position to the strand sitting there. A letter
`(i, ε)` crosses the strands at positions `i` and `i + 1` with sign `ε`, then swaps them.

* **Forced crossing** (`never_crossed_absent`). If strand `s` takes part in no crossing of a word,
  it never moves, and no letter `σ_i` of the word has `i = p` or `i + 1 = p`, where `p` is its
  position. So a word that uses every generator cannot leave any strand uncrossed.
* **The Higgs-lead word** `σ₀σ₁σ₂⁻¹σ₁σ₀⁻¹σ₂⁻¹` (`fig8SplitWord`). Strand `1` closes on itself and
  strands `0, 2, 3` form one component (`fig8Split_components`). Exactly two crossings involve
  strand `1`, one of each sign (`fig8Split_mutual`): `n₊ = n₋ = 1`, so `lk = 0`.
* **Energy** (`mutual_energy`, `mutual_energy_pos`). The mutual crossing energy
  `½(n₊ − n₋)(q + q⁻¹) + ½(n₊ + n₋)(q − q⁻¹)` of `prop:brunnian-binding-channel` is `q − q⁻¹`
  (stated doubled, to stay in any field), positive for `q > 1`: one Brunnian bond.

The bond is a word quantity. Every isotopy invariant of a split link factorises, at every level of
the jet tower (Bar-Natan 1995), so no invariant couples the two pieces. No measured value enters.

-- Ref: [barnatan1995] D. Bar-Natan, On the Vassiliev knot invariants, Topology 34 (1995) 423–472.
-- Ref: [birman1974] J. S. Birman, Braids, Links, and Mapping Class Groups (1974), Ch. 2.
-/
import Mathlib.Tactic

namespace QOU.StandardModel.HiggsSplitLinkBond

/-- A letter: generator index and sign (`true` = positive crossing). -/
abbrev Letter := ℕ × Bool

/-- One step: the state after the letter. -/
def step (π : Equiv.Perm ℕ) (g : Letter) : Equiv.Perm ℕ :=
  π * Equiv.swap g.1 (g.1 + 1)

/-- The crossings of a word from state `π`: the two strands met and the sign. -/
def crossings : Equiv.Perm ℕ → List Letter → List (ℕ × ℕ × Bool)
  | _, [] => []
  | π, g :: w => (π g.1, π (g.1 + 1), g.2) :: crossings (step π g) w

/-- The final state. -/
def final : Equiv.Perm ℕ → List Letter → Equiv.Perm ℕ
  | π, [] => π
  | π, g :: w => final (step π g) w

/-- **A strand that is never crossed sits still, and no letter touches its position.** -/
theorem never_crossed_absent (s : ℕ) :
    ∀ (w : List Letter) (π : Equiv.Perm ℕ),
      (∀ c ∈ crossings π w, c.1 ≠ s ∧ c.2.1 ≠ s) →
      ∀ g ∈ w, g.1 ≠ π⁻¹ s ∧ g.1 + 1 ≠ π⁻¹ s
  | [], _, _, g, hg => by simp at hg
  | g :: w, π, h, g', hg' => by
    have h0 := h _ (List.mem_cons_self ..)
    simp only at h0
    have hfix : (step π g)⁻¹ s = π⁻¹ s := by
      rw [step, mul_inv_rev, Equiv.Perm.mul_apply, Equiv.swap_inv]
      apply Equiv.swap_apply_of_ne_of_ne
      · intro e; exact h0.1 (by rw [← e]; simp)
      · intro e; exact h0.2 (by rw [← e]; simp)
    rcases List.mem_cons.mp hg' with rfl | hw
    · refine ⟨fun e => h0.1 ?_, fun e => h0.2 ?_⟩ <;> rw [e] <;> simp
    · have := never_crossed_absent s w (step π g)
        (fun c hc => h c (List.mem_cons_of_mem _ hc)) g' hw
      rwa [hfix] at this

/-- `σ₀σ₁σ₂⁻¹σ₁σ₀⁻¹σ₂⁻¹`, whose closure has the Jones polynomial of `4₁ ⊔ ○`. -/
def fig8SplitWord : List Letter :=
  [(0, true), (1, true), (2, false), (1, true), (0, false), (2, false)]

/-- Strand `1` closes on itself; `0 → 2 → 3 → 0` is the other component. -/
theorem fig8Split_components :
    (final 1 fig8SplitWord)⁻¹ 1 = 1 ∧ (final 1 fig8SplitWord)⁻¹ 0 = 2 ∧
      (final 1 fig8SplitWord)⁻¹ 2 = 3 ∧ (final 1 fig8SplitWord)⁻¹ 3 = 0 := by
  simp [final, fig8SplitWord, step, mul_inv_rev, Equiv.swap_inv, Equiv.Perm.mul_apply,
    Equiv.swap_apply_def]

/-- **Exactly two crossings involve strand `1`, one positive and one negative.** -/
theorem fig8Split_mutual :
    (crossings 1 fig8SplitWord).filter (fun c => c.1 = 1 ∨ c.2.1 = 1) =
      [(0, 1, true), (1, 3, false)] := by
  simp [crossings, fig8SplitWord, step, Equiv.swap_apply_def]

/-- Twice the mutual crossing energy, `(n₊ − n₋)(q + q⁻¹) + (n₊ + n₋)(q − q⁻¹)`, at
`n₊ = n₋ = 1`: the signed channel vanishes and the unsigned one gives `2(q − q⁻¹)`. -/
theorem mutual_energy {K : Type*} [Field K] (q : K) :
    ((1 : K) - 1) * (q + q⁻¹) + (1 + 1) * (q - q⁻¹) = 2 * (q - q⁻¹) := by
  ring

theorem mutual_energy_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (q : K)
    (hq : 1 < q) : 0 < q - q⁻¹ := by
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

end QOU.StandardModel.HiggsSplitLinkBond

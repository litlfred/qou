import Mathlib.Tactic

/-!
# Only a complete quartet has a closable spin–isospin state

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-quartet-singlet-closure.md`.

`QuartetBondsCloseLoop` assumes that cup–cap loops close only in a complete quartet. This file reduces that to a
cleaner premise and proves the rest.

Wigner's spin–isospin group is `SU(4)`, with the four states `p↑, p↓, n↑, n↓` as the weights `ε₀, …, ε₃` of the
fundamental, subject to the one relation `ε₀ + ε₁ + ε₂ + ε₃ = 0`. Nucleons in one cell occupy distinct states (Pauli),
so a cell is a subset `S` of the four states, and its antisymmetric state has weight `∑_{i ∈ S} εᵢ`. An invariant
(closable) state needs weight zero.

* `subset_weight_zero_iff` (proved, by `decide`): the indicator of `S` is a multiple of `(1,1,1,1)`, i.e. the weight
  `∑_{i∈S} εᵢ` vanishes modulo the relation, exactly when `S = ∅` or `S` is all four states.
* `ClosesOnlyOnZeroWeight` (class, **no instance**): a cell's bond loops close exactly when its antisymmetric
  spin–isospin state has weight zero (an `SU(4)` singlet channel).
* `closes_iff_complete_quartet` (proved under the class): a nonempty cell closes its loops exactly when it is a
  complete quartet. So `QuartetBondsCloseLoop`'s restriction to complete quartets follows from the zero-weight premise.

* Vacuum-ring view (below): a closed diagram is an element of `End 𝟙`. `centre_intertwiner_zero` (proved, Schur
  step): the centre generator `i` (`i² = −1`) acts on `Λ^k V` by `i^k` and on `𝟙` by `1`, so every intertwiner
  `𝟙 → Λ^k V` vanishes for `k = 1, 2, 3`. `vacuum_closure_needs_quartet`: under the centre grading
  (`CentreGradedVacuum`), a cell of 1–4 distinct states reaches the vacuum ring only when it has all 4.

No measured value; finite combinatorics and one Schur step only.
-/

namespace QOU.Nuclear.QuartetSingletClosure

/-- The weight of the antisymmetric state of a cell `S ⊆ Fin 4` is zero modulo `ε₀+ε₁+ε₂+ε₃ = 0` iff the
indicator of `S` is constant (a multiple of `(1,1,1,1)`). -/
def WeightZero (S : Finset (Fin 4)) : Prop := ∀ i j : Fin 4, (i ∈ S ↔ j ∈ S)

instance (S : Finset (Fin 4)) : Decidable (WeightZero S) := by
  unfold WeightZero; infer_instance

/-- **Zero weight only for the empty cell and the complete quartet.** -/
theorem subset_weight_zero_iff (S : Finset (Fin 4)) : WeightZero S ↔ S = ∅ ∨ S = Finset.univ := by
  revert S; decide

/-- Cells with 1, 2 or 3 distinct spin–isospin states have no zero-weight state. -/
theorem no_zero_weight_of_card {S : Finset (Fin 4)} (h1 : 1 ≤ S.card) (h3 : S.card ≤ 3) : ¬ WeightZero S := by
  intro hw
  rcases (subset_weight_zero_iff S).mp hw with h | h
  · simp [h] at h1
  · rw [h] at h3; simp at h3

/-- **Choice (instance: `closesOnlyOnZeroWeight_invariant`).** A cell's bond loops close exactly when its antisymmetric spin–isospin state has
zero `SU(4)` weight. -/
class ClosesOnlyOnZeroWeight (closes : Finset (Fin 4) → Prop) : Prop where
  iff_zero : ∀ S, closes S ↔ WeightZero S

/-- Under the premise, a nonempty cell closes its loops exactly when it holds all four spin–isospin states. -/
theorem closes_iff_complete_quartet {closes : Finset (Fin 4) → Prop} [h : ClosesOnlyOnZeroWeight closes]
    {S : Finset (Fin 4)} (hne : S.Nonempty) : closes S ↔ S = Finset.univ := by
  rw [h.iff_zero, subset_weight_zero_iff]
  constructor
  · rintro (h0 | hu)
    · exact absurd h0 hne.ne_empty
    · exact hu
  · exact Or.inr

/-! ### The vacuum-ring view: the centre grading

A closed diagram is an element of the vacuum ring `End(𝟙)`. A cell's bond diagram contributes to it only through a
morphism `𝟙 → X_S`, where `X_S = Λ^{|S|} V` is the cell's antisymmetric spin–isospin object. Wigner's `SU(4)` (and its
`q`-deformation) has universal grading group the dual of its centre, `ℤ/4`: `V` has degree `1`, `Λ^k V` degree `k`,
and the vacuum ring sits in degree `0`. A graded category has no nonzero morphism between different degrees.
`CentreGradedVacuum` (class, **no instance** here; for `Rep SU(4)` it is the Gelaki–Nikshych universal grading)
records exactly that. Under it, a cell of `k` distinct states reaches the vacuum ring only if `k ≡ 0 mod 4`, and
`k ≤ 4` leaves `k = 0` or `k = 4`: the complete quartet. -/

/-- `k` distinct spin–isospin states (`k ≤ 4`) have centre degree `0` exactly when `k = 0` or `k = 4`. -/
theorem centre_degree_zero_iff (k : Fin 5) : ((k : ℕ) : ZMod 4) = 0 ↔ (k : ℕ) = 0 ∨ (k : ℕ) = 4 := by
  revert k; decide

/-- **Premise (no instance).** Closing a cell into the vacuum ring needs a nonzero morphism `𝟙 → X`, and in the
`ℤ/4`-graded spin–isospin category such a morphism exists only if `X` has degree `0`. Here `reaches k` says that a
cell of `k` distinct states contributes a closed diagram (an element of `End 𝟙`) through its own object. -/
class CentreGradedVacuum (reaches : ℕ → Prop) : Prop where
  degree_zero : ∀ k, reaches k → ((k : ℕ) : ZMod 4) = 0

/-- In the vacuum ring, a nonempty cell of at most four distinct states closes only as a complete quartet. -/
theorem vacuum_closure_needs_quartet {reaches : ℕ → Prop} [h : CentreGradedVacuum reaches]
    {k : ℕ} (hk1 : 1 ≤ k) (hk4 : k ≤ 4) (hr : reaches k) : k = 4 := by
  have hd := h.degree_zero k hr
  have := (centre_degree_zero_iff ⟨k, by omega⟩).mp hd
  simp at this
  omega

/-- **Schur step behind the grading (proved).** The generator `i` of the centre `ℤ/4 ⊂ SU(4)` (`i² = −1`) acts on
`Λ^k V` by `i^k` and on the vacuum `𝟙` by `1`. An intertwiner `f : 𝟙 → Λ^k V` therefore satisfies `i^k • f = f`. For
`k = 1, 2, 3` this forces `f = 0`: no closed diagram passes through a cell of 1, 2 or 3 distinct states.

Ring-first: `M` is any additive group on which a commutative ring `R` acts distributively, with the action
additive in the scalar (`hadd`; every `R`-module satisfies this), and on which multiplication by `2` is injective. The
proof multiplies `i^k − 1` by `−(i + 1)`, `−1`, `i − 1` (for `k = 1, 2, 3`) to get `2`. Over a field of
characteristic `0` the hypothesis holds, so this contains the characteristic-zero statement. -/
theorem centre_intertwiner_zero {R M : Type*} [CommRing R] [AddCommGroup M] [DistribMulAction R M]
    (hadd : ∀ (a b : R) (x : M), (a + b) • x = a • x + b • x)
    (h2 : IsSMulRegular M (2 : R))
    {i : R} (hi : i ^ 2 = -1) {k : ℕ} (hk1 : 1 ≤ k) (hk3 : k ≤ 3) {f : M} (hf : i ^ k • f = f) : f = 0 := by
  have hsub : ∀ (a b : R) (x : M), (a - b) • x = a • x - b • x := fun a b x => by
    rw [eq_sub_iff_add_eq, ← hadd, sub_add_cancel]
  have h0 : (i ^ k - 1) • f = 0 := by rw [hsub, one_smul, hf, sub_self]
  obtain ⟨c, hc⟩ : ∃ c : R, c * (i ^ k - 1) = 2 := by
    interval_cases k
    · exact ⟨-(i + 1), by linear_combination -hi⟩
    · exact ⟨-1, by linear_combination -hi⟩
    · exact ⟨i - 1, by linear_combination (i ^ 2 - i - 1) * hi⟩
  have h2f : (2 : R) • f = (2 : R) • (0 : M) := by
    rw [smul_zero, ← hc, mul_smul, h0, smul_zero]
  exact h2 h2f

end QOU.Nuclear.QuartetSingletClosure

import Mathlib.Tactic

/-!
# QOU.MassTheory.ReceiverUnitClusterBound — the all-A cluster bound, conditional on decay

The sequential-capture product-rule defect is a finite sum of connected cluster terms:
`log (atom · free^(|S|-1) / ∏ single) = ∑_{T ⊆ S, |T| ≥ 2} ℓ T`, with `ℓ T = log K(T)` the
multiplicative cumulant (rounds 2–9 of the sequential-capture audit; issue #11186).

* `abs_cluster_sum_le` (proved): if the clusters through each bond sum in absolute value to at
  most `s`, the whole defect is at most `|S| · s`. No measured input.
* `UniformClusterDecay` (conjecture class, no instance): for every `A`, the per-bond cluster sum
  is at most one constant `s`, independent of `A`. This is hypothesis H2 of
  `docs/audits/2026-12-04-receiver-unit-all-a-bound.md` (cluster decay for every size, with the
  bounded-degree count). It is measured only for sizes 2–4 at `A ≤ 5`.
* `defect_le_of_uniformClusterDecay` (conditional theorem): if moreover every capture graph has at
  most `d · A` bonds, the defect is at most `d · s · A`, so the per-nucleon defect is bounded
  uniformly in `A`.

The complete capture graph has `C(A,2)` bonds, not `O(A)`, so the corollary does not apply to it
(`QOU.MassTheory.ReceiverUnitCount.bounded_lt_complete`).
-/

namespace QOU.MassTheory.ReceiverUnitClusterBound

open Finset

/-- Clusters of size at least two. -/
def clusters {β : Type*} (S : Finset β) : Finset (Finset β) :=
  S.powerset.filter fun T => 2 ≤ T.card

/-- Clusters of size at least two through the bond `b`. -/
def clustersThrough {β : Type*} [DecidableEq β] (S : Finset β) (b : β) : Finset (Finset β) :=
  S.powerset.filter fun T => b ∈ T ∧ 2 ≤ T.card

/-- If the clusters through each bond sum in absolute value to at most `s`, the total cluster
sum is at most `|S| · s` in absolute value. -/
theorem abs_cluster_sum_le {β : Type*} [DecidableEq β] (S : Finset β) (ℓ : Finset β → ℝ)
    (s : ℝ) (h : ∀ b ∈ S, ∑ T ∈ clustersThrough S b, |ℓ T| ≤ s) :
    |∑ T ∈ clusters S, ℓ T| ≤ S.card * s := by
  calc |∑ T ∈ clusters S, ℓ T| ≤ ∑ T ∈ clusters S, |ℓ T| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ T ∈ clusters S, ∑ _b ∈ T, |ℓ T| := by
        refine sum_le_sum fun T hT => ?_
        have h2 : 2 ≤ T.card := (mem_filter.mp hT).2
        rw [sum_const, nsmul_eq_mul]
        have : (1 : ℝ) ≤ T.card := by exact_mod_cast (by omega : 1 ≤ T.card)
        nlinarith [abs_nonneg (ℓ T)]
    _ = ∑ b ∈ S, ∑ T ∈ clustersThrough S b, |ℓ T| := by
        refine Finset.sum_comm' fun T b => ?_
        simp only [clusters, clustersThrough, mem_filter, mem_powerset]
        constructor
        · rintro ⟨⟨hTS, h2⟩, hb⟩
          exact ⟨⟨hTS, hb, h2⟩, hTS hb⟩
        · rintro ⟨⟨hTS, hb, h2⟩, _⟩
          exact ⟨⟨hTS, h2⟩, hb⟩
    _ ≤ ∑ _b ∈ S, s := sum_le_sum h
    _ = S.card * s := by rw [sum_const, nsmul_eq_mul]

/-- A family of capture problems, one for each nucleon number `A`: a bond type, the bond set,
and the cluster log-cumulants. -/
structure CaptureFamily where
  Bond : ℕ → Type
  dec : ∀ A, DecidableEq (Bond A)
  bonds : ∀ A, Finset (Bond A)
  ℓ : ∀ A, Finset (Bond A) → ℝ

attribute [instance] CaptureFamily.dec

/-- **Conjecture (H2).** The clusters through any bond sum, in absolute value, to at most `s`,
for every `A`. No instance is provided: this is open beyond the measured sizes 2–4. -/
class UniformClusterDecay (F : CaptureFamily) (s : ℝ) : Prop where
  per_bond : ∀ A, ∀ b ∈ F.bonds A, ∑ T ∈ clustersThrough (F.bonds A) b, |F.ℓ A T| ≤ s

/-- **Conditional theorem.** Under `UniformClusterDecay F s`, if every `A` has at most `d · A`
bonds and `0 ≤ s` (automatic whenever some `A` has a bond), the defect at `A` is at
most `d · s · A`: bounded per nucleon, uniformly in `A`. -/
theorem defect_le_of_uniformClusterDecay (F : CaptureFamily) (s : ℝ) (d : ℕ)
    [UniformClusterDecay F s] (hs : 0 ≤ s) (hcard : ∀ A, (F.bonds A).card ≤ d * A) (A : ℕ) :
    |∑ T ∈ clusters (F.bonds A), F.ℓ A T| ≤ d * s * A := by
  have h := abs_cluster_sum_le (F.bonds A) (F.ℓ A) s (UniformClusterDecay.per_bond A)
  have hc : ((F.bonds A).card : ℝ) ≤ d * A := by exact_mod_cast hcard A
  nlinarith

end QOU.MassTheory.ReceiverUnitClusterBound

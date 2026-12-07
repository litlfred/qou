import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# N18 on link pieces from cluster locality (issue #12692)

Named choice N18 says that the mass is additive over independent parts: `M(A ⊔ B) = M(A) + M(B)` and
`M(A # B) = M(A) + M(B)` on the pieces of a link, and additive over the levels of a slot. This file asks what
locality gives towards it. Preregistration: `computations/probes/n18_cluster_locality/PREREGISTRATION.md`.

Two pieces of a link can be pulled apart to any separation `d` without changing the link: a split union is the
same link at every separation, and a connected sum is the same knot for every length of its joining band. An
invariant mass therefore has a cross term `K = M(A ⊔_d B) − M(A) − M(B)` that does not depend on `d`.

1. `additive_of_cluster` (P1): if the cross term is independent of `d` and becomes smaller than every
   positive `ε` for some `d` (cluster locality, at any rate), then it is zero. `additive_of_geometric`: the
   same with the rate `|K_d| ≤ C ρᵈ`, `ρ < 1`. `PieceComposition.additive`: the statement for a mass on
   a type of links with a composition at separation `d`, used for `⊔` and for `#` alike.
2. `not_additive_of_bounded` (P2, whole-word no-go): a function `G` that is bounded on a set closed under
   products and is nonzero at some point of it is not additive there. The cable cut makes the fidelity
   multiplicative across a cut, and the slot value is bounded (`0 ≤ f(x) ≤ f(1)`,
   `QOU.MassTheory.MTower.WholeWordRatioBound`). So the slot value applied to the whole word is not cluster
   local, and cluster locality sends it to the pieces.
3. `growth_not_additive` (P3): `n ↦ n + [n ≥ 1]` has `n ≤ M(n) ≤ 2n`, `M(0) = 0` and `M(2) ≠ M(1) + M(1)`. So
   linear growth bounds in the number of pieces, which is what bond-count extensivity
   (`QOU.Nuclear.BondCountExtensivity.bounded_of_coordination`) supplies, do not give N18.

Everything is stated over an Archimedean ordered field or a commutative monoid. No measured value appears.
What this does NOT prove: that the mass tower satisfies cluster locality. That is the hypothesis. It also says
nothing about the slot-level half of N18: the levels of a slot cannot be pulled apart, so P1 does not apply to
them.
-/

namespace QOU.MassTheory.MTower.ClusterLocality

/-! ## 1. Cluster locality plus invariance gives exact additivity -/

section Field
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **P1.** A cross term that does not depend on the separation and gets below every positive bound at some
separation is zero. -/
theorem additive_of_cluster (cross : ℕ → K) (hinv : ∀ d, cross d = cross 0)
    (hclust : ∀ ε : K, 0 < ε → ∃ d, |cross d| < ε) : ∀ d, cross d = 0 := by
  have h0 : cross 0 = 0 := by
    by_contra hne
    obtain ⟨d, hd⟩ := hclust |cross 0| (abs_pos.mpr hne)
    rw [hinv d] at hd
    exact lt_irrefl _ hd
  intro d
  rw [hinv d, h0]

/-- **P1, geometric rate.** With `|K_d| ≤ C ρᵈ` and `ρ < 1`, an invariant cross term is zero. -/
theorem additive_of_geometric [Archimedean K] (cross : ℕ → K) (C ρ : K) (hρ1 : ρ < 1)
    (hinv : ∀ d, cross d = cross 0) (hbound : ∀ d, |cross d| ≤ C * ρ ^ d) : ∀ d, cross d = 0 := by
  apply additive_of_cluster cross hinv
  intro ε hε
  have hC : 0 ≤ C := by
    have := hbound 0
    simp only [pow_zero, mul_one] at this
    exact le_trans (abs_nonneg _) this
  rcases hC.eq_or_lt with hC0 | hCpos
  · refine ⟨0, ?_⟩
    have := hbound 0
    rw [← hC0] at this
    simp only [zero_mul] at this
    linarith [abs_nonneg (cross 0)]
  · obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε hCpos) hρ1
    refine ⟨n, lt_of_le_of_lt (hbound n) ?_⟩
    have := mul_lt_mul_of_pos_left hn hCpos
    rwa [mul_div_cancel₀ _ hCpos.ne'] at this

end Field

/-- A mass on a type `L` of links with a composition of two pieces at separation `d` (split union at distance
`d`, or connected sum along a band of length `d`). -/
structure PieceComposition (L K : Type*) where
  /-- the composite of two pieces at separation `d` -/
  join : L → L → ℕ → L
  /-- the mass -/
  mass : L → K

namespace PieceComposition
variable {L K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The cross term of `A` and `B` at separation `d`. -/
def cross (P : PieceComposition L K) (A B : L) (d : ℕ) : K :=
  P.mass (P.join A B d) - P.mass A - P.mass B

/-- **N18 on pieces from cluster locality.** If the mass of the composite does not depend on the separation
(invariance: it is the same link) and the cross term gets below every positive bound at some separation
(cluster locality), then the mass is additive on the composite at every separation. -/
theorem additive (P : PieceComposition L K) (A B : L)
    (hinv : ∀ d, P.mass (P.join A B d) = P.mass (P.join A B 0))
    (hclust : ∀ ε : K, 0 < ε → ∃ d, |P.cross A B d| < ε) (d : ℕ) :
    P.mass (P.join A B d) = P.mass A + P.mass B := by
  have h := additive_of_cluster (P.cross A B) (fun d => by simp only [cross, hinv d]) hclust d
  simp only [cross] at h
  linarith

end PieceComposition

/-! ## 2. Whole-word no-go: a bounded function of a multiplicative invariant is not additive -/

/-- Additivity over products gives `G(xⁿ) = n · G(x)`, over any commutative ring. -/
theorem pow_of_additive {R : Type*} [CommRing R] {S : Set R} (G : R → R) (hmul : ∀ x ∈ S, ∀ y ∈ S, x * y ∈ S)
    (hadd : ∀ x ∈ S, ∀ y ∈ S, G (x * y) = G x + G y) {x : R} (hx : x ∈ S) :
    ∀ n : ℕ, x ^ (n + 1) ∈ S ∧ G (x ^ (n + 1)) = (n + 1 : ℕ) * G x := by
  intro n
  induction n with
  | zero => simp [hx]
  | succ n ih =>
    obtain ⟨hS, hG⟩ := ih
    refine ⟨by rw [pow_succ]; exact hmul _ hS _ hx, ?_⟩
    rw [pow_succ, hadd _ hS _ hx, hG]
    push_cast
    ring

section NoGo
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]

/-- **P2.** A function that is bounded on a set closed under products, and nonzero at some point of it, is not
additive over products there. Read with `G` the vacuum-subtracted slot value and `x` the fidelity: the
whole-word form `G(x(A ⊔ B)) = G(x(A) x(B))` is not `G(x(A)) + G(x(B))`, at any separation. -/
theorem not_additive_of_bounded {S : Set K} (G : K → K) (B : K) (hmul : ∀ x ∈ S, ∀ y ∈ S, x * y ∈ S)
    (hbd : ∀ x ∈ S, |G x| ≤ B) {x₀ : K} (hx₀ : x₀ ∈ S) (hne : G x₀ ≠ 0) :
    ¬ ∀ x ∈ S, ∀ y ∈ S, G (x * y) = G x + G y := by
  intro hadd
  have hpos : 0 < |G x₀| := abs_pos.mpr hne
  obtain ⟨n, hn⟩ := exists_nat_gt (B / |G x₀|)
  obtain ⟨hS, hG⟩ := pow_of_additive G hmul hadd hx₀ n
  have hb := hbd _ hS
  rw [hG, abs_mul] at hb
  have hcast : |((n + 1 : ℕ) : K)| = (n : K) + 1 := by
    rw [abs_of_nonneg (by positivity)]; push_cast; ring
  rw [hcast] at hb
  have : B < ((n : K) + 1) * |G x₀| := by
    have h1 : B / |G x₀| < (n : K) + 1 := by linarith
    rwa [div_lt_iff₀ hpos] at h1
  linarith

end NoGo

/-! ## 3. Growth bounds do not give additivity -/

/-- The counterexample: `n` pieces cost `n`, plus one once there is any piece. -/
def growthMass (n : ℕ) : ℕ := n + if n = 0 then 0 else 1

/-- **P3.** `growthMass` has a zero unit and linear bounds `n ≤ M(n) ≤ 2n`, and is not additive. -/
theorem growth_not_additive :
    growthMass 0 = 0 ∧ (∀ n, n ≤ growthMass n ∧ growthMass n ≤ 2 * n) ∧
      growthMass 2 ≠ growthMass 1 + growthMass 1 := by
  refine ⟨rfl, fun n => ?_, by decide⟩
  unfold growthMass
  split_ifs with h <;> omega

end QOU.MassTheory.MTower.ClusterLocality

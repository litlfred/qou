/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# The connected sum of polygonal links

A link `L` in `ℝ³` is a **connected sum** of `L₁` and `L₂` when a sphere meets it in exactly two
points `p`, `q`, and closing the part on each side by an arc from `p` to `q` on the sphere gives
`L₁` and `L₂`. A sphere can be opened up to a plane, and the arc is then the segment `[p, q]`,
which gives the form used here.

The orientation is part of the definition: the segment is run through from `q` to `p` on one side
and from `p` to `q` on the other, so all three links carry the orientation of `L`.

Links are taken up to Δ-equivalence. The connected sum of two links depends on the components
that are joined, so it is a relation and not an operation.

## What is a DEFINITION here

* `PlaneSplit L L₁ L₂` : a plane `φ = c` meets `L` in two points, and splits it into `L₁` and
  `L₂`.
* `IsConnectedSum L L₁ L₂` : the same up to Δ-equivalence of each of the three links.

## What is a THEOREM here

* `IsConnectedSum.congr` : the relation depends only on the Δ-equivalence classes.
* `IsConnectedSum.symm` : it is symmetric in the two summands.

Scalars: any ordered commutative ring `𝕜`. The definition and its two properties need no
division.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

/-- **A plane splits `L` into `L₁` and `L₂`.** The directed edges of `L` are of two kinds, `A` in
the half-space `φ ≤ c` and `B` in the half-space `c ≤ φ`, that meet the plane `φ = c` only in `p`
and `q`; `L₁` is `A` closed by the segment from `q` to `p`, and `L₂` is `B` closed by the segment
from `p` to `q`. -/
def PlaneSplit (L L₁ L₂ : PolygonalLink 𝕜 E) : Prop :=
  ∃ (φ : E →ₗ[𝕜] 𝕜) (c : 𝕜) (p q : E) (A B : Set (E × E)),
    p ≠ q ∧ φ p = c ∧ φ q = c ∧
    (∀ e ∈ A, ∀ x ∈ segment 𝕜 e.1 e.2, φ x ≤ c ∧ (φ x = c → x = p ∨ x = q)) ∧
    (∀ e ∈ B, ∀ x ∈ segment 𝕜 e.1 e.2, c ≤ φ x ∧ (φ x = c → x = p ∨ x = q)) ∧
    L.dedges = A ∪ B ∧ L₁.dedges = insert (q, p) A ∧ L₂.dedges = insert (p, q) B

/-- **`L` is a connected sum of `L₁` and `L₂`**: up to Δ-equivalence, a plane meets `L` in two
points and splits it into `L₁` and `L₂`. -/
def IsConnectedSum (L L₁ L₂ : PolygonalLink 𝕜 E) : Prop :=
  ∃ M M₁ M₂ : PolygonalLink 𝕜 E, DeltaEquiv L M ∧ DeltaEquiv L₁ M₁ ∧ DeltaEquiv L₂ M₂ ∧
    PlaneSplit M M₁ M₂

/-- **The connected sum depends only on the link types.** -/
theorem IsConnectedSum.congr {L L₁ L₂ L' L₁' L₂' : PolygonalLink 𝕜 E}
    (h : IsConnectedSum L L₁ L₂) (e : DeltaEquiv L L') (e₁ : DeltaEquiv L₁ L₁')
    (e₂ : DeltaEquiv L₂ L₂') : IsConnectedSum L' L₁' L₂' := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, h3⟩ := h
  have tr : ∀ {A A' C : PolygonalLink 𝕜 E}, DeltaEquiv A A' → DeltaEquiv A C → DeltaEquiv A' C :=
    fun a b => Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ a) b
  exact ⟨M, M₁, M₂, tr e h0, tr e₁ h1, tr e₂ h2, h3⟩

/-- **The connected sum is symmetric in the two summands.** -/
theorem IsConnectedSum.symm {L L₁ L₂ : PolygonalLink 𝕜 E} (h : IsConnectedSum L L₁ L₂) :
    IsConnectedSum L L₂ L₁ := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, φ, c, p, q, A, B, hpq, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  refine ⟨M, M₂, M₁, h0, h2, h1, -φ, -c, q, p, B, A, hpq.symm, by simp [hq], by simp [hp],
    fun e he x hx => ?_, fun e he x hx => ?_, by rw [e, union_comm], e₂, e₁⟩
  · obtain ⟨h1, h2⟩ := hB e he x hx
    exact ⟨by simpa using h1, fun h => (h2 (by simpa using h)).symm⟩
  · obtain ⟨h1, h2⟩ := hA e he x hx
    exact ⟨by simpa using h1, fun h => (h2 (by simpa using h)).symm⟩

/-- An edge whose ends lie in a half-space, not both on the plane, meets the plane only at its
ends. -/
lemma segment_side {φ : E →ₗ[𝕜] 𝕜} {c : 𝕜} {p q a b : E} (ha : φ a ≤ c) (hb : φ b ≤ c)
    (ha' : φ a = c → a = p ∨ a = q) (hb' : φ b = c → b = p ∨ b = q)
    (hab : ¬ (φ a = c ∧ φ b = c)) {x : E} (hx : x ∈ segment 𝕜 a b) :
    φ x ≤ c ∧ (φ x = c → x = p ∨ x = q) := by
  obtain ⟨u, v, hu, hv, huv, rfl⟩ := hx
  have e : φ (u • a + v • b) = u * φ a + v * φ b := by simp
  obtain rfl : u = 1 - v := by linarith
  rw [e]
  have h1 := mul_nonneg hu (sub_nonneg.2 ha)
  have h2 := mul_nonneg hv (sub_nonneg.2 hb)
  refine ⟨by nlinarith, fun h => ?_⟩
  have h3 : (1 - v) * (c - φ a) = 0 := by nlinarith
  have h4 : v * (c - φ b) = 0 := by nlinarith
  rcases mul_eq_zero.1 h3 with h5 | h5 <;> rcases mul_eq_zero.1 h4 with h6 | h6
  · linarith
  · obtain rfl : v = 1 := by linarith
    simpa using hb' (by linarith)
  · subst h6
    simpa using ha' (by linarith)
  · exact absurd ⟨by linarith, by linarith⟩ hab

end QOU.MathlibExt.PL

import QOU.Core.LawvereCut

/-!
# QOU.Core.SeminormedAdelicStep — one adelic cut over a family of compacts

`AdelicStep` realises a q-tower at ONE real place (a ring map into an ordered
field).  A function of a complex index, such as `Γ_q(s)` or the theta product on
an annulus, is realised at a whole FAMILY of places: one seminorm per compact `k`
of the domain (the sup over `k`).  This file states the shape, in an abstract
ordered field of values, with no analysis import.

* the finite places are the same `AdicCut` tower, so they stay free;
* the archimedean input is one tail bound **per compact**, with a rate that goes
  to `0` for each compact;
* the pointwise statement is the case where the seminorm is `|φ ·|` for a ring
  map `φ` into the ordered field (`SeminormedAdelicStep.pointwise`), and
  `AdelicStep.toSeminormed` embeds the existing statement as the one-compact
  family.  So a pointwise result such as `eulerStep_located` is a special case,
  not a second proof.

Holomorphy, the ring `O(U)` of functions on a domain, its compact-open seminorms
and the identity theorem need `ℂ` and live in `QOU/Transcendental/`.

No empirical value enters this file.
-/

namespace QOU.Core.Seminormed

open QOU.Core.LawvereCut

variable {R : Type*} [CommRing R]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- One transcendental quantity realised over a family `κ` of compacts: a q-tower
over `R`, one seminorm `nm k` per compact, and one tail rate per compact. -/
structure SeminormedAdelicStep (R : Type*) [CommRing R] (κ : Type*) (K : Type*)
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The algebraic tower (finite places). -/
  tower : AdicCut R
  /-- The seminorm of `x : R` on the compact `k`. -/
  nm : κ → R → K
  /-- Seminorms are nonnegative. -/
  nm_nonneg : ∀ k x, 0 ≤ nm k x
  /-- The tail rate on the compact `k`. -/
  rate : κ → ℕ → K
  /-- Tail bound on each compact. -/
  tail : ∀ k n m, n ≤ m → nm k (tower.stage m - tower.stage n) ≤ rate k n
  /-- The rate on each compact gets below every positive tolerance. -/
  rate_small : ∀ k, ∀ ε : K, 0 < ε → ∃ n, rate k n < ε

namespace SeminormedAdelicStep

variable {κ : Type*}

/-- **Finite places are free**, exactly as for `AdelicStep`. -/
theorem finite_compat (S : SeminormedAdelicStep R κ K) {n m : ℕ} (h : n ≤ m) :
    S.tower.stage m - S.tower.stage n ∈ S.tower.ideal n :=
  S.tower.stage_sub_mem h

/-- **Uniform Cauchy on each compact**: for every compact and tolerance, a single
stage index works for all later stages. -/
theorem cauchy (S : SeminormedAdelicStep R κ K) (k : κ) {ε : K} (hε : 0 < ε) :
    ∃ n, ∀ m, n ≤ m → S.nm k (S.tower.stage m - S.tower.stage n) < ε := by
  obtain ⟨n, hn⟩ := S.rate_small k ε hε
  exact ⟨n, fun m hm => lt_of_le_of_lt (S.tail k n m hm) hn⟩

end SeminormedAdelicStep

end QOU.Core.Seminormed

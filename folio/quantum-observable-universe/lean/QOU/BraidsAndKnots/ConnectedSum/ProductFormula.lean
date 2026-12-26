/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.SumOfBraids
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import QOU.BraidsAndKnots.HomflySplit
import HeckeTemperleyLieb.SkeinModuleFree

set_option autoImplicit false

/-!
# The HOMFLY-PT polynomial multiplies under connected sum

`linkHomfly` is the HOMFLY-PT polynomial of a nonempty link in `ℝ³`, up to Δ-equivalence: the
polynomial `homflyBraid` of any braid that closes to the link. It does not depend on the braid, by
Markov's theorem (`markovTheorem_linkTypes`), and every link has such a braid, by Alexander's
theorem (`alexanderTheorem_linkTypes`).

* `linkHomfly_unknot` — the unknot has polynomial `1`.
* `linkHomfly_skein` — `v⁻¹ P(L₊) − v P(L₋) = z P(L₀)`, for closed braids that differ in one
  crossing, with `z = q − q⁻¹`.
* `linkHomfly_connectedSum` — **`P(L) = P(L₁) P(L₂)` for every connected sum `L` of `L₁` and `L₂`.**
* `linkJones_connectedSum` — the same for the Jones polynomial, the value at `v = q²`.

The proof of the product formula: by Alexander's theorem the summands are closed braids, so `L` is
the closure of a split braid word whose halves close to the summands
(`exists_splitWord_of_isConnectedSum`), and the polynomial of a split braid is the product
(`homflyBraid_split`).

The scalars are any commutative ring with `q · qi = 1` in which `q − qi` has an inverse.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.LinkCarrier PolygonalLink LaurentPolynomial

/-! ## The split word and the split braid -/

/-- The braid of a free-group word. -/
abbrev ofWord {m : ℕ} (L : List (Fin m × Bool)) : Braid m :=
  QuotientGroup.mk (FreeGroup.mk L)

lemma left_ofWord {m k : ℕ} (L : List (Fin m × Bool)) :
    left m k (ofWord L) = ofWord (L.map fun x => (x.1.castAdd k, x.2)) := by
  have h : (left m k).comp (PresentedGroup.mk (rels m)) =
      (PresentedGroup.mk (rels (m + k))).comp (FreeGroup.map (Fin.castAdd k)) :=
    FreeGroup.ext_hom _ _ fun i => by
      simpa [σ, PresentedGroup.of] using left_σ m k i
  have e := DFunLike.congr_fun h (FreeGroup.mk L)
  simpa [FreeGroup.map.mk] using e

lemma right_ofWord {m k : ℕ} (L : List (Fin k × Bool)) :
    right m k (ofWord L) = ofWord (L.map fun x => (x.1.natAdd m, x.2)) := by
  have h : (right m k).comp (PresentedGroup.mk (rels k)) =
      (PresentedGroup.mk (rels (m + k))).comp (FreeGroup.map (Fin.natAdd m)) :=
    FreeGroup.ext_hom _ _ fun i => by
      simpa [σ, PresentedGroup.of] using right_σ m k i
  have e := DFunLike.congr_fun h (FreeGroup.mk L)
  simpa [FreeGroup.map.mk] using e

/-- **The split word is a word for the split braid.** -/
lemma splitWord_toBraidWord {m k : ℕ} (L : List (Fin m × Bool)) (L' : List (Fin k × Bool)) :
    ∃ M : List (Fin (m + k) × Bool), toBraidWord M = splitWord (toBraidWord L) (toBraidWord L') ∧
      ofWord M = split (ofWord L) (ofWord L') := by
  refine ⟨(L.map fun x => (x.1.castAdd k, x.2)) ++ L'.map fun x => (x.1.natAdd m, x.2), ?_, ?_⟩
  · simp only [toBraidWord, splitWord, wordL, wordR, shiftWord, List.map_append, List.map_map]
    congr 1 <;> refine List.map_congr_left fun x _ => ?_ <;>
      simp [letter, shiftCr, Nat.add_comm]
  · rw [split, left_ofWord, right_ofWord, ofWord, ← FreeGroup.mul_mk]
    rfl

/-! ## The HOMFLY-PT polynomial of a link -/

variable {K : Type*} [CommRing K] (q qi zinv : K) (hqi : q * qi = 1) (hz : (q - qi) * zinv = 1)

/-- **The HOMFLY-PT polynomial of a link type.** -/
noncomputable def linkHomfly (x : linkTypes.carrier) : K[T;T⁻¹] :=
  homflyClosure q qi zinv hqi hz (braidClosureEquiv.symm x)

/-- It is the polynomial of every braid that closes to the link. -/
theorem linkHomfly_close (a : AnyBraid) :
    linkHomfly q qi zinv hqi hz (linkTypes.close a) = homflyBraid q qi zinv hqi a := by
  rw [linkHomfly, ← braidClosureEquiv_close, Equiv.symm_apply_apply, homflyClosure_close]

/-- The unknot has polynomial `1`. -/
theorem linkHomfly_unknot : linkHomfly q qi zinv hqi hz (linkTypes.close ⟨0, 1⟩) = 1 := by
  rw [linkHomfly_close, homflyBraid_one]

/-- **The skein relation** for three closed braids that differ in one crossing. -/
theorem linkHomfly_skein {m : ℕ} (a b : Braid m) (i : Fin m) :
    T (-1) * linkHomfly q qi zinv hqi hz (linkTypes.close ⟨m, a * σ i * b⟩)
        - T 1 * linkHomfly q qi zinv hqi hz (linkTypes.close ⟨m, a * (σ i)⁻¹ * b⟩)
      = C (q - qi) * linkHomfly q qi zinv hqi hz (linkTypes.close ⟨m, a * b⟩) := by
  rw [linkHomfly_close, linkHomfly_close, linkHomfly_close]
  exact homflyBraid_skein q qi zinv hqi m a b i

/-- The polynomial of a link that is the closure of a word. -/
theorem linkHomfly_of_closureLink {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h0 : 0 < L.k) {m : ℕ}
    {M : List (Fin m × Bool)} (h : DeltaEquiv L (closureLink (toBraidWord M))) :
    linkHomfly q qi zinv hqi hz ⟨⟦L⟧, h0⟩ = homflyBraid q qi zinv hqi ⟨m, ofWord M⟩ := by
  rw [← linkHomfly_close q qi zinv hqi hz]
  congr 1
  refine Subtype.ext ?_
  show (⟦L⟧ : LinkClass) = braidLink m (ofWord M)
  rw [braidLink_mk]
  exact Quotient.sound h

/-- **The HOMFLY-PT polynomial multiplies under connected sum.** -/
theorem linkHomfly_connectedSum {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h : IsConnectedSum L L₁ L₂) (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) :
    linkHomfly q qi zinv hqi hz ⟨⟦L⟧, h0⟩ =
      linkHomfly q qi zinv hqi hz ⟨⟦L₁⟧, h1⟩ * linkHomfly q qi zinv hqi hz ⟨⟦L₂⟧, h2⟩ := by
  obtain ⟨n₁, v₁, e₁⟩ := exists_closureLink L₁
  obtain ⟨n₂, v₂, e₂⟩ := exists_closureLink L₂
  obtain ⟨k, b, w₁, w₂, a₁, a₂, a⟩ := exists_splitWord_of_isConnectedSum h e₁ e₂
  obtain ⟨M₁, rfl⟩ := exists_toBraidWord w₁
  obtain ⟨M₂, rfl⟩ := exists_toBraidWord w₂
  obtain ⟨M, hM, hs⟩ := splitWord_toBraidWord M₁ M₂
  rw [← hM] at a
  rw [linkHomfly_of_closureLink q qi zinv hqi hz h0 a,
    linkHomfly_of_closureLink q qi zinv hqi hz h1 a₁,
    linkHomfly_of_closureLink q qi zinv hqi hz h2 a₂, hs, homflyBraid_split]

/-! ## The Jones polynomial -/

/-- The value at `v = q²`. -/
noncomputable def atSqQ : K[T;T⁻¹] →+* K :=
  LaurentPolynomial.eval₂ (RingHom.id K) ((Units.mk q qi hqi (by rw [mul_comm, hqi])) ^ 2)

/-- **The Jones polynomial of a link type**: the HOMFLY-PT polynomial at `v = q²`, `z = q − q⁻¹`. -/
noncomputable def linkJones (x : linkTypes.carrier) : K :=
  atSqQ q qi hqi (linkHomfly q qi zinv hqi hz x)

/-- **The skein relation of the Jones polynomial**:
`q⁻² V(L₊) − q² V(L₋) = (q − q⁻¹) V(L₀)`. -/
theorem linkJones_skein {m : ℕ} (a b : Braid m) (i : Fin m) :
    qi ^ 2 * linkJones q qi zinv hqi hz (linkTypes.close ⟨m, a * σ i * b⟩)
        - q ^ 2 * linkJones q qi zinv hqi hz (linkTypes.close ⟨m, a * (σ i)⁻¹ * b⟩)
      = (q - qi) * linkJones q qi zinv hqi hz (linkTypes.close ⟨m, a * b⟩) := by
  have h := congrArg (atSqQ q qi hqi) (linkHomfly_skein q qi zinv hqi hz a b i)
  simp only [map_sub, _root_.map_mul] at h
  simpa [atSqQ, linkJones] using h

theorem linkJones_unknot : linkJones q qi zinv hqi hz (linkTypes.close ⟨0, 1⟩) = 1 := by
  rw [linkJones, linkHomfly_unknot, _root_.map_one]

/-- **The Jones polynomial multiplies under connected sum.** -/
theorem linkJones_connectedSum {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h : IsConnectedSum L L₁ L₂) (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) :
    linkJones q qi zinv hqi hz ⟨⟦L⟧, h0⟩ =
      linkJones q qi zinv hqi hz ⟨⟦L₁⟧, h1⟩ * linkJones q qi zinv hqi hz ⟨⟦L₂⟧, h2⟩ := by
  rw [linkJones, linkHomfly_connectedSum q qi zinv hqi hz h h0 h1 h2, _root_.map_mul]
  rfl

/-- **The HOMFLY-PT and the Jones polynomial multiply under connected sum**, and so does the
writhe-normalised Markov trace on braids split along one shared strand
(`prop:connected-sum-multiplicativity`). -/
theorem connected_sum_multiplicativity :
    (∀ {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}, IsConnectedSum L L₁ L₂ →
      ∀ (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k),
        linkHomfly q qi zinv hqi hz ⟨⟦L⟧, h0⟩ =
          linkHomfly q qi zinv hqi hz ⟨⟦L₁⟧, h1⟩ * linkHomfly q qi zinv hqi hz ⟨⟦L₂⟧, h2⟩ ∧
        linkJones q qi zinv hqi hz ⟨⟦L⟧, h0⟩ =
          linkJones q qi zinv hqi hz ⟨⟦L₁⟧, h1⟩ * linkJones q qi zinv hqi hz ⟨⟦L₂⟧, h2⟩) ∧
    (∀ a : AnyBraid,
      linkHomfly q qi zinv hqi hz (linkTypes.close a) = homflyBraid q qi zinv hqi a) ∧
    ∀ {m k : ℕ} (a : Braid m) (b : Braid k),
      homflyBraid q qi zinv hqi ⟨m + k, split a b⟩ =
        homflyBraid q qi zinv hqi ⟨m, a⟩ * homflyBraid q qi zinv hqi ⟨k, b⟩ :=
  ⟨fun h h0 h1 h2 => ⟨linkHomfly_connectedSum q qi zinv hqi hz h h0 h1 h2,
    linkJones_connectedSum q qi zinv hqi hz h h0 h1 h2⟩,
    linkHomfly_close q qi zinv hqi hz, fun a b => by rw [homflyBraid_split]⟩

end GeomBraid

end QOU.MathlibExt.PL

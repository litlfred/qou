/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SkeinTypes
import QOU.BraidsAndKnots.PositiveFullTwistCrossingNumber
import HeckeTemperleyLieb.SkeinModuleFree
import HeckeTemperleyLieb.DiagramDegreeBounds
import BraidKnotOctonion.Topology.PL.LinkDiagram.SkeinState
import BraidKnotOctonion.Topology.PL.LinkDiagram.Flat

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The crossings of a diagram of a closed positive braid

Let `D` be a diagram with `c` crossings of total sign `w` and with `s` Seifert circles. The HOMFLY polynomial of its link has
degree at most `c - s + 1` in `z` and at most `w + s - 1` in `v` (`diagram_bounds`; Morton 1986, Franks and
Williams 1987). For the closure of a positive braid with `ℓ` letters on `n + 1` strands this gives
`ℓ - n ≤ c - s + 1`, and `ℓ + n ≤ w + s - 1` if the braid contains the full twist. So **the braid has the least number of
crossings among all diagrams of its link** (`length_le_card`), not only among closed braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier PolygonalLink MathlibExt.LinkDiagram CombinatorialMapEuler
open QOU.SchurWeyl QOU.SchurWeyl.HomflyDegree QOU.SchurWeyl.HomflyMFW LaurentPolynomial

/-! ## The polynomial of a class of links -/

lemma qz : ((qPoint : ℚ) - ((qPoint⁻¹ : ℚˣ) : ℚ)) * (2 / 3) = 1 := by rw [qPoint_sub]; norm_num

/-- HOMFLY at `q = -1/2` of a class of links; `0` for the empty link. -/
noncomputable def classP (c : LinkClass) : ℚ[T;T⁻¹] := open Classical in
  if h : 0 < c.card then homflyClosure (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) (2 / 3) qPoint.mul_inv qz
    (braidClosureEquiv.symm ⟨c, h⟩) else 0

lemma classP_type (x : LinkType) : classP x.1 =
    homflyClosure (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) (2 / 3) qPoint.mul_inv qz (braidClosureEquiv.symm x) := by
  unfold classP; rw [dif_pos x.2]; rfl

lemma classP_braidLink (n : ℕ) (w : List (Letter n)) :
    classP (braidLink n (QOU.LinkCarrier.wordBraid w)) = P n w := by
  have := classP_type (braidClosureEquiv (close ⟨n, QOU.LinkCarrier.wordBraid w⟩))
  rw [Equiv.symm_apply_apply, homflyClosure_close, homflyBraid_wordBraid] at this
  exact this

lemma classP_skein {x y z : LinkType} (h : SkeinTypes x y z) :
    T (-1) * classP x.1 - T 1 * classP y.1 = C ((qPoint : ℚ) - ((qPoint⁻¹ : ℚˣ) : ℚ)) * classP z.1 := by
  obtain ⟨m, β, γ, i, rfl, rfl, rfl⟩ := (skeinTypes_iff x y z).1 h
  simp only [classP_type, Equiv.symm_apply_apply, homflyClosure_close]
  exact homflyBraid_skein _ _ _ _ m β γ i

/-- The bounds of the unlink with `n + 1` components. -/
lemma classP_unlink (n : ℕ) : InWindow twoAdic (-n) n (classP ⟦closureLink (n := n + 1) []⟧) := by
  have e : (⟦closureLink (n := n + 1) []⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid []) :=
    (braidLink_mk (m := n) []).symm
  rw [e, classP_braidLink]
  refine ⟨fun i => ?_, fun i hi => ?_⟩
  · have := homfly_mem (Φ := twoAdic) (zinv := (2 / 3 : ℚ)) qPoint.mul_inv
      (sub_mem qPoint_mem (twoAdic.mono (by norm_num) qPoint_inv_mem)) two_thirds_mem (n := n) [] i
    rwa [List.length_nil, Nat.cast_zero, zero_sub] at this
  · by_contra h
    have := (homfly_window (2 / 3 : ℚ) (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) n []) i (Finsupp.mem_support_iff.2 h)
    simp only [expSum, List.map_nil, List.sum_nil] at this
    omega

/-! ## The states of a diagram -/

variable {V X : Type} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- The link of a state. -/
noncomputable def stateLink (A : Finset X) (ε : X → Bool) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  (Shadow.exists_isLift (D.fits_signHeight A ε)).choose

variable {D}

lemma stateLink_type {A : Finset X} {ε : X → Bool} {h : V → ℝ} (hf : D.Fits A ε h) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : D.IsLift A h L) : (⟦stateLink D A ε⟧ : LinkClass) = ⟦L⟧ :=
  Quotient.sound (Shadow.IsLift.deltaEquiv (Shadow.exists_isLift (D.fits_signHeight A ε)).choose_spec hL
    (D.fits_signHeight A ε) hf)

lemma card_pos_of_isLift [Nonempty V] {A : Finset X} {h : V → ℝ} {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift A h L) :
    0 < L.k := by
  obtain ⟨v⟩ := ‹Nonempty V›
  have : (D.lift h v, D.lift h (D.next A v)) ∈ L.dedges := by rw [show L.dedges = _ from hL]; exact ⟨v, rfl⟩
  obtain ⟨i, -⟩ := this
  exact i.pos

/-- **The polynomials of the states satisfy the skein relation.** -/
theorem isStateSkein [Nonempty V] : IsStateSkein ((qPoint : ℚ) - ((qPoint⁻¹ : ℚˣ) : ℚ))
    fun A ε => classP ⟦stateLink D A ε⟧ where
  congr A ε ε' h := by
    obtain ⟨L, hL⟩ := Shadow.exists_isLift (D.fits_signHeight A ε)
    rw [stateLink_type (D.fits_signHeight A ε) hL, stateLink_type ((D.fits_signHeight A ε).congr h) hL]
  skein A ε x hx := by
    obtain ⟨P, N, O, K, ht, he, ⟨h1, f1, l1⟩, ⟨h2, f2, l2⟩, ⟨h3, f3, l3⟩⟩ := D.exists_skeinTriple hx ε
    have hN : 0 < N.k := he.card_eq ▸ card_pos_of_isLift l2
    rw [stateLink_type f1 l1, stateLink_type f2 l2, stateLink_type f3 l3, ← (Quotient.sound he : (⟦N⟧ : LinkClass) = ⟦K⟧)]
    exact classP_skein (x := ⟨⟦P⟧, card_pos_of_isLift l1⟩) (y := ⟨⟦N⟧, hN⟩) (z := ⟨⟦O⟧, card_pos_of_isLift l3⟩)
      ⟨P, N, O, ht, rfl, rfl, rfl⟩

lemma window_of_tower [Nonempty V] {A : Finset X} {ε : X → Bool} {h : V → ℝ} (hf : D.Fits A ε h) {s : ℝ} (hs : s = 1 ∨ s = -1)
    (ht : ∀ L, D.IsLift A h L → ∃ (k : Fin (numCycles (D.next A)) → ℕ) (p : _ → ℕ → _), IsTower (ht s) k p L) :
    InWindow twoAdic (1 - numCycles (D.next A)) (numCycles (D.next A) - 1) (classP ⟦stateLink D A ε⟧) := by
  obtain ⟨L, hL⟩ := Shadow.exists_isLift hf
  obtain ⟨k, p, hT⟩ := ht L hL
  have e := isTower_type hs hT
  have h0 : 0 < numCycles (D.next A) := by
    rw [← closureLink_nil_k (numCycles (D.next A)), ← e.card_eq]; exact card_pos_of_isLift hL
  obtain ⟨n, hn⟩ : ∃ n, numCycles (D.next A) = n + 1 := ⟨_, (Nat.succ_pred_eq_of_pos h0).symm⟩
  rw [stateLink_type hf hL, (Quotient.sound e : (⟦L⟧ : LinkClass) = _), hn]
  exact (classP_unlink n).mono (by push_cast; omega) (by push_cast; omega)

/-- **The bounds of Morton, Franks and Williams for a diagram.** -/
theorem diagram_bounds [Nonempty V] {ε : X → Bool} {h : V → ℝ} (hf : D.Fits Finset.univ ε h)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift Finset.univ h L) :
    InWindow twoAdic (Fintype.card X - numCycles (D.next ∅) + 1)
      (stateWrithe Finset.univ ε + numCycles (D.next ∅) - 1) (classP ⟦L⟧) := by
  have := stateBounds (Φ := twoAdic) D.smoothing D.evenCrossings (isStateSkein (D := D))
    (sub_mem qPoint_mem (twoAdic.mono (by norm_num) qPoint_inv_mem)) (fun A => by
      obtain ⟨ε, h, f1, f2, t1, t2⟩ := D.exists_descending A
      exact ⟨ε, window_of_tower f1 (Or.inl rfl) t1, window_of_tower f2 (Or.inr rfl) t2⟩) Finset.univ ε
  simp only at this
  rwa [stateLink_type hf hL] at this

lemma stateWrithe_le (A : Finset X) (ε : X → Bool) : stateWrithe A ε ≤ A.card := by
  unfold stateWrithe
  refine (Finset.sum_le_card_nsmul A _ 1 fun x _ => ?_).trans (by simp)
  split_ifs <;> norm_num

/-- For a positive braid: letters less strands are at most crossings less Seifert circles. -/
theorem length_sub_le_card [Nonempty V] {ε : X → Bool} {h : V → ℝ} (hf : D.Fits Finset.univ ε h)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift Finset.univ h L) {n : ℕ} (w : List (Fin n))
    (hw : (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w))) :
    (w.length : ℤ) - n ≤ Fintype.card X - numCycles (D.next ∅) + 1 := by
  have h1 := (diagram_bounds hf hL).1 ((w.length : ℤ) - n)
  rw [hw, classP_braidLink] at h1
  by_contra hc
  exact P_bottom_not_mem w (twoAdic.mono (by omega) h1)

/-- **A closed positive braid with a full twist has the least number of crossings**: every diagram of its link has at
least as many crossings as the braid has letters. -/
theorem length_le_card [Nonempty V] {ε : X → Bool} {h : V → ℝ} (hf : D.Fits Finset.univ ε h)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift Finset.univ h L) {n : ℕ} (w a : List (Fin n))
    (ha : QOU.LinkCarrier.wordBraid (pos w) = QOU.LinkCarrier.wordBraid (pos a) * braidFullTwist n)
    (hw : (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w))) : w.length ≤ Fintype.card X := by
  have h1 := length_sub_le_card hf hL w hw
  have h2 := (diagram_bounds hf hL).2 (expSum (pos w) + n)
  rw [hw, classP_braidLink] at h2
  have h3 := not_lt.1 fun hc => P_top_ne_zero w a ha (h2 hc)
  have h4 : expSum (pos w) = w.length := by simp [expSum, pos, Function.comp_def]
  have h5 := stateWrithe_le Finset.univ ε
  rw [Finset.card_univ] at h5
  omega

end QOU.MathlibExt.PL.GeomBraid

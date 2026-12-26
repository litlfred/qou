/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.DiagramCrossingNumber
import BraidKnotOctonion.Topology.PL.LinkDiagram.BraidDiagram
import QOU.Transcendental.BraidKnotOctonion.GenBraid.SkewIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLRegularProjection

set_option autoImplicit false

/-!
# The crossing number of a closed positive braid with a full twist

The crossing number of a type of links is the least number of double points of a regular projection of a link of this
type (`crossingNumber`). The closure of a braid word with `ℓ` letters has a regular projection with at most `ℓ` double
points (`crossingNumber_le`). If the braid is positive and contains the full twist, no regular projection has
fewer, so **the crossing number is `ℓ`** (`crossingNumber_eq`). For the torus link `T(n + 1, k)` with
`k ≥ n + 1` it is `k n` (`crossingNumber_torus`), and for `T(3, 5)` it is `10`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier QOU.BraidKnot PolygonalLink
open QOU.SchurWeyl.HomflyMFW

/-- **The crossing number** of a type of links: the least number of double points of a regular projection. -/
noncomputable def crossingNumber (c : LinkClass) : ℕ :=
  sInf {m | ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), (⟦L⟧ : LinkClass) = c ∧ L.IsRegularProj ∧ L.doublePoints.ncard = m}

/-- The skew picture of a braid word, with the middle vertices of the crossings at `3/4` in place of `1/2`, has the same closure. -/
theorem deltaEquiv_skew {n : ℕ} (w : BraidWord n) : DeltaEquiv (closureLink w)
    ((skewBraid w (3 / 4) (by norm_num) (by norm_num)).genClosure (skew_distinct (by norm_num) (by norm_num))) := by
  have h := deltaEquiv_skew_path w (θ := fun t => 1 / 2 + t.1 / 4) (by fun_prop) (fun t => by linarith [t.2.1]) fun t => by linarith [t.2.2]
  have e : ∀ B : GenBraid n (2 * w.length), B = geomBraid w → ∀ hB : B.Distinct, B.genClosure hB = closureLink w := by
    rintro _ rfl hB; exact (closureLink_eq_genClosure w).symm
  have e0 : ∀ (θ : ℝ) (a : 0 < θ) (b : θ < 1), θ = 1 / 2 → skewBraid w θ a b = geomBraid w := by
    rintro _ a b rfl; exact skewBraid_half _ _
  have e1 : ∀ (θ : ℝ) (a : 0 < θ) (b : θ < 1), θ = 3 / 4 → (skewBraid w θ a b).genClosure (skew_distinct a b) =
      (skewBraid w (3 / 4) (by norm_num) (by norm_num)).genClosure (skew_distinct (by norm_num) (by norm_num)) := by
    rintro _ a b rfl; rfl
  rw [e _ (e0 _ _ _ (by norm_num)), e1 _ _ _ (by norm_num)] at h
  exact h

/-- The closure of a braid word has a regular projection with at most one double point for each letter. -/
theorem exists_regular_closureLink {n : ℕ} (w : BraidWord n) : ∃ L : PolygonalLink ℝ (Fin 3 → ℝ),
    DeltaEquiv (closureLink w) L ∧ L.IsRegularProj ∧ L.doublePoints.ncard ≤ w.length := by
  refine ⟨_, deltaEquiv_skew w, skew_isRegularProj _ _ ?_, skew_ncard_le _ _⟩
  norm_num

theorem crossingNumber_le {m : ℕ} (w : List (Letter m)) :
    crossingNumber (braidLink m (QOU.LinkCarrier.wordBraid w)) ≤ w.length := by
  have hw : ∀ w : List (Letter m), QOU.LinkCarrier.wordBraid w = QuotientGroup.mk (FreeGroup.mk w) := by
    intro w
    induction w with
    | nil => rfl
    | cons l w ih =>
      obtain ⟨i, b⟩ := l
      have e : QOU.LinkCarrier.wordBraid ((i, b) :: w) = QOU.LinkCarrier.letterBraid (i, b) * QOU.LinkCarrier.wordBraid w := by
        simp [QOU.LinkCarrier.wordBraid]
      rw [e, ih]
      cases b <;> rfl
  obtain ⟨L, h1, h2, h3⟩ := exists_regular_closureLink (toBraidWord w)
  have hc : (⟦L⟧ : LinkClass) = braidLink m (QOU.LinkCarrier.wordBraid w) := by
    rw [hw, braidLink_mk]
    exact (Quotient.sound (s := deltaSetoid) h1).symm
  have hm : crossingNumber (braidLink m (QOU.LinkCarrier.wordBraid w)) ≤ L.doublePoints.ncard :=
    Nat.sInf_le ⟨L, hc, h2, rfl⟩
  refine hm.trans (h3.trans ?_)
  simp [toBraidWord]

/-- **The crossing number of a closed positive braid with a full twist** is its number of letters. -/
theorem crossingNumber_eq {n : ℕ} (w a : List (Fin n))
    (ha : QOU.LinkCarrier.wordBraid (pos w) = QOU.LinkCarrier.wordBraid (pos a) * braidFullTwist n) :
    crossingNumber (braidLink n (QOU.LinkCarrier.wordBraid (pos w))) = w.length := by
  refine le_antisymm ((crossingNumber_le _).trans_eq (pos_length w)) (le_csInf ?_ ?_)
  · obtain ⟨L, hL⟩ := Quotient.exists_rep (braidLink n (QOU.LinkCarrier.wordBraid (pos w)))
    obtain ⟨L', h1, h2⟩ := L.exists_deltaEquiv_isRegularProj
    exact ⟨_, L', (Quotient.sound h1).symm.trans hL, h2, rfl⟩
  · rintro m ⟨L, h1, h2, rfl⟩
    exact (length_le_doublePoints w a ha h2 h1).2

/-- **The crossing number of the torus link `T(n + 1, k)`** is `k n` for `k ≥ n + 1`. -/
theorem crossingNumber_torus {n k : ℕ} (hk : n + 1 ≤ k) :
    crossingNumber (braidLink n (QOU.LinkCarrier.wordBraid (pos (torusWord n k)))) = k * n := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [crossingNumber_eq _ _ (torusWord_fullTwist n j), torusWord_length]

/-- **The crossing number of `T(3, 5)` is ten.** -/
theorem crossingNumber_torus_three_five :
    crossingNumber (braidLink 2 (QOU.LinkCarrier.wordBraid (pos (torusWord 2 5)))) = 10 :=
  crossingNumber_torus (n := 2) (k := 5) (by norm_num)

/-- **A closed positive braid with a full twist is minimal.** Let `w` be a positive word on `n + 1` strands whose braid is
`α Δ²` with `α` positive.
1. Every braid whose closure has the type of the closure of `w` has at least `n + 1` strands, and each word for it has at least as many
   letters as `w`.
2. Every regular projection of every link of this type has finitely many double points, and at least as many as `w` has
   letters. Some projection has exactly this number.
3. For `k ≥ n + 1` this applies to `(σ₀ ⋯ σ_{n-1})^k`, with `k n` letters; for `T(3, 5)` there are `3` strands and `10` letters. -/
theorem positive_fullTwist_minimal :
    (∀ (n : ℕ) (w a : List (Fin n)),
      QOU.LinkCarrier.wordBraid (pos w) = QOU.LinkCarrier.wordBraid (pos a) * braidFullTwist n →
      (∀ (n' : ℕ) (w' : List (Letter n')),
        braidLink n' (QOU.LinkCarrier.wordBraid w') = braidLink n (QOU.LinkCarrier.wordBraid (pos w)) →
          n + 1 ≤ n' + 1 ∧ w.length ≤ w'.length) ∧
      (∀ L : PolygonalLink ℝ (Fin 3 → ℝ), L.IsRegularProj →
        (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w)) →
          L.doublePoints.Finite ∧ w.length ≤ L.doublePoints.ncard) ∧
      ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), L.IsRegularProj ∧
        (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w)) ∧ L.doublePoints.ncard = w.length) ∧
    (∀ n k : ℕ, n + 1 ≤ k → (torusWord n k).length = k * n ∧ ∃ a : List (Fin n),
      QOU.LinkCarrier.wordBraid (pos (torusWord n k)) = QOU.LinkCarrier.wordBraid (pos a) * braidFullTwist n) ∧
    crossingNumber (braidLink 2 (QOU.LinkCarrier.wordBraid (pos (torusWord 2 5)))) = 10 := by
  refine ⟨fun n w a ha => ⟨fun n' w' h => ?_, fun L hL hw => length_le_doublePoints w a ha hL hw, ?_⟩,
    fun n k hk => ⟨torusWord_length n k, ?_⟩, crossingNumber_torus_three_five⟩
  · have hc : close ⟨n', QOU.LinkCarrier.wordBraid w'⟩ = close ⟨n, QOU.LinkCarrier.wordBraid (pos w)⟩ :=
      braidClosureEquiv.injective (Subtype.ext h)
    exact positive_fullTwist_least.1 n w a ha n' w' hc
  · have hne : {m | ∃ L : PolygonalLink ℝ (Fin 3 → ℝ),
        (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w)) ∧ L.IsRegularProj ∧
          L.doublePoints.ncard = m}.Nonempty := by
      obtain ⟨L, hL⟩ := Quotient.exists_rep (braidLink n (QOU.LinkCarrier.wordBraid (pos w)))
      obtain ⟨L', h1, h2⟩ := L.exists_deltaEquiv_isRegularProj
      exact ⟨_, L', (Quotient.sound h1).symm.trans hL, h2, rfl⟩
    obtain ⟨L, h1, h2, h3⟩ := Nat.sInf_mem hne
    exact ⟨L, h2, h1, h3.trans (crossingNumber_eq w a ha)⟩
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
    exact ⟨_, torusWord_fullTwist n j⟩

end QOU.MathlibExt.PL.GeomBraid

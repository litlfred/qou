import QOU.Transcendental.MathlibExt.HyperbolicReflection.Crossing.ExistsEq
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfCorner

/-!
# Connected sets that touch all sides of a triangle

Archimedean step: T3 `false_of_touch`
-/

set_option autoImplicit false
open unitInterval
namespace MathlibExt.Crossing

variable {X : Type*} [TopologicalSpace X] {U V : Set X} {ℓ : Fin 3 → X → ℝ}

/-- **Two disjoint path connected sets in a triangle cannot both touch all three sides.** The
functions `ℓ i` are the barycentric coordinates; the side `i` is `ℓ i = 0`. -/
theorem false_of_touch (hUV : Disjoint U V) (hU : IsPathConnected U) (hV : IsPathConnected V)
    (hℓ : ∀ i, Continuous (ℓ i)) (h0 : ∀ i, ∀ x ∈ U ∪ V, 0 ≤ ℓ i x)
    (hsum : ∀ x ∈ U ∪ V, ℓ 0 x + ℓ 1 x + ℓ 2 x = 1)
    (hinj : ∀ x ∈ U ∪ V, ∀ y ∈ U ∪ V, (∀ i, ℓ i x = ℓ i y) → x = y)
    (hu : ∀ i, ∃ u ∈ U, ℓ i u = 0) (hv : ∀ i, ∃ v ∈ V, ℓ i v = 0) : False := by
  choose u huU hu0 using hu
  choose v hvV hv0 using hv
  have hs : ∀ (i : Fin 3), ∀ x ∈ U ∪ V, ℓ i x + ℓ (i + 1) x + ℓ (i + 2) x = 1 := by
    intro i x hx
    have := hsum x hx
    fin_cases i <;> simp <;> linarith
  have h3 : ∀ i k : Fin 3, k = i ∨ k = i + 1 ∨ k = i + 2 := by decide
  have inj2 : ∀ i : Fin 3, ∀ x ∈ U ∪ V, ∀ y ∈ U ∪ V, ℓ i x = ℓ i y → ℓ (i + 1) x = ℓ (i + 1) y →
      x = y := fun i x hx y hy e1 e2 => hinj x hx y hy fun k => by
    have a := hs i x hx
    have b := hs i y hy
    rcases h3 i k with rfl | rfl | rfl
    · exact e1
    · exact e2
    · linarith
  have hne : ∀ i, ℓ (i + 1) (u i) ≠ ℓ (i + 1) (v i) := fun i e =>
    Set.disjoint_left.1 hUV (huU i)
      (inj2 i _ (Or.inl (huU i)) _ (Or.inr (hvV i)) (by rw [hu0, hv0]) e ▸ hvV i)
  have he : ∀ i : Fin 3, i + 1 + 1 = i + 2 := by decide
  have flip : ∀ i : Fin 3, ℓ i (u (i + 1)) = 1 - ℓ (i + 1 + 1) (u (i + 1)) ∧
      ℓ i (v (i + 1)) = 1 - ℓ (i + 1 + 1) (v (i + 1)) := fun i => by
    have a := hs i _ (Or.inl (huU (i + 1)))
    have b := hs i _ (Or.inr (hvV (i + 1)))
    rw [hu0] at a; rw [hv0] at b; rw [he]
    constructor <;> linarith
  -- two consecutive sides have the points in the same order
  have key : ∃ i : Fin 3, (ℓ (i + 1) (u i) < ℓ (i + 1) (v i)) ↔
      (ℓ (i + 1 + 1) (u (i + 1)) < ℓ (i + 1 + 1) (v (i + 1))) := by
    by_contra! h
    have a := h 0
    have b := h 1
    have c := h 2
    simp only [show (0 : Fin 3) + 1 = 1 from rfl, show (1 : Fin 3) + 1 = 2 from rfl,
      show (2 : Fin 3) + 1 = 0 from rfl] at a b c
    rcases a with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;> rcases b with ⟨b1, b2⟩ | ⟨b1, b2⟩ <;>
      rcases c with ⟨c1, c2⟩ | ⟨c1, c2⟩ <;> linarith
  obtain ⟨i, hi⟩ := key
  rcases lt_or_gt_of_ne (hne i) with h | h
  · have h' := hi.1 h
    exact false_of_corner hUV hU hV hℓ h0 (inj2 i) (huU i) (huU (i + 1)) (hvV i) (hvV (i + 1))
      (hu0 i) (hv0 i) (hu0 _) (hv0 _) h (by rw [(flip i).1, (flip i).2]; linarith)
  · have h' := lt_of_le_of_ne (not_lt.1 fun e => absurd (hi.2 e) (not_lt.2 h.le)) (hne (i + 1)).symm
    exact false_of_corner hUV.symm hV hU hℓ (by rwa [Set.union_comm]) (by
      rw [Set.union_comm]; exact inj2 i) (hvV i) (hvV (i + 1)) (huU i) (huU (i + 1))
      (hv0 i) (hu0 i) (hv0 _) (hu0 _) h (by rw [(flip i).1, (flip i).2]; linarith)

end MathlibExt.Crossing

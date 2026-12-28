import BraidKnotOctonion.Topology.ClosedBraidGroup.Presentations
import QOU.Core.PolygonMoves.Sound

/-!
# The edges of the closure of a braid word

The polygonal closure of a braid word, multiplied by `2 c`, has integer vertices: two for each crossing and six for the arc that closes a strand.

* `smul_mem_carrier_closureEdges`: this polygon is the union of the edges in the list `closureEdges`, for every braid word.

Archimedean step: T3 `smul_mem_carrier_closureEdges`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open Set QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid BraidKnotOctonion.ClosedBraidPlane QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ}

/-- The height in the crossing `s` of the strand at the position `q` before it. -/
def crossHeight (w : BraidWord n) (s : ℕ) (q : Fin n) : ℤ :=
  if h : s < w.length then
    if q = loIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then 1 else -1)
    else if q = hiIdx (w.get ⟨s, h⟩).gen then (if (w.get ⟨s, h⟩).positive then -1 else 1)
    else 0
  else 0

/-- The vertices of the arc that closes a strand. -/
def arcVertex (m a : ℤ) : ℕ → Pt
  | 0 => (m, -a, 0)
  | 1 => (m + a, -a, 0)
  | 2 => (m + a, a, 0)
  | 3 => (-a, a, 0)
  | 4 => (-a, -a, 0)
  | _ => (0, -a, 0)

/-- **The vertices of the closed braid**, multiplied by `2 c`. -/
def closureVertex (w : BraidWord n) (c : ℤ) (p : Fin n) (k : ℕ) : Pt :=
  if k < 2 * w.length then
    if k % 2 = 0 then (c * k, -(2 * c * ((prefixPerm w (k / 2) p).val + 1)), 0)
    else (c * k, -(c * ((prefixPerm w (k / 2) p).val + (prefixPerm w (k / 2 + 1) p).val + 2)), 2 * c * crossHeight w (k / 2) (prefixPerm w (k / 2) p))
  else arcVertex (2 * c * w.length) (2 * c * ((endPerm w p).val + 1)) (k - 2 * w.length)

/-- **The edges of the closed braid.** -/
def closureEdges (w : BraidWord n) (c : ℤ) : List Edge :=
  (List.finRange n).flatMap fun p => (List.range (2 * w.length + 5)).map fun k => (closureVertex w c p k, closureVertex w c p (k + 1))

/-- **The polygonal closure of a braid word**, multiplied by `2 c`, is the union of the edges in the list. -/
theorem smul_mem_carrier_closureEdges (w : BraidWord n) {c : ℤ} (hc : c ≠ 0) (x : Fin 3 → ℝ) :
    (2 * c : ℝ) • x ∈ carrier ℝ (closureEdges w c) ↔ x ∈ (closureLink w).carrier := by
  have hz : ∀ s q, zeta w s q = (crossHeight w s q : ℝ) := fun s q => by
    unfold zeta crossHeight
    split_ifs <;> simp
  have key : ∀ (p : Fin n) (k : ℕ), k < 2 * w.length + 5 → ∀ u : ℝ, (2 * c : ℝ) • GeomBraid.pt w p k u =
      PolygonMoves.pt ℝ (closureVertex w c p k) + u • (PolygonMoves.pt ℝ (closureVertex w c p (k + 1)) - PolygonMoves.pt ℝ (closureVertex w c p k)) := by
    intro p k hk u
    by_cases h : k < 2 * w.length
    · have hs : k / 2 < w.length := by omega
      have hl := lvl_swap_eq w hs p
      rw [pt_strip _ h]
      unfold stripYZ
      rw [hl, hz]
      rcases Nat.mod_two_eq_zero_or_one k with b | b
      · -- to the middle of the crossing
        have b1 : (k + 1) % 2 ≠ 0 := by omega
        have d1 : (k + 1) / 2 = k / 2 := by omega
        have h1 : k + 1 < 2 * w.length := by omega
        have v0 : closureVertex w c p k = (c * k, -(2 * c * ((prefixPerm w (k / 2) p).val + 1)), 0) := by
          unfold closureVertex; rw [if_pos h, if_pos b]
        have v1 : closureVertex w c p (k + 1) = (c * (k + 1 : ℕ), -(c * ((prefixPerm w (k / 2) p).val + (prefixPerm w (k / 2 + 1) p).val + 2)),
            2 * c * crossHeight w (k / 2) (prefixPerm w (k / 2) p)) := by
          unfold closureVertex; rw [if_pos h1, if_neg b1, d1]
        rw [v0, v1, if_pos b]
        funext i
        fin_cases i <;> simp [PolygonMoves.pt, lvl] <;> ring
      · have b0 : k % 2 ≠ 0 := by omega
        have d1 : (k + 1) / 2 = k / 2 + 1 := by omega
        have v0 : closureVertex w c p k = (c * k, -(c * ((prefixPerm w (k / 2) p).val + (prefixPerm w (k / 2 + 1) p).val + 2)),
            2 * c * crossHeight w (k / 2) (prefixPerm w (k / 2) p)) := by
          unfold closureVertex; rw [if_pos h, if_neg b0]
        have v1 : closureVertex w c p (k + 1) = (c * (k + 1 : ℕ), -(2 * c * ((prefixPerm w (k / 2 + 1) p).val + 1)), 0) := by
          by_cases h1 : k + 1 < 2 * w.length
          · unfold closureVertex; rw [if_pos h1, if_pos (by omega), d1]
          · have e : k + 1 = 2 * w.length := by omega
            have e' : k / 2 + 1 = w.length := by omega
            unfold closureVertex
            rw [if_neg h1, e, Nat.sub_self, e']
            change (_, _, _) = _
            refine Prod.ext ?_ (Prod.ext rfl rfl)
            dsimp only
            push_cast; ring
        rw [v0, v1, if_neg b0]
        funext i
        fin_cases i <;> simp [PolygonMoves.pt, lvl] <;> ring
    · obtain ⟨j, rfl⟩ : ∃ j, k = 2 * w.length + j := ⟨k - 2 * w.length, by omega⟩
      have hj : j < 5 := by omega
      have v0 : ∀ j, closureVertex w c p (2 * w.length + j) = arcVertex (2 * c * w.length) (2 * c * ((endPerm w p).val + 1)) j := fun j => by
        unfold closureVertex; rw [if_neg (by omega), Nat.add_sub_cancel_left]
      rw [pt_arc _ h, add_assoc, v0, v0, Nat.add_sub_cancel_left]
      funext i
      interval_cases j <;> fin_cases i <;> simp [closureRect, arcVertex, PolygonMoves.pt, lvl] <;> ring
  have hmem : ∀ e : Edge, e ∈ closureEdges w c ↔ ∃ p : Fin n, ∃ k < 2 * w.length + 5, (closureVertex w c p k, closureVertex w c p (k + 1)) = e := by
    intro e
    simp only [closureEdges, List.mem_flatMap, List.mem_finRange, true_and, List.mem_map, List.mem_range]
  have c0 : (2 * c : ℝ) ≠ 0 := mul_ne_zero two_ne_zero (Int.cast_ne_zero.2 hc)
  rw [mem_closureLink_carrier, show passLen w = 2 * w.length + 5 from rfl]
  constructor
  · rintro ⟨e, he, hx⟩
    obtain ⟨p, k, hk, rfl⟩ := (hmem e).1 he
    obtain ⟨u, h0, h1, h⟩ := mem_segment_iff.1 hx
    exact ⟨p, k, hk, u, ⟨h0, h1⟩, smul_right_injective _ c0 (h.symm.trans (key p k hk u).symm)⟩
  · rintro ⟨p, k, hk, u, ⟨h0, h1⟩, rfl⟩
    exact ⟨_, (hmem _).2 ⟨p, k, hk, rfl⟩, mem_segment_iff.2 ⟨u, h0, h1, (key p k hk u).symm⟩⟩

end QOU.Core.PolygonMoves

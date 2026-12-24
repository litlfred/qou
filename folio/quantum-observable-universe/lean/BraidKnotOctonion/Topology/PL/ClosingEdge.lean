/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PolygonSample
import QOU.Core.PL.PolygonIndex

set_option autoImplicit false

/-!
# The closing edge of a polygon in a Δ-move

A Δ-move replaces the closing edge `[v n, v 0]` of a polygon by two edges through a new vertex.
This file holds the part of that step that uses only the polygon and the order of `ℝ`.

* `Polygon.apex_ray_not_mem`, `Polygon.base_ray_not_mem`: the two neighbouring edges leave any
  set that meets the polygon only in the closing edge.
* `Polygon.eq_of_meets_last`: only the two neighbouring edges meet the closing edge.
* `Polygon.param_piece_unit`: the parametrization on one piece.
* `Polygon.subdivideLast_facts`: what simplicity after the move says about the triangle.
* `apex_seg_ne_zero`: the corner `a` is not on the segment from the midpoint of `[a, b]` to `c`.
* `deltaPsi`: the change of parameter, with its values on the first `n` pieces (`deltaPsi_low`)
  and on the closing piece (`deltaPsi_high`).

No limit, norm or topology. Moved out of the
`QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` chain by the per-theorem transcendental
strangler (bean `qou-tnz4`), names unchanged. The isotopy that realises the move stays there.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

namespace Polygon

variable (P : Polygon ℝ E)

/-- **The edge arriving at `a = v n` leaves any set meeting the polygon only in `[a, b]`.** -/
lemma apex_ray_not_mem (hP : P.IsSimple) {K : Set E}
    (hK : ∀ x ∈ P.carrier, x ∈ K → x ∈ P.edge (Fin.last P.n)) {ia : Fin (P.n + 1)}
    (hia : P.next ia = Fin.last P.n) {t : ℝ} (ht0 : 0 < t) (ht1 : t ≤ 1) :
    P.v (Fin.last P.n) + t • (P.v ia - P.v (Fin.last P.n)) ∉ K := by
  intro hx
  have hne : ia ≠ Fin.last P.n := by
    rintro rfl; exact P.next_ne_self _ hia
  have hmem : P.v (Fin.last P.n) + t • (P.v ia - P.v (Fin.last P.n)) ∈ P.edge ia := by
    rw [edge, hia]
    exact ⟨t, 1 - t, ht0.le, by linarith, by ring, by module⟩
  have h2 := hK _ (P.edge_subset_carrier ia hmem) hx
  have h3 := hP.2 ia (Fin.last P.n) hne
  rw [if_pos hia.symm] at h3
  have h4 : P.v (Fin.last P.n) + t • (P.v ia - P.v (Fin.last P.n)) ∈
      ({P.v (Fin.last P.n)} : Set E) := h3 ▸ (⟨hmem, h2⟩ : _ ∈ P.edge ia ∩ P.edge (Fin.last P.n))
  rw [mem_singleton_iff, add_eq_left, smul_eq_zero, sub_eq_zero] at h4
  rcases h4 with h | h
  · exact ht0.ne' h
  · exact hne (hP.1 h)

/-- **The edge leaving `b = v 0` leaves any set meeting the polygon only in `[a, b]`.** -/
lemma base_ray_not_mem (hP : P.IsSimple) {K : Set E}
    (hK : ∀ x ∈ P.carrier, x ∈ K → x ∈ P.edge (Fin.last P.n)) {t : ℝ} (ht0 : 0 < t)
    (ht1 : t ≤ 1) : P.v 0 + t • (P.v (P.next 0) - P.v 0) ∉ K := by
  intro hx
  have hmem : P.v 0 + t • (P.v (P.next 0) - P.v 0) ∈ P.edge 0 :=
    ⟨1 - t, t, by linarith, ht0.le, by ring, by module⟩
  have h2 := hK _ (P.edge_subset_carrier 0 hmem) hx
  have h3 := hP.2 (Fin.last P.n) 0 P.last_ne_zero
  rw [if_pos P.next_last.symm] at h3
  have h4 : P.v 0 + t • (P.v (P.next 0) - P.v 0) ∈ ({P.v 0} : Set E) :=
    h3 ▸ (⟨h2, hmem⟩ : _ ∈ P.edge (Fin.last P.n) ∩ P.edge 0)
  rw [mem_singleton_iff, add_eq_left, smul_eq_zero, sub_eq_zero] at h4
  rcases h4 with h | h
  · exact ht0.ne' h
  · exact P.next_ne_self 0 (hP.1 h)

/-- **Only the two neighbouring edges meet the closing edge.** -/
lemma eq_of_meets_last (hP : P.IsSimple) {i : Fin (P.n + 1)} (hi : i ≠ Fin.last P.n)
    (h : (P.edge i ∩ P.edge (Fin.last P.n)).Nonempty) :
    P.next i = Fin.last P.n ∨ i = 0 := by
  have h3 := hP.2 i _ hi
  by_contra hc
  push_neg at hc
  rw [if_neg (fun h' => hc.1 h'.symm), if_neg (by rw [P.next_last]; exact hc.2)] at h3
  rw [h3] at h
  exact not_nonempty_empty h

/-- The parametrization on a piece, inside the first period. -/
lemma param_piece_unit (i : Fin (P.n + 1)) {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1)
    (hlt : ((i : ℝ) + u) / (P.n + 1) < 1) :
    P.param (((i : ℝ) + u) / (P.n + 1)) = (1 - u) • P.v i + u • P.v (P.next i) := by
  rw [param, Int.fract_eq_self.mpr ⟨by positivity, hlt⟩, P.pathRaw_piece i h0 h1]

/-- What simplicity of the subdivided polygon says about `a`, `b`, `c`. -/
lemma subdivideLast_facts (c : E) (hQ : (P.subdivideLast c).IsSimple) :
    c ≠ P.v (Fin.last P.n) ∧ c ≠ P.v 0 ∧
      segment ℝ (P.v (Fin.last P.n)) c ∩ segment ℝ c (P.v 0) ⊆ {c} := by
  refine ⟨fun h => ?_, fun h => ?_, ?_⟩
  · have := hQ.1 (show (P.subdivideLast c).v (Fin.last (P.n + 1)) =
      (P.subdivideLast c).v (Fin.last P.n).castSucc by
        rw [subdivideLast_v_last, subdivideLast_v_castSucc, h])
    exact (Fin.castSucc_lt_last _).ne' this
  · have := hQ.1 (show (P.subdivideLast c).v (Fin.last (P.n + 1)) =
      (P.subdivideLast c).v (0 : Fin (P.n + 1)).castSucc by
        rw [subdivideLast_v_last, subdivideLast_v_castSucc, h])
    exact (Fin.castSucc_lt_last _).ne' this
  · have h3 := hQ.2 (Fin.last P.n).castSucc (Fin.last (P.n + 1)) (Fin.castSucc_lt_last _).ne
    rw [if_pos (P.subdivideLast_next_castSucc_last c).symm, subdivideLast_edge_castSucc_last,
      subdivideLast_edge_last, subdivideLast_v_last] at h3
    exact h3.le

end Polygon

/-- If `a ≠ b`, `a ≠ c` and `[a, c] ∩ [c, b] ⊆ {c}`, then `a ∉ [m, c]`, `m` the midpoint of
`[a, b]`. -/
lemma apex_seg_ne_zero {a b c : E} (hab : a ≠ b) (hac : a ≠ c)
    (hseg : segment ℝ a c ∩ segment ℝ c b ⊆ {c}) :
    ∀ θ ∈ Icc (0 : ℝ) 1, (1 - θ) • (midpoint ℝ a b - a) + θ • (c - a) ≠ 0 := by
  rintro θ ⟨hθ0, hθ1⟩ h0
  have key : (2 * θ) • (c - a) + (1 - θ) • (b - a) = 0 := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv] at h0
    linear_combination (norm := module) (2 : ℝ) • h0
  rcases hθ0.lt_or_eq with hθ | hθ
  · have hp : (1 + θ) ≠ 0 := by linarith
    have h1 : (1 + θ) • a = (2 * θ) • c + (1 - θ) • b := by
      linear_combination (norm := module) -key
    have ha : a = (2 * θ / (1 + θ)) • c + ((1 - θ) / (1 + θ)) • b := by
      calc a = (1 + θ)⁻¹ • ((1 + θ) • a) := by rw [smul_smul, inv_mul_cancel₀ hp, one_smul]
        _ = _ := by rw [h1, smul_add, smul_smul, smul_smul, div_eq_inv_mul, div_eq_inv_mul]
    have hmem : a ∈ segment ℝ c b :=
      ⟨_, _, div_nonneg (by linarith) (by linarith), div_nonneg (by linarith) (by linarith),
        by rw [← add_div, div_eq_one_iff_eq hp]; ring, ha.symm⟩
    exact hac (hseg ⟨left_mem_segment ℝ a c, hmem⟩)
  · subst hθ
    have : b = a := by simpa [sub_eq_zero] using key
    exact hab this.symm
/-! ### The reparametrization of the Δ-move -/

/-- The unit map: the first `n` pieces are squeezed to `n` of `n + 2`, the closing piece is
stretched over the last two. -/
noncomputable def deltaPsi (n : ℕ) (s : ℝ) : ℝ :=
  max ((n + 1) * s) (2 * (n + 1) * s - n) / (n + 2)

lemma deltaPsi_low (n : ℕ) {x : ℝ} (hx : x ≤ n) :
    deltaPsi n (x / (n + 1)) = x / (n + 2) := by
  have hN : (n + 1 : ℝ) ≠ 0 := by positivity
  have e : (n + 1 : ℝ) * (x / (n + 1)) = x := by rw [← mul_div_assoc, mul_div_cancel_left₀ _ hN]
  have e2 : 2 * (n + 1 : ℝ) * (x / (n + 1)) - n = 2 * x - n := by
    rw [mul_assoc, e]
  unfold deltaPsi
  rw [e, e2, max_eq_left (by linarith)]

lemma deltaPsi_high (n : ℕ) {u : ℝ} (hu : 0 ≤ u) :
    deltaPsi n ((n + u) / (n + 1)) = (n + 2 * u) / (n + 2) := by
  have hN : (n + 1 : ℝ) ≠ 0 := by positivity
  have e : (n + 1 : ℝ) * ((n + u) / (n + 1)) = n + u := by
    rw [← mul_div_assoc, mul_div_cancel_left₀ _ hN]
  have e2 : 2 * (n + 1 : ℝ) * ((n + u) / (n + 1)) - n = n + 2 * u := by
    rw [mul_assoc, e]; ring
  unfold deltaPsi
  rw [e, e2, max_eq_right (by linarith)]

end QOU.MathlibExt.PL

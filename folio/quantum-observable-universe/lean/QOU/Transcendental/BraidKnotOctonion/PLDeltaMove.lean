/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaPsiReparam

/-!

This file is split into a chain under `PLDeltaMove/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 deltaSet_mem_nhds
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

lemma deltaSet_comm : deltaSet a b c ρ = deltaSet b a c ρ := by
  unfold deltaSet; rw [deltaBody_comm, midpoint_comm]

lemma convex_deltaSet : Convex ℝ (deltaSet a b c ρ) :=
  convex_deltaBody.interior.translate_preimage_right _

lemma zero_mem_deltaSet (hρ : 0 < ρ) : (0 : E) ∈ deltaSet a b c ρ := by
  show midpoint ℝ a b + 0 ∈ interior (deltaBody a b c ρ)
  rw [add_zero]; exact midpoint_mem_interior_deltaBody hρ

lemma deltaSet_mem_nhds (hρ : 0 < ρ) : deltaSet a b c ρ ∈ nhds (0 : E) :=
  isOpen_deltaSet.mem_nhds (zero_mem_deltaSet hρ)

lemma one_le_gauge_of_not_mem (hρ : 0 < ρ) {x : E} (hx : x ∉ interior (deltaBody a b c ρ)) :
    1 ≤ gauge (deltaSet a b c ρ) (x - midpoint ℝ a b) := by
  apply one_le_gauge_of_notMem (convex_deltaSet.starConvex (zero_mem_deltaSet hρ))
    (absorbent_nhds_zero (deltaSet_mem_nhds hρ)).absorbs
  show ¬ midpoint ℝ a b + (x - midpoint ℝ a b) ∈ interior (deltaBody a b c ρ)
  rwa [add_sub_cancel]

/-- **The corner `a` is on the boundary of the push set.** -/
lemma gauge_left_eq_one (hρ : 0 < ρ) (ha : a ∉ interior (deltaBody a b c ρ)) :
    gauge (deltaSet a b c ρ) (a - midpoint ℝ a b) = 1 :=
  le_antisymm (gauge_left_le_one hρ) (one_le_gauge_of_not_mem hρ ha)

/-- **The corner `b` is on the boundary of the push set.** -/
lemma gauge_right_eq_one (hρ : 0 < ρ) (hb : b ∉ interior (deltaBody a b c ρ)) :
    gauge (deltaSet a b c ρ) (b - midpoint ℝ a b) = 1 := by
  rw [deltaSet_comm, midpoint_comm]
  rw [deltaBody_comm] at hb
  exact gauge_left_eq_one hρ hb

/-- **The Δ-isotopy**: push the midpoint `m` of `[a, b]` to `c` inside the body. -/
noncomputable def deltaIso (a b c : E) {ρ : ℝ} (hρ : 0 < ρ) (s : unitInterval) : E ≃ₜ E :=
  ((Homeomorph.addLeft (-midpoint ℝ a b)).trans
    (pushFamily (convex_deltaSet (a := a) (b := b) (c := c) (ρ := ρ)) (deltaSet_mem_nhds hρ)
      (gauge_apex_lt hρ) s)).trans
    (Homeomorph.addLeft (midpoint ℝ a b))

lemma deltaIso_apply (hρ : 0 < ρ) (s : unitInterval) (x : E) :
    deltaIso a b c hρ s x = midpoint ℝ a b +
      push (deltaSet a b c ρ) ((s : ℝ) • (c - midpoint ℝ a b)) (x - midpoint ℝ a b) := by
  simp [deltaIso, pushFamily_apply, neg_add_eq_sub]

lemma deltaIso_symm_apply (hρ : 0 < ρ) (s : unitInterval) (y : E) :
    (deltaIso a b c hρ s).symm y = midpoint ℝ a b +
      (pushFamily (convex_deltaSet (a := a) (b := b) (c := c) (ρ := ρ)) (deltaSet_mem_nhds hρ)
        (gauge_apex_lt hρ) s).symm
        (y - midpoint ℝ a b) := by
  simp [deltaIso, Homeomorph.addLeft_symm, neg_add_eq_sub]

lemma deltaIso_zero (hρ : 0 < ρ) (x : E) : deltaIso a b c hρ 0 x = x := by
  simp [deltaIso_apply, push, pushCoef]

lemma continuous_deltaIso (hρ : 0 < ρ) :
    Continuous fun p : unitInterval × E => deltaIso a b c hρ p.1 p.2 := by
  simp only [deltaIso_apply]
  exact continuous_const.add ((continuous_pushFamily (convex_deltaSet (a := a) (b := b)
    (c := c) (ρ := ρ)) (deltaSet_mem_nhds hρ) (gauge_apex_lt hρ)).comp (continuous_fst.prodMk (continuous_snd.sub continuous_const)))

lemma continuous_deltaIso_symm (hρ : 0 < ρ) :
    Continuous fun p : unitInterval × E => (deltaIso a b c hρ p.1).symm p.2 := by
  simp only [deltaIso_symm_apply]
  exact continuous_const.add ((continuous_pushFamily_symm (convex_deltaSet (a := a) (b := b)
    (c := c) (ρ := ρ)) (deltaSet_mem_nhds hρ) (gauge_apex_lt hρ)).comp
    (continuous_fst.prodMk (continuous_snd.sub continuous_const)))

/-- **The Δ-isotopy fixes everything outside the interior of the body.** -/
lemma deltaIso_of_not_mem (hρ : 0 < ρ) (s : unitInterval) {x : E}
    (hx : x ∉ interior (deltaBody a b c ρ)) : deltaIso a b c hρ s x = x := by
  rw [deltaIso_apply, push_of_one_le_gauge _ (one_le_gauge_of_not_mem hρ hx)]
  abel

/-- **At time `1`, the half `[a, m]` goes onto `[a, c]`.** -/
lemma deltaIso_one_left (hρ : 0 < ρ) (ha : a ∉ interior (deltaBody a b c ρ)) {u : ℝ}
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1 / 2) :
    deltaIso a b c hρ 1 ((1 - u) • a + u • b) = (1 - 2 * u) • a + (2 * u) • c := by
  have hx : (1 - u) • a + u • b - midpoint ℝ a b = (1 - 2 * u) • (a - midpoint ℝ a b) := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv]; module
  rw [deltaIso_apply, hx, push_smul_of_gauge_eq_one _ (gauge_left_eq_one hρ ha) (by linarith)
    (by linarith), Set.Icc.coe_one, one_smul]
  module

/-- **At time `1`, the half `[m, b]` goes onto `[c, b]`.** -/
lemma deltaIso_one_right (hρ : 0 < ρ) (hb : b ∉ interior (deltaBody a b c ρ)) {u : ℝ}
    (hu0 : 1 / 2 ≤ u) (hu1 : u ≤ 1) :
    deltaIso a b c hρ 1 ((1 - u) • a + u • b) = (2 - 2 * u) • c + (2 * u - 1) • b := by
  have hx : (1 - u) • a + u • b - midpoint ℝ a b = (2 * u - 1) • (b - midpoint ℝ a b) := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv]; module
  rw [deltaIso_apply, hx, push_smul_of_gauge_eq_one _ (gauge_right_eq_one hρ hb) (by linarith)
    (by linarith), Set.Icc.coe_one, one_smul]
  module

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
end Polygon

lemma deltaPsi_low (n : ℕ) {x : ℝ} (hx : x ≤ n) :
    deltaPsi n (x / (n + 1)) = x / (n + 2) := by
  have hN : (n + 1 : ℝ) ≠ 0 := by positivity
  have e : (n + 1 : ℝ) * (x / (n + 1)) = x := by field_simp
  have e2 : 2 * (n + 1 : ℝ) * (x / (n + 1)) - n = 2 * x - n := by
    rw [mul_assoc, e]
  unfold deltaPsi
  rw [e, e2, max_eq_left (by linarith)]

lemma deltaPsi_high (n : ℕ) {u : ℝ} (hu : 0 ≤ u) :
    deltaPsi n ((n + u) / (n + 1)) = (n + 2 * u) / (n + 2) := by
  have hN : (n + 1 : ℝ) ≠ 0 := by positivity
  have e : (n + 1 : ℝ) * ((n + u) / (n + 1)) = n + u := by field_simp
  have e2 : 2 * (n + 1 : ℝ) * ((n + u) / (n + 1)) - n = n + 2 * u := by
    rw [mul_assoc, e]; ring
  unfold deltaPsi
  rw [e, e2, max_eq_right (by linarith)]

/-! ### A Δ-move is an ambient isotopy -/

/-- **What a push across the Δ-triangle must provide.** Given the two edge directions `wa`, `wb`
leaving `a` and `b` and the compact rest `R'` of the link, a set `K` missing the rays and `R'`, and
an isotopy `H` fixing the outside of `interior K` that at time `1` folds `[a, b]` onto `[a, c] ∪
[c, b]`, at half speed. `Q` is any extra property of `H` (used for PL-ness). -/
def DeltaPushProvider (Q : (unitInterval → E ≃ₜ E) → Prop) (a b c : E) : Prop :=
  ∀ (wa wb : E) (R' : Set E),
    (∀ θ ∈ Icc (0 : ℝ) 1, (1 - θ) • (midpoint ℝ a b - a) + θ • (c - a) ≠ 0) →
    (∀ θ ∈ Icc (0 : ℝ) 1, (1 - θ) • (midpoint ℝ b a - b) + θ • (c - b) ≠ 0) →
    (∀ t : ℝ, 0 < t → t ≤ 1 → a + t • wa ∉ convexHull ℝ {a, b, c}) →
    (∀ t : ℝ, 0 < t → t ≤ 1 → b + t • wb ∉ convexHull ℝ {a, b, c}) →
    IsCompact R' → Disjoint R' (convexHull ℝ {a, b, c}) →
    ∃ (K : Set E) (H : unitInterval → E ≃ₜ E),
      (∀ t : ℝ, 0 < t → a + t • wa ∉ K) ∧ (∀ t : ℝ, 0 < t → b + t • wb ∉ K) ∧ Disjoint R' K ∧
      (Continuous fun p : unitInterval × E => H p.1 p.2) ∧
      (Continuous fun p : unitInterval × E => (H p.1).symm p.2) ∧ (∀ x, H 0 x = x) ∧
      (∀ x, x ∉ interior K → H 1 x = x) ∧
      (∀ u : ℝ, 0 ≤ u → u ≤ 1 / 2 → H 1 ((1 - u) • a + u • b) = (1 - 2 * u) • a + (2 * u) • c) ∧
      (∀ u : ℝ, 1 / 2 ≤ u → u ≤ 1 →
        H 1 ((1 - u) • a + u • b) = (2 - 2 * u) • c + (2 * u - 1) • b) ∧ Q H

/-- **A Δ-move is realized by any push across its triangle.** -/
theorem exists_ambientIsotopy_of_delta (Q : (unitInterval → E ≃ₜ E) → Prop)
    (L L' : PolygonalLink ℝ E) (e : Fin L.k ≃ Fin L'.k)
    (m : Fin L.k) (c : E) (hother : ∀ i, i ≠ m → L'.comp (e i) = L.comp i)
    (hm : L'.comp (e m) = (L.comp m).subdivideLast c)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0))
    (prov : DeltaPushProvider Q ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) c) :
    ∃ I : AmbientIsotopy L L', Q I.H := by
  set P := L.comp m with hPdef
  set a := P.v (Fin.last P.n) with ha_def
  set b := P.v 0 with hb_def
  have hP : P.IsSimple := L.simple m
  have hQ : (P.subdivideLast c).IsSimple := hm ▸ L'.simple (e m)
  obtain ⟨hca, hcb, hseg⟩ := P.subdivideLast_facts c hQ
  have hab : a ≠ b := fun h => P.last_ne_zero (hP.1 h)
  have hK : ∀ x ∈ P.carrier, x ∈ convexHull ℝ {a, b, c} → x ∈ P.edge (Fin.last P.n) := by
    intro x hx hxT
    rw [P.edge_last, ← htri]
    exact ⟨hxT, L.comp_carrier_subset m hx⟩
  obtain ⟨ia, hia⟩ := P.exists_prev_last
  -- everything of the link that misses the closing edge
  set R' : Set E := ⋃ (j : Fin L.k) (i : Fin ((L.comp j).n + 1))
      (_ : Disjoint ((L.comp j).edge i) (segment ℝ a b)), (L.comp j).edge i with hR'_def
  have hR' : IsCompact R' :=
    isCompact_iUnion fun _ => isCompact_iUnion fun _ => isCompact_iUnion fun _ =>
      isCompact_segment' _ _
  have hdisj : Disjoint R' (convexHull ℝ {a, b, c}) := by
    simp only [hR'_def, Set.disjoint_iUnion_left]
    intro j i hd
    rw [Set.disjoint_left]
    intro x hx hxT
    have hxs : x ∈ segment ℝ a b := by
      rw [← htri]
      exact ⟨hxT, L.comp_carrier_subset j ((L.comp j).edge_subset_carrier i hx)⟩
    exact Set.disjoint_left.mp hd hx hxs
  have hsb : segment ℝ b c ∩ segment ℝ c a ⊆ {c} := by
    rw [segment_symm ℝ b c, segment_symm ℝ c a, inter_comm]; exact hseg
  obtain ⟨K, H, hA, hB, hR, hHc, hHcs, hH0, hfix, hleft, hright, hQ⟩ := prov _ _ R'
    (apex_seg_ne_zero hab hca.symm hseg) (apex_seg_ne_zero hab.symm hcb.symm hsb)
    (fun t ht0 ht1 => P.apex_ray_not_mem hP hK hia ht0 ht1)
    (fun t ht0 ht1 => P.base_ray_not_mem hP hK ht0 ht1) hR' hdisj
  have haI : a ∉ interior K := not_mem_interior_of_ray hA
  have hbI : b ∉ interior K := not_mem_interior_of_ray hB
  have hR'I : ∀ x ∈ R', x ∉ interior K := fun x hx hxI =>
    Set.disjoint_left.mp hR hx (interior_subset hxI)
  -- points of the other components are fixed
  have hfixOther : ∀ j, j ≠ m → ∀ x ∈ (L.comp j).carrier, x ∉ interior K := by
    intro j hj x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hx
    apply hR'I
    simp only [hR'_def, Set.mem_iUnion]
    refine ⟨j, i, ?_, hi⟩
    refine (L.disjoint hj).mono ((L.comp j).edge_subset_carrier i) ?_
    rw [← P.edge_last]
    exact P.edge_subset_carrier _
  -- points of the other edges of `comp m` are fixed
  have hfixM : ∀ i : Fin (P.n + 1), i ≠ Fin.last P.n → ∀ x ∈ P.edge i,
      x ∉ interior K := by
    intro i hi x hx
    by_cases hd : Disjoint (P.edge i) (segment ℝ a b)
    · apply hR'I
      simp only [hR'_def, Set.mem_iUnion]
      exact ⟨m, i, hd, hx⟩
    · rw [Set.not_disjoint_iff_nonempty_inter, ← P.edge_last] at hd
      rcases P.eq_of_meets_last hP hi hd with h | h
      · have hi' : i = ia := (finRotate (P.n + 1)).injective (h.trans hia.symm)
        subst hi'
        rw [Polygon.edge, hia] at hx
        obtain ⟨p, q, hp, hq, hpq, rfl⟩ := hx
        have hx' : p • P.v i + q • a = a + p • (P.v i - a) := by
          rw [show q = 1 - p by linarith]; module
        rw [hx']
        rcases hp.lt_or_eq with hp | hp
        · exact fun h' => hA p hp (interior_subset h')
        · rw [← hp, zero_smul, add_zero]; exact haI
      · subst h
        obtain ⟨p, q, hp, hq, hpq, rfl⟩ := hx
        have hx' : p • b + q • P.v (P.next 0) = b + q • (P.v (P.next 0) - b) := by
          rw [show p = 1 - q by linarith]; module
        rw [hx']
        rcases hq.lt_or_eq with hq | hq
        · exact fun h' => hB q hq (interior_subset h')
        · rw [← hq, zero_smul, add_zero]; exact hbI
  -- the component `m`
  have hQn : ((P.subdivideLast c).n : ℝ) + 1 = P.n + 2 := by
    simp only [Polygon.subdivideLast]; push_cast; ring
  have hN : (0 : ℝ) < P.n + 1 := by positivity
  have hfinm : ∀ t, H 1 (P.param t) =
      (P.subdivideLast c).param (t + (deltaPsi P.n (Int.fract t) - Int.fract t)) := by
    intro t
    have e1 : t + (deltaPsi P.n (Int.fract t) - Int.fract t) =
        deltaPsi P.n (Int.fract t) + ((⌊t⌋ : ℤ) : ℝ) := by
      have := Int.self_sub_fract t; linarith
    rw [e1, Polygon.param_add_int, show P.param t = P.pathRaw (Int.fract t) from rfl]
    obtain ⟨i, u, hu0, hu1, hs⟩ := P.exists_piece (Int.fract_nonneg t) (Int.fract_lt_one t)
    rw [hs, P.pathRaw_piece i hu0 hu1.le]
    induction i using Fin.lastCases with
    | last =>
      rw [P.next_last, Fin.val_last, deltaPsi_high _ hu0]
      rcases le_total u (1 / 2) with hu | hu
      · rw [hleft u hu0 hu]
        have hx : ((P.n : ℝ) + 2 * u) / (P.n + 2) =
            ((((Fin.last P.n).castSucc : Fin ((P.subdivideLast c).n + 1)) : ℕ) + 2 * u) /
              ((P.subdivideLast c).n + 1) := by
          rw [hQn]; simp
        have hlt : ((P.n : ℝ) + 2 * u) / (P.n + 2) < 1 := by
          rw [div_lt_one (by positivity)]; linarith
        rw [hx] at hlt ⊢
        rw [(P.subdivideLast c).param_piece_unit _ (by linarith) (by linarith) hlt,
          Polygon.subdivideLast_v_castSucc, Polygon.subdivideLast_next_castSucc_last,
          Polygon.subdivideLast_v_last]
      · rw [hright u hu hu1.le]
        have hx : ((P.n : ℝ) + 2 * u) / (P.n + 2) =
            (((Fin.last (P.n + 1) : Fin ((P.subdivideLast c).n + 1)) : ℕ) + (2 * u - 1)) /
              ((P.subdivideLast c).n + 1) := by
          rw [hQn]; simp
        have hlt : ((P.n : ℝ) + 2 * u) / (P.n + 2) < 1 := by
          rw [div_lt_one (by positivity)]; linarith
        rw [hx] at hlt ⊢
        have h0 : (0 : Fin (P.n + 1 + 1)) = (0 : Fin (P.n + 1)).castSucc := rfl
        rw [(P.subdivideLast c).param_piece_unit _ (by linarith) (by linarith) hlt,
          Polygon.subdivideLast_v_last, Polygon.subdivideLast_next_last, h0,
          Polygon.subdivideLast_v_castSucc]
        module
    | cast k =>
      have hk : (k : ℝ) + 1 ≤ P.n := by exact_mod_cast k.isLt
      have hmem : (1 - u) • P.v k.castSucc + u • P.v (P.next k.castSucc) ∈ P.edge k.castSucc :=
        ⟨1 - u, u, by linarith, hu0, by ring, rfl⟩
      rw [hfix _ (hfixM _ (Fin.castSucc_lt_last k).ne _ hmem),
        Fin.coe_castSucc, deltaPsi_low _ (by linarith)]
      have hx : ((k : ℝ) + u) / (P.n + 2) =
          (((k.castSucc.castSucc : Fin ((P.subdivideLast c).n + 1)) : ℕ) + u) /
            ((P.subdivideLast c).n + 1) := by
        rw [hQn]; simp
      have hlt : ((k : ℝ) + u) / (P.n + 2) < 1 := by
        rw [div_lt_one (by positivity)]; linarith
      rw [hx] at hlt ⊢
      rw [(P.subdivideLast c).param_piece_unit _ hu0 hu1.le hlt, Polygon.subdivideLast_v_castSucc,
        Polygon.subdivideLast_next_castSucc _ _ (Fin.castSucc_lt_last k).ne,
        Polygon.subdivideLast_v_castSucc]
  refine ⟨{ H := H
            continuous := hHc
            continuous_symm := hHcs
            start := hH0
            e := e
            finish := fun i => ?_ }, hQ⟩
  by_cases him : i = m
  · subst him
    exact ⟨_, deltaPsi_reparam P.n, fun t => by rw [hm]; exact hfinm t⟩
  · refine ⟨id, OrientedReparam.id, fun t => ?_⟩
    rw [hother i him]
    exact hfix _
      (hfixOther i him _ (by rw [← Polygon.range_param]; exact ⟨t, rfl⟩))

/-- **The ball-hull push is a provider** (no extra property). -/
theorem deltaPushProvider_ball (a b c : E) : DeltaPushProvider (fun _ => True) a b c := by
  intro wa wb R' hsa hsb hta htb hR' hdisj
  obtain ⟨ρ, hρ, hA, hB, hR⟩ := exists_deltaBody hsa hsb hta htb hR' hdisj
  have haI : a ∉ interior (deltaBody a b c ρ) := not_mem_interior_of_ray hA
  have hbI : b ∉ interior (deltaBody a b c ρ) := not_mem_interior_of_ray hB
  exact ⟨deltaBody a b c ρ, deltaIso a b c hρ, hA, hB, hR, continuous_deltaIso hρ,
    continuous_deltaIso_symm hρ, deltaIso_zero hρ, fun x hx => deltaIso_of_not_mem hρ 1 hx,
    fun u hu0 hu1 => deltaIso_one_left hρ haI hu0 hu1,
    fun u hu0 hu1 => deltaIso_one_right hρ hbI hu0 hu1, trivial⟩
end QOU.MathlibExt.PL

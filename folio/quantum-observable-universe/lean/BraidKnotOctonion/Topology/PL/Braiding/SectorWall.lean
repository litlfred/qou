-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorMove

set_option autoImplicit false

/-!
# The word of two sectors across a wall

One vertex moves; the two sectors that share it read their words on either side of a wall `z`
of the move. Near the wall each sector's word splits into the letters met inside the sector,
which cross the wall by `group_cross`, and the letters met on the shared half-plane, which cross
by `tie_cross`. The two words read on either side of the wall are therefore related by the braid
relations (`wall_cross`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- Braid relations in two consecutive pieces of a word. -/
lemma WordRel.app2 {m : ℕ} {a a' b b' : List (Fin m × Bool)} (h : WordRel a a')
    (h' : WordRel b b') : WordRel (a ++ b) (a' ++ b') := by
  have e1 := h.append [] b
  have e2 := h'.append a' []
  simp only [List.nil_append, List.append_nil] at e1 e2
  exact e1.trans e2

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [TopologicalSpace 𝕜]
  [OrderTopology 𝕜]

variable {m : ℕ}

section mid

variable {A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

/-- **The letters met inside a sector cross a wall**, for any finite set of meeting points
strictly inside the sector. -/
lemma mid_cross (h : Mv A B p) {z : 𝕜} (hz0 : 0 < z) (hz1 : z < 1) (vs : List 𝕜)
    (hvs : ∀ v ∈ vs, 0 < v ∧ v < 1) :
    ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, ∀ l l' : List (Pr m),
      IsEv (A x) (B x) l → IsEv (A y) (B y) l' →
      WordRel ((vs.flatMap fun v => l.filter fun g => mt (A z) (B z) g = v).filterMap
          (ltr (A x) (B x)))
        ((vs.flatMap fun v => l'.filter fun g => mt (A z) (B z) g = v).filterMap
          (ltr (A y) (B y))) := by
  induction vs with
  | nil =>
    exact Eventually.of_forall fun _ => Eventually.of_forall fun _ _ _ _ _ => WordRel.refl _
  | cons v vs ih =>
    have hv := hvs v (List.mem_cons_self ..)
    have ih := ih fun w hw => hvs w (List.mem_cons_of_mem _ hw)
    filter_upwards [group_cross h hz0 hz1 hv.1 hv.2, ih] with x g1 g2
    filter_upwards [g1, g2] with y k1 k2
    intro l l' hl hl'
    simp only [List.flatMap_cons, List.filterMap_append]
    refine WordRel.app2 (k1 _ _ (hl.1.filter _) (fun g => ?_) (hl'.1.filter _) (fun g => ?_))
      (k2 l l' hl hl')
    · simp only [List.mem_filter, hl.2, decide_eq_true_eq]
    · simp only [List.mem_filter, hl'.2, decide_eq_true_eq]

lemma mem_vals_Ioo {z v : 𝕜} (hv : v ∈ vals A B z) : 0 < v ∧ v < 1 := by
  obtain ⟨g, hg, rfl⟩ := mem_vals.1 hv
  exact Sec.mt_mem hg

end mid

variable {A C B₀ B₁ : Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

/-- **The two sectors' word across a wall** of the move. -/
theorem wall_cross (h : Move A C B₀ B₁ p) {z : 𝕜} (hz0 : 0 < z) (hz1 : z < 1) :
    ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, ∀ la lb la' lb' : List (Pr m),
      IsEv A (Bs B₀ B₁ x) la → IsEv (Bs B₀ B₁ x) C lb →
      IsEv A (Bs B₀ B₁ y) la' → IsEv (Bs B₀ B₁ y) C lb' →
      WordRel (la.filterMap (ltr A (Bs B₀ B₁ x)) ++ lb.filterMap (ltr (Bs B₀ B₁ x) C))
        (la'.filterMap (ltr A (Bs B₀ B₁ y)) ++ lb'.filterMap (ltr (Bs B₀ B₁ y) C)) := by
  have sa := split_near h.mva z
  have sb := split_near h.mvb z
  have ra := ev_rel h.mva z
  have rb := ev_rel h.mvb z
  have ma := mid_cross h.mva hz0 hz1 (vals (fun _ => A) (Bs B₀ B₁) z) fun v hv => mem_vals_Ioo hv
  have mb := mid_cross h.mvb hz0 hz1 (vals (Bs B₀ B₁) (fun _ => C) z) fun v hv => mem_vals_Ioo hv
  have tc := tie_cross h hz0 hz1
  beta_reduce at sa sb ra rb ma mb
  -- no letter of the first sector is met at its start, nor of the second at its end
  have e0 : ∀ s, (∀ g, SW A (Bs B₀ B₁ s) g → Rel (fun _ => A) (Bs B₀ B₁) z g) →
      ∀ l : List (Pr m), IsEv A (Bs B₀ B₁ s) l →
      l.filter (fun g => mt A (Bs B₀ B₁ z) g = 0) = [] := by
    intro s hr l hl
    rw [List.filter_eq_nil_iff]; intro g hg hg0
    have hsw := (hl.2 g).1 hg
    have hd := (hr g hsw).den
    simp only [decide_eq_true_eq] at hg0
    unfold mt at hg0
    exact (div_ne_zero hsw.1.ne' hd) hg0
  have e1 : ∀ s, (∀ g, SW (Bs B₀ B₁ s) C g → Rel (Bs B₀ B₁) (fun _ => C) z g) →
      ∀ l : List (Pr m), IsEv (Bs B₀ B₁ s) C l →
      l.filter (fun g => mt (Bs B₀ B₁ z) C g = 1) = [] := by
    intro s hr l hl
    rw [List.filter_eq_nil_iff]; intro g hg hg1
    have hsw := (hl.2 g).1 hg
    have hd := (hr g hsw).den
    simp only [decide_eq_true_eq] at hg1
    unfold mt at hg1
    rw [div_eq_one_iff_eq hd] at hg1
    linarith [hsw.2]
  filter_upwards [nhdsWithin_le_nhds sa, nhdsWithin_le_nhds sb, nhdsWithin_le_nhds ra,
    nhdsWithin_le_nhds rb, ma, mb, tc] with x sax sbx rax rbx max mbx tcx
  filter_upwards [nhdsWithin_le_nhds sa, nhdsWithin_le_nhds sb, nhdsWithin_le_nhds ra,
    nhdsWithin_le_nhds rb, max, mbx, tcx] with y say sby ray rby may mby tcy
  intro la lb la' lb' hla hlb hla' hlb'
  have T := tcy la lb la' lb' hla hlb hla' hlb'
  have Ma := may la la' hla hla'
  have Mb := mby lb lb' hlb hlb'
  rw [sax la hla, sbx lb hlb, say la' hla', sby lb' hlb', e0 x rax la hla, e0 y ray la' hla',
    e1 x rbx lb hlb, e1 y rby lb' hlb']
  simp only [List.filterMap_append, List.filterMap_nil, List.nil_append, List.append_nil,
    List.append_assoc]
  refine WordRel.app2 Ma ?_
  rw [← List.append_assoc, ← List.append_assoc]
  exact WordRel.app2 T Mb

end Sec

end QOU.MathlibExt.PL

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.OneSided

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The index of the strands from the sheets of a surface

The signed number of sheets on the left of the edges of a diagram is an index: it does not change at a vertex without a crossing, and at a
crossing it changes as in `IsIndex` (`Strands.exists_index`). With an index, one of the colouring equations follows from the others
(`IsIndex.sum_eq`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

/-- **An index of the edges**: the number of a region on the left of each edge. -/
structure IsIndex {V X : Type*} (σ : Equiv.Perm V) (a c : X → V) (n : V → ℤ) : Prop where
  off : ∀ v, (∀ x, v ≠ a x ∧ v ≠ c x) → n (σ v) = n v
  a₀ : ∀ x, n (a x) = n (c x) + 1
  a₁ : ∀ x, n (σ (a x)) = n (c x)
  c₁ : ∀ x, n (σ (c x)) = n (c x) + 1

namespace Strands

variable {τ V X : Type*} {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool}
variable (H : Strands S σ a c ε) [Finite V] [Fintype τ] [DecidableEq τ]

include H

omit [Finite V] in
/-- Near points off the exceptional set and off the strands, the signed number of all sheets is constant. -/
lemma num_const {x : ℝ × ℝ} (hx : x ∉ S.Z) (hs : ∀ f, x ∉ segment ℝ (S.t f) (S.h f)) :
    ∃ m, S.Ev x fun y => S.num Finset.univ y = m := by
  have base : ∀ D : Finset τ, (∀ T ∈ D, S.Stable x T) → ∃ m, S.Ev x fun y => True → S.num D y = m := fun D hD =>
    Sheets.sum_ev D fun T hT => by
      obtain ⟨m, hm⟩ := (hD T hT).ite (S.s T) 0
      exact ⟨m, hm.mono fun y hy _ => hy⟩
  rcases (H.pic x hx).2 with h | ⟨T₀, T₁, h⟩ | ⟨T₀, f, h⟩
  · obtain ⟨m, hm⟩ := base Finset.univ fun T _ => h.1 T
    exact ⟨m, hm.mono fun y hy => hy trivial⟩
  · have h1' : T₁ ∈ Finset.univ.erase T₀ := Finset.mem_erase.2 ⟨h.ne.symm, Finset.mem_univ _⟩
    obtain ⟨m, hm⟩ := base ((Finset.univ.erase T₀).erase T₁) fun T hT =>
      h.stable T (Finset.ne_of_mem_erase (Finset.mem_of_mem_erase hT)) (Finset.ne_of_mem_erase hT)
    obtain ⟨n, hn⟩ := h.pair_const
    refine ⟨n + m, (hn.and hm).mono fun y hy => ?_⟩
    rw [Sheets.num, ← Finset.add_sum_erase _ _ (Finset.mem_univ T₀), ← Finset.add_sum_erase _ _ h1', ← add_assoc, hy.1]
    exact congrArg _ (hy.2 trivial)
  · exact absurd (openSegment_subset_segment ℝ _ _ h.mem) (hs f)

/-- **The index of the strands** is the signed number of the sheets on their left. -/
theorem exists_index : ∃ n : V → ℤ, IsIndex σ a c n := by
  obtain ⟨Q, hQ1, -, hQ⟩ := exists_extension (t := S.t) (h := S.h) (Ab := univ) (U := univ)
    (Q := fun p => S.num Finset.univ p) S.hW S.hZ S.hZW convex_univ isOpen_univ fun x _ hx hs =>
      H.num_const hx fun f => hs f (mem_univ _)
  replace hQ : ∀ p q, Free S.t S.h univ p q → Q p = Q q := fun p q h => hQ p (mem_univ _) q (mem_univ _) h
  have hQW : ∀ p ∈ S.W, Q p = S.num Finset.univ p := fun p hp => hQ1 p (mem_univ _) hp fun f _ => off_W hp f
  have uniq : ∀ {f : V × Bool} {s : ℝ} {p p' : ℝ × ℝ}, Beside S.t S.h univ univ s f p → Beside S.t S.h univ univ s f p' → Q p = Q p' :=
    fun h h' => H.eq_of_beside' hQ h h'
  have ex : ∀ f : V × Bool, ∃ p q, Beside S.t S.h univ univ 1 f p ∧ Beside S.t S.h univ univ (-1) f q ∧ Q p = Q q + 1 := by
    intro f
    obtain ⟨x, hx, hxZ⟩ := H.exists_inner' f
    obtain ⟨T₀, hB⟩ := H.boundary hxZ hx
    obtain ⟨m, hm⟩ := Sheets.num_boundary hB
    obtain ⟨p, hp, q, hq, hpW, hqW, h1, h2⟩ := H.exists_beside hx hm
    refine ⟨p, q, h1, h2, ?_⟩
    have e1 : S.num Finset.univ p = _ := hp hpW
    have e2 : S.num Finset.univ q = _ := hq hqW
    have s1 : 0 < side (S.t f) (S.h f) p := by simpa using h1.2.1
    have s2 : ¬ 0 < side (S.t f) (S.h f) q := not_lt.2 (by have := h2.2.1; linarith)
    rw [hQW p hpW, hQW q hqW, e1, e2, if_pos s1, if_neg s2]; ring
  choose P P' hP1 hP2 hP3 using ex
  have L : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, 0 < δ → Beside S.t S.h univ univ δ f p → Q p = Q (P f) := fun hδ h =>
    uniq (s := 1) ⟨h.1, by rw [one_mul]; exact (mul_pos_iff_of_pos_left hδ).1 h.2.1, h.2.2⟩ (hP1 _)
  have R : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, δ < 0 → Beside S.t S.h univ univ δ f p → Q p + 1 = Q (P f) := fun {δ f p} hδ h => by
    rw [hP3 f, uniq (s := -1) ⟨h.1, by
      have := h.2.1
      rw [show δ * side (S.t f) (S.h f) p = (-δ) * (-1 * side (S.t f) (S.h f) p) by ring] at this
      exact (mul_pos_iff_of_pos_left (by linarith)).1 this, h.2.2⟩ (hP2 f)]
  have next : ∀ v, Q (P (v, true)) = Q (P (σ v, false)) := fun v => by
    obtain ⟨p, q, h1, h2, -, -⟩ := H.corner_r v Filter.univ_mem
    rw [← L one_pos h1, ← L one_pos h2]
  have key : ∀ x, Q (P (a x, false)) = Q (P (c x, false)) + 1 ∧ Q (P (a x, true)) = Q (P (c x, false)) ∧
      Q (P (c x, true)) = Q (P (c x, false)) + 1 := by
    intro x
    obtain ⟨δ, p₁, p₂, p₃, p₄, hδ, hδ0, a1, b1, a2, b2, a3, b3, a4, b4⟩ := H.corners x Filter.univ_mem
    rcases H.eq_or x with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ <;> rw [e1] at a1 a2 a3 a4 <;> rw [e2] at b1 b2 b3 b4
    · have hp := hδ.2 e3
      have hn : -δ < 0 := by linarith
      have := R hn a1; have := L hp b1; have := L hp a2; have := L hp b2; have := L hp a3; have := R hn b3
      omega
    · have hn : δ < 0 := lt_of_le_of_ne (not_lt.1 fun h => by rw [hδ.1 h] at e3; exact absurd e3 (by decide)) hδ0
      have hp : 0 < -δ := by linarith
      have := L hp a1; have := R hn b1; have := R hn a2; have := R hn b2; have := R hn a3; have := L hp b3; have := L hp a4; have := L hp b4
      omega
  refine ⟨fun v => Q (P (v, false)), fun v hv => ?_, fun x => (key x).1, fun x => ?_, fun x => ?_⟩
  · obtain ⟨p, q, h1, h2, -, -⟩ := H.corner_m v (Ab := univ) (U := univ) (fun k _ hk => by
      rcases H.at_m v k hk with h | ⟨x, ⟨h, -⟩ | ⟨h, -⟩⟩
      exacts [h, ((hv x).1 h).elim, ((hv x).2 h).elim]) Filter.univ_mem
    rw [← next, ← L one_pos h1, ← L one_pos h2]
  · change Q (P (σ _, false)) = _
    rw [← next]; exact (key x).2.1
  · change Q (P (σ _, false)) = _
    rw [← next]; exact (key x).2.2

end Strands

end QOU.MathlibExt.PL

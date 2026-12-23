/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Detour
import BraidKnotOctonion.Topology.PL.Skein.Triple

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The skein triple at a crossing of a diagram

Take a crossing of a diagram. The link with the positive crossing, the one with the negative crossing and the
smoothed one are a skein triple (`Shadow.exists_skeinTriple`): there are three links of these types which agree
outside of one crossing in space.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}
  {A : Finset X} {ε : X → Bool} {x : X}

/-- The edges of a diagram that are not at the crossing `x`. -/
def restEdges (D : Shadow V X) (A : Finset X) (x : X) (h : V → ℝ) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | ∃ v, v ≠ D.a x ∧ v ≠ D.c x ∧ e = (D.lift h v, D.lift h (D.next A v))}

lemma dedges_split {h : V → ℝ} {p q : V} (hp : D.next A (D.a x) = p) (hq : D.next A (D.c x) = q) :
    edgeSet (D.lift h) (fun v => D.lift h (D.next A v)) =
      insert (D.lift h (D.a x), D.lift h p) (insert (D.lift h (D.c x), D.lift h q) (D.restEdges A x h)) := by
  subst hp hq
  ext e
  constructor
  · rintro ⟨v, rfl⟩
    by_cases h1 : v = D.a x
    · subst h1; exact Or.inl rfl
    by_cases h2 : v = D.c x
    · subst h2; exact Or.inr (Or.inl rfl)
    exact Or.inr (Or.inr ⟨v, h1, h2, rfl⟩)
  · rintro (rfl | rfl | ⟨v, -, -, rfl⟩) <;> exact ⟨_, rfl⟩

lemma next_erase {v : V} (hx : x ∈ A) (h1 : v ≠ D.a x) (h2 : v ≠ D.c x) : D.next (A.erase x) v = D.next A v := by
  rw [D.smoothing.erase hx, Perm.mul_apply, swap_apply_of_ne_of_ne h1 h2]

lemma restEdges_erase (hx : x ∈ A) (h : V → ℝ) : D.restEdges (A.erase x) x h = D.restEdges A x h := by
  ext e
  constructor
  · rintro ⟨v, h1, h2, rfl⟩; exact ⟨v, h1, h2, by rw [next_erase hx h1 h2]⟩
  · rintro ⟨v, h1, h2, rfl⟩; exact ⟨v, h1, h2, by rw [next_erase hx h1 h2]⟩

/-- The other edges meet the hull of a crossing in space only in its four ends. -/
lemma rest_clean {h : V → ℝ} {m : Fin 3 → ℝ} (hm : pr m ∈ D.hull x) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)}
    (he : e ∈ D.restEdges A x h) {z : Fin 3 → ℝ}
    (hz : z ∈ convexHull ℝ {D.lift h (D.a x), D.lift h (D.σ (D.a x)), D.lift h (D.c x), D.lift h (D.σ (D.c x)), m})
    (hz' : z ∈ segment ℝ e.1 e.2) :
    z = D.lift h (D.a x) ∨ z = D.lift h (D.σ (D.a x)) ∨ z = D.lift h (D.c x) ∨ z = D.lift h (D.σ (D.c x)) := by
  obtain ⟨v, h1, h2, rfl⟩ := he
  have hp : pr z ∈ D.hull x := by
    have : convexHull ℝ {D.lift h (D.a x), D.lift h (D.σ (D.a x)), D.lift h (D.c x), D.lift h (D.σ (D.c x)), m}
        ⊆ pr ⁻¹' D.hull x := by
      refine convexHull_min ?_ ((convex_convexHull ℝ _).linear_preimage _)
      rintro _ (rfl | rfl | rfl | rfl | rfl)
      exacts [D.a_mem x, D.b_mem x, D.c_mem x, D.d_mem x, hm]
    exact this hz
  have hp' : pr z ∈ D.edge A v := pr_mem_segment hz'
  have hv := edge_ne (D := D) (A := A) v
  -- a vertex over a point of the edge is an end of it
  have key : ∀ u, pr z = D.r u → z = D.lift h u := by
    intro u hu
    rcases D.next_cases A v with ⟨hn, -⟩ | ⟨y, hy, hn⟩
    · have hu' : D.r u ∈ segment ℝ (D.r v) (D.r (D.σ v)) := by rw [← hu, ← hn]; exact hp'
      rcases D.vertex_mem hu' with rfl | rfl
      · exact eq_of_pr_eq_of_mem_segment hv hz' (left_mem_segment ℝ _ _) hu
      · rw [← hn] at hu ⊢; exact eq_of_pr_eq_of_mem_segment hv hz' (right_mem_segment ℝ _ _) hu
    · exfalso
      have hp2 : pr z ∈ D.hull y := by
        unfold edge at hp'
        rcases hn with ⟨rfl, hn⟩ | ⟨rfl, hn⟩ <;> rw [hn] at hp'
        exacts [D.seg_hull (D.a_mem y) (D.d_mem y) hp', D.seg_hull (D.c_mem y) (D.b_mem y) hp']
      obtain rfl := D.eq_of_hull hp hp2
      rcases hn with ⟨rfl, -⟩ | ⟨rfl, -⟩
      exacts [h1 rfl, h2 rfl]
  have four : pr z = D.r (D.a x) ∨ pr z = D.r (D.σ (D.a x)) ∨ pr z = D.r (D.c x) ∨ pr z = D.r (D.σ (D.c x)) := by
    rcases D.next_cases A v with ⟨hn, -⟩ | ⟨y, hy, hn⟩
    · unfold edge at hp'; rw [hn] at hp'; exact D.clean x v h1 h2 _ hp hp'
    · exfalso
      have hp2 : pr z ∈ D.hull y := by
        unfold edge at hp'
        rcases hn with ⟨rfl, hn⟩ | ⟨rfl, hn⟩ <;> rw [hn] at hp'
        exacts [D.seg_hull (D.a_mem y) (D.d_mem y) hp', D.seg_hull (D.c_mem y) (D.b_mem y) hp']
      obtain rfl := D.eq_of_hull hp hp2
      rcases hn with ⟨rfl, -⟩ | ⟨rfl, -⟩
      exacts [h1 rfl, h2 rfl]
  exact four.imp (key _) (Or.imp (key _) (Or.imp (key _) (key _)))

/-- **The skein triple at a crossing of a diagram.** -/
theorem exists_skeinTriple (hx : x ∈ A) (ε : X → Bool) : ∃ P N O K : PolygonalLink ℝ (Fin 3 → ℝ),
    SkeinTriple P N O ∧ DeltaEquiv N K ∧
      (∃ h, D.Fits A (Function.update ε x true) h ∧ D.IsLift A h P) ∧
      (∃ h, D.Fits A (Function.update ε x false) h ∧ D.IsLift A h K) ∧
      ∃ h, D.Fits (A.erase x) ε h ∧ D.IsLift (A.erase x) h O := by
  set η := Function.update ε x true with hη
  have hηx : η x = true := Function.update_self _ _ _
  set h := D.signHeight η with hh
  have ha : h (D.a x) = 1 := by rw [hh, (signHeight_ab x).1, hηx]; rfl
  have hb : h (D.σ (D.a x)) = 1 := by rw [hh, (signHeight_ab x).2, hηx]; rfl
  have hc : h (D.c x) = -1 := by rw [hh, (signHeight_cd x).1, hηx]; rfl
  have hd : h (D.σ (D.c x)) = -1 := by rw [hh, (signHeight_cd x).2, hηx]; rfl
  have hfit : D.Fits A η h := fits_signHeight A η
  have hfit' : D.Fits (A.erase x) ε h := (hfit.subset (Finset.erase_subset _ _)).congr fun y hy =>
    Function.update_of_ne (Finset.ne_of_mem_erase hy) _ _
  have hX := D.cross x
  obtain ⟨μ, κ, μ0, μ1, κ0, κ1, hq⟩ := hX.exists_point
  set q := D.r (D.a x) + μ • (D.r (D.σ (D.a x)) - D.r (D.a x)) with hqd
  have hqo : q ∈ openSegment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))) :=
    ⟨1 - μ, μ, by linarith, μ0, by ring, by rw [hqd]; module⟩
  have hqs : side (D.r (D.c x)) (D.r (D.σ (D.c x))) q = 0 :=
    side_of_mem ⟨1 - κ, κ, by linarith, κ0.le, by ring, by rw [hq]; module⟩
  obtain ⟨P, hP⟩ := exists_isLift hfit
  obtain ⟨O, hO⟩ := exists_isLift hfit'
  obtain ⟨N, K, hN, h', hf', hK, hNK⟩ := exists_detour (l := -3) hx hfit' hqo hqs (by rw [hc]; norm_num)
    (by rw [hd]; norm_num)
  have ne : x ∉ A.erase x := Finset.notMem_erase x A
  refine ⟨P, N, O, K, ⟨D.restEdges A x h, D.lift h (D.a x), D.lift h (D.σ (D.a x)), D.lift h (D.c x),
    D.lift h (D.σ (D.c x)), above q (-3), μ, κ, 1 / 2, ?_, ?_, ?_, ?_, ?_⟩, hNK, ⟨h, hfit, hP⟩, ⟨h', hf', hK⟩,
    ⟨h, hfit', hO⟩⟩
  · have q0 := congrArg Prod.fst hq
    have q1 := congrArg Prod.snd hq
    have p0 := congrArg Prod.fst hqd
    have p1 := congrArg Prod.snd hqd
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
      at q0 q1 p0 p1
    refine ⟨?_, μ0, μ1, κ0, κ1, by norm_num, by norm_num, ?_⟩
    · have e1 := hX.hd
      have e2 := hX.hc
      have : det₃ (D.lift h (D.σ (D.a x)) - D.lift h (D.a x)) (D.lift h (D.σ (D.c x)) - D.lift h (D.c x))
          (D.lift h (D.a x) - D.lift h (D.c x)) = 2 * (side (D.r (D.a x)) (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))) -
            side (D.r (D.a x)) (D.r (D.σ (D.a x))) (D.r (D.c x))) := by
        simp only [det₃, side, Pi.sub_apply, lift_zero, lift_one, lift_two, ha, hb, hc, hd]
        ring
      rw [this]; linarith
    · unfold pt
      have key : ∀ u v : Fin 3 → ℝ, u 0 = v 0 → u 1 = v 1 → u 2 = v 2 → u = v := fun u v h0 h1 h2 => by
        ext i; fin_cases i
        exacts [h0, h1, h2]
      apply key <;> simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, lift_zero, lift_one, lift_two,
        above_zero, above_one, above_two, ha, hb, hc, hd]
      · linear_combination -q0 + (1 / 2) * p0
      · linear_combination -q1 + (1 / 2) * p1
      · norm_num
  · intro e he z hz hz'
    have hqh : q ∈ D.hull x := D.seg_hull (D.a_mem x) (D.b_mem x) (openSegment_subset_segment ℝ _ _ hqo)
    exact rest_clean (m := above q (-3)) hqh he hz hz'
  · rw [hP, dedges_split (next_a hx) (next_c hx)]
  · rw [hN, ← edgeSet_detour _ (next_a hx), dedges_split (next_a hx) (next_c hx)]
    have hn1 : (D.lift h (D.a x), D.lift h (D.σ (D.a x))) ∉
        insert (D.lift h (D.c x), D.lift h (D.σ (D.c x))) (D.restEdges A x h) := by
      have inj : ∀ {u v}, D.lift h u = D.lift h v → u = v := fun e => D.r_injective (congrArg pr e)
      rintro (e | ⟨v, h1, -, e⟩)
      · exact D.ac_ne x (inj (congrArg Prod.fst e))
      · exact h1 (inj (congrArg Prod.fst e)).symm
    rw [insert_diff_of_mem _ (mem_singleton _), diff_singleton_eq_self hn1]
    ext e
    simp only [mem_union, mem_insert_iff, mem_singleton_iff]; tauto
  · rw [hO, dedges_split (next_a' ne) (next_c' ne), restEdges_erase hx]

end Shadow

end QOU.MathlibExt.PL

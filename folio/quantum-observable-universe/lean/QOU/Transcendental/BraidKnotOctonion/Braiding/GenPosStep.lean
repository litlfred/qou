/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLRegularProjection
import BraidKnotOctonion.Topology.PL.Braided

set_option autoImplicit false

/-!
# One more vertex in general position, nearby and off the axis

`Shape.GenPos.exists_step` (in `QOU.Transcendental.BraidKnotOctonion.PLRegularProjection`)
moves one vertex `b` of a link in `ℝ³` by a small generic slide so that the vertices in
`insert b S` are in general position for the vertical projection. Alexander's braiding argument
needs two more things of the slide:

* it is **as small as we like**, inside any ball `B(W b, ρ)`, so that the turns of the other edges
  about the vertical axis keep their signs;
* the new vertex is **off the axis** and the edges from it to the neighbours already placed have
  **non-zero turn**.

Both are avoided sets of Lebesgue measure zero (the axis lies in a hyperplane, and
`turn c w = 0` is a hyperplane when `w` is off the axis), so the proof of `exists_step` goes
through with the ball shrunk to radius `min ε ρ` and the extra null set added.

## What is a THEOREM here

* `Shape.GenPos.exists_step_near` — **one more vertex in general position, within `ρ`, off the
  axis, with non-zero turns to its placed neighbours.**

Archimedean step: T3 GenPos.exists_step_near

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MeasureTheory

namespace Shape

variable {σ : Shape} {W : σ.Slot → R3} {S : Set σ.Slot}

/-- **One more vertex in general position, nearby and off the axis.** If the vertices in `S` are
in general position and off the axis, and `b ∉ S`, then for every `ρ > 0` the vertex `b` can be
moved to a point `c` within `ρ` by a Δ-equivalence so that the vertices in `insert b S` are in
general position, `c` is off the axis, and the edges from `c` to the neighbours of `b` in `S`
have non-zero turn. -/
theorem GenPos.exists_step_near (hW : Simple ℝ W) (hG : GenPos W S)
    (hZ : ∀ t ∈ S, pr (W t) ≠ 0) {b : σ.Slot} (hb : b ∉ S) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ c ∈ Metric.ball (W b) ρ, ∃ h' : Simple ℝ (Function.update W b c),
      DeltaEquiv (link ℝ W hW) (link ℝ _ h') ∧ GenPos (Function.update W b c) (insert b S) ∧
        pr c ≠ 0 ∧ (nx b ∈ S → turn c (W (nx b)) ≠ 0) ∧ (pv b ∈ S → turn (W (pv b)) c ≠ 0) := by
  obtain ⟨ε, hε, hslide⟩ := hW.exists_slide b
  -- the bad positions for `c`
  let BA : Set R3 := ⋃ t : σ.Slot, {c | t ∈ S ∧ pr c = pr (W t)}
  let BB : Set R3 := ⋃ t : σ.Slot, ⋃ u : σ.Slot,
    {c | t ∈ S ∧ u ∈ S ∧ t ≠ u ∧ Coll (pr c) (pr (W t)) (pr (W u))}
  let BC : Set R3 := ⋃ x : σ.Slot, ⋃ e : σ.Slot, ⋃ f : σ.Slot,
    {c | (x ∈ S ∧ (x = nx b ∨ x = pv b) ∧ e ∈ S ∧ nx e ∈ S ∧ f ∈ S ∧ nx f ∈ S ∧ e ≠ f) ∧
      ∃ y ∈ pe W e, y ∈ pe W f ∧ y ∈ segment ℝ (pr c) (pr (W x))}
  let BD : Set R3 :=
    {c | c - W b ∈ Submodule.span ℝ {W (pv b) - W b, W (nx b) - W b}} ∪
      {c | c - W b ∈ Submodule.span ℝ {W (nx b) - W b, W (nx (nx b)) - W b}} ∪
      {c | c - W b ∈ Submodule.span ℝ {W (pv b) - W b, W (pv (pv b)) - W b}}
  have hBA : volume BA = 0 := by
    refine measure_iUnion_null fun t => ?_
    by_cases ht : t ∈ S
    · have hφ : (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 0) ≠ 0 := by
        intro h
        have := LinearMap.congr_fun h (Pi.single 0 1)
        simp at this
      refine measure_mono_null (fun c hc => ?_) (volume_kernel_null (W t) hφ)
      have := congrArg Prod.fst hc.2
      simp only [pr_apply] at this
      simp [this]
    · exact measure_mono_null (fun c hc => absurd hc.1 ht) measure_empty
  have hBB : volume BB = 0 := by
    refine measure_iUnion_null fun t => measure_iUnion_null fun u => ?_
    by_cases htu : t ∈ S ∧ u ∈ S ∧ t ≠ u
    · exact measure_mono_null (fun c hc => hc.2.2.2.rot)
        (volume_coll_null (hG.inj t htu.1 u htu.2.1 htu.2.2))
    · exact measure_mono_null (fun c hc => absurd ⟨hc.1, hc.2.1, hc.2.2.1⟩ htu) measure_empty
  have hBC : volume BC = 0 := by
    refine measure_iUnion_null fun x => measure_iUnion_null fun e => measure_iUnion_null fun f => ?_
    by_cases hcond : x ∈ S ∧ (x = nx b ∨ x = pv b) ∧ e ∈ S ∧ nx e ∈ S ∧ f ∈ S ∧ nx f ∈ S ∧ e ≠ f
    · obtain ⟨hx, hxb, he, hne, hf, hnf, hef⟩ := hcond
      by_cases hK : ∃ p, p ∈ pe W e ∧ p ∈ pe W f
      · obtain ⟨p, hpe, hpf⟩ := hK
        have hpx : pr (W x) ≠ p := by
          intro h
          rcases hG.incident he hne hx (h ▸ hpe) with h1 | h1 <;>
            rcases hG.incident hf hnf hx (h ▸ hpf) with h2 | h2
          · exact hef (h1.symm.trans h2)
          · rcases hxb with hxb | hxb
            · have : f = b := nx_injective (h2.symm.trans hxb)
              exact hb (this ▸ hf)
            · have : nx e = b := by rw [← h1, hxb, nx_pv]
              exact hb (this ▸ hne)
          · rcases hxb with hxb | hxb
            · have : e = b := nx_injective (h1.symm.trans hxb)
              exact hb (this ▸ he)
            · have : nx f = b := by rw [← h2, hxb, nx_pv]
              exact hb (this ▸ hnf)
          · exact hef (nx_injective (h1.symm.trans h2))
        refine measure_mono_null (fun c hc => ?_) (volume_coll_null hpx)
        obtain ⟨-, y, hye, hyf, hyc⟩ := hc
        have hyp : y = p := hG.pe_inter_unique he hne hf hnf hef hye hyf hpe hpf
        rw [hyp] at hyc
        exact (coll_of_mem_segment hyc).rot
      · refine measure_mono_null (fun c hc => ?_) measure_empty
        obtain ⟨-, y, hye, hyf, -⟩ := hc
        exact absurd ⟨y, hye, hyf⟩ hK
    · exact measure_mono_null (fun c hc => absurd hc.1 hcond) measure_empty
  have hBD : volume BD = 0 :=
    measure_union_null (measure_union_null (volume_span_null _ _ _) (volume_span_null _ _ _))
      (volume_span_null _ _ _)
  -- the new bad positions: on the axis, or making an edge of turn zero
  let BE : Set R3 := {c | pr c = 0} ∪ {c | nx b ∈ S ∧ turn c (W (nx b)) = 0} ∪
    {c | pv b ∈ S ∧ turn (W (pv b)) c = 0}
  have hφ0 : (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 0) ≠ 0 := by
    intro h
    have := LinearMap.congr_fun h (Pi.single 0 1)
    simp at this
  have hBE : volume BE = 0 := by
    refine measure_union_null (measure_union_null ?_ ?_) ?_
    · refine measure_mono_null (fun c hc => ?_) (volume_kernel_null (0 : R3) hφ0)
      have := congrArg Prod.fst (show pr c = 0 from hc)
      simp only [pr_apply, Prod.fst_zero] at this
      simp [this]
    · by_cases hn : nx b ∈ S
      · refine measure_mono_null (fun c hc => ?_)
          (volume_kernel_null (0 : R3) (lineForm_ne_zero (hZ _ hn)))
        have h2 : turn c (W (nx b)) = 0 := hc.2
        simp only [mem_setOf_eq, sub_zero, lineForm_apply, det2, pr_apply]
        unfold turn at h2
        linear_combination -h2
      · exact measure_mono_null (fun c hc => absurd hc.1 hn) measure_empty
    · by_cases hp : pv b ∈ S
      · refine measure_mono_null (fun c hc => ?_)
          (volume_kernel_null (0 : R3) (lineForm_ne_zero (hZ _ hp)))
        have h2 : turn (W (pv b)) c = 0 := hc.2
        simp only [mem_setOf_eq, sub_zero, lineForm_apply, det2, pr_apply]
        unfold turn at h2
        linear_combination h2
      · exact measure_mono_null (fun c hc => absurd hc.1 hp) measure_empty
  obtain ⟨c, hc, hcBE⟩ := exists_near_not_mem (lt_min hε hρ) (B := BA ∪ BB ∪ BC ∪ BD ∪ BE)
    (measure_union_null (measure_union_null (measure_union_null (measure_union_null hBA hBB) hBC)
      hBD) hBE)
  have hcB : c ∉ BA ∪ BB ∪ BC ∪ BD := fun h => hcBE (Or.inl h)
  have hcE : c ∉ BE := fun h => hcBE (Or.inr h)
  have hcρ : c ∈ Metric.ball (W b) ρ := lt_of_lt_of_le hc (min_le_right _ _)
  have hc : dist c (W b) < ε := lt_of_lt_of_le hc (min_le_left _ _)
  have hcA : ∀ t ∈ S, pr c ≠ pr (W t) := fun t ht h =>
    hcB (Or.inl (Or.inl (Or.inl (mem_iUnion.mpr ⟨t, ht, h⟩))))
  have hcB' : ∀ t ∈ S, ∀ u ∈ S, t ≠ u → ¬ Coll (pr c) (pr (W t)) (pr (W u)) := fun t ht u hu htu h =>
    hcB (Or.inl (Or.inl (Or.inr (mem_iUnion.mpr ⟨t, mem_iUnion.mpr ⟨u, ht, hu, htu, h⟩⟩))))
  have hcC : ∀ x e f, x ∈ S → (x = nx b ∨ x = pv b) → e ∈ S → nx e ∈ S → f ∈ S → nx f ∈ S →
      e ≠ f → ∀ y ∈ pe W e, y ∈ pe W f → y ∈ segment ℝ (pr c) (pr (W x)) → False :=
    fun x e f hx hxb he hne hf hnf hef y hye hyf hyc =>
      hcB (Or.inl (Or.inr (mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨e, mem_iUnion.mpr
        ⟨f, ⟨hx, hxb, he, hne, hf, hnf, hef⟩, y, hye, hyf, hyc⟩⟩⟩)))
  have hS1 : c - W b ∉ Submodule.span ℝ {W (pv b) - W b, W (nx b) - W b} := fun h =>
    hcB (Or.inr (Or.inl (Or.inl h)))
  have hS2 : c - W b ∉ Submodule.span ℝ {W (nx b) - W b, W (nx (nx b)) - W b} := fun h =>
    hcB (Or.inr (Or.inl (Or.inr h)))
  have hS3 : c - W b ∉ Submodule.span ℝ {W (pv b) - W b, W (pv (pv b)) - W b} := fun h =>
    hcB (Or.inr (Or.inr h))
  obtain ⟨h', hΔ⟩ := hslide c hc hS1 hS2 hS3
  refine ⟨c, hcρ, h', hΔ, ?_, fun h => hcE (Or.inl (Or.inl h)),
    fun hn h => hcE (Or.inl (Or.inr ⟨hn, h⟩)), fun hp h => hcE (Or.inr ⟨hp, h⟩)⟩
  -- the new positions
  set W' := Function.update W b c with hW'
  have hW't : ∀ t, t ≠ b → W' t = W t := fun t ht => Function.update_of_ne ht _ _
  have hW'b : W' b = c := Function.update_self _ _ _
  have memS : ∀ t, t ∈ insert b S → t ≠ b → t ∈ S := fun t ht htb =>
    (mem_insert_iff.mp ht).resolve_left htb
  have hnxb : nx b ∈ S → True := fun _ => trivial
  -- old and new edges
  have old : ∀ e, e ∈ insert b S → nx e ∈ insert b S → e ≠ b → nx e ≠ b →
      e ∈ S ∧ nx e ∈ S ∧ pe W' e = pe W e := fun e he hne h1 h2 =>
    ⟨memS e he h1, memS _ hne h2, by simp only [pe, hW't e h1, hW't _ h2]⟩
  have new : ∀ e, e ∈ insert b S → nx e ∈ insert b S → ¬ (e ≠ b ∧ nx e ≠ b) →
      ∃ x, x ∈ S ∧ pe W' e = segment ℝ (pr c) (pr (W x)) ∧
        ((e = b ∧ x = nx b) ∨ (e = pv b ∧ x = pv b)) := by
    intro e he hne h
    by_cases h1 : e = b
    · refine ⟨nx b, memS _ (h1 ▸ hne) (h1 ▸ nx_ne b), ?_, Or.inl ⟨h1, rfl⟩⟩
      rw [h1]
      simp only [pe, hW'b, hW't _ (nx_ne b)]
    · have h2 : nx e = b := by
        by_contra h2; exact h ⟨h1, h2⟩
      have h3 : e = pv b := nx_eq_iff.mp h2
      refine ⟨pv b, h3 ▸ memS e he h1, ?_, Or.inr ⟨h3, rfl⟩⟩
      rw [h3]
      simp only [pe, nx_pv, hW'b, hW't _ (pv_ne b)]
      exact segment_symm ℝ _ _
  -- one new edge and two old ones
  have aux1 : ∀ e f g, e ∈ insert b S → nx e ∈ insert b S → ¬ (e ≠ b ∧ nx e ≠ b) →
      f ∈ insert b S → nx f ∈ insert b S → f ≠ b → nx f ≠ b →
      g ∈ insert b S → nx g ∈ insert b S → g ≠ b → nx g ≠ b → f ≠ g →
      ∀ y, y ∈ pe W' e → y ∈ pe W' f → y ∈ pe W' g → False := by
    intro e f g he hne hen hf hnf hf1 hf2 hg hng hg1 hg2 hfg y hye hyf hyg
    obtain ⟨x, hx, hpe, hxb⟩ := new e he hne hen
    obtain ⟨hfS, hnfS, hpf⟩ := old f hf hnf hf1 hf2
    obtain ⟨hgS, hngS, hpg⟩ := old g hg hng hg1 hg2
    rw [hpe] at hye
    rw [hpf] at hyf
    rw [hpg] at hyg
    refine hcC x f g hx ?_ hfS hnfS hgS hngS hfg y hyf hyg hye
    rcases hxb with ⟨-, h⟩ | ⟨-, h⟩
    · exact Or.inl h
    · exact Or.inr h
  -- two new edges and an old one
  have aux2 : ∀ e f g, e ∈ insert b S → nx e ∈ insert b S → ¬ (e ≠ b ∧ nx e ≠ b) →
      f ∈ insert b S → nx f ∈ insert b S → ¬ (f ≠ b ∧ nx f ≠ b) →
      g ∈ insert b S → nx g ∈ insert b S → g ≠ b → nx g ≠ b → e ≠ f →
      ∀ y, y ∈ pe W' e → y ∈ pe W' f → y ∈ pe W' g → False := by
    intro e f g he hne hen hf hnf hfn hg hng hg1 hg2 hef y hye hyf hyg
    obtain ⟨x, hx, hpe, hxb⟩ := new e he hne hen
    obtain ⟨x', hx', hpf, hxb'⟩ := new f hf hnf hfn
    obtain ⟨hgS, hngS, hpg⟩ := old g hg hng hg1 hg2
    have hxx : x ≠ x' := by
      rintro rfl
      rcases hxb with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases hxb' with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact hef (h1.trans h3.symm)
      · exact nx_ne_pv b (h2.symm.trans h4)
      · exact nx_ne_pv b (h4.symm.trans h2)
      · exact hef (h1.trans h3.symm)
    rw [hpe] at hye
    rw [hpf] at hyf
    rw [hpg] at hyg
    have hy := eq_of_mem_segment_of_not_coll (hcB' x hx x' hx' hxx) hye hyf
    rw [hy] at hyg
    exact hcB' g hgS (nx g) hngS (nx_ne g).symm (coll_of_mem_segment hyg).rot'
  refine ⟨?_, ?_, ?_⟩
  · intro t ht u hu htu
    by_cases htb : t = b
    · have hub : u ≠ b := fun h => htu (htb.trans h.symm)
      rw [htb, hW'b, hW't u hub]
      exact hcA u (memS u hu hub)
    · by_cases hub : u = b
      · rw [hub, hW'b, hW't t htb]
        exact (hcA t (memS t ht htb)).symm
      · rw [hW't t htb, hW't u hub]
        exact hG.inj t (memS t ht htb) u (memS u hu hub) htu
  · intro t ht u hu v hv htu htv huv
    by_cases htb : t = b
    · have hub : u ≠ b := fun h => htu (htb.trans h.symm)
      have hvb : v ≠ b := fun h => htv (htb.trans h.symm)
      rw [htb, hW'b, hW't u hub, hW't v hvb]
      exact hcB' u (memS u hu hub) v (memS v hv hvb) huv
    by_cases hub : u = b
    · have hvb : v ≠ b := fun h => huv (hub.trans h.symm)
      rw [hub, hW'b, hW't t htb, hW't v hvb]
      exact fun h => hcB' t (memS t ht htb) v (memS v hv hvb) htv h.swap₁₂
    by_cases hvb : v = b
    · rw [hvb, hW'b, hW't t htb, hW't u hub]
      exact fun h => hcB' t (memS t ht htb) u (memS u hu hub) htu h.rot'
    rw [hW't t htb, hW't u hub, hW't v hvb]
    exact hG.noncoll t (memS t ht htb) u (memS u hu hub) v (memS v hv hvb) htu htv huv
  · intro e f g he hne hf hnf hg hng hef heg hfg y hye hyf hyg
    by_cases oe : e ≠ b ∧ nx e ≠ b <;> by_cases of : f ≠ b ∧ nx f ≠ b <;>
      by_cases og : g ≠ b ∧ nx g ≠ b
    · obtain ⟨heS, hneS, hpe⟩ := old e he hne oe.1 oe.2
      obtain ⟨hfS, hnfS, hpf⟩ := old f hf hnf of.1 of.2
      obtain ⟨hgS, hngS, hpg⟩ := old g hg hng og.1 og.2
      rw [hpe] at hye
      rw [hpf] at hyf
      rw [hpg] at hyg
      exact hG.notriple e f g heS hneS hfS hnfS hgS hngS hef heg hfg y hye hyf hyg
    · exact aux1 g e f hg hng og he hne oe.1 oe.2 hf hnf of.1 of.2 hef y hyg hye hyf
    · exact aux1 f e g hf hnf of he hne oe.1 oe.2 hg hng og.1 og.2 heg y hyf hye hyg
    · exact aux2 f g e hf hnf of hg hng og he hne oe.1 oe.2 hfg y hyf hyg hye
    · exact aux1 e f g he hne oe hf hnf of.1 of.2 hg hng og.1 og.2 hfg y hye hyf hyg
    · exact aux2 e g f he hne oe hg hng og hf hnf of.1 of.2 heg y hye hyg hyf
    · exact aux2 e f g he hne oe hf hnf of hg hng og.1 og.2 hef y hye hyf hyg
    · -- three new edges: impossible, there are only two
      obtain ⟨x, -, -, hxe⟩ := new e he hne oe
      obtain ⟨x', -, -, hxf⟩ := new f hf hnf of
      obtain ⟨x'', -, -, hxg⟩ := new g hg hng og
      rcases hxe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rcases hxf with ⟨h2, -⟩ | ⟨h2, -⟩ <;>
        rcases hxg with ⟨h3, -⟩ | ⟨h3, -⟩
      all_goals first
        | exact hef (h1.trans h2.symm)
        | exact heg (h1.trans h3.symm)
        | exact hfg (h2.trans h3.symm)

end Shape

end QOU.MathlibExt.PL

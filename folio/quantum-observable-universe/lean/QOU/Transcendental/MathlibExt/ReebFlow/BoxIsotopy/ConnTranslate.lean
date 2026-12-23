import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnUpdate

/-!
# BoxIsotopy, step 12 of 16: `conn_translate`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 conn_translate
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **Translating one box** by `(u, v)` inside the box `C`. -/
theorem conn_translate [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h) (i : ι)
    (u v : ℝ) (C : Box) (hd : ∀ j ≠ i, Disjoint C.set (b j).set)
    (h1 : C.x ≤ (b i).x) (h2 : C.x ≤ (b i).x + u) (h3 : (b i).x + (b i).w ≤ C.x + C.w)
    (h4 : (b i).x + u + (b i).w ≤ C.x + C.w) (h5 : C.y ≤ (b i).y) (h6 : C.y ≤ (b i).y + v)
    (h7 : (b i).y + (b i).h ≤ C.y + C.h) (h8 : (b i).y + v + (b i).h ≤ C.y + C.h) :
    Conn b (Function.update b i ⟨(b i).x + u, (b i).y + v, (b i).w, (b i).h⟩) := by
  refine conn_update hb i _ C hd (g := fun p => u * p.2 - v * p.1) (by fun_prop) fun s hs t ht =>
    ⟨fun r => (((b i).pt s t).1 + r * u, ((b i).pt s t).2 + r * v), ?_, ?_, fun r hr => ⟨?_, ?_⟩⟩
  · simp
  · simp only [Box.pt, one_mul, Prod.mk.injEq]; constructor <;> ring
  · rw [field_linear]
    have h : ∀ a c : ℝ, HasDerivAt (fun r => a + r * c) c r := fun a c => by
      simpa using ((hasDerivAt_id r).mul_const c).const_add a
    exact (h _ u).prodMk (h _ v)
  · obtain ⟨w0, h0⟩ := hb i
    have a1 := mul_nonneg hs.1 w0
    have a2 := mul_le_of_le_one_left w0 hs.2
    have a3 := mul_nonneg ht.1 h0
    have a4 := mul_le_of_le_one_left h0 ht.2
    have key : ∀ a : ℝ, min 0 a ≤ r * a ∧ r * a ≤ max 0 a := fun a => by
      rcases le_total 0 a with ha | ha
      · rw [min_eq_left ha, max_eq_right ha]
        exact ⟨mul_nonneg hr.1 ha, mul_le_of_le_one_left ha hr.2⟩
      · rw [min_eq_right ha, max_eq_left ha]
        exact ⟨by nlinarith [hr.2], mul_nonpos_of_nonneg_of_nonpos hr.1 ha⟩
    obtain ⟨b1, b2⟩ := key u
    obtain ⟨b3, b4⟩ := key v
    simp only [Box.pt, Box.set, mem_prod, mem_Icc]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rcases min_cases 0 u with h | h <;> linarith
    · rcases max_cases 0 u with h | h <;> linarith
    · rcases min_cases 0 v with h | h <;> linarith
    · rcases max_cases 0 v with h | h <;> linarith

end MathlibExt.BoxIsotopy

end

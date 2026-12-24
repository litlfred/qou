import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnTranslate

/-!
# BoxIsotopy, step 13 of 16: `conn_squeeze`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 conn_squeeze
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **Squeezing one box** at its lower left corner, inside the box `C` with the same corner. -/
theorem conn_squeeze [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (i : ι)
    {w h : ℝ} (hw : 0 < w) (ha : w * h = (b i).w * (b i).h) (C : Box)
    (hd : ∀ j ≠ i, Disjoint C.set (b j).set) (hx : C.x = (b i).x) (hy : C.y = (b i).y)
    (h1 : (b i).w ≤ C.w) (h2 : w ≤ C.w) (h3 : (b i).h ≤ C.h) (h4 : h ≤ C.h) :
    Conn b (Function.update b i ⟨(b i).x, (b i).y, w, h⟩) := by
  obtain ⟨w0, h0⟩ := hb i
  set m := Real.log (w / (b i).w) with hm
  have em : Real.exp m = w / (b i).w := Real.exp_log (by positivity)
  have em' : Real.exp (-m) = h / (b i).h := by
    rw [Real.exp_neg, em, inv_div, div_eq_div_iff hw.ne' h0.ne']; linarith
  have key : ∀ (a r W z : ℝ), r ∈ Icc (0 : ℝ) 1 → 0 < z → z ≤ W → z * Real.exp a ≤ W →
      z * Real.exp (r * a) ≤ W := by
    intro a r W z hr hz h1 h2
    refine le_trans ?_ (max_le h1 h2)
    rcases le_total 0 a with ha | ha
    · exact le_max_of_le_right (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.2 (mul_le_of_le_one_left ha hr.2)) hz.le)
    · exact le_max_of_le_left (mul_le_of_le_one_right hz.le
        (Real.exp_le_one_iff.2 (mul_nonpos_of_nonneg_of_nonpos hr.1 ha)))
  refine conn_update (fun i => ⟨(hb i).1.le, (hb i).2.le⟩) i _ C hd
    (g := fun p => m * ((p.1 - (b i).x) * (p.2 - (b i).y))) (by fun_prop) fun s hs t ht =>
    ⟨fun r => ((b i).x + s * (b i).w * Real.exp (r * m), (b i).y + t * (b i).h * Real.exp (r * -m)),
      ?_, ?_, fun r hr => ⟨?_, ?_⟩⟩
  · simp [Box.pt]
  · simp only [Box.pt, one_mul, em, em', Prod.mk.injEq]
    constructor <;> field_simp
  · rw [field_mul]
    have h : ∀ a z c : ℝ, HasDerivAt (fun r => a + z * Real.exp (r * c)) (z * (Real.exp (r * c) * c)) r :=
      fun a z c => by
        simpa using (((hasDerivAt_id r).mul_const c).exp.const_mul z).const_add a
    have h' := HasDerivAt.prodMk (h (b i).x (s * (b i).w) m) (h (b i).y (t * (b i).h) (-m))
    have e : ∀ {f : ℝ → ℝ × ℝ} {u v : ℝ × ℝ}, HasDerivAt f u r → u = v → HasDerivAt f v r :=
      fun h e => e ▸ h
    refine e h' ?_
    simp only [Prod.mk.injEq]
    constructor <;> ring
  · have k1 := key m r C.w _ hr w0 h1 (by rw [em, mul_div_cancel₀ _ w0.ne']; exact h2)
    have k2 := key (-m) r C.h _ hr h0 h3 (by rw [em', mul_div_cancel₀ _ h0.ne']; exact h4)
    have p1 : 0 ≤ (b i).w * Real.exp (r * m) := by positivity
    have p2 : 0 ≤ (b i).h * Real.exp (r * -m) := by positivity
    have q1 := mul_nonneg hs.1 p1
    have q2 := mul_le_of_le_one_left p1 hs.2
    have q3 := mul_nonneg ht.1 p2
    have q4 := mul_le_of_le_one_left p2 ht.2
    simp only [Box.set, mem_prod, mem_Icc, hx, hy, mul_assoc]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

end MathlibExt.BoxIsotopy

end

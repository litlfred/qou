import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.ConvergentBound

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `Convergent.add`

A step of `Convergent`.

Archimedean step: T2 Convergent.add
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

omit [Module R E] [IsBoundedSMul R E] in
theorem Convergent.add {X Y : ℤ → E} (hX : Convergent X) (hY : Convergent Y) : Convergent
    (X + Y) := by
  obtain ⟨a, a0, ha⟩ := hX.bound
  obtain ⟨b, -, hb⟩ := hY.bound
  obtain ⟨C, -, hC⟩ := ha (max a b) (le_max_left _ _)
  obtain ⟨D, -, hD⟩ := hb (max a b) (le_max_right _ _)
  obtain ⟨⟨N, hN⟩, -⟩ := hX
  obtain ⟨⟨M, hM⟩, -⟩ := hY
  refine ⟨⟨min N M, fun n hn => ?_⟩, C + D, max a b, a0.trans_le (le_max_left _ _), fun n => ?_⟩
  · rw [Pi.add_apply, hN n (hn.trans_le (min_le_left _ _)), hM n (hn.trans_le (min_le_right _ _)),
      add_zero]
  · rw [Pi.add_apply, add_mul]; exact (norm_add_le _ _).trans (add_le_add (hC n) (hD n))

end MathlibExt.BirkhoffGuenther

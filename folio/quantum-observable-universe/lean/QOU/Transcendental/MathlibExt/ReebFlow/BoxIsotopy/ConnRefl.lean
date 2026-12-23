import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.PathSymm

/-!
# BoxIsotopy, step 6 of 16: `Conn.refl`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Conn.refl
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- Finitely many Hamiltonian flows carry each box of the first family to the box of the second family with
the same index, and preserve the relative coordinates. -/
def Conn (b b' : ι → Box) : Prop :=
  ∃ (M : ℝ) (L : List (ℝ × ℝ → ℝ)), (∀ h ∈ L, Good h) ∧
    ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, Path M L ((b i).pt s t) ((b' i).pt s t)

theorem Conn.refl (b : ι → Box) : Conn b b := ⟨0, [], by simp, fun _ _ _ _ _ => rfl⟩

end MathlibExt.BoxIsotopy

end

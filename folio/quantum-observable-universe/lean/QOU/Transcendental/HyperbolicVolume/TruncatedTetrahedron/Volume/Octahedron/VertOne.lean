import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochDFiveTermSolution
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The regular ideal octahedron: `vert_one`

A step of `Octahedron.lean`.

Archimedean step: T3 vert_one
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- The vertices of the regular ideal octahedron, before truncation. -/
theorem vert_one : vert (fun _ => 1) = ![(1 / 2, ⟨3 / 2, -1⟩, 9 / 2), (2, ⟨2, -1⟩, 2),
    (1 / 2, ⟨-1 / 2, -1⟩, 1 / 2), (0, ⟨0, 1⟩, 0)] := by
  have g : ∀ i j, gcof (fun _ => (1 : ℝ)) i j = if i = j then -4 else 4 := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [gcof] <;> norm_num
  have hd : gdet (fun _ => (1 : ℝ)) = -16 := by norm_num [gdet]
  have hn : ∀ i, vnorm (fun _ => 1) i = 8 := fun i => by
    rw [vnorm, g, hd, if_pos rfl, show (-4 : ℝ) * -16 = 8 ^ 2 by norm_num]
    exact Real.sqrt_sq (by norm_num)
  have hA : coordA (fun _ => 1) = 4 := by
    rw [coordA, g, if_pos rfl, show -(-4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num
  have f0 : face (fun _ => (1 : ℝ)) 0 = (1, ⟨0, 0⟩, -1) := by
    show vec 1 0 0 0 = _
    norm_num [vec]
  have f1 : face (fun _ => (1 : ℝ)) 1 = (-1 / 2, ⟨-1 / 2, 0⟩, 3 / 2) := by
    show vec (-1) (-1) (-(1 - 1 ^ 2)) 0 = _
    norm_num [vec]
  have f2 : face (fun _ => (1 : ℝ)) 2 = (1, ⟨2, 0⟩, 3) := by
    show vec (-1) ((1 - 1 ^ 2) / coordA fun _ => 1) (coordA fun _ => 1) 0 = _
    rw [hA]; norm_num [vec]
  have f3 : face (fun _ => (1 : ℝ)) 3 = (3 / 2, ⟨3 / 2, -2⟩, 7 / 2) := by
    show (gcof (fun _ => (1 : ℝ)) 3 3)⁻¹ • (vnorm (fun _ => 1) 3 • vec 0 0 0 1 +
      (-gcof (fun _ => (1 : ℝ)) 3 0) • face (fun _ => (1 : ℝ)) 0 +
      (-gcof (fun _ => (1 : ℝ)) 3 1) • face (fun _ => (1 : ℝ)) 1 +
      (-gcof (fun _ => (1 : ℝ)) 3 2) • face (fun _ => (1 : ℝ)) 2) = _
    rw [f0, f1, f2, hn, g, g, g, g, if_pos rfl, if_neg (by decide), if_neg (by decide),
      if_neg (by decide)]
    refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp [vec] <;> norm_num
  funext i
  rw [vert, hn, g, g, g, g, f0, f1, f2, f3]
  fin_cases i <;> refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp <;> norm_num

end QOU.HyperbolicVolume.TruncatedTetrahedron

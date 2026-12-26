import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4Oth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4Pair

/-!
# The dihedral angle seen from an ideal point: `d4_faces`

A step of `FrameOrient.lean`.

Archimedean step: T3 d4_faces
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem d4_faces (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    d4 (face x (oth i j).1) (face x (oth i j).2) (edgePt (vert x) (expNeg x) (i, j))
      (edgePt (vert x) (expNeg x) (j, i)) = (1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
        (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) * (par i j * det4 (vert x)) := by
  have hd := h.det.ne
  have key : ∀ k l i j : Fin 4, ∀ e : Fin 6, mat x (-1) k k = -1 → mat x (-1) l l = -1 →
      mat x (-1) k l = x e → mat x (-1) l k = x e →
      (∀ f : Fin 4 → ℝ × ℂ × ℝ, ∑ m, f m = f k + f l + f i + f j) →
      d4 (face x k) (face x l) (edgePt (vert x) (expNeg x) (i, j))
        (edgePt (vert x) (expNeg x) (j, i)) = (1 - expNeg x i j ^ 2) * ((1 - x e ^ 2) *
          (vnorm x k * vnorm x l / gdet x ^ 2)) * d4 (vert x k) (vert x l) (vert x i) (vert x j) := by
    intro k l i j e h1 h2 h3 h4 hs
    rw [face_eq_sum h k, face_eq_sum h l, hs, hs, edgePt, edgePt]
    dsimp only
    rw [expNeg_symm j i, d4_pair, h1, h2, h3, h4]
    field_simp
  have hu : ∀ i j : Fin 4, i ≠ j → (Finset.univ : Finset (Fin 4)) = {(oth i j).1, (oth i j).2, i, j} ∧
      (oth i j).1 ∉ ({(oth i j).2, i, j} : Finset (Fin 4)) ∧
      (oth i j).2 ∉ ({i, j} : Finset (Fin 4)) ∧ i ∉ ({j} : Finset (Fin 4)) := by decide
  have hs : ∀ i j : Fin 4, i ≠ j → ∀ f : Fin 4 → ℝ × ℂ × ℝ,
      ∑ m, f m = f (oth i j).1 + f (oth i j).2 + f i + f j := by
    intro i j hij f
    obtain ⟨h1, h2, h3, h4⟩ := hu i j hij
    rw [h1, Finset.sum_insert h2, Finset.sum_insert h3, Finset.sum_insert h4, Finset.sum_singleton,
      ← add_assoc, ← add_assoc]
  have hm : ∀ i j : Fin 4, i ≠ j → mat x (-1) (oth i j).1 (oth i j).1 = -1 ∧
      mat x (-1) (oth i j).2 (oth i j).2 = -1 ∧ mat x (-1) (oth i j).1 (oth i j).2 = x (ev i j) ∧
      mat x (-1) (oth i j).2 (oth i j).1 = x (ev i j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact ⟨rfl, rfl, rfl, rfl⟩
  obtain ⟨m1, m2, m3, m4⟩ := hm i j hij
  rw [key _ _ i j (ev i j) m1 m2 m3 m4 (hs i j hij), d4_oth _ hij]

end QOU.HyperbolicVolume.TruncatedTetrahedron

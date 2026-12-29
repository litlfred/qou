import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles.FaceSwapFirst

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms: `face_swap_second`

Archimedean step: T3 face_swap_second
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

theorem face_swap_second (i : Fin n) (σ : Perm (Fin 4)) :
    L.face i (σ 0) (σ 2) (σ 1) (σ 3) = -L.face i (σ 0) (σ 1) (σ 2) (σ 3) + -cls (Real.pi ^ 2 / 3) := by
  have ne : ∀ {a b}, a ≠ b → σ a ≠ σ b := fun h e => h (σ.injective e)
  have n01 := ne (show (0 : Fin 4) ≠ 1 by decide)
  have n02 := ne (show (0 : Fin 4) ≠ 2 by decide)
  have n03 := ne (show (0 : Fin 4) ≠ 3 by decide)
  have n12 := ne (show (1 : Fin 4) ≠ 2 by decide)
  have n13 := ne (show (1 : Fin 4) ≠ 3 by decide)
  have n23 := ne (show (2 : Fin 4) ≠ 3 by decide)
  generalize σ 0 = a at *
  generalize σ 1 = b at *
  generalize σ 2 = c at *
  generalize σ 3 = d at *
  have h1 := rogAlt_swap_second (L.symm i) (L.log i (v a) (v b) n01) (L.log i (v a) (v c) n02) (L.log i (v a) (f d) n03) (L.log i (v b) (v c) n12)
    (L.log i (v b) (f d) n13) (L.log i (v c) (f d) n23)
  have h2 := rogAlt_swap_first (L.symm i) (L.log i (v b) (v c) n12) (L.log i (v b) (e s(b, c)) ⟨by simp, by simpa⟩) (L.log i (v b) (f d) n13)
    (L.log i (v c) (e s(b, c)) ⟨by simp, by simpa⟩) (L.log i (v c) (f d) n23) (L.log i (e s(b, c)) (f d) ⟨by simp [n13.symm, n23.symm], by simpa⟩)
  unfold face MathlibExt.FlagTetrahedron.faceTerm R
  beta_reduce
  rw [Sym2.eq_swap (a := c) (b := b), h1, h2]
  abel

end TileLabels

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms: `face_swap_first`

Archimedean step: T3 face_swap_first
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

/-- The corrected Rogers dilogarithm of four points of a tetrahedron. -/
noncomputable def R (i : Fin n) : TilePt → TilePt → TilePt → TilePt → CModPiSq := rogAlt (labelP (L.x i)) (L.c i)

/-- The term of a face. -/
noncomputable def face (i : Fin n) : Fin 4 → Fin 4 → Fin 4 → Fin 4 → CModPiSq :=
  MathlibExt.FlagTetrahedron.faceTerm (L.R i) v (fun a b => e s(a, b)) f

theorem face_swap_first (i : Fin n) (σ : Perm (Fin 4)) : L.face i (σ 1) (σ 0) (σ 2) (σ 3) = -L.face i (σ 0) (σ 1) (σ 2) (σ 3) := by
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
  have h1 := rogAlt_swap_first (L.symm i) (L.log i (v a) (v b) n01) (L.log i (v a) (v c) n02) (L.log i (v a) (f d) n03) (L.log i (v b) (v c) n12)
    (L.log i (v b) (f d) n13) (L.log i (v c) (f d) n23)
  have h2 := rogAlt_swap_first (L.symm i) (L.log i (v a) (v b) n01) (L.log i (v a) (e s(a, b)) ⟨by simp, by simpa⟩) (L.log i (v a) (f d) n03)
    (L.log i (v b) (e s(a, b)) ⟨by simp, by simpa⟩) (L.log i (v b) (f d) n13) (L.log i (e s(a, b)) (f d) ⟨by simp [n03.symm, n13.symm], by simpa⟩)
  unfold face MathlibExt.FlagTetrahedron.faceTerm R
  beta_reduce
  rw [Sym2.eq_swap (a := b) (b := a), h1, h2]
  abel

end TileLabels

end QOU.HyperbolicVolume.Neumann

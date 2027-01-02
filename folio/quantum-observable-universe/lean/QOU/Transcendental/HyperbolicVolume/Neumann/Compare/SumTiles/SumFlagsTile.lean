import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles.DefectTwo

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms: `sum_flags_tile`

Archimedean step: T3 sum_flags_tile
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

/-- **The flags of one tetrahedron.** -/
theorem sum_flags_tile (i : Fin n) : ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rogQuad (labelP (L.x i)) (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o =
    L.R i (v 0) (v 1) (v 2) (v 3) - (L.face i 0 1 2 3 - L.face i 0 1 3 2 + L.face i 0 2 3 1 - L.face i 1 2 3 0) := by
  have P := labelP_plucker (L.x i)
  have hd : ∀ {x y}, x ≠ y → ¬ (s(x, y) : Sym2 (Fin 4)).IsDiag := fun h => by simpa
  have lg := L.log i
  have h := MathlibExt.FlagTetrahedron.sum_flags (R := L.R i) (V := v) (E := fun a b => e s(a, b)) (F := f) (O := o)
    (fun a b => congrArg e Sym2.eq_swap)
    (rogAlt_five (lg _ _ (show (0 : Fin 4) ≠ 1 by decide)) (lg _ _ (show (0 : Fin 4) ≠ 2 by decide)) (lg _ _ (show (0 : Fin 4) ≠ 3 by decide))
      (lg _ _ trivial) (lg _ _ (show (1 : Fin 4) ≠ 2 by decide)) (lg _ _ (show (1 : Fin 4) ≠ 3 by decide)) (lg _ _ trivial)
      (lg _ _ (show (2 : Fin 4) ≠ 3 by decide)) (lg _ _ trivial) (lg _ _ trivial) (P _ _ _ _) (P _ _ _ _) (P _ _ _ _))
    (fun a b c d h1 h2 h3 h4 h5 => rogAlt_five (lg _ _ h1.ne) (lg _ _ (h1.trans h2).ne) (lg _ _ h3.symm) (lg _ _ trivial) (lg _ _ h2.ne) (lg _ _ h4.symm)
      (lg _ _ trivial) (lg _ _ h5.symm) (lg _ _ trivial) (lg _ _ trivial) (P _ _ _ _) (P _ _ _ _) (P _ _ _ _))
    (fun a b d h1 h3 h4 => rogAlt_five (lg _ _ h1.ne) (lg _ _ ⟨by simp, hd h1.ne⟩) (lg _ _ h3.symm) (lg _ _ trivial) (lg _ _ ⟨by simp, hd h1.ne⟩)
      (lg _ _ h4.symm) (lg _ _ trivial) (lg _ _ ⟨by simp [h3, h4], hd h1.ne⟩) (lg _ _ (hd h1.ne)) (lg _ _ trivial) (P _ _ _ _) (P _ _ _ _) (P _ _ _ _))
  refine Eq.trans ?_ h
  have s1 : ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • cls ((logSign (labelP (L.x i)) (L.c i) (v (σ 0)) (f (σ 3)) : ℂ) * Real.pi ^ 2 / 2) = 0 := by
    refine Finset.sum_involution (fun σ _ => σ * swap 1 2) (fun σ _ => ?_) (fun σ _ _ => ?_) (fun _ _ => Finset.mem_univ _) fun σ _ => by simp [mul_assoc]
    · simp [Perm.sign_mul, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 1 by decide) (show (0 : Fin 4) ≠ 2 by decide),
        swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 1 by decide) (show (3 : Fin 4) ≠ 2 by decide)]
    · intro h
      have := mul_eq_left.1 h
      exact absurd this (by decide)
  have s2 : ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • cls ((logSign (labelP (L.x i)) (L.c i) (e s(σ 0, σ 1)) o : ℂ) * Real.pi ^ 2 / 2) = 0 := by
    refine Finset.sum_involution (fun σ _ => σ * swap 0 1) (fun σ _ => ?_) (fun σ _ _ => ?_) (fun _ _ => Finset.mem_univ _) fun σ _ => by simp [mul_assoc]
    · simp [Perm.sign_mul, Sym2.eq_swap (a := σ 1) (b := σ 0)]
    · intro h
      have := mul_eq_left.1 h
      exact absurd this (by decide)
  rw [← add_zero (∑ σ : Perm (Fin 4), _), ← add_zero (∑ σ : Perm (Fin 4), _ + 0)]
  nth_rewrite 1 [← s1]
  rw [← s2, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [← zsmul_add, ← zsmul_add]
  congr 1
  unfold R rogAlt
  rw [add_assoc, ← map_add]
  congr 2
  push_cast
  ring

end TileLabels

end QOU.HyperbolicVolume.Neumann

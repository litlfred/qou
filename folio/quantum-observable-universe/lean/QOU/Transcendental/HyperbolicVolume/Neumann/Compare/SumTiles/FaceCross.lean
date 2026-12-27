import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles.FaceSwapSecond

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms: `face_cross`

Archimedean step: T3 face_cross
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

/-- The defect at a face. -/
noncomputable def defect (p : Fin n × Fin 4) : CModPiSq := cls ((∑ a ∈ Finset.univ.erase p.2, L.χ p.1 p.2 a : ℤ) * Real.pi ^ 2 / 2)

/-- **Across a face.** -/
theorem face_cross (h : G.WellFormed) (i : Fin n) (σ : Perm (Fin 4)) :
    L.face (G.partner i (σ 3)).1 (G.perm i (σ 3) (σ 0)) (G.perm i (σ 3) (σ 1)) (G.perm i (σ 3) (σ 2)) (G.perm i (σ 3) (σ 3)) =
      L.face i (σ 0) (σ 1) (σ 2) (σ 3) + L.defect (i, σ 3) := by
  have ne : ∀ {a b}, a ≠ b → σ a ≠ σ b := fun h e => h (σ.injective e)
  have n01 := ne (show (0 : Fin 4) ≠ 1 by decide)
  have n02 := ne (show (0 : Fin 4) ≠ 2 by decide)
  have n03 := ne (show (0 : Fin 4) ≠ 3 by decide)
  have n12 := ne (show (1 : Fin 4) ≠ 2 by decide)
  have n13 := ne (show (1 : Fin 4) ≠ 3 by decide)
  have n23 := ne (show (2 : Fin 4) ≠ 3 by decide)
  have hs : ∑ a ∈ Finset.univ.erase (σ 3), L.χ i (σ 3) a = L.χ i (σ 3) (σ 0) + L.χ i (σ 3) (σ 1) + L.χ i (σ 3) (σ 2) := by
    have h1 := Finset.add_sum_erase Finset.univ (fun a => L.χ i (σ 3) a) (Finset.mem_univ (σ 3))
    have h2 := Equiv.sum_comp σ fun a => L.χ i (σ 3) a
    rw [Fin.sum_univ_four] at h2
    linarith
  unfold defect
  rw [hs]
  have hg : Function.Injective (G.perm i (σ 3)) := Function.LeftInverse.injective (h.2.2.2.1 i (σ 3))
  generalize σ 0 = a at *
  generalize σ 1 = b at *
  generalize σ 2 = c at *
  generalize σ 3 = d at *
  generalize hj : (G.partner i d).1 = j at *
  have D := L.det i d
  have C := L.cross i d
  have W := L.exp_m i d
  rw [hj] at D C
  generalize G.perm i d = g at *
  -- one term
  have key : ∀ s : Fin 4 → TilePt, (∀ q, OnFace d (s q)) → (∀ q r, q < r → Adj (s q) (s r)) → (∀ q r, q < r → Adj ((s q).map g) ((s r).map g)) →
      L.R j ((s 0).map g) ((s 1).map g) ((s 2).map g) ((s 3).map g) = L.R i (s 0) (s 1) (s 2) (s 3) +
        cls ((∑ q, TilePt.ext 0 (L.χ i d) (s q) : ℤ) * Real.pi ^ 2 / 2) := fun s h1 h2 h3 => by
    refine rogAlt_scale (a := s) (b := fun q => (s q).map g) (fun q r hq => L.log i _ _ (h2 q r hq)) (fun q r hq => L.log j _ _ (h3 q r hq))
      (e := fun q => TilePt.ext 1 (L.w i d) (s q)) (n := fun q => TilePt.ext 0 (L.m i d) (s q)) (fun q => ?_)
      (fun q r hq => D _ _ (h1 q) (h1 r) (h2 q r hq)) fun q r hq => C _ _ (h1 q) (h1 r) (h2 q r hq)
    have h4 := h1 q
    show exp (TilePt.ext 0 (L.m i d) (s q) - (TilePt.ext 0 (L.χ i d) (s q) : ℤ) * (Real.pi * I)) = TilePt.ext 1 (L.w i d) (s q)
    generalize s q = t at h4 ⊢
    rcases t with x | x | x | _
    · exact W x h4
    all_goals simp [TilePt.ext]
  have hd : ∀ {x y}, x ≠ y → ¬ (s(x, y) : Sym2 (Fin 4)).IsDiag := fun h => by simpa
  have ge : ∀ {x y}, x ≠ y → g x ≠ g y := fun h e => h (hg e)
  have t1 := key ![v a, v b, v c, f d] (by intro q; fin_cases q <;> simp [OnFace, n03, n13, n23])
    (by intro q r hq; fin_cases q <;> fin_cases r <;> first | exact absurd hq (by decide) | simpa [Adj])
    (by intro q r hq; fin_cases q <;> fin_cases r <;> first | exact absurd hq (by decide) | simpa [Adj, TilePt.map] using ge ‹_›)
  have t2 : ∀ x y, x ≠ y → x ≠ d → y ≠ d → _ := fun x y h1 h2 h3 => key ![v x, v y, e s(x, y), f d]
    (by intro q; fin_cases q <;> simp [OnFace, h2, h3, h2.symm, h3.symm])
    (by intro q r hq; fin_cases q <;> fin_cases r <;> first | exact absurd hq (by decide) | simp [Adj, h1, h2, h3, h2.symm, h3.symm])
    (by intro q r hq; fin_cases q <;> fin_cases r <;> first | exact absurd hq (by decide) | simp [Adj, TilePt.map, ge h1, ge h2, ge h3, ge h2.symm, ge h3.symm])
  have t3 := t2 b c n12 n13 n23
  have t4 := t2 a c n02 n03 n23
  have t5 := t2 a b n01 n03 n13
  simp only [Fin.sum_univ_four, Matrix.cons_val, TilePt.map, TilePt.ext, Sym2.map_pair_eq] at t1 t3 t4 t5
  unfold face MathlibExt.FlagTetrahedron.faceTerm
  beta_reduce
  rw [t1, t3, t4, t5]
  have e : cls ((L.χ i d a + L.χ i d b + L.χ i d c + 0 : ℤ) * Real.pi ^ 2 / 2) - cls ((L.χ i d b + L.χ i d c + 0 + 0 : ℤ) * Real.pi ^ 2 / 2) +
      cls ((L.χ i d a + L.χ i d c + 0 + 0 : ℤ) * Real.pi ^ 2 / 2) - cls ((L.χ i d a + L.χ i d b + 0 + 0 : ℤ) * Real.pi ^ 2 / 2) =
      cls ((L.χ i d a + L.χ i d b + L.χ i d c : ℤ) * Real.pi ^ 2 / 2) := by
    rw [← map_sub, ← map_add, ← map_sub]
    refine cls_eq (-L.χ i d b) ?_
    push_cast
    ring
  rw [← e]
  abel

end TileLabels

end QOU.HyperbolicVolume.Neumann

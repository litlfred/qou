import MathlibExt.AlternatingQuad
import QOU.Core.GluingFaceSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels

/-!
# The class of a surgery in the extended Bloch group, step 6 of 9: `TileLabels.sum_flags_form`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 TileLabels.sum_flags_form
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt _root_.MathlibExt _root_.MathlibExt.AlternatingQuad

variable {n : ℕ} {G : Gluing n} {A : Type} [AddCommGroup A]

/-- **The extended Dehn invariant over the flags is the one over the tetrahedra.** The labels `L.c` are complex logarithms, and `B` is an alternating
biadditive form on `ℂ`. The faces cancel, because the form of four points does not change when the logarithms are scaled at a face. -/
theorem TileLabels.sum_flags_form (h : G.WellFormed) (L : TileLabels G) (B : ℂ →+ ℂ →+ A) (hB : ∀ v, B v v = 0) :
    ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • quad B (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o =
      ∑ i, quad B (L.c i) (v 0) (v 1) (v 2) (v 3) := by
  have hE : ∀ a b : Fin 4, e s(a, b) = e s(b, a) := fun a b => congrArg e Sym2.eq_swap
  have hc : ∀ i a b, L.c i a b = L.c i b a := fun i a b => (L.symm i a b).symm
  obtain ⟨C, hC⟩ := exists_sum_faces h
  have key := hC (M := A) (κ := 0) (X := fun _ => 0) (Φ := fun i => FlagTetrahedron.faceTerm (quad B (L.c i)) v (fun a b => e s(a, b)) f)
    (fun i σ => faceTerm_swap_first (hc i) hB hE _ _ _ _) (fun i σ => by rw [add_zero]; exact faceTerm_swap_second (hc i) hB hE _ _ _ _) (fun _ => add_zero 0)
    (fun i σ => by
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
      have C := L.cross i d
      have tri : ∀ a b c, a ≠ b → a ≠ c → b ≠ c → a ≠ d → b ≠ d → c ≠ d →
          quad B (L.c (G.partner i d).1) (v (G.perm i d a)) (v (G.perm i d b)) (v (G.perm i d c)) (f (G.perm i d d)) = quad B (L.c i) (v a) (v b) (v c) (f d) :=
        fun a b c h1 h2 h3 h4 h5 h6 => quad_congr (C (v a) (v b) h4 h5 h1) (C (v a) (v c) h4 h6 h2) (C (v a) (f d) h4 rfl h4) (C (v b) (v c) h5 h6 h3)
          (C (v b) (f d) h5 rfl h5) (C (v c) (f d) h6 rfl h6)
      have edge : ∀ a b, a ≠ b → a ≠ d → b ≠ d →
          quad B (L.c (G.partner i d).1) (v (G.perm i d a)) (v (G.perm i d b)) (e s(G.perm i d a, G.perm i d b)) (f (G.perm i d d)) =
            quad B (L.c i) (v a) (v b) (e s(a, b)) (f d) := fun a b h1 h4 h5 => by
        have hd : ¬ (s(a, b) : Sym2 (Fin 4)).IsDiag := by simpa
        have he : OnFace d (e s(a, b)) := by
          show d ∉ s(a, b)
          simp [h4.symm, h5.symm]
        exact quad_congr (C (v a) (v b) h4 h5 h1) (C (v a) (e s(a, b)) h4 he ⟨by simp, hd⟩) (C (v a) (f d) h4 rfl h4) (C (v b) (e s(a, b)) h5 he ⟨by simp, hd⟩)
          (C (v b) (f d) h5 rfl h5) (C (e s(a, b)) (f d) he rfl ⟨he, hd⟩)
      simp only [FlagTetrahedron.faceTerm, add_zero]
      rw [tri a b c n01 n02 n12 n03 n13 n23, edge b c n12 n13 n23, edge a c n02 n03 n23, edge a b n01 n03 n13])
  rw [Finset.sum_const_zero, smul_zero, add_zero] at key
  rw [← sub_eq_zero, ← neg_eq_zero, neg_sub, ← key, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [FlagTetrahedron.sum_flags (R := quad B (L.c i)) (V := v) (E := fun a b => e s(a, b)) (F := f) (O := o) hE (five_quad hB _ _ _ _ _)
    (fun _ _ _ _ _ _ _ _ _ => five_quad hB _ _ _ _ _) fun _ _ _ _ _ _ => five_quad hB _ _ _ _ _]
  abel

end QOU.HyperbolicVolume.Neumann

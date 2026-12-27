import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms

The signed sum of the Rogers dilogarithms over all flags of a gluing is the sum over the tetrahedra of the corrected Rogers dilogarithms of the
four vertices, up to `½ π²` for the signs at the faces and a multiple of `⅓ π²` that depends on the gluing only.

Archimedean step: T3 exists_sum_rogQuad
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

theorem defect_two (p : Fin n × Fin 4) : L.defect p + L.defect p = 0 := by
  unfold defect
  rw [← map_add, ← map_zero cls]
  refine cls_eq (∑ a ∈ Finset.univ.erase p.2, L.χ p.1 p.2 a) ?_
  ring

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
  rw [← smul_add, ← smul_add]
  congr 1
  unfold R rogAlt
  rw [add_assoc, ← map_add]
  congr 2
  push_cast
  ring

/-- **The Rogers dilogarithms over the flags of a gluing.** The integer `C` depends on the gluing only. -/
theorem _root_.QOU.HyperbolicVolume.Neumann.exists_sum_rogQuad (h : G.WellFormed) : ∃ C : ℤ, ∀ L : TileLabels G,
    ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • rogQuad (labelP (L.x i)) (L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o =
      ∑ i, L.R i (v 0) (v 1) (v 2) (v 3) - ∑ p ∈ faceRep G, L.defect p + C • cls (Real.pi ^ 2 / 3) := by
  obtain ⟨C, hC⟩ := exists_sum_faces h
  refine ⟨C, fun L => ?_⟩
  have := hC (M := CModPiSq) (Φ := L.face) (X := L.defect) L.face_swap_first L.face_swap_second L.defect_two (L.face_cross h)
  rw [Finset.sum_congr rfl fun i _ => L.sum_flags_tile i, Finset.sum_sub_distrib, this]
  module

end TileLabels

end QOU.HyperbolicVolume.Neumann

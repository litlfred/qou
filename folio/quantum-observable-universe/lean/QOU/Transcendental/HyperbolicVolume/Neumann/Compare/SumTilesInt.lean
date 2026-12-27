import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt

/-!
# From the flags of a gluing to its tetrahedra: the integrals

For points on the tetrahedra of a gluing that are moved to each other across the faces by a group that preserves the density, the signed sum of
the integrals over all flags is the sum over the tetrahedra.

Archimedean step: T3 sum_wint_flags
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

variable {n : ℕ} {G : Gluing n}

/-- **The integrals over the flags of a gluing.** -/
theorem sum_wint_flags (h : G.WellFormed) {κ : (Fin 3 → ℝ) → ℂ} (hm : AEStronglyMeasurable (relDensity κ) H3.vol) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    {Γ : Type} [Group Γ] (ψ : Γ →* SL2) (hi : ∀ g y, relDensity κ (smulH (ψ g) y) = relDensity κ y) (P : Fin n → TilePt → H3 ⊕ Option ℂ)
    (γ : Fin n → Fin 4 → Γ) (hP : ∀ i k t, OnFace k t → (∀ r, t = e r → ¬ r.IsDiag) → P (G.partner i k).1 (t.map (G.perm i k)) = smulV (ψ (γ i k)) (P i t)) :
    ∑ i, ∑ σ : Perm (Fin 4), (Perm.sign σ : ℤ) • wint κ (lift ∘ P i ∘ ![v (σ 0), e s(σ 0, σ 1), f (σ 3), o]) =
      ∑ i, wint κ (lift ∘ P i ∘ ![v 0, v 1, v 2, v 3]) := by
  obtain ⟨-, -, w3, w4, w5⟩ := wint_props hm hB
  let D : Fin n → TilePt → TilePt → TilePt → TilePt → ℂ := fun i a b c d => wint κ (lift ∘ P i ∘ ![a, b, c, d])
  have five : ∀ i a b c d t, MathlibExt.FlagTetrahedron.Five (D i) a b c d t := fun i a b c d t => by
    have := w4 (P i ∘ ![a, b, c, d, t])
    rw [Fin.sum_univ_five] at this
    have e0 : (![a, b, c, d, t] : Fin 5 → TilePt) ∘ Fin.succAbove 0 = ![b, c, d, t] := by ext j; fin_cases j <;> rfl
    have e1 : (![a, b, c, d, t] : Fin 5 → TilePt) ∘ Fin.succAbove 1 = ![a, c, d, t] := by ext j; fin_cases j <;> rfl
    have e2 : (![a, b, c, d, t] : Fin 5 → TilePt) ∘ Fin.succAbove 2 = ![a, b, d, t] := by ext j; fin_cases j <;> rfl
    have e3 : (![a, b, c, d, t] : Fin 5 → TilePt) ∘ Fin.succAbove 3 = ![a, b, c, t] := by ext j; fin_cases j <;> rfl
    have e4 : (![a, b, c, d, t] : Fin 5 → TilePt) ∘ Fin.succAbove 4 = ![a, b, c, d] := by ext j; fin_cases j <;> rfl
    simp only [Function.comp_assoc, e0, e1, e2, e3, e4] at this
    unfold MathlibExt.FlagTetrahedron.Five
    simp only [D]
    rw [← this]
    simp only [Fin.val_zero, Fin.val_one, Fin.val_two, show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl]
    ring
  have s1 : ∀ i a b c d, D i b a c d = -D i a b c d := fun i a b c d => by
    have := w3 (P i ∘ ![a, b, c, d]) (swap 0 1)
    rw [Function.comp_assoc, show (![a, b, c, d] : Fin 4 → TilePt) ∘ (swap 0 1 : Perm (Fin 4)) = ![b, a, c, d] by
      ext j; fin_cases j <;> rfl] at this
    simpa using this
  have s2 : ∀ i a b c d, D i a c b d = -D i a b c d := fun i a b c d => by
    have := w3 (P i ∘ ![a, b, c, d]) (swap 1 2)
    rw [Function.comp_assoc, show (![a, b, c, d] : Fin 4 → TilePt) ∘ (swap 1 2 : Perm (Fin 4)) = ![a, c, b, d] by
      ext j; fin_cases j <;> rfl] at this
    simpa using this
  obtain ⟨C, hC⟩ := exists_sum_faces h
  have hE : ∀ a b : Fin 4, e s(a, b) = e s(b, a) := fun a b => congrArg e Sym2.eq_swap
  have key := hC (M := ℂ) (κ := 0) (Φ := fun i => MathlibExt.FlagTetrahedron.faceTerm (D i) v (fun a b => e s(a, b)) f) (X := 0)
    (fun i σ => by
      unfold MathlibExt.FlagTetrahedron.faceTerm
      beta_reduce
      rw [s1 i (v (σ 0)) (v (σ 1)) (v (σ 2)), hE (σ 1) (σ 0), s1 i (v (σ 0)) (v (σ 1)) (e _)]
      ring)
    (fun i σ => by
      unfold MathlibExt.FlagTetrahedron.faceTerm
      beta_reduce
      rw [s2 i (v (σ 0)) (v (σ 1)) (v (σ 2)), hE (σ 2) (σ 1), s1 i (v (σ 1)) (v (σ 2)) (e _)]
      ring)
    (fun _ => add_zero _) fun i σ => by
      have ne : ∀ {a b}, a ≠ b → σ a ≠ σ b := fun h e => h (σ.injective e)
      have n03 := ne (show (0 : Fin 4) ≠ 3 by decide)
      have n13 := ne (show (1 : Fin 4) ≠ 3 by decide)
      have n23 := ne (show (2 : Fin 4) ≠ 3 by decide)
      have hg : ∀ s : Fin 4 → TilePt, (∀ q, OnFace (σ 3) (s q)) → (∀ q r, s q = e r → ¬ r.IsDiag) →
          D (G.partner i (σ 3)).1 ((s 0).map (G.perm i (σ 3))) ((s 1).map (G.perm i (σ 3))) ((s 2).map (G.perm i (σ 3))) ((s 3).map (G.perm i (σ 3))) =
            D i (s 0) (s 1) (s 2) (s 3) := fun s hs hd => by
        simp only [D]
        rw [← w5 ψ hi (γ i (σ 3)) (P i ∘ ![s 0, s 1, s 2, s 3])]
        congr 2
        ext j
        fin_cases j <;> exact hP _ _ _ (hs _) (hd _)
      have t1 := hg ![v (σ 0), v (σ 1), v (σ 2), f (σ 3)] (by intro q; fin_cases q <;> simp [OnFace, n03, n13, n23])
        (by intro q; fin_cases q <;> simp)
      have t2 : ∀ x y, x ≠ σ 3 → y ≠ σ 3 → x ≠ y → _ := fun x y h2 h3 h4 => hg ![v x, v y, e s(x, y), f (σ 3)]
        (by intro q; fin_cases q <;> simp [OnFace, h2, h3, h2.symm, h3.symm]) (by intro q; fin_cases q <;> simp [h4])
      have t3 := t2 _ _ n13 n23 (ne (show (1 : Fin 4) ≠ 2 by decide))
      have t4 := t2 _ _ n03 n23 (ne (show (0 : Fin 4) ≠ 2 by decide))
      have t5 := t2 _ _ n03 n13 (ne (show (0 : Fin 4) ≠ 1 by decide))
      simp only [Matrix.cons_val, TilePt.map, Sym2.map_pair_eq] at t1 t3 t4 t5
      unfold MathlibExt.FlagTetrahedron.faceTerm
      beta_reduce
      rw [t1, t3, t4, t5]
      simp
  simp only [smul_zero, add_zero, Pi.zero_apply, Finset.sum_const_zero] at key
  rw [Finset.sum_congr rfl fun i _ => MathlibExt.FlagTetrahedron.sum_flags (R := D i) (V := v) (E := fun a b => e s(a, b)) (F := f) (O := o) hE
    (five i _ _ _ _ _) (fun _ _ _ _ _ _ _ _ _ => five i _ _ _ _ _) fun _ _ _ _ _ _ => five i _ _ _ _ _, Finset.sum_sub_distrib, key, sub_zero]

end QOU.HyperbolicVolume.Neumann

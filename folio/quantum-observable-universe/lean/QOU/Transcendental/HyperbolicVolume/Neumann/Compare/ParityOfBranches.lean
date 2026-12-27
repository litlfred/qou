import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueFormula
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ParityOfBranches.IsTangentBranch

/-!
# The terms from the branches do not depend on the surgery

Archimedean step: T1 LabelData.exists_even
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open MathlibExt.PermFourWeight QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ Γ' : Subgroup SL2C} {z z' : Fin n → ℂ}

/-- **The terms from the branches** of two surgeries differ by an even number. -/
theorem LabelData.exists_even (E : LabelData h Γ z) (E' : LabelData h Γ' z') {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * (Real.pi * I))
    (he' : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z') φ = 2 * (Real.pi * I)) {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'')
    {N N' : Fin n × Fin 3 → ℤ} (hN : ∀ x, E.L.edgeLog x = logParam z x + N x * (Real.pi * I)) (hN1 : ∀ i, ∑ c, N (i, c) = -1)
    (hN2 : ∀ i, (N (i, 0) : ZMod 2) = numA (E.L.sign i) ∧ (N (i, 1) : ZMod 2) = numB (E.L.sign i))
    (hN' : ∀ x, E'.L.edgeLog x = logParam z' x + N' x * (Real.pi * I)) (hN1' : ∀ i, ∑ c, N' (i, c) = -1)
    (hN2' : ∀ i, (N' (i, 0) : ZMod 2) = numA (E'.L.sign i) ∧ (N' (i, 1) : ZMod 2) = numB (E'.L.sign i)) :
    ∃ j : ℤ, (∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) + E.L.total N) - (∑ i, (N' (i, 1) * c' i + N' (i, 0) * c'' i) + E'.L.total N') = 2 * j := by
  obtain ⟨t1, p1⟩ := E.isTangent_branch he hc hN hN1
  obtain ⟨t2, p2⟩ := E'.isTangent_branch he' hc hN' hN1'
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have hν : IsTangent G fun k => (logTriple 1 c' c'' k + (N k : ℂ)) - 1 * (logTriple 1 c' c'' k + N' k) := by
    refine ⟨fun i => ?_, fun φ hφ => ?_⟩
    · rw [sum_sub_distrib, t1.tet, ← mul_sum, t2.tet]; ring
    · rw [edgeSum_sub_mul, t1.edge φ hφ, t2.edge φ hφ]; ring
  have key := hν.symplectic h48 h hB t2
  choose a1 ha1 using fun j => p1 (l j) (hc.l j)
  choose b1 hb1 using fun j => p1 (m j) (hc.m j)
  choose a2 ha2 using fun j => p2 (l j) (hc.l j)
  choose b2 hb2 using fun j => p2 (m j) (hc.m j)
  simp only [eval_sub_mul, ha1, hb1, ha2, hb2] at key
  have k1 : omega (fun k => (logTriple 1 c' c'' k + (N k : ℂ)) - 1 * (logTriple 1 c' c'' k + N' k)) (fun k => logTriple 1 c' c'' k + (N' k : ℂ)) =
      (∑ i, (N (i, 1) * c' i + N (i, 0) * c'' i) - ∑ i, (N' (i, 1) * c' i + N' (i, 0) * c'' i)) +
        ((∑ i, (N (i, 1) * N' (i, 0) - N (i, 0) * N' (i, 1)) : ℤ) : ℂ) := by
    push_cast
    rw [omega, ← sum_sub_distrib, ← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    show (-c'' i + (N (i, 1) : ℂ) - 1 * (-c'' i + N' (i, 1))) * (c' i + N' (i, 0)) - (c' i + (N (i, 0) : ℂ) - 1 * (c' i + N' (i, 0))) * (-c'' i + N' (i, 1)) = _
    ring
  -- the parity
  obtain ⟨S, hS, hSχ⟩ := E.exists_signs
  obtain ⟨T, hT, hTχ⟩ := E'.exists_signs
  obtain ⟨U⟩ := E.exists_directions
  have htot := QOU.Core.GluingSignParity.total h S T U
  have hχ : ∀ p : Fin n × Fin 4, ∑ a ∈ univ.erase p.2, (S.χ p.1 p.2 a + T.χ p.1 p.2 a) =
      ((∑ a ∈ univ.erase p.2, E.L.χ p.1 p.2 a : ℤ) : ZMod 2) + ((∑ a ∈ univ.erase p.2, E'.L.χ p.1 p.2 a : ℤ) : ZMod 2) := fun p => by
    push_cast
    rw [← sum_add_distrib]
    exact sum_congr rfl fun a ha => by rw [hSχ _ _ _ (mem_erase.1 ha).1, hTχ _ _ _ (mem_erase.1 ha).1]
  have hpar : ((E.L.total N - E'.L.total N' - ∑ i, (N (i, 1) * N' (i, 0) - N (i, 0) * N' (i, 1)) : ℤ) : ZMod 2) = 0 := by
    rw [← htot, sum_congr rfl fun p _ => hχ p]
    unfold TileLabels.total
    rw [hS, hT]
    push_cast
    rw [sum_add_distrib (s := faceRep G)]
    refine parity_aux _ _ _ _ _ _ fun i => ?_
    rw [E.L.sign_eq, E.L.sign_eq, E'.L.sign_eq, E'.L.sign_eq, (hN2 i).1, (hN2 i).2, (hN2' i).1, (hN2' i).2]
    unfold numA numB
    rw [← sub_eq_zero, CharTwo.sub_eq_add]
    ring_nf
    simp only [show (2 : ZMod 2) = 0 from rfl, show (4 : ZMod 2) = 0 from rfl, mul_zero, add_zero]
  obtain ⟨r, hr⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 hpar
  refine ⟨r + ∑ j, ((b1 j - b2 j) * a2 j - (a1 j - a2 j) * b2 j), ?_⟩
  have hr' := congrArg (Int.cast (R := ℂ)) hr
  rw [k1] at key
  push_cast at hr' key ⊢
  have k3 : ∑ j, ((2 * (b1 j : ℂ) - 1 * (2 * b2 j)) * (2 * a2 j) - (2 * a1 j - 1 * (2 * a2 j)) * (2 * b2 j)) =
      4 * ∑ j, (((b1 j : ℂ) - b2 j) * a2 j - (a1 j - a2 j) * b2 j) := by
    rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
  rw [k3] at key
  linear_combination key / 2 + hr'

end QOU.HyperbolicVolume.Neumann

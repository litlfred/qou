import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TriangleTurn

/-!
# The term of an edge is well defined

Archimedean step: T3 turnValue_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {u u' : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- The logarithms are smooth along the edge. -/
theorem IsEdgeTurn.smooth {L : LabelSystem u A} {L' : LabelSystem u' A} {m n : A} {φ : (Fin 3 → ℝ) → ℂ} {k s : A → ℤ} (h : IsEdgeTurn L L' m n φ k s) :
    ∃ W : Set ℝ, IsOpen W ∧ Icc 0 1 ⊆ W ∧ ContDiffOn ℝ 1 (fun t => L.l m (edgePt (L.pos m) (L.pos n) t)) W ∧
      ContDiffOn ℝ 1 (fun t => L'.l m (edgePt (L.pos m) (L.pos n) t)) W := by
  obtain ⟨β', hβ⟩ := h
  let v : Fin 3 → Fin 3 → ℝ := ![L.pos m, L.pos n, L.pos n]
  obtain ⟨hVo, hP, -⟩ := contDiffOn_straightPt v
  have hO : IsOpen ({q | 0 < rad v q} ∩ straightPt v ⁻¹' (L.N m ∩ L'.N m)) := hP.continuousOn.isOpen_inter_preimage hVo ((L.isOpen m).inter (L'.isOpen m))
  have hj : ContDiff ℝ 1 fun t : ℝ => (![t, 0] : Fin 2 → ℝ) := contDiff_pi.2 fun j => by
    fin_cases j
    exacts [contDiff_id, contDiff_const]
  have hP1 : ContDiffOn ℝ 1 (straightPt v) {q | 0 < rad v q} := hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (1 : ℕ∞) ≤ ⊤))
  refine ⟨_, hO.preimage hj.continuous, fun t ht => ⟨(hβ t ht).1, ((hβ t ht).2.2 m (Or.inl rfl)).1⟩, ?_, ?_⟩
  · exact ((L.smooth m).of_le (by norm_num)).comp (hP1.comp hj.contDiffOn fun t ht => ht.1) fun t ht => ht.2.1
  · exact ((L'.smooth m).of_le (by norm_num)).comp (hP1.comp hj.contDiffOn fun t ht => ht.1) fun t ht => ht.2.2

/-- **The term of an edge is well defined.** -/
theorem turnValue_eq {L : LabelSystem u A} {L' : LabelSystem u' A} {m n : A} {φ φ' : (Fin 3 → ℝ) → ℂ} {k k' s s' : A → ℤ}
    (h : IsEdgeTurn L L' m n φ k s) (h' : IsEdgeTurn L L' m n φ' k' s') : turnValue L φ' k' s' m n = turnValue L φ k s m n := by
  obtain ⟨W, hW, hS, hF, hF'⟩ := h.smooth
  obtain ⟨β, hβ⟩ := h
  obtain ⟨β', hβ'⟩ := h'
  let e := edgePt (L.pos m) (L.pos n)
  let D : ℝ → ℂ := fun t => L.l m (e t) - L'.l m (e t)
  have hpi : (Real.pi : ℂ) * Complex.I ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.2 Real.pi_ne_zero) Complex.I_ne_zero
  have e1 : ∀ i, i = m ∨ i = n → ∀ t ∈ Icc (0 : ℝ) 1, φ' (e t) = φ (e t) + (k' i - k i : ℤ) * (Real.pi * Complex.I) := fun i hi t ht => by
    have a := ((hβ t ht).2.2 i hi).2.1
    have b := ((hβ' t ht).2.2 i hi).2.1
    push_cast
    linear_combination b - a
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hkn : k' n = k n + (k' m - k m) := by
    have a := (e1 n (Or.inr rfl) 0 h0).symm.trans (e1 m (Or.inl rfl) 0 h0)
    have b := mul_right_cancel₀ hpi (add_left_cancel a)
    have c : k' n - k n = k' m - k m := by exact_mod_cast b
    omega
  -- the signs
  have hsn : ∃ t : ℤ, s' n = s n + (s' m - s m) + 2 * t := by
    obtain ⟨-, a, b⟩ := hβ 0 h0
    obtain ⟨-, a', b'⟩ := hβ' 0 h0
    obtain ⟨ε, hε, hf⟩ : ∃ ε : ℂ, ε ≠ 0 ∧ ∀ i, columnForm (L.x i) β' (e 0) = ε * columnForm (L.x i) β (e 0) := by
      rcases a'.symm.trans a with g | g
      · exact ⟨1, one_ne_zero, fun i => by simp only [columnForm]; rw [show β' (e 0) = β (e 0) from g]; ring⟩
      · refine ⟨-1, by norm_num, fun i => ?_⟩
        simp only [columnForm]
        rw [show β' (e 0) = -β (e 0) from g]
        show L.x i 0 * -(β (e 0) 0 1) + L.x i 1 * -(β (e 0) 1 1) = _
        ring
    have hr : ∀ i, i = m ∨ i = n → Complex.exp (-(k' i - k i : ℤ) * (Real.pi * Complex.I) - (s' i - s i : ℤ) * (Real.pi * Complex.I)) = ε := fun i hi => by
      have g1 := (b i hi).2.2
      have g2 := (b' i hi).2.2
      rw [show φ' (edgePt (L.pos m) (L.pos n) 0) = _ from e1 i hi 0 h0] at g2
      rw [show columnForm (L.x i) β' (edgePt (L.pos m) (L.pos n) 0) = _ from hf i, ← g1] at g2
      have g3 := Complex.exp_ne_zero (L.l i (edgePt (L.pos m) (L.pos n) 0) - φ (edgePt (L.pos m) (L.pos n) 0) - s i * (Real.pi * Complex.I))
      refine mul_right_cancel₀ g3 (Eq.trans ?_ g2)
      rw [← Complex.exp_add]
      congr 1
      push_cast
      ring
    have g4 := (hr n (Or.inr rfl)).trans (hr m (Or.inl rfl)).symm
    obtain ⟨t, ht⟩ := Complex.exp_eq_exp_iff_exists_int.1 g4
    refine ⟨-t, ?_⟩
    have g5 : ((s' n - s n : ℤ) : ℂ) * (Real.pi * Complex.I) = ((s' m - s m - 2 * t : ℤ) : ℂ) * (Real.pi * Complex.I) := by
      rw [hkn] at ht
      push_cast at ht ⊢
      linear_combination -ht
    have g6 := mul_right_cancel₀ hpi g5
    have g7 : s' n - s n = s' m - s m - 2 * t := by exact_mod_cast g6
    omega
  obtain ⟨t, ht⟩ := hsn
  -- the smooth representative
  have hφ : ContDiffOn ℝ 1 (fun t => D t + k m * (Real.pi * Complex.I)) W := (hF.sub hF').add contDiffOn_const
  have c1 : ∀ t ∈ Icc (0 : ℝ) 1, φ (e t) = (D t + k m * (Real.pi * Complex.I)) + (0 : ℤ) * (Real.pi * Complex.I) := fun t ht => by
    have a := ((hβ t ht).2.2 m (Or.inl rfl)).2.1
    simp only [D, Int.cast_zero, zero_mul, add_zero]
    linear_combination a
  have c2 : ∀ t ∈ Icc (0 : ℝ) 1, φ' (e t) = (D t + k m * (Real.pi * Complex.I)) + (k' m - k m : ℤ) * (Real.pi * Complex.I) := fun t ht => by
    rw [e1 m (Or.inl rfl) t ht, c1 t ht, Int.cast_zero, zero_mul, add_zero]
  have d1 := edgeValue_eq (c := L.c) (F := fun i t => L.l i (e t)) (φ' := fun t => φ (e t)) (k := k) (k' := k) (s := s) (s' := s) (i := m) (j := n) hW hS hF hφ
    0 0 0 0 c1 (by simp) (by simp) (by simp) (by simp)
  have d2 := edgeValue_eq (c := L.c) (F := fun i t => L.l i (e t)) (φ' := fun t => φ' (e t)) (k := k) (k' := k') (s := s) (s' := s') (i := m) (j := n) hW hS hF hφ
    (k' m - k m) (s' m - s m) 0 t c2 (by ring) hkn (by ring) ht
  exact d2.trans d1.symm

end QOU.HyperbolicVolume.Neumann

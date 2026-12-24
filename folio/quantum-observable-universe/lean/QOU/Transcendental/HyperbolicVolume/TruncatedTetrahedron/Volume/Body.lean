import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# The volume of the truncated tetrahedron as a sum over boundary triangles

Archimedean step: T3 ae_surface_eq
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

/-- The coordinates in a basis are given by linear functionals. -/
theorem exists_dual {K : Fin 4 → ℝ × ℂ × ℝ} (hK : det4 K ≠ 0) : ∃ w : Fin 4 → Fin 4 → ℝ,
    (∀ Y, Y = ∑ i, lin (w i) Y • K i) ∧ ∀ i j, lin (w i) (K j) = if j = i then 1 else 0 := by
  have e : ∀ i Y, det4 (Function.update K i Y) = lin ![det4 (Function.update K i (1, 0, 0)),
      det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
      det4 (Function.update K i (0, 0, 1))] Y := by
    intro i Y
    fin_cases i <;> simp only [lin, det4, d4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Function.update_self, ne_eq, Fin.reduceEq, not_false_eq_true, Function.update_of_ne,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Complex.zero_re, Complex.zero_im,
      Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im] <;> ring
  refine ⟨fun i m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
      det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
      det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m, ?_, ?_⟩
  · intro Y
    have h : ∀ i, lin (fun m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
        det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
        det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m) Y =
        (det4 K)⁻¹ * det4 (Function.update K i Y) := fun i => by
      rw [e i Y]; simp only [lin]; ring
    simp only [h, mul_smul, ← Finset.smul_sum]
    rw [← det4_smul_eq_sum, smul_smul, inv_mul_cancel₀ hK, one_smul]
  · intro i j
    have h : lin (fun m => (det4 K)⁻¹ * (![det4 (Function.update K i (1, 0, 0)),
        det4 (Function.update K i (0, 1, 0)), det4 (Function.update K i (0, Complex.I, 0)),
        det4 (Function.update K i (0, 0, 1))] : Fin 4 → ℝ) m) (K j) =
        (det4 K)⁻¹ * det4 (Function.update K i (K j)) := by
      rw [e i (K j)]; simp only [lin]; ring
    rw [h]
    split_ifs with hij
    · rw [hij, Function.update_eq_self, inv_mul_cancel₀ hK]
    · have h0 : det4 (Function.update K i (K j)) = 0 :=
        det4_eq_zero_of_eq (Function.update K i (K j)) (Ne.symm hij) (by
          rw [Function.update_self, Function.update_of_ne hij])
      rw [h0, mul_zero]

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ}

/-- The planes `xᵢ = ∑ aᵢⱼ xⱼ` have volume zero. -/
theorem ae_ne_off (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0) (a : Fin 4 → Fin 4 → ℝ) :
    ∀ᵐ p ∂H3.vol, ∀ i, lin (w i) (liftH p) ≠ off a (fun j => lin (w j) (liftH p)) i := by
  rw [ae_all_iff]
  intro i
  set v : Fin 4 → ℝ := fun m => w i m - ∑ j, if j = i then 0 else a i j * w j m with hv
  have e : ∀ Y, lin v Y = lin (w i) Y - off a (fun j => lin (w j) Y) i := by
    intro Y
    simp only [lin, v, off, Fin.sum_univ_four]
    split_ifs <;> ring
  have h0 : v ≠ 0 := by
    intro h
    have h1 := e (K i)
    rw [h, hw, if_pos rfl, off, Finset.sum_eq_zero] at h1
    · simp [lin] at h1
    · intro j _
      split_ifs with hj
      · rfl
      · rw [hw, if_neg (Ne.symm hj), mul_zero]
  filter_upwards [compl_mem_ae_iff.2 (vol_lin_null h0)] with p hp h
  exact hp (show lin v (liftH p) = 0 by rw [e, h, sub_self])

theorem corner_iff {a : Fin 4 → Fin 4 → ℝ} (ha : ∀ i j, 0 < a i j) (x : Fin 4 → ℝ) :
    (((0 ≤ x 1 ∧ 0 ≤ x 2 ∧ 0 ≤ x 3) ∧ a 0 1 * x 1 + a 0 2 * x 2 + a 0 3 * x 3 ≤ x 0) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 0 ≤ x 0) ∧
    (((0 ≤ x 0 ∧ 0 ≤ x 3 ∧ 0 ≤ x 2) ∧ a 1 0 * x 0 + a 1 3 * x 3 + a 1 2 * x 2 ≤ x 1) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 1 ≤ x 1) ∧
    (((0 ≤ x 3 ∧ 0 ≤ x 0 ∧ 0 ≤ x 1) ∧ a 2 3 * x 3 + a 2 0 * x 0 + a 2 1 * x 1 ≤ x 2) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 2 ≤ x 2) ∧
    (((0 ≤ x 2 ∧ 0 ≤ x 1 ∧ 0 ≤ x 0) ∧ a 3 2 * x 2 + a 3 1 * x 1 + a 3 0 * x 0 ≤ x 3) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 3 ≤ x 3) := by
  have e0 : off a x 0 = a 0 1 * x 1 + a 0 2 * x 2 + a 0 3 * x 3 := by
    simp [off, Fin.sum_univ_four]
  have e1 : off a x 1 = a 1 0 * x 0 + a 1 3 * x 3 + a 1 2 * x 2 := by
    simp [off, Fin.sum_univ_four]; ring
  have e2 : off a x 2 = a 2 3 * x 3 + a 2 0 * x 0 + a 2 1 * x 1 := by
    simp [off, Fin.sum_univ_four]; ring
  have e3 : off a x 3 = a 3 2 * x 2 + a 3 1 * x 1 + a 3 0 * x 0 := by
    simp [off, Fin.sum_univ_four]; ring
  have key : ∀ i j k l : Fin 4, (0 ≤ x j ∧ 0 ≤ x k ∧ 0 ≤ x l) →
      a i j * x j + a i k * x k + a i l * x l ≤ x i → 0 ≤ x i := by
    rintro i j k l ⟨hj, hk, hl⟩ h
    have := mul_nonneg (ha i j).le hj
    have := mul_nonneg (ha i k).le hk
    have := mul_nonneg (ha i l).le hl
    linarith
  rw [e0, e1, e2, e3, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ,
    Fin.forall_fin_succ]
  simp only [IsEmpty.forall_iff, and_true]
  refine ⟨⟨fun h => ⟨⟨key 0 1 2 3 h.1 h.2, h.1⟩, h.2⟩, fun h => ⟨h.1.2, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.1, key 1 0 3 2 h.1 h.2, h.1.2.2, h.1.2.1⟩, h.2⟩,
      fun h => ⟨⟨h.1.1, h.1.2.2.2, h.1.2.2.1⟩, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.2.1, h.1.2.2, key 2 3 0 1 h.1 h.2, h.1.1⟩, h.2⟩,
      fun h => ⟨⟨h.1.2.2.2, h.1.1, h.1.2.1⟩, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.2.2, h.1.2.1, h.1.1, key 3 2 1 0 h.1 h.2⟩, h.2⟩,
      fun h => ⟨⟨h.1.2.2.1, h.1.2.1, h.1.1⟩, h.2⟩⟩⟩

/-- **The surface sums in coordinates.** -/
theorem ae_surface_eq {s c r : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}
    (hK : det4 K ≠ 0) (hs : ∀ i j, 0 < s i j) (hsym : ∀ i j, s i j = s j i)
    (hr : ∀ i j, r i j = (s i j)⁻¹) (hc : ∀ i j, 1 ≤ c i j) (hsc : ∀ i j, s i j ≤ c i j)
    (hcr : ∀ i j, c i j ≤ r i j) (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q)
    (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i)
    (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0) :
    ∀ᵐ p ∂H3.vol, let x := fun j => lin (w j) (liftH p)
      (surface (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) =
        ((SignType.sign (det4 K) : SignType) : ℝ) *
        (2 * (if (∀ i, 0 ≤ x i) ∧ ∀ i, x i ≤ off c x i then 1 else 0) +
        ∑ i, ((if (∀ j, 0 ≤ x j) ∧ off c x i < x i ∧ x i < off r x i then (1 : ℝ) else 0) -
          if (∀ j, 0 ≤ x j) ∧ off s x i < x i ∧ x i < off c x i then 1 else 0))) ∧
      outer (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) =
        ((SignType.sign (det4 K) : SignType) : ℝ) * ((if ∀ i, 0 ≤ x i then (1 : ℝ) else 0) -
          ∑ i, if (∀ j, 0 ≤ x j) ∧ off r x i ≤ x i then 1 else 0) := by
  filter_upwards [ae_surface_coneSign hK hs hy hq, ae_ne_off hw s, ae_ne_off hw c, ae_ne_off hw r]
    with p hp h₁ h₂ h₃
  intro x
  obtain ⟨hp1, hp2⟩ := hp
  have hx : liftH p = ∑ i, x i • K i := hw₁ _
  have d0 : d4 (K 0) (K 1) (K 2) (K 3) ≠ 0 := hK
  have d1 : d4 (K 1) (K 0) (K 3) (K 2) = det4 K := by unfold det4 d4; ring
  have d2 : d4 (K 2) (K 3) (K 0) (K 1) = det4 K := by unfold det4 d4; ring
  have d3 : d4 (K 3) (K 2) (K 1) (K 0) = det4 K := by unfold det4 d4; ring
  rw [Fin.sum_univ_four] at hx
  have x0 : liftH p = x 0 • K 0 + x 1 • K 1 + x 2 • K 2 + x 3 • K 3 := hx
  have x1 : liftH p = x 1 • K 1 + x 0 • K 0 + x 3 • K 3 + x 2 • K 2 := by rw [hx]; abel
  have x2 : liftH p = x 2 • K 2 + x 3 • K 3 + x 0 • K 0 + x 1 • K 1 := by rw [hx]; abel
  have x3 : liftH p = x 3 • K 3 + x 2 • K 2 + x 1 • K 1 + x 0 • K 0 := by rw [hx]; abel
  have n0 := coneSign_near d0 (hs 0 1) (hs 0 2) (hs 0 3) x0
  have n1 := coneSign_near (by rw [d1]; exact hK) (hs 1 0) (hs 1 3) (hs 1 2) x1
  have n2 := coneSign_near (by rw [d2]; exact hK) (hs 2 3) (hs 2 0) (hs 2 1) x2
  have n3 := coneSign_near (by rw [d3]; exact hK) (hs 3 2) (hs 3 1) (hs 3 0) x3
  have f0 := coneSign_far (a := s 1 0) (b := s 2 0) (c := s 3 0) d0 x0
  have f1 := coneSign_far (a := s 0 1) (b := s 3 1) (c := s 2 1) (by rw [d1]; exact hK) x1
  have f2 := coneSign_far (a := s 3 2) (b := s 0 2) (c := s 1 2) (by rw [d2]; exact hK) x2
  have f3 := coneSign_far (a := s 2 3) (b := s 1 3) (c := s 0 3) (by rw [d3]; exact hK) x3
  have hbig := coneSign_coords hK (hw₁ (liftH p))
  have hrpos : ∀ i j, 0 < r i j := fun i j => by rw [hr]; exact inv_pos.2 (hs i j)
  obtain ⟨r0, r1, r2, r3⟩ := corner_iff hrpos x
  obtain ⟨s0, s1, s2, s3⟩ := corner_iff hs x
  simp only [← hr] at n0 n1 n2 n3
  rw [if_congr r0 rfl rfl] at n0
  rw [if_congr r1 rfl rfl, d1] at n1
  rw [if_congr r2 rfl rfl, d2] at n2
  rw [if_congr r3 rfl rfl, d3] at n3
  rw [hsym 0 1, hsym 0 2, hsym 0 3] at s0
  rw [hsym 1 0, hsym 1 3, hsym 1 2] at s1
  rw [hsym 2 3, hsym 2 0, hsym 2 1] at s2
  rw [hsym 3 2, hsym 3 1, hsym 3 0] at s3
  rw [if_congr s0 rfl rfl] at f0
  rw [if_congr s1 rfl rfl, d1] at f1
  rw [if_congr s2 rfl rfl, d2] at f2
  rw [if_congr s3 rfl rfl, d3] at f3
  have hreg := indicator_regions hc hsc hcr h₁ h₂ h₃
  have e0 : d4 (K 0) (K 1) (K 2) (K 3) = det4 K := rfl
  rw [e0] at n0 f0
  constructor
  · rw [← hp1, ← hreg]
    simp only [edgePt]
    rw [hbig, n0, n1, n2, n3, f0, f1, f2, f3, Fin.sum_univ_four, Fin.sum_univ_four]
    ring
  · rw [← hp2]
    simp only [edgePt]
    rw [hbig, n0, n1, n2, n3, Fin.sum_univ_four]
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

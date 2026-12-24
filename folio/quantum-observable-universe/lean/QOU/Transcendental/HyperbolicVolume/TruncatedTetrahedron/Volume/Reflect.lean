import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Body

/-!
# The two halves of a prism have the same volume

The reflection in the truncating plane at the vertex `i` changes the coordinate `xᵢ` to
`2 ∑ cᵢⱼ xⱼ - xᵢ` and keeps the others, so it exchanges the two halves of the prism.

Archimedean step: T3 vol_prism_halves
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedRegions

/-- The reflection in the plane orthogonal to `N`, for `Bf N N = -1`. -/
noncomputable def refl (N : ℝ × ℂ × ℝ) : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ where
  toFun Y := Y + (2 * Bf N Y) • N
  map_add' X Y := by
    have : Bf N (X + Y) = Bf N X + Bf N Y := by
      simp only [Bf, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring
    rw [this]; module
  map_smul' r X := by
    have : Bf N (r • X) = r * Bf N X := by
      simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
      ring
    rw [this, RingHom.id_apply]; module

theorem refl_apply (N Y : ℝ × ℂ × ℝ) : refl N Y = Y + (2 * Bf N Y) • N := rfl

theorem Bf_add_smul (A B N : ℝ × ℂ × ℝ) (a b : ℝ) :
    Bf (A + a • N) (B + b • N) = Bf A B + b * Bf N A + a * Bf N B + a * b * Bf N N := by
  simp only [Bf, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

theorem Bf_refl {N : ℝ × ℂ × ℝ} (hN : Bf N N = -1) (X Y : ℝ × ℂ × ℝ) :
    Bf (refl N X) (refl N Y) = Bf X Y := by
  rw [refl_apply, refl_apply, Bf_add_smul, hN]; ring

theorem refl_refl {N : ℝ × ℂ × ℝ} (hN : Bf N N = -1) (X : ℝ × ℂ × ℝ) :
    refl N (refl N X) = X := by
  have h : Bf N (refl N X) = -Bf N X := by
    have := Bf_add_smul 0 X N 1 (2 * Bf N X)
    rw [refl_apply]
    simp only [zero_add, one_smul, hN] at this
    rw [this]
    simp only [Bf, Prod.fst_zero, Prod.snd_zero, Complex.zero_re, Complex.zero_im]; ring
  rw [refl_apply (Y := refl N X), h, refl_apply]; module

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ} {s c r : Fin 4 → Fin 4 → ℝ}

/-- A timelike vector that pairs positively with a point lies in the upper sheet. -/
theorem snd_pos_of_Bf_pos {Y : ℝ × ℂ × ℝ} (hQ : 0 < Q Y) {p : H3} (h : 0 < Bf Y (liftH p)) :
    0 < Y.2.2 := by
  by_contra hneg
  have hne : Y.2.2 ≠ 0 := by
    intro h0
    rw [Q_eq, h0] at hQ
    nlinarith [sq_nonneg Y.2.1.re, sq_nonneg Y.2.1.im]
  have hlt : 0 < ((-1 : ℝ) • Y).2.2 := by
    have := lt_of_le_of_ne (not_lt.1 hneg) hne
    simpa using this
  obtain ⟨p', hp', -⟩ := exists_liftH_eq (X := (-1 : ℝ) • Y) (by rw [Q_smul]; simpa using hQ) hlt
  have h1 := Bf_liftH_pos p' p
  rw [hp', smul_smul, show liftH p = (1 : ℝ) • liftH p by rw [one_smul], Bf_smul] at h1
  have h2 := inv_pos.2 hlt
  nlinarith [mul_pos h2 h]

theorem Bf_vertex (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i) (h₁ : ∀ i, Bf (K i) (K i) = -1)
    (h₂ : ∀ i j, i ≠ j → Bf (K i) (K j) = c i j) (i : Fin 4) (Y : ℝ × ℂ × ℝ) :
    Bf (K i) Y = off c (fun j => lin (w j) Y) i - lin (w i) Y := by
  have e : ∀ (N : ℝ × ℂ × ℝ) (x : Fin 4 → ℝ), Bf N (∑ j, x j • K j) = ∑ j, x j * Bf N (K j) := by
    intro N x
    rw [Fin.sum_univ_four, Fin.sum_univ_four]
    simp only [Bf, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
    ring
  conv_lhs => rw [hw₁ Y, e]
  have h : ∀ j, lin (w j) Y * Bf (K i) (K j) =
      (if j = i then 0 else c i j * lin (w j) Y) - if j = i then lin (w i) Y else 0 := by
    intro j
    split_ifs with hj
    · rw [hj, h₁]; ring
    · rw [h₂ i j (Ne.symm hj)]; ring
  rw [Finset.sum_congr rfl fun j _ => h j, Finset.sum_sub_distrib]
  simp [off]

theorem vol_prism_halves (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i)
    (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0)
    (h₁ : ∀ i, Bf (K i) (K i) = -1) (h₂ : ∀ i j, i ≠ j → Bf (K i) (K j) = c i j)
    (hr : ∀ i j, r i j = 2 * c i j - s i j) (hs : ∀ i j, 0 ≤ s i j) (hc : ∀ i j, 0 ≤ c i j)
    (i : Fin 4) :
    H3.vol {p | (∀ j, 0 ≤ lin (w j) (liftH p)) ∧
        off c (fun j => lin (w j) (liftH p)) i < lin (w i) (liftH p) ∧
        lin (w i) (liftH p) < off r (fun j => lin (w j) (liftH p)) i} =
      H3.vol {p | (∀ j, 0 ≤ lin (w j) (liftH p)) ∧
        off s (fun j => lin (w j) (liftH p)) i < lin (w i) (liftH p) ∧
        lin (w i) (liftH p) < off c (fun j => lin (w j) (liftH p)) i} := by
  set x : ℝ × ℂ × ℝ → Fin 4 → ℝ := fun Y j => lin (w j) Y with hx
  have hoff : ∀ (a : Fin 4 → Fin 4 → ℝ) (y z : Fin 4 → ℝ), (∀ j, j ≠ i → y j = z j) →
      off a y i = off a z i := fun a y z h => by
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs with hj
    · rfl
    · rw [h j hj]
  have hR : ∀ Y j, x (refl (K i) Y) j = if j = i then 2 * off c (x Y) i - x Y i else x Y j := by
    intro Y j
    simp only [x, refl_apply, lin_add, lin_smul, hw, Bf_vertex hw₁ h₁ h₂]
    split_ifs with h h' h'
    · rw [h]; ring
    · exact absurd h.symm h'
    · exact absurd h'.symm h
    · ring
  have hpos : ∀ (a : Fin 4 → Fin 4 → ℝ), (∀ i j, 0 ≤ a i j) → ∀ y : Fin 4 → ℝ,
      (∀ j, j ≠ i → 0 ≤ y j) → off a y i < y i → ∀ j, 0 ≤ y j := by
    intro a ha y hy h j
    by_cases hj : j = i
    · rw [hj]
      refine le_trans (Finset.sum_nonneg fun l _ => ?_) h.le
      split_ifs with hl
      · exact le_rfl
      · exact mul_nonneg (ha i l) (hy l hl)
    · exact hy j hj
  have hroff : ∀ y : Fin 4 → ℝ, off r y i = 2 * off c y i - off s y i := fun y => by
    simp only [off, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs
    · ring
    · rw [hr]; ring
  have key := vol_preimage_lorentz (A := refl (K i)) (B := refl (K i)) (Bf_refl (h₁ i))
    (refl_refl (h₁ i)) (p₀ := ⟨0, 1, one_pos⟩) (snd_pos_of_Bf_pos (p := ⟨0, 1, one_pos⟩) (by
        have := Bf_refl (h₁ i) (liftH ⟨0, 1, one_pos⟩) (liftH ⟨0, 1, one_pos⟩)
        have e : ∀ X : ℝ × ℂ × ℝ, Bf X X = Q X := fun X => by simp only [Bf, Q_eq]; ring
        rw [e, e] at this
        rw [this, Q_liftH]; norm_num) (by
        have := Bf_add_smul (liftH ⟨0, 1, one_pos⟩) (liftH ⟨0, 1, one_pos⟩) (K i)
          (2 * Bf (K i) (liftH ⟨0, 1, one_pos⟩)) 0
        rw [zero_smul, add_zero] at this
        rw [refl_apply, this]
        have h := Bf_liftH_pos ⟨0, 1, one_pos⟩ ⟨0, 1, one_pos⟩
        nlinarith [sq_nonneg (Bf (K i) (liftH ⟨0, 1, one_pos⟩))]))
    (s := {Y | (∀ j, 0 ≤ x Y j) ∧ off s (x Y) i < x Y i ∧ x Y i < off c (x Y) i}) (by
      rintro Y ⟨h1, h2, h3⟩ ρ hρ
      have e : x (ρ • Y) = fun j => ρ * x Y j := funext fun j => lin_smul _ _ _
      have e' : ∀ a : Fin 4 → Fin 4 → ℝ, off a (fun j => ρ * x Y j) i = ρ * off a (x Y) i :=
        fun a => by
          simp only [off, Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          split_ifs <;> ring
      refine ⟨fun j => ?_, ?_, ?_⟩
      · rw [e]; exact mul_nonneg hρ.le (h1 j)
      · rw [e, e']; exact mul_lt_mul_of_pos_left h2 hρ
      · rw [e, e']; exact mul_lt_mul_of_pos_left h3 hρ)
  refine Eq.trans ?_ key
  congr 1
  ext p
  set Y := liftH p
  have hc' : off c (x (refl (K i) Y)) i = off c (x Y) i := hoff c _ _ fun j hj => by
    rw [hR, if_neg hj]
  have hs' : off s (x (refl (K i) Y)) i = off s (x Y) i := hoff s _ _ fun j hj => by
    rw [hR, if_neg hj]
  have hi : x (refl (K i) Y) i = 2 * off c (x Y) i - x Y i := by rw [hR, if_pos rfl]
  change ((∀ j, 0 ≤ x Y j) ∧ off c (x Y) i < x Y i ∧ x Y i < off r (x Y) i) ↔
    (∀ j, 0 ≤ x (refl (K i) Y) j) ∧ off s (x (refl (K i) Y)) i < x (refl (K i) Y) i ∧
      x (refl (K i) Y) i < off c (x (refl (K i) Y)) i
  rw [hroff]
  constructor
  · rintro ⟨h1, h2, h3⟩
    have a : off s (x (refl (K i) Y)) i < x (refl (K i) Y) i := by rw [hs', hi]; linarith
    refine ⟨hpos s hs _ (fun j hj => ?_) a, a, by rw [hc', hi]; linarith⟩
    rw [hR, if_neg hj]; exact h1 j
  · rintro ⟨h1, h2, h3⟩
    rw [hs', hi] at h2
    rw [hc', hi] at h3
    have a : off c (x Y) i < x Y i := by linarith
    refine ⟨hpos c hc _ (fun j hj => ?_) a, a, by linarith⟩
    have := h1 j
    rwa [hR, if_neg hj] at this

end QOU.HyperbolicVolume.TruncatedTetrahedron

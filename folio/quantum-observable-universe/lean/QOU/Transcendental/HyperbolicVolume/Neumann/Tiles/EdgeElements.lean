import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgePoint
import QOU.Core.GluingEdgePotential

/-!
# Going once around an edge

The face pairings of a glued family of ideal tetrahedra are elements of a group that acts freely on `ℍ³`. If the absolute values of the cross ratios
around every edge multiply to `1`, there is a point on every edge that the pairings preserve, and so elements of the group that move the tetrahedra
around an edge to each other.

Archimedean step: T1 exists_edge_elements
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume QOU.Core.MobiusDivisionRing QOU.HyperbolicVolume.Angled Complex
open QOU.Core
open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n}

theorem step_zero_apply (h : G.WellFormed) (x : TetFlag n) : (step h 0 x).1 = x.1 ∧ (step h 0 x).2 0 = x.2 1 ∧ (step h 0 x).2 1 = x.2 0 ∧
    (step h 0 x).2 2 = x.2 2 ∧ (step h 0 x).2 3 = x.2 3 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 0 1 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 0 1 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 0 1 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 0 1 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (2 : Fin 4) ≠ 0 by decide) (show (2 : Fin 4) ≠ 1 by decide),
    swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 0 by decide) (show (3 : Fin 4) ≠ 1 by decide), and_self]

theorem step_one_apply (h : G.WellFormed) (x : TetFlag n) : (step h 1 x).1 = x.1 ∧ (step h 1 x).2 0 = x.2 0 ∧ (step h 1 x).2 1 = x.2 2 ∧
    (step h 1 x).2 2 = x.2 1 ∧ (step h 1 x).2 3 = x.2 3 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 1 2 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 1 2 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 1 2 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 1 2 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 1 by decide) (show (0 : Fin 4) ≠ 2 by decide),
    swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 1 by decide) (show (3 : Fin 4) ≠ 2 by decide), and_self]

theorem step_two_apply (h : G.WellFormed) (x : TetFlag n) : (step h 2 x).1 = x.1 ∧ (step h 2 x).2 0 = x.2 0 ∧ (step h 2 x).2 1 = x.2 1 ∧
    (step h 2 x).2 2 = x.2 3 ∧ (step h 2 x).2 3 = x.2 2 := by
  refine ⟨rfl, ?_⟩
  show (x.2 * swap 2 3 : Perm (Fin 4)) 0 = _ ∧ (x.2 * swap 2 3 : Perm (Fin 4)) 1 = _ ∧ (x.2 * swap 2 3 : Perm (Fin 4)) 2 = _ ∧
    (x.2 * swap 2 3 : Perm (Fin 4)) 3 = _
  simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 2 by decide) (show (0 : Fin 4) ≠ 3 by decide),
    swap_apply_of_ne_of_ne (show (1 : Fin 4) ≠ 2 by decide) (show (1 : Fin 4) ≠ 3 by decide), and_self]

theorem step_three_apply (h : G.WellFormed) (x : TetFlag n) : (step h 3 x).1 = (G.partner x.1 (x.2 3)).1 ∧ ∀ j, (step h 3 x).2 j = G.perm x.1 (x.2 3) (x.2 j) :=
  ⟨rfl, fun _ => rfl⟩

/-- **An equivariant map to a free action gives elements of the group.** -/
theorem exists_elements_of_free {Γ Y F : Type*} [Group Γ] [MulAction Γ Y] (D : F → Y) (hfree : ∀ (γ : Γ) (x : F), γ • D x = D x → γ = 1) :
    ∃ g : F → Γ, ∀ x y γ, D y = γ • D x → g y = γ * g x := by
  choose r hr using fun q : MulAction.orbitRel.Quotient Γ Y => q.exists_rep
  have h1 : ∀ x, ∃ g : Γ, D x = g • r (Quotient.mk _ (D x)) := fun x => by
    have := Quotient.exact (hr (Quotient.mk _ (D x)))
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 this
    exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩
  choose g hg using h1
  refine ⟨g, fun x y γ e => ?_⟩
  have h2 : (Quotient.mk _ (D y) : MulAction.orbitRel.Quotient Γ Y) = Quotient.mk _ (D x) := Quotient.sound (MulAction.orbitRel_apply.2 ⟨γ, e.symm⟩)
  have h3 := hg y
  rw [h2] at h3
  have h4 : r (Quotient.mk _ (D x)) = (g x)⁻¹ • D x := by rw [eq_inv_smul_iff, ← hg]
  have h5 : (γ⁻¹ * (g y * (g x)⁻¹)) • D x = D x := by
    rw [mul_smul, mul_smul, ← h4, ← h3, e, inv_smul_smul]
  have h6 := hfree _ x h5
  rw [inv_mul_eq_one] at h6
  rw [h6, inv_mul_cancel_right]

/-- **The elements around the edges.** -/
theorem exists_edge_elements (h : G.WellFormed) {Γ : Subgroup SL2C} (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {X : Fin n → Fin 4 → Fin 2 → ℂ} (h0 : ∀ i a b, a ≠ b → bracket (X i a) (X i b) ≠ 0) {γ : Fin n → Fin 4 → Γ}
    (hγ : ∀ i k a, a ≠ k → ∃ c : ℂ, ∀ e, (γ i k : SL2C) e 0 * X i a 0 + (γ i k : SL2C) e 1 * X i a 1 = c * X (G.partner i k).1 (G.perm i k a) e)
    {ℓ : Fin n × Fin 3 → ℝ} (hs : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G ℓ φ = 0)
    (hz : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → ℓ (edgeKey (edgeFlag (i, σ))) + Real.log ‖bracket (X i (σ 1)) (X i (σ 2))‖ +
      Real.log ‖bracket (X i (σ 0)) (X i (σ 3))‖ = Real.log ‖bracket (X i (σ 1)) (X i (σ 3))‖ + Real.log ‖bracket (X i (σ 0)) (X i (σ 2))‖) :
    ∃ g : TetFlag n → Γ, (∀ x, g (step h 0 x) = g x) ∧ (∀ x, g (step h 2 x) = g x) ∧ ∀ x, g (step h 3 x) = γ x.1 (x.2 3) * g x := by
  obtain ⟨u, u3, u2, u0⟩ := exists_edge_potential h hs
  let L : TetFlag n → Fin 4 → Fin 4 → ℝ := fun x a b => Real.log ‖bracket (X x.1 (x.2 a)) (X x.1 (x.2 b))‖
  have hL : ∀ x a b, L x a b = L x b a := fun x a b => by
    simp only [L]
    rw [show bracket (X x.1 (x.2 a)) (X x.1 (x.2 b)) = -bracket (X x.1 (x.2 b)) (X x.1 (x.2 a)) by unfold bracket; ring, norm_neg]
  have hσ : ∀ (x : TetFlag n) {a b : Fin 4}, a ≠ b → x.2 a ≠ x.2 b := fun x _ _ hab e => hab (x.2.injective e)
  let μ : TetFlag n → ℝ := fun x => Real.exp ((-u x + L x 1 2 - L x 0 2 - L x 0 1) / 2)
  have hμ : ∀ x, (μ x : ℂ) ≠ 0 := fun x => by exact_mod_cast (Real.exp_pos _).ne'
  have hb : ∀ x : TetFlag n, bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)) ≠ 0 := fun x => h0 _ _ _ (hσ x (by decide))
  let A : TetFlag n → Fin 2 → ℂ := fun x => (μ x : ℂ) • X x.1 (x.2 0)
  let B : TetFlag n → Fin 2 → ℂ := fun x => ((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹ • X x.1 (x.2 1)
  have hAB : ∀ x, bracket (A x) (B x) = 1 := fun x => by
    have h1 := hμ x
    have h2 := hb x
    have : bracket (A x) (B x) = (μ x : ℂ) * ((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹ * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)) := by
      simp only [A, B, bracket, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]
    field_simp
  let D : TetFlag n → Fin 3 → ℝ := fun x => axisPoint (A x) (B x) (hAB x)
  have hexp : ∀ x : TetFlag n, ‖(μ x : ℂ)‖ = μ x := fun x => by rw [Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  have hn : ∀ x : TetFlag n, ∀ a b, a ≠ b → ‖bracket (X x.1 (x.2 a)) (X x.1 (x.2 b))‖ = Real.exp (L x a b) := fun x a b hab =>
    (Real.exp_log (norm_pos_iff.2 (h0 _ _ _ (hσ x hab)))).symm
  have D0 : ∀ x, D (step h 0 x) = D x := fun x => by
    obtain ⟨e1, e2, e3, e4, e5⟩ := step_zero_apply h x
    have h' : bracket (B x) (-A x) = 1 := by rw [← hAB x]; simp only [bracket, Pi.neg_apply]; ring
    refine Eq.trans ?_ (axisPoint_swap (hAB x) h')
    have hm : (μ (step h 0 x) : ℝ) * μ x * Real.exp (L x 0 1) = 1 := by
      simp only [μ, L]
      rw [u0, e1, e2, e3, e4, ← Real.exp_add, ← Real.exp_add, ← Real.exp_zero]
      congr 1
      have := hL x 1 0
      simp only [L] at this
      rw [this]
      ring
    have hy := hμ (step h 0 x)
    have hx := hμ x
    have hbx := hb x
    have sw : bracket (X x.1 (x.2 1)) (X x.1 (x.2 0)) = -bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)) := by unfold bracket; ring
    refine axisPoint_scale h' (hAB _) (a := (μ (step h 0 x) : ℂ) * μ x * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))
      (b := ((μ (step h 0 x) : ℂ) * μ x * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹) ?_ ?_ ?_
    · simp only [A, B]
      rw [e1, e2, smul_smul]
      congr 1
      field_simp
    · simp only [A, B]
      rw [e1, e2, e3, sw, ← neg_smul, smul_smul]
      congr 1
      field_simp
    · rw [norm_mul, norm_mul, hexp, hexp, hn x 0 1 (by decide)]
      exact hm
  have D2 : ∀ x, D (step h 2 x) = D x := fun x => by
    obtain ⟨e1, e2, e3, e4, e5⟩ := step_two_apply h x
    have hℓ : sgn x • ℓ (edgeKey (edgeFlag x)) + L x 1 2 + L x 0 3 = L x 1 3 + L x 0 2 := by
      obtain ⟨i, σ⟩ := x
      rcases Int.units_eq_one_or (Perm.sign σ) with q | q
      · have := hz i σ q
        simp only [GluingFlags.sgn, q, Units.val_one, one_smul, L]
        exact this
      · have := hz i (σ * swap 2 3) (by rw [Perm.sign_mul, q, Perm.sign_swap (by decide)]; rfl)
        have t0 : (σ * swap 2 3 : Perm (Fin 4)) 0 = σ 0 := e2
        have t1 : (σ * swap 2 3 : Perm (Fin 4)) 1 = σ 1 := e3
        have t2 : (σ * swap 2 3 : Perm (Fin 4)) 2 = σ 3 := e4
        have t3 : (σ * swap 2 3 : Perm (Fin 4)) 3 = σ 2 := e5
        have hsy : ∀ a b : Fin 4, edgeLabel a b = edgeLabel b a := by decide
        have hk : edgeKey (edgeFlag (i, σ * swap 2 3)) = edgeKey (edgeFlag (i, σ)) := by
          show (i, edgeLabel ((σ * swap 2 3 : Perm (Fin 4)) 2) ((σ * swap 2 3 : Perm (Fin 4)) 3)) = (i, edgeLabel (σ 2) (σ 3))
          rw [t2, t3, hsy]
        rw [hk, t0, t1, t2, t3] at this
        simp only [GluingFlags.sgn, q, Units.val_neg, Units.val_one, neg_smul, one_smul, L]
        linarith
    have hm : μ (step h 2 x) = μ x := by
      simp only [μ]
      rw [u2]
      have a1 : L (step h 2 x) 1 2 = L x 1 3 := by simp only [L]; rw [e1, e3, e4]
      have a2 : L (step h 2 x) 0 2 = L x 0 3 := by simp only [L]; rw [e1, e2, e4]
      have a3 : L (step h 2 x) 0 1 = L x 0 1 := by simp only [L]; rw [e1, e2, e3]
      rw [a1, a2, a3]
      congr 1
      linarith
    refine axisPoint_scale (hAB x) (hAB _) (a := 1) (b := 1) ?_ ?_ norm_one
    · simp only [A]
      rw [hm, e1, e2, one_smul]
    · simp only [B]
      rw [hm, e1, e2, e3, one_smul]
  have D3 : ∀ x, D (step h 3 x) = γ x.1 (x.2 3) • D x := fun x => by
    obtain ⟨e1, e2⟩ := step_three_apply h x
    have hc := fun a (ha : a ≠ 3) => hγ x.1 (x.2 3) (x.2 a) (hσ x ha)
    obtain ⟨c0, hc0⟩ := hc 0 (by decide)
    obtain ⟨c1, hc1⟩ := hc 1 (by decide)
    obtain ⟨c2, hc2⟩ := hc 2 (by decide)
    have hd := sl_det (γ x.1 (x.2 3) : SL2C)
    have hbr : ∀ {a b : Fin 4} {ca cb : ℂ},
        (∀ e, (γ x.1 (x.2 3) : SL2C) e 0 * X x.1 (x.2 a) 0 + (γ x.1 (x.2 3) : SL2C) e 1 * X x.1 (x.2 a) 1 = ca * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 a)) e) →
        (∀ e, (γ x.1 (x.2 3) : SL2C) e 0 * X x.1 (x.2 b) 0 + (γ x.1 (x.2 3) : SL2C) e 1 * X x.1 (x.2 b) 1 = cb * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 b)) e) →
        bracket (X x.1 (x.2 a)) (X x.1 (x.2 b)) = ca * cb * bracket (X (step h 3 x).1 ((step h 3 x).2 a)) (X (step h 3 x).1 ((step h 3 x).2 b)) := fun {a b ca cb} ha hb' => by
      rw [e1, e2, e2]
      have : ca * cb * bracket (X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 a))) (X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 b))) =
          (ca * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 a)) 0) * (cb * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 b)) 1) -
          (ca * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 a)) 1) * (cb * X (G.partner x.1 (x.2 3)).1 (G.perm x.1 (x.2 3) (x.2 b)) 0) := by
        unfold bracket; ring
      rw [this, ← ha, ← ha, ← hb', ← hb']
      unfold bracket
      linear_combination (-(X x.1 (x.2 a) 0 * X x.1 (x.2 b) 1 - X x.1 (x.2 a) 1 * X x.1 (x.2 b) 0)) * hd
    have b01 := hbr hc0 hc1
    have b02 := hbr hc0 hc2
    have b12 := hbr hc1 hc2
    have n01 := hb x
    have n02 := h0 x.1 _ _ (hσ x (show (0 : Fin 4) ≠ 2 by decide))
    have n12 := h0 x.1 _ _ (hσ x (show (1 : Fin 4) ≠ 2 by decide))
    have k0 : c0 ≠ 0 := fun e => n01 (by rw [b01, e]; ring)
    have k1 : c1 ≠ 0 := fun e => n01 (by rw [b01, e]; ring)
    have k2 : c2 ≠ 0 := fun e => n02 (by rw [b02, e]; ring)
    have l : ∀ {a b : Fin 4} {ca cb : ℂ}, a ≠ b → ca ≠ 0 → cb ≠ 0 →
        bracket (X x.1 (x.2 a)) (X x.1 (x.2 b)) = ca * cb * bracket (X (step h 3 x).1 ((step h 3 x).2 a)) (X (step h 3 x).1 ((step h 3 x).2 b)) →
        L x a b = Real.log ‖ca‖ + Real.log ‖cb‖ + L (step h 3 x) a b := fun {a b ca cb} hab ha hb' e => by
      have := norm_ne_zero_iff.2 (h0 (step h 3 x).1 ((step h 3 x).2 a) ((step h 3 x).2 b) (hσ (step h 3 x) hab))
      simp only [L]
      rw [e, norm_mul, norm_mul, Real.log_mul (mul_ne_zero (norm_ne_zero_iff.2 ha) (norm_ne_zero_iff.2 hb')) this,
        Real.log_mul (norm_ne_zero_iff.2 ha) (norm_ne_zero_iff.2 hb')]
    have hm : μ (step h 3 x) = μ x * ‖c0‖ := by
      rw [← Real.exp_log (norm_pos_iff.2 k0)]
      simp only [μ]
      rw [u3, l (by decide) k0 k1 b01, l (by decide) k0 k2 b02, l (by decide) k1 k2 b12, ← Real.exp_add]
      congr 1
      ring
    have hx := hμ x
    have hy := hμ (step h 3 x)
    have hby := hb (step h 3 x)
    have h' : bracket ((μ x * c0 : ℂ) • X (step h 3 x).1 ((step h 3 x).2 0))
        (((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹ • c1 • X (step h 3 x).1 ((step h 3 x).2 1)) = 1 := by
      have : bracket ((μ x * c0 : ℂ) • X (step h 3 x).1 ((step h 3 x).2 0))
          (((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹ • c1 • X (step h 3 x).1 ((step h 3 x).2 1)) =
          μ x * ((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹ *
            (c0 * c1 * bracket (X (step h 3 x).1 ((step h 3 x).2 0)) (X (step h 3 x).1 ((step h 3 x).2 1))) := by
        simp only [bracket, Pi.smul_apply, smul_eq_mul]; ring
      rw [this, ← b01]
      field_simp
    show _ = (γ x.1 (x.2 3) : SL2C) • axisPoint (A x) (B x) (hAB x)
    rw [smul_axisPoint _ (hAB x) h' (fun i => by
        simp only [A, Pi.smul_apply, smul_eq_mul]
        rw [e1, e2]
        linear_combination (-(μ x : ℂ)) * hc0 i) (fun i => by
        simp only [B, Pi.smul_apply, smul_eq_mul]
        rw [e1, e2]
        linear_combination (-((μ x : ℂ) * bracket (X x.1 (x.2 0)) (X x.1 (x.2 1)))⁻¹) * hc1 i)]
    refine axisPoint_scale h' (hAB _) (a := μ (step h 3 x) * (μ x * c0 : ℂ)⁻¹) (b := μ x * c0 * (μ (step h 3 x) : ℂ)⁻¹) ?_ ?_ ?_
    · simp only [A]
      rw [smul_smul]
      congr 1
      field_simp
    · simp only [B]
      rw [smul_smul, smul_smul]
      congr 1
      rw [b01]
      field_simp
    · rw [norm_mul, norm_inv, norm_mul, hexp, hexp, hm]
      exact mul_inv_cancel₀ (mul_ne_zero (Real.exp_pos _).ne' (norm_ne_zero_iff.2 k0))
  have hD : ∀ x, D x ∈ upperHalfSpace := fun x => (mobiusSMul_mem_iff _ _).2 (show (0 : ℝ) < 1 from one_pos)
  obtain ⟨g, hg⟩ := exists_elements_of_free (Γ := Γ) D fun γ x e => hfree γ _ (hD x) e
  exact ⟨g, fun x => by rw [hg x _ 1 (by rw [one_smul, D0]), one_mul], fun x => by rw [hg x _ 1 (by rw [one_smul, D2]), one_mul], fun x => hg x _ _ (D3 x)⟩

end QOU.HyperbolicVolume.Neumann

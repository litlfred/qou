import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NbhdSpace
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.AxisTube
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DiagPow
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.FormBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.GlobalLog

/-!
# The tube around an axis on which the frame and the linear form are controlled

Archimedean step: T1 exists_ideal_tube
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- On the open set `M` the frame `u` has the smooth choice of the sign `β`, the linear form `x` on its second column has the logarithm `l`, and
the forms of `β` and `l` are bounded in the hyperbolic metric. -/
structure IsIdealChart (u : (Fin 3 → ℝ) → SL2C) (x : Fin 2 → ℂ) (M : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C) (l : (Fin 3 → ℝ) → ℂ) (K : ℝ) : Prop where
  sheet : IsSheet u M β
  smooth : ContDiffOn ℝ 2 l M
  exp : ∀ p ∈ M, columnForm x β p = Complex.exp (l p)
  diag_le : ∀ p ∈ M, ∀ i, ‖diagForm β p i‖ * p 2 ≤ K
  log_le : ∀ p ∈ M, ∀ i, ‖fderiv ℝ l p (Pi.single i 1)‖ * p 2 ≤ K
  density_le : ∀ p ∈ M, ‖density β p‖ * p 2 ^ 3 ≤ K

/-- **A good tube.** Let a frame be smooth up to sign on an invariant open set that contains the axis of a loxodromic element, and let the linear form
that vanishes on an end of the axis not vanish on the second column of the frame along the axis. Then there is a tube around the axis on
which all is controlled. -/
theorem exists_ideal_tube {Γ : Subgroup SL2C} {u : (Fin 3 → ℝ) → SL2C} {O : Set (Fin 3 → ℝ)} (hO : IsOpen O)
    (hu : ∀ p ∈ O, ∃ β, IsLift u p β) (hOΓ : ∀ γ : Γ, ∀ p ∈ O, γ • p ∈ O) (huΓ : ∀ γ : Γ, ∀ p ∈ O, SameFrame (u (γ • p)) (γ * u p)) {h : SL2} {γ : SL2C}
    (hγ : γ ∈ Γ) (h10 : (toSL2C h * γ * (toSL2C h)⁻¹) 1 0 = 0) (h01 : (toSL2C h * γ * (toSL2C h)⁻¹) 0 1 = 0)
    (hlox : 1 < Complex.normSq ((toSL2C h * γ * (toSL2C h)⁻¹) 0 0)) {x : Fin 2 → ℂ} (hx : x 0 * (toSL2C h)⁻¹ 0 0 + x 1 * (toSL2C h)⁻¹ 1 0 = 0)
    (haxis : ∀ t : ℝ, 0 < t → (toSL2C h)⁻¹ • ![0, 0, t] ∈ O ∧ columnForm x u ((toSL2C h)⁻¹ • ![0, 0, t]) ≠ 0) :
    ∃ κ : ℝ, 0 < κ ∧ idealNbhd h (horoTube κ 0) ⊆ O ∧ ∃ β l K, IsIdealChart u x (idealNbhd h (horoTube κ 0)) β l K := by
  set H := toSL2C h with hH
  set g := H * γ * H⁻¹ with hg
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have hcont : ∀ g : SL2C, ContinuousOn (fun p : Fin 3 → ℝ => g • p) upperHalfSpace := fun g p hp => by
    obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt g p hp
    refine (hM.continuousAt.congr ?_).continuousWithinAt
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
  have hcf : ∀ {g g' : SL2C}, SameFrame g g' → (x 0 * g 0 1 + x 1 * g 1 1 = 0 ↔ x 0 * g' 0 1 + x 1 * g' 1 1 = 0) := fun {g g'} e => by
    rcases e with rfl | rfl
    · rfl
    · rw [show (-g') 0 1 = -g' 0 1 from rfl, show (-g') 1 1 = -g' 1 1 from rfl, ← neg_eq_zero]
      ring_nf
  -- the powers of the element
  have hpow : ∀ n : ℤ, g ^ n = H * γ ^ n * H⁻¹ := fun n => by rw [hg, conj_zpow]
  have hdiag : ∀ n : ℤ, (g ^ n) 1 0 = 0 ∧ (g ^ n) 0 1 = 0 := diag_zpow_and_row.1 h10 h01
  have hrow : ∀ n : ℤ, ∃ e : ℂ, ∀ j, x 0 * (γ ^ n) 0 j + x 1 * (γ ^ n) 1 j = e * x j := fun n =>
    diag_zpow_and_row.2 hx (by rw [← hpow]; exact (hdiag n).1)
  have hγn : ∀ n : ℤ, γ ^ n ∈ Γ := fun n => Γ.zpow_mem hγ n
  have hinv : ∀ (n : ℤ) p, p ∈ O → γ ^ n • p ∈ O := fun n p hp => hOΓ ⟨_, hγn n⟩ p hp
  have hsame : ∀ (n : ℤ) p, p ∈ O → SameFrame (u (γ ^ n • p)) (γ ^ n * u p) := fun n p hp => huΓ ⟨_, hγn n⟩ p hp
  -- the set where the form does not vanish
  let O' : Set (Fin 3 → ℝ) := {p | p ∈ O ∧ columnForm x u p ≠ 0}
  have hO' : IsOpen O' := by
    refine isOpen_iff_mem_nhds.2 fun p hp => ?_
    obtain ⟨β, hβ⟩ := hu p hp.1
    have h1 : ContinuousAt (columnForm x β) p := (continuousAt_const.mul (hβ.contDiffAt 0 1).continuousAt).add (continuousAt_const.mul (hβ.contDiffAt 1 1).continuousAt)
    have h2 : columnForm x β p ≠ 0 := fun h0 => hp.2 ((hcf hβ.same.self_of_nhds).2 h0)
    filter_upwards [hO.mem_nhds hp.1, h1.eventually_ne h2, hβ.same] with q a b c using ⟨a, fun h0 => b ((hcf c).1 h0)⟩
  have hO'inv : ∀ (n : ℤ) p, p ∈ O' → γ ^ n • p ∈ O' := fun n p hp => by
    refine ⟨hinv n p hp.1, fun h0 => hp.2 ?_⟩
    have h1 := (hcf (hsame n p hp.1)).1 h0
    obtain ⟨e, he⟩ := hrow n
    obtain ⟨e', he'⟩ := hrow (-n)
    have h2 : e * columnForm x u p = 0 := by
      rw [← h1, mul_entry, mul_entry]
      show e * (x 0 * u p 0 1 + x 1 * u p 1 1) = _
      linear_combination (-(u p 0 1)) * he 0 - u p 1 1 * he 1
    have h3 : ∀ j, e' * e * x j = x j := fun j => by
      have h4 : γ ^ (-n) * γ ^ n = 1 := by rw [← zpow_add, neg_add_cancel, zpow_zero]
      have h5 : ∀ i, (γ ^ (-n)) i 0 * (γ ^ n) 0 j + (γ ^ (-n)) i 1 * (γ ^ n) 1 j = (1 : SL2C) i j := fun i => by rw [← mul_entry, h4]
      have h6 : x 0 * (1 : SL2C) 0 j + x 1 * (1 : SL2C) 1 j = x j := by
        have a : (1 : SL2C) 0 0 = 1 := rfl
        have b : (1 : SL2C) 0 1 = 0 := rfl
        have c : (1 : SL2C) 1 0 = 0 := rfl
        have d : (1 : SL2C) 1 1 = 1 := rfl
        fin_cases j
        · show x 0 * (1 : SL2C) 0 0 + x 1 * (1 : SL2C) 1 0 = x 0
          rw [a, c]; ring
        · show x 0 * (1 : SL2C) 0 1 + x 1 * (1 : SL2C) 1 1 = x 1
          rw [b, d]; ring
      rw [← h5, ← h5] at h6
      linear_combination h6 - (γ ^ n) 0 j * he' 0 - (γ ^ n) 1 j * he' 1 - e' * he j
    rcases mul_eq_zero.1 h2 with rfl | h2
    · have : ∀ j, x j = 0 := fun j => by have := h3 j; rw [mul_zero, zero_mul] at this; exact this.symm
      show x 0 * _ + x 1 * _ = 0
      rw [this, this]; ring
    · exact h2
  -- the tube
  let O₀ : Set (Fin 3 → ℝ) := upperHalfSpace ∩ (fun p => H⁻¹ • p) ⁻¹' O'
  have hO₀ : IsOpen O₀ := (hcont _).isOpen_inter_preimage isOpen_upperHalfSpace hO'
  obtain ⟨κ, hκ, A, hAO, hA, hcov⟩ := exists_axis_tube hO₀ (fun t ht => ⟨ht, haxis t ht⟩) h10 h01 hlox
  have hconj : ∀ (n : ℤ) (p : Fin 3 → ℝ), γ ^ n • p = H⁻¹ • (g ^ n • (H • p)) := fun n p => by
    rw [hpow, ← mul_smul, ← mul_smul]; congr 1; group
  have hmem : ∀ {κ : ℝ}, 0 ≤ κ → ∀ p, p ∈ idealNbhd h (horoTube κ 0) ↔ p ∈ upperHalfSpace ∧ κ * ((H • p) 0 ^ 2 + (H • p) 1 ^ 2) + 0 < (H • p) 2 ^ 2 :=
    fun hκ => (idealNbhd_space hκ le_rfl h).1
  have hMO : idealNbhd h (horoTube κ 0) ⊆ O' := fun p hp => by
    obtain ⟨h1, h2⟩ := (hmem hκ.le p).1 hp
    obtain ⟨n, hn⟩ := hcov (H • p) (hsu _ _ h1) (by linarith)
    have h3 : γ ^ n • p ∈ O' := by rw [hconj]; exact (hAO hn).2
    have := hO'inv (-n) _ h3
    rwa [← mul_smul, ← zpow_add, neg_add_cancel, zpow_zero, one_smul] at this
  haveI := (idealNbhd_space hκ.le le_rfl h).2.2
  obtain ⟨β, l, hβ, hl, he⟩ := exists_global_log (idealNbhd_space hκ.le le_rfl h).2.1 (fun p hp => hu p (hMO hp).1) (x := x) fun p hp => (hMO hp).2
  -- the smaller tube
  have hsub : idealNbhd h (horoTube (4 * κ) 0) ⊆ idealNbhd h (horoTube κ 0) := fun p hp => by
    obtain ⟨h1, h2⟩ := (hmem (by linarith) p).1 hp
    exact (hmem hκ.le p).2 ⟨h1, by nlinarith [mul_nonneg hκ.le (add_nonneg (sq_nonneg ((H • p) 0)) (sq_nonneg ((H • p) 1)))]⟩
  have hgn : ∀ (n : ℤ), ∀ p ∈ upperHalfSpace, ∃ r : ℝ, 0 < r ∧ (g ^ n • p) 0 ^ 2 + (g ^ n • p) 1 ^ 2 = r ^ 2 * (p 0 ^ 2 + p 1 ^ 2) ∧ (g ^ n • p) 2 = r * p 2 := fun n p hp => by
    obtain ⟨h1, h2⟩ := smul_of_upper (hdiag n).1 hp
    refine ⟨Complex.normSq ((g ^ n) 0 0), Complex.normSq_pos.2 fun h0 => ?_, ?_, h2⟩
    · have := sl_det (g ^ n)
      rw [h0, (hdiag n).1] at this; simp at this
    · have := congrArg Complex.normSq h1
      rw [(hdiag n).2, add_zero, map_mul, map_mul, Complex.normSq_mk ((g ^ n • p) 0), Complex.normSq_mk (p 0)] at this
      linear_combination this
  have hA' : IsCompact (A ∩ {p | 4 * κ * (p 0 ^ 2 + p 1 ^ 2) ≤ p 2 ^ 2}) := hA.inter_right (isClosed_le (by fun_prop) (by fun_prop))
  obtain ⟨K, hK⟩ := exists_form_bound (fun p hp => hp.1) hβ hl he (G := {δ | ∃ n : ℤ, δ = γ ^ n}) (M₁ := idealNbhd h (horoTube (4 * κ) 0))
    (A := (fun p => H⁻¹ • p) '' (A ∩ {p | 4 * κ * (p 0 ^ 2 + p 1 ^ 2) ≤ p 2 ^ 2}))
    (by
      rintro _ ⟨n, rfl⟩ p hp
      refine ⟨(hmem hκ.le _).2 ⟨hsu _ _ hp.1, ?_⟩, hsame n p (hMO hp).1⟩
      obtain ⟨h1, h2⟩ := (hmem hκ.le p).1 hp
      obtain ⟨r, hr, e1, e2⟩ := hgn n (H • p) (hsu _ _ h1)
      rw [hconj, smul_inv_smul, e1, e2, mul_pow]
      nlinarith [mul_lt_mul_of_pos_left h2 (pow_pos hr 2)])
    (by rintro _ ⟨n, rfl⟩; exact hrow n)
    (hA'.image_of_continuousOn ((hcont _).mono fun p hp => (hAO hp.1).1))
    (by
      rintro _ ⟨p, ⟨hp, hp'⟩, rfl⟩
      have hp1 : p ∈ upperHalfSpace := (hAO hp).1
      refine (hmem hκ.le _).2 ⟨hsu _ _ hp1, ?_⟩
      rw [smul_inv_smul]
      have h1 : 4 * κ * (p 0 ^ 2 + p 1 ^ 2) ≤ p 2 ^ 2 := hp'
      nlinarith [pow_pos (show 0 < p 2 from hp1) 2])
    hsub
    (fun p hp => by
      obtain ⟨h1, h2⟩ := (hmem (by linarith) p).1 hp
      obtain ⟨n, hn⟩ := hcov (H • p) (hsu _ _ h1) (by nlinarith [mul_nonneg hκ.le (add_nonneg (sq_nonneg ((H • p) 0)) (sq_nonneg ((H • p) 1)))])
      refine ⟨_, ⟨n, rfl⟩, _, ⟨hn, ?_⟩, (hconj n p).symm⟩
      obtain ⟨r, hr, e1, e2⟩ := hgn n (H • p) (hsu _ _ h1)
      show 4 * κ * ((g ^ n • H • p) 0 ^ 2 + (g ^ n • H • p) 1 ^ 2) ≤ (g ^ n • H • p) 2 ^ 2
      rw [e1, e2, mul_pow]
      nlinarith [mul_lt_mul_of_pos_left h2 (pow_pos hr 2)])
  have hop := (idealNbhd_space (show 0 ≤ 4 * κ by linarith) le_rfl h).2.1
  exact ⟨4 * κ, by linarith, fun p hp => (hMO (hsub hp)).1, β, l, K, ⟨hop, fun i j => (hβ.smooth i j).mono hsub, fun p hp => hβ.same p (hsub hp)⟩, hl.mono hsub,
    fun p hp => he p (hsub hp), fun p hp => (hK p hp).1, fun p hp => (hK p hp).2.1, fun p hp => (hK p hp).2.2⟩

end QOU.HyperbolicVolume.Neumann

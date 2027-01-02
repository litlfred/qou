import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.HalfPhase
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.TurnFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.TurnRoot
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.MulRotationEntry

/-!
# The model of a frame field in a cusp whose sign is not trivial

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_cusp_model
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

/-- **The model in a cusp.** The unitary matrix `m p` compares the frame with the linear frame. Below the level `5 T` it is smooth and changes the sign
under `y ↦ y + Y`. Above it is only given up to sign. It turns once around the lines `t = 5 T`, `y ∈ ℤ Y`, and above `20 T` it is `±1`. -/
theorem exists_cusp_model {T Y : ℝ} (hT : 0 < T) (hY : 0 < Y) {w : (Fin 3 → ℝ) → ℂ} (hw : ContDiffOn ℝ (⊤ : ℕ∞) w upperHalfSpace)
    (hw0 : ∀ p ∈ upperHalfSpace, w p = 0 ↔ p ∈ cuspAxis T Y)
    (hw1 : ∀ p ∈ upperHalfSpace, p 2 ≤ 10 * T → w p = 1 - ((5 * T / p 2 : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * ((p 1 / Y : ℝ) : ℂ)))
    (hw2 : ∀ p, 15 * T ≤ p 2 → w p = 1) (hw3 : ∀ p q : Fin 3 → ℝ, q 2 = p 2 → (∃ n : ℤ, q 1 = p 1 + n * Y) → w q = w p) :
    ∃ m : (Fin 3 → ℝ) → SL2C, (∀ p, IsUnitary (m p)) ∧ (∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => m p i j) {p | 0 < p 2 ∧ p 2 < 5 * T}) ∧
      (∀ p q : Fin 3 → ℝ, 0 < p 2 → p 2 < 5 * T → q 2 = p 2 → ∀ n : ℤ, q 1 = p 1 + n * Y → (Even n → m q = m p) ∧ (Odd n → m q = -m p)) ∧
      (∀ p ∈ upperHalfSpace \ cuspAxis T Y, ∀ q : Fin 3 → ℝ, q 2 = p 2 → (∃ n : ℤ, q 1 = p 1 + n * Y) → SameFrame (m q) (m p)) ∧
      (∀ p ∈ upperHalfSpace \ cuspAxis T Y, ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C), IsOpen U ∧ p ∈ U ∧ SmoothOn β U ∧
        ∀ q ∈ U, SameFrame (m q) (β q)) ∧
      (∀ p, 20 * T ≤ p 2 → SameFrame (m p) 1) ∧
      ∀ p ∈ upperHalfSpace \ cuspAxis T Y, p 2 < 15 * T → ∃ u : Circle, (u : ℂ) ^ 2 * ‖w p‖ = w p ∧ m p = flat * rotation u := by
  obtain ⟨u, hu, hu2, hun, hu0⟩ := exists_turn_root
  have h5 : 0 < 5 * T := by positivity
  let a : (Fin 3 → ℝ) → ℂ := fun p => u (p 1 / Y, 5 * T / p 2)
  have hr : ∀ p : Fin 3 → ℝ, 0 < p 2 → p 2 < 5 * T → 1 < 5 * T / p 2 := fun p h1 h2 => (one_lt_div h1).2 h2
  have ha0 : ∀ p : Fin 3 → ℝ, 0 < p 2 → p 2 < 5 * T → a p ≠ 0 := fun p h1 h2 => hu0 _ _ (hr p h1 h2)
  have hex : ∀ p, ∃ v : Circle, (v : ℂ) ^ 2 * ‖w p‖ = w p ∧ (0 < p 2 → p 2 < 5 * T → v = circ (a p)) := fun p => by
    by_cases h : 0 < p 2 ∧ p 2 < 5 * T
    · refine ⟨circ (a p), circ_sq (ha0 p h.1 h.2) (one_pos.trans (hr p h.1 h.2)).le ?_, fun _ _ => rfl⟩
      rw [hw1 p h.1 (by linarith [h.2])]
      exact hu2 _ _ (hr p h.1 h.2)
    · obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (w p) two_pos
      by_cases h0 : c = 0
      · refine ⟨1, ?_, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
        have : w p = 0 := by rw [← hc, h0]; ring
        rw [this, norm_zero, Complex.ofReal_zero, mul_zero]
      · exact ⟨circ c, circ_sq (r := 1) h0 zero_le_one (by rw [Complex.ofReal_one, one_mul, hc]), fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose v hv hv' using hex
  let θ : ℝ → ℝ := fun t => Real.pi / 4 * (1 - Real.smoothTransition (t / (5 * T) - 3))
  let P : ℝ → SL2C := fun t => tilt (Real.cos (θ t)) (Real.sin (θ t)) (Real.cos_sq_add_sin_sq _)
  have hP1 : ∀ t, t ≤ 15 * T → P t = flat := fun t ht => by
    have h1 : θ t = Real.pi / 4 := by
      show _ * (1 - Real.smoothTransition (t / (5 * T) - 3)) = _
      rw [Real.smoothTransition.zero_of_nonpos (by
        have : t / (5 * T) ≤ 3 := (div_le_iff₀ h5).2 (by linarith)
        linarith), sub_zero, mul_one]
    have h2 : (Real.sqrt 2 / 2) ^ 2 + (Real.sqrt 2 / 2) ^ 2 = 1 := by
      have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
      linear_combination this / 2
    exact (tilt_congr h2 (by rw [h1, Real.cos_pi_div_four]) (by rw [h1, Real.sin_pi_div_four])).trans (tilt_eq_flat h2)
  have hP2 : ∀ t, 20 * T ≤ t → P t = 1 := fun t ht => by
    have h1 : θ t = 0 := by
      show _ * (1 - Real.smoothTransition (t / (5 * T) - 3)) = _
      rw [Real.smoothTransition.one_of_one_le (by
        have : 4 ≤ t / (5 * T) := (le_div_iff₀ h5).2 (by linarith)
        linarith), sub_self, mul_zero]
    exact (tilt_congr (show (1 : ℝ) ^ 2 + 0 ^ 2 = 1 by norm_num) (by rw [h1, Real.cos_zero]) (by rw [h1, Real.sin_zero])).trans tilt_one
  have hPu : ∀ t, IsUnitary (P t) := fun t => isUnitary_tilt _ _ _
  have hPs : ∀ i j, ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => P (p 2) i j := by
    have hθ : ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => θ (p 2) :=
      contDiff_const.mul (contDiff_const.sub (Real.smoothTransition.contDiff.comp (((contDiff_apply ℝ (fun _ => ℝ) 2).div_const _).sub contDiff_const)))
    have hc : ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => ((Real.cos (θ (p 2)) : ℝ) : ℂ) := Complex.ofRealCLM.contDiff.comp (Real.contDiff_cos.comp hθ)
    have hs : ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => ((Real.sin (θ (p 2)) : ℝ) : ℂ) := Complex.ofRealCLM.contDiff.comp (Real.contDiff_sin.comp hθ)
    have he := fun p : Fin 3 → ℝ => tilt_entries (Real.cos (θ (p 2))) (Real.sin (θ (p 2))) (Real.cos_sq_add_sin_sq _)
    intro i j
    fin_cases i <;> fin_cases j
    · exact (funext fun p => (he p).1 : (fun p : Fin 3 → ℝ => P (p 2) _ _) = _) ▸ ((hc.add (hs.mul contDiff_const)).mul hc)
    · exact (funext fun p => (he p).2.1 : (fun p : Fin 3 → ℝ => P (p 2) _ _) = _) ▸ ((contDiff_const.mul (hc.add (hs.mul contDiff_const))).mul hs)
    · exact (funext fun p => (he p).2.2.1 : (fun p : Fin 3 → ℝ => P (p 2) _ _) = _) ▸ ((contDiff_const.mul (hc.sub (hs.mul contDiff_const))).mul hs)
    · exact (funext fun p => (he p).2.2.2 : (fun p : Fin 3 → ℝ => P (p 2) _ _) = _) ▸ ((hc.sub (hs.mul contDiff_const)).mul hc)
  have hmul : ∀ {U : Set (Fin 3 → ℝ)} {z : (Fin 3 → ℝ) → Circle}, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => (z p : ℂ)) U →
      ∀ i j, ContDiffOn ℝ (⊤ : ℕ∞) (fun p => (P (p 2) * rotation (z p)) i j) U := fun {U z} hz i j => by
    have hz' : ContDiffOn ℝ (⊤ : ℕ∞) (fun p => star (z p : ℂ)) U := Complex.conjCLE.contDiff.comp_contDiffOn hz
    have he := fun p => mul_rotation_entry (P (p 2)) (z p) i
    fin_cases j
    · exact ((hPs i 0).contDiffOn.mul hz).congr fun p _ => (he p).1
    · exact ((hPs i 1).contDiffOn.mul hz').congr fun p _ => (he p).2
  have hsmall : ∀ p : Fin 3 → ℝ, 0 < p 2 → p 2 < 5 * T → P (p 2) * rotation (v p) = P (p 2) * rotation (circ (a p)) := fun p h1 h2 => by
    rw [hv' p h1 h2]
  refine ⟨fun p => P (p 2) * rotation (v p), fun p => (hPu _).mul (isUnitary_rotation _), fun i j => ?_, fun p q h1 h2 h3 n h4 => ?_,
    fun p hp q h1 h2 => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp ht => ⟨v p, hv p, by show P (p 2) * _ = _; rw [hP1 _ ht.le]⟩⟩
  · have ha : ContDiffOn ℝ (⊤ : ℕ∞) a {p | 0 < p 2 ∧ p 2 < 5 * T} := by
      refine hu.comp (ContDiffOn.prodMk ((contDiff_apply ℝ (fun _ => ℝ) 1).div_const Y).contDiffOn
        (contDiffOn_const.div (contDiff_apply ℝ (fun _ => ℝ) 2).contDiffOn fun p hp => ne_of_gt hp.1)) fun p hp => hr p hp.1 hp.2
    exact (hmul (contDiffOn_circ ha fun p hp => ha0 p hp.1 hp.2) i j).congr fun p hp => by
      show (P (p 2) * rotation (v p)) i j = _
      rw [hsmall p hp.1 hp.2]
  · have h5' : 0 < q 2 := by rw [h3]; exact h1
    have h6 : q 2 < 5 * T := by rw [h3]; exact h2
    have hn1 : ∀ (k : ℤ) (x r : ℝ), u (x + (k + k : ℤ), r) = u (x, r) := fun k x r => by
      induction k using Int.induction_on with
      | zero => simp
      | succ k ih =>
        rw [show x + (((k : ℤ) + 1 + ((k : ℤ) + 1) : ℤ) : ℝ) = x + (((k : ℤ) + (k : ℤ) : ℤ) : ℝ) + 1 + 1 by push_cast; ring, hun, hun, neg_neg, ih]
      | pred k ih =>
        rw [← ih, show x + ((-(k : ℤ) + -(k : ℤ) : ℤ) : ℝ) = x + ((-(k : ℤ) - 1 + (-(k : ℤ) - 1) : ℤ) : ℝ) + 1 + 1 by push_cast; ring, hun, hun, neg_neg]
    have h7 : q 1 / Y = p 1 / Y + n := by rw [h4, add_div, mul_div_cancel_right₀ _ hY.ne']
    show (Even n → P (q 2) * rotation (v q) = P (p 2) * rotation (v p)) ∧ (Odd n → P (q 2) * rotation (v q) = -(P (p 2) * rotation (v p)))
    rw [hsmall p h1 h2, hsmall q h5' h6, h3]
    have h8 : a q = u (p 1 / Y + n, 5 * T / p 2) := by show u (q 1 / Y, 5 * T / q 2) = _; rw [h7, h3]
    refine ⟨?_, ?_⟩
    · rintro ⟨k, rfl⟩
      rw [h8, hn1]
    · rintro ⟨k, rfl⟩
      have h9 : a q = -a p := by
        rw [h8, show p 1 / Y + ((2 * k + 1 : ℤ) : ℝ) = p 1 / Y + ((k + k : ℤ) : ℝ) + 1 by push_cast; ring, hun, hn1]
      rw [h9, rotation_neg (circ_neg (ha0 p h1 h2)), mul_neg]
  · have h3 := hv q
    rw [hw3 p q h1 h2] at h3
    show SameFrame (P (q 2) * rotation (v q)) (P (p 2) * rotation (v p))
    rw [h1]
    exact (sameFrame_rotation (fun e => hp.2 ((hw0 p hp.1).1 e)) h3 (hv p)).mul_left _
  · obtain ⟨U, -, hU, hpU, z, hz, hz'⟩ := exists_half_phase isOpen_upperHalfSpace hw hp.1 fun e => hp.2 ((hw0 p hp.1).1 e)
    exact ⟨U, fun p => P (p 2) * rotation (z p), hU, hpU, hmul hz, fun q hq =>
      (sameFrame_rotation (hz' q hq).2 (hv q) (hz' q hq).1).mul_left _⟩
  · have h1 : w p = 1 := hw2 p (by linarith)
    show SameFrame (P (p 2) * rotation (v p)) 1
    rw [hP2 _ hp, one_mul]
    have h2 := sameFrame_rotation (u := v p) (v := 1) (one_ne_zero (α := ℂ)) (by rw [← h1]; exact hv p) (by simp)
    rwa [show rotation 1 = 1 from sl_ext fun i j => by
      obtain ⟨a0, a1, a2, a3⟩ := rotation_entries 1
      fin_cases i <;> fin_cases j
      exacts [a0, a1, a2, a3.trans (by simp)]] at h2

end QOU.HyperbolicVolume.Neumann

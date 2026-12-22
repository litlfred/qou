import Q6.Assemble
import QOU.BraidsAndKnots.RationalAssociator.TransportedDK4
open QOU.BraidsAndKnots.RationalAssociator.U4NF
open QOU.BraidsAndKnots.RationalAssociator
open QOU.BraidsAndKnots.RationalAssociator.Natural

/-!
# The degree-6 pentagon in `U4 7`

`pentagon_seven`: `Φ = 1 + Φ₂ + Φ₄ + Φ₆` (the natural rational associator through degree 6, common
denominator `2903040`) satisfies the pentagon in `U4 7`, i.e. modulo words of length `7`.
The finite computation is `Q6.pentagon_ev`; this file evaluates it in the Drinfeld–Kohno family.
-/

namespace Q6

local notation "U" => U4 7

theorem Fil_mono' {m n : ℕ} (h : m ≤ n) : Fil 7 n ≤ Fil 7 m :=
  Submodule.span_mono fun _ ⟨w, hw, e⟩ => ⟨w, le_trans h hw, e⟩

theorem wordA_mem_Fil {f : Fin 3 → U} (hf : ∀ i, f i ∈ Fil 7 1) :
    ∀ w : List (Fin 3), wordA f w ∈ Fil 7 w.length
  | [] => by simpa [wordA] using mem_Fil_zero (N := 7) 1
  | i :: w => by
    have := mul_mem_Fil (hf i) (wordA_mem_Fil hf w)
    simpa [wordA, Nat.add_comm] using this

abbrev hD : DK4 (t 7 0) (t 7 1) (t 7 2) (t 7 3) (t 7 4) (t 7 5) := dk4 7

theorem A_mem (i : Fin 3) : a hD i ∈ Fil 7 1 := by
  fin_cases i <;> simp [a] <;> exact t_mem_Fil_one _

theorem T_mem (i : Fin 3) : Tgen hD i ∈ Fil 7 1 := by
  fin_cases i <;> simp [Tgen]
  · exact t_mem_Fil_one _
  · exact t_mem_Fil_one _
  · exact add_mem (add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)) (t_mem_Fil_one _)

theorem evM_mem (m : Mono) : evM (a hD) (Tgen hD) m ∈ Fil 7 (degM m) := by
  have := mul_mem_Fil (wordA_mem_Fil A_mem m.1) (wordA_mem_Fil T_mem m.2)
  simpa [evM, degM] using this

theorem hz (m₁ m₂ : Mono) (h : 7 ≤ degM m₁ + degM m₂) :
    evM (a hD) (Tgen hD) m₁ * evM (a hD) (Tgen hD) m₂ = 0 :=
  eq_zero_of_mem_Fil (Fil_mono' h (mul_mem_Fil (evM_mem m₁) (evM_mem m₂)))

/-- Evaluating a word polynomial is evaluating the word. -/
theorem ev_wordPoly (px py : Poly) (cs : List Char) :
    ev (a hD) (Tgen hD) (wordPoly 7 px py cs) =
      eval (ev (a hD) (Tgen hD) px) (ev (a hD) (Tgen hD) py)
        (word (cs.map fun c => if c = 'X' then 0 else 1)) := by
  induction cs with
  | nil => simp [wordPoly, onePoly, ev, evM, wordA, word]
  | cons ch cs ih =>
    rw [wordPoly, ev_mulS (rules hD) (Tgen_central hD) hz, ih]
    by_cases hc : ch = 'X' <;> simp [hc, word]

theorem ev_evalPoly (px py : Poly) (L : List (ℤ × String)) :
    ev (a hD) (Tgen hD) (evalPoly 7 px py L) =
      eval (ev (a hD) (Tgen hD) px) (ev (a hD) (Tgen hD) py) (ofInt L) := by
  induction L with
  | nil => simp [evalPoly, ev, ofInt]
  | cons kw L ih =>
    obtain ⟨k, s⟩ := kw
    rw [evalPoly, ev_append, ev_scaleP, ih, ev_wordPoly]
    simp [ofInt, wordS, map_zsmul, zsmul_eq_mul]

theorem ofInt_append (a b : List (ℤ × String)) : ofInt (a ++ b) = ofInt a + ofInt b := by
  simp [ofInt]

theorem ofInt_scaleL (k : ℤ) (L : List (ℤ × String)) : ofInt (scaleL k L) = k • ofInt L := by
  induction L with
  | nil => simp [scaleL, ofInt]
  | cons kw L ih =>
    obtain ⟨c, s⟩ := kw
    have : ofInt ((c, s) :: L) = c • wordS s + ofInt L := by simp [ofInt]
    rw [this, smul_add, ← ih, scaleL]
    simp [ofInt, mul_assoc]

theorem ofInt_Lall : ofInt Lall = (2903040 : ℚ) • (1 + phiDeg2 + phiDeg4 + phiDeg6) := by
  have e1 : ofInt [(2903040, "")] = (2903040 : ℚ) • (1 : FreeAlgebra ℚ (Fin 2)) := by
    simp [ofInt, wordS, word, Algebra.smul_def, map_ofNat]
  have e2 : ofInt (scaleL (2903040 / 24) numDeg2) = (2903040 : ℚ) • phiDeg2 := by
    rw [ofInt_scaleL, phiDeg2, smul_smul, ← Int.cast_smul_eq_zsmul ℚ]; norm_num
  have e4 : ofInt (scaleL (2903040 / 5760) numDeg4) = (2903040 : ℚ) • phiDeg4 := by
    rw [ofInt_scaleL, phiDeg4, smul_smul, ← Int.cast_smul_eq_zsmul ℚ]; norm_num
  have e6 : ofInt numDeg6 = (2903040 : ℚ) • phiDeg6 := by
    rw [phiDeg6, smul_smul]; norm_num
  rw [Lall, ofInt_append, ofInt_append, ofInt_append, e1, e2, e4, e6]
  simp only [smul_add]

theorem ev_P12 : ev (a hD) (Tgen hD) P12 = t 7 0 := by
  have e : ∀ x : U, ((-1 : ℤ) : U) * x = -x := fun x => by push_cast; exact neg_one_mul x
  simp only [P12, ev, evM, wordA, Tgen, e]
  simp
  abel
theorem ev_P13 : ev (a hD) (Tgen hD) P13 = t 7 1 := by simp [P13, ev, evM, wordA, Tgen]
theorem ev_P23 : ev (a hD) (Tgen hD) P23 = t 7 3 := by simp [P23, ev, evM, wordA, Tgen]
theorem ev_P24 : ev (a hD) (Tgen hD) P24 = t 7 4 := by simp [P24, ev, evM, wordA, a]
theorem ev_P34 : ev (a hD) (Tgen hD) P34 = t 7 5 := by simp [P34, ev, evM, wordA, a]

/-- **The degree-6 pentagon.** The natural rational associator `1 + Φ₂ + Φ₄ + Φ₆` satisfies the
pentagon in `U4 7`. Checked by `pentagon_ev` (162 `decide +kernel` normal-form identities). -/
theorem pentagon_seven :
    Pentagon (1 + phiDeg2 + phiDeg4 + phiDeg6) (t 7 0) (t 7 1) (t 7 3) (t 7 4) (t 7 5) := by
  have key := pentagon_ev (A := a hD) (T := Tgen hD) (rules hD) (Tgen_central hD) hz
  simp only [Φv, ev_evalPoly, ofInt_Lall, map_smul, subs, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val, ev_append, ev_P12, ev_P13, ev_P23,
    ev_P24, ev_P34] at key
  unfold Pentagon
  simp only [Algebra.smul_def, map_ofNat] at key
  generalize eval (t 7 0) (t 7 3 + t 7 4) (1 + phiDeg2 + phiDeg4 + phiDeg6) = x1 at key ⊢
  generalize eval (t 7 1 + t 7 3) (t 7 5) (1 + phiDeg2 + phiDeg4 + phiDeg6) = x2 at key ⊢
  generalize eval (t 7 3) (t 7 5) (1 + phiDeg2 + phiDeg4 + phiDeg6) = x3 at key ⊢
  generalize eval (t 7 0 + t 7 1) (t 7 4 + t 7 5) (1 + phiDeg2 + phiDeg4 + phiDeg6) = x4 at key ⊢
  generalize eval (t 7 0) (t 7 3) (1 + phiDeg2 + phiDeg4 + phiDeg6) = x5 at key ⊢
  have h3 : (2903040 : U) ^ 3 * (x1 * x2) = (2903040 : U) ^ 3 * (x3 * x4 * x5) := by
    have l : (2903040 : U) ^ 3 * (x1 * x2) = 2903040 * (2903040 * x1 * (2903040 * x2)) := by
      noncomm_ring
    have r : (2903040 : U) ^ 3 * (x3 * x4 * x5) =
        2903040 * x3 * (2903040 * x4) * (2903040 * x5) := by noncomm_ring
    rw [l, r, key]
  have hinv : algebraMap ℚ U (((2903040 : ℚ) ^ 3)⁻¹) * (2903040 : U) ^ 3 = 1 := by
    rw [show (2903040 : U) ^ 3 = algebraMap ℚ U ((2903040 : ℚ) ^ 3) by rw [map_pow, map_ofNat], ← map_mul,
      inv_mul_cancel₀ (by norm_num), map_one]
  calc x1 * x2 = algebraMap ℚ U (((2903040 : ℚ) ^ 3)⁻¹) * ((2903040 : U) ^ 3 * (x1 * x2)) := by
        rw [← mul_assoc, hinv, one_mul]
    _ = x3 * x4 * x5 := by rw [h3, ← mul_assoc, hinv, one_mul]

end Q6

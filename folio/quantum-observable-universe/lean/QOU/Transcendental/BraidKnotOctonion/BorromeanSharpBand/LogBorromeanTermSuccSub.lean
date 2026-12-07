import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogKashaevProdSuccSub

/-!
# `BorromeanSharpBand`, step 4 of 26: `log_borromeanTerm_succ_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_borromeanTerm_succ_sub
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The Borromean step function `φ_h(u) = 4 log(2cos(u/2)) − log(2 sin u) − log(2 sin(u+h))`. -/
noncomputable def borPhi (h u : ℝ) : ℝ :=
  4 * Real.log (2 * Real.cos (u / 2)) - Real.log (2 * Real.sin u)
    - Real.log (2 * Real.sin (u + h))

/-- The step angle `u_l = (2l+2−N)·h`. -/
noncomputable def borU (N l : ℕ) : ℝ := (((2 * l + 2 - N : ℕ) : ℝ)) * (π / N)

/-- **Exact step.**  `log T_{l+1} − log T_l = 2·φ_h(u_l)`. -/
theorem log_borromeanTerm_succ_sub {N l : ℕ} (hN : 2 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hl : l + 2 ≤ N) :
    Real.log (borromeanTerm N (l + 1)) - Real.log (borromeanTerm N l)
      = 2 * borPhi (π / N) (borU N l) := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  rw [log_borromeanTerm_eq_kashaev hN (by omega) (by omega),
    log_borromeanTerm_eq_kashaev hN hsurv (by omega)]
  set i := 2 * l + 1 - N with hi
  have hi2 : 2 * (l + 1) + 1 - N = i + 1 + 1 := by omega
  rw [hi2]
  have h1 := log_kashaevProd_succ_sub (N := N) (k := l) (by omega)
  have h2 := log_kashaevProd_succ_sub (N := N) (k := i) (by omega)
  have h3 := log_kashaevProd_succ_sub (N := N) (k := i + 1) (by omega)
  -- angles
  have hu : ((i + 1 : ℕ) : ℝ) * (π / N) = borU N l := by
    unfold borU; congr 2; omega
  have hu2 : ((i + 1 + 1 : ℕ) : ℝ) * (π / N) = borU N l + π / N := by
    rw [← hu]; push_cast; ring
  have hx : Real.sin (((l + 1 : ℕ) : ℝ) * (π / N)) = Real.cos (borU N l / 2) := by
    have : ((l + 1 : ℕ) : ℝ) * (π / N) = π / 2 + borU N l / 2 := by
      rw [← hu]
      have hc : ((i + 1 : ℕ) : ℝ) = 2 * ((l : ℝ) + 1) - N := by
        rw [show i + 1 = 2 * l + 2 - N by omega, Nat.cast_sub (by omega)]; push_cast; ring
      rw [hc]; field_simp; push_cast; ring
    rw [this, Real.sin_add, Real.sin_pi_div_two, Real.cos_pi_div_two]; ring
  rw [hx] at h1
  rw [hu] at h2
  rw [hu2] at h3
  unfold borPhi
  linarith [h1, h2, h3]

end QOU.Knot.FigureEightVolume

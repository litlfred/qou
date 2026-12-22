import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.SinResidue

/-!
# `FigureEightVolumeCDT`, step 6 of 15: `clausenPiThird_eq_sixTails`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

theorem clausenPiThird_eq_sixTails :
    clausenPiThird = √3 / 2 * (sixTail 1 + sixTail 2 - sixTail 4 - sixTail 5) := by
  have hs : Summable clTerm := clausenPiThird_summable
  have hres := Nat.sumByResidueClasses hs 6
  have hcl : clausenPiThird = ∑' k, clTerm k := rfl
  rw [hcl, hres]
  show ∑ j : Fin 6, ∑' m : ℕ, clTerm (j.val + 6 * m) = _
  rw [Fin.sum_univ_six]
  have hterm : ∀ (r : ℕ) (hr : r < 6),
      ∑' m : ℕ, clTerm (r + 6 * m) =
        (![√3 / 2, √3 / 2, 0, -(√3 / 2), -(√3 / 2), 0] : Fin 6 → ℝ) ⟨r, hr⟩ *
          sixTail (r + 1) := by
    intro r hr
    unfold sixTail
    rw [← tsum_mul_left]
    congr 1; funext m
    unfold clTerm
    have := sin_residue r hr m
    rw [show r + 6 * m = 6 * m + r by ring, this]
    push_cast
    ring_nf
  have e0 := hterm 0 (by norm_num)
  have e1 := hterm 1 (by norm_num)
  have e2 := hterm 2 (by norm_num)
  have e3 := hterm 3 (by norm_num)
  have e4 := hterm 4 (by norm_num)
  have e5 := hterm 5 (by norm_num)
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two] at *
  rw [show ((3 : Fin 6) : ℕ) = 3 from rfl, show ((4 : Fin 6) : ℕ) = 4 from rfl,
    show ((5 : Fin 6) : ℕ) = 5 from rfl]
  rw [e0, e1, e2, e3, e4, e5]
  norm_num
  ring

/-! ## The identity `Cl₂(π/3) = (3√3/4) L(2, χ₋₃)` -/

end QOU.Transcendental.Volumes

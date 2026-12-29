/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.ByContra

/-!
# Residues of consecutive positions

The steps of `QOU.Transcendental.MathlibExt.Rado.ChartRuns` that use no analysis.
-/

namespace MathlibExt.Rado

namespace Segs

/-- Positions `1, …, N` past `o` have distinct residues. -/
theorem res_inj {N o x y : ℕ} (hx : 1 ≤ x) (hxN : x ≤ N) (hy : 1 ≤ y) (hyN : y ≤ N)
    (h : (o + x) % N = (o + y) % N) : x = y := by
  have h' : x % N = y % N := Nat.ModEq.add_left_cancel' o h
  rcases le_total x y with hxy | hxy
  · have hd : N ∣ y - x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq h'.symm)
    by_contra hne
    have := Nat.le_of_dvd (by omega) hd
    omega
  · have hd : N ∣ x - y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq h')
    by_contra hne
    have := Nat.le_of_dvd (by omega) hd
    omega

end Segs

end MathlibExt.Rado

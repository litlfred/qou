import QOU.Observations.LambRealStateSum.PhotonMode

/-!
# QOU.Observations.LambRealStateSum.ModeExists — the hypotheses of `Mode` can be met

For every `x` with `2x(x⁴ − 1)` invertible there is a `Mode` over `Jet R` whose momentum parameter `t` has
`t² ≠ 0` when `R` is nontrivial. So `Mode.mode_sum` is not vacuous, and its second-order term is seen.
No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

variable {R : Type*} [CommRing R]

namespace Jet

/-- Constants. -/
def const (r : R) : Jet R := ⟨r, 0, 0, 0⟩

/-- Expansions for a momentum along the photon. -/
def along : Jet R →+* Jet R where
  toFun f := ⟨f.c0, f.c1, 0, f.cb⟩
  map_one' := rfl
  map_zero' := rfl
  map_add' f g := by apply Jet.ext <;> jet_simp; ring
  map_mul' f g := by apply Jet.ext <;> jet_simp; ring

theorem along_apply (f : Jet R) : along f = ⟨f.c0, f.c1, 0, f.cb⟩ := rfl

end Jet

open Jet

/-- A mode with the electron momentum along the photon. -/
def modeAlong (x L : R) (hL : L * (2 * x * (x ^ 4 - 1)) = 1) : Mode (Jet R) where
  t := ta; a := 0; b := 1; A := 1; B := 0
  x := const x; L := const L; k := along (kJ x L); E := along (EJ x L)
  e := along (eJ x L); e' := along (eJ x L).flip
  r := const x * ⟨(eJ x L).c1, (eJ x L).cb, 0, 0⟩
  r' := const x * ⟨-(eJ x L).c1, (eJ x L).cb, 0, 0⟩
  dp := along (dpJ x L); dm := along (dmJ x L); dp' := along (dpJ x L).flip
  dm' := along (dmJ x L).flip; s := along (ssJ x L); j := along (jeJ x L)
  j' := along (jeJ x L).flip; jE := along (jEJ x L); nu := along (nuJ x L); ik := along (ikJ x L)
  ht := by apply Jet.ext <;> jet_simp <;> ring
  spin := by ring
  hL := by
    have : (const x) ^ 4 = const (x ^ 4) := by
      rw [show (4:ℕ) = 2 * 2 from rfl, pow_mul]; apply Jet.ext <;> simp only [const] <;> jet_simp <;> ring
    rw [this]; apply Jet.ext <;> simp only [const] <;> jet_simp
    · linear_combination hL
    all_goals ring
  hk := by
    apply Jet.ext <;> simp only [const, along_apply, kJ] <;> jet_simp
    · linear_combination (x ^ 2 - 1) * hL
    all_goals ring
  hE := by apply Jet.ext <;> simp only [along_apply, EJ] <;> jet_simp <;> ring
  he := by
    have h := congrArg along (eJ_sq hL)
    simp only [map_add, map_mul, map_ofNat] at h
    rw [sq, h]; apply Jet.ext <;> simp only [along_apply] <;> jet_simp <;> ring
  he' := by
    have h := congrArg (fun f => along f.flip) (eJ_sq hL)
    rw [sq]
    apply Jet.ext
    · have := congrArg Jet.c0 h
      simp only [along_apply, kJ] at this ⊢; revert this; jet_simp; intro this; linear_combination this
    · have := congrArg Jet.c1 h
      simp only [along_apply, kJ] at this ⊢; revert this; jet_simp; intro this; linear_combination this
    · simp only [along_apply, kJ]; jet_simp; ring
    · have := congrArg Jet.cb h
      simp only [along_apply, kJ] at this ⊢; revert this; jet_simp; intro this; linear_combination this
  her := by
    apply Jet.ext <;> simp only [const, along_apply] <;> jet_simp
    · simp only [eJ]; linear_combination (x ^ 2 + 1) * hL
    all_goals ring
  her' := by
    apply Jet.ext <;> simp only [const, along_apply] <;> jet_simp
    · simp only [eJ]; linear_combination (x ^ 2 + 1) * hL
    all_goals ring
  hdp := by rw [← map_sub, ← map_sub, ← map_mul, dpJ_inv hL, map_one]
  hdm := by rw [← map_add, ← map_add, ← map_mul, dmJ_inv hL, map_one]
  hdp' := by
    rw [← map_sub, ← map_sub, ← map_mul, ← map_one along]
    refine congrArg along ?_
    have h := congrArg Jet.flip (dpJ_inv hL)
    rw [show (1 : Jet R).flip = 1 by apply Jet.ext <;> jet_simp; ring] at h
    rw [← h]; apply Jet.ext <;> simp only [EJ, kJ] <;> jet_simp <;> ring
  hdm' := by
    rw [← map_add, ← map_add, ← map_mul, ← map_one along]
    refine congrArg along ?_
    have h := congrArg Jet.flip (dmJ_inv hL)
    rw [show (1 : Jet R).flip = 1 by apply Jet.ext <;> jet_simp; ring] at h
    rw [← h]; apply Jet.ext <;> simp only [EJ, kJ] <;> jet_simp <;> ring
  hs := by rw [← map_add, ← map_mul, ssJ_inv hL, map_one]
  hj := by
    have h := congrArg along (jeJ_inv hL)
    rwa [map_mul, map_mul, map_ofNat, map_one] at h
  hj' := by
    have h := congrArg Jet.flip (jeJ_inv hL)
    rw [show (1 : Jet R).flip = 1 by apply Jet.ext <;> jet_simp; ring] at h
    have h2 := congrArg along h
    rw [map_one] at h2
    rw [← h2]
    apply Jet.ext <;> simp only [along_apply] <;> jet_simp <;> ring
  hjE := by
    have h := congrArg along (jEJ_inv hL)
    rwa [map_mul, map_mul, map_ofNat, map_one] at h
  hnu := by
    have h := congrArg along (nuJ_inv hL)
    rwa [map_mul, map_mul, map_mul, map_add, map_ofNat, map_one] at h
  hik := by
    have h := congrArg along (ikJ_inv hL)
    rwa [map_mul, map_mul, map_ofNat, map_one] at h

/-- The square of the momentum parameter is not zero. -/
theorem modeAlong_sq [Nontrivial R] (x L : R) (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    (modeAlong x L hL).t ^ 2 ≠ 0 := by
  intro h
  have h1 := congrArg Jet.cb h
  simp only [modeAlong] at h1
  revert h1; jet_simp; simp

end QOU.Observations.LambRealStateSum

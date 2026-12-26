import QOU.Transcendental.InformationTheory.BraidDensity.FourStrands.ExistsFourPaths

/-!
# FourPaths.not commute

The full twist does not commute with its conjugate by the last generator.

One step of `FourStrands.lean`.

Archimedean step: T3 `FourPaths.not_commute`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Paths

variable {m : ℕ} (B : Braiding (Fin m))

variable {B} {v2 : Fin m} {X Y Z : P B.toData 4 v2} {α β γ ε : ℂ}

/-- The full twist does not commute with its conjugate by the last generator. -/
theorem FourPaths.not_commute (H : FourPaths B v2 X Y Z α β γ ε) {C D : ℂ} (hk : C ≠ D)
    {Q : Lev B.toData 4} (hQa : toAlg B.toData 4 Q = ext 3 (away B.toData)) {u h : unitary (Lev B.toData 4)}
    (hu' : (u : Lev B.toData 4) = C • 1 + (D - C) • Q) (hh : h = gate B 3 (Fin.last 2)) :
    ((h * u * h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) * u ≠
      u * (h * u * h⁻¹ : unitary (Lev B.toData 4)) := by
  obtain ⟨hc2, hXY, hXZ, hYZ, hall4, hα0, hβ0, hγ0, hε0, hεs, FX, FY, FZ, GX, GY, GZ, LY, LZ, QX, QY, QZ⟩ := H
  have hx0 := (mul_ne_zero (sub_ne_zero.2 (Ne.symm B.hab)) (inv_ne_zero B.δ_ne) : xc B ≠ 0)
  have sYY : (sg Y : P B.toData 4 v2 → ℂ) Y = 1 := sg_self Y
  have sZZ : (sg Z : P B.toData 4 v2 → ℂ) Z = 1 := sg_self Z
  have sXX : (sg X : P B.toData 4 v2 → ℂ) X = 1 := sg_self X
  have sXY : (sg X : P B.toData 4 v2 → ℂ) Y = 0 := sg_ne (Ne.symm hXY)
  have sXZ : (sg X : P B.toData 4 v2 → ℂ) Z = 0 := sg_ne (Ne.symm hXZ)
  have sYX : (sg Y : P B.toData 4 v2 → ℂ) X = 0 := sg_ne hXY
  have sYZ : (sg Y : P B.toData 4 v2 → ℂ) Z = 0 := sg_ne (Ne.symm hYZ)
  have sZX : (sg Z : P B.toData 4 v2 → ℂ) X = 0 := sg_ne hXZ
  have sZY : (sg Z : P B.toData 4 v2 → ℂ) Y = 0 := sg_ne hYZ
  have hQsg : ext 3 (away B.toData) v2 (sg Z) = sg Z := by
    funext w
    rcases hall4 w with rfl | rfl | rfl
    · rw [QX, sZX]
    · rw [QY, sZY]
    · rw [QZ]
  set x := h * u * h⁻¹ with hx
  rw [Ne, commute_two_eigenvalues (sub_ne_zero.2 (Ne.symm hk)).isUnit hu']
  intro he
  set x' := star (xc B) with hx'
  have hH : toAlg B.toData 4 h = B.a • 1 + xc B • last 2 := by rw [hh, toAlg_gate, gen_last]
  have hHs : toAlg B.toData 4 ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) =
      star B.a • 1 + x' • last 2 := by
    show toAlg B.toData 4 (star (h : Lev B.toData 4)) = _
    rw [hh, gate_coe, star_add, star_smul, star_smul, star_one, star_proj, map_add, map_smul,
      map_smul, map_one, proj, map_smul, AlgEquiv.apply_symm_apply, gen_last, smul_smul, hx', xc,
      star_mul', star_inv₀, star_δ]
  have hU : toAlg B.toData 4 u = C • 1 + (D - C) • ext 3 (away B.toData) := by
    rw [hu', map_add, map_smul, map_smul, map_one, hQa]
  have fH : ∀ w, toAlg B.toData 4 h v2 w Y = B.a * w Y + xc B * (γ * (γ * w Y + ε * w Z)) :=
    fun w => by rw [hH, ← LY]; rfl
  have fsY : toAlg B.toData 4 ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) v2 (sg Z) Y =
      x' * (γ * ε) := by
    rw [hHs]
    show star B.a * sg Z Y + x' * last 2 v2 (sg Z) Y = _
    rw [LY, sZY, sZZ]; ring
  have fsZ : toAlg B.toData 4 ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) v2 (sg Z) Z =
      star B.a + x' * ε ^ 2 := by
    rw [hHs]
    show star B.a * sg Z Z + x' * last 2 v2 (sg Z) Z = _
    rw [LZ, sZY, sZZ]; ring
  have fUY : ∀ w, toAlg B.toData 4 u v2 w Y = C * w Y := fun w => by
    rw [hU]; show C * w Y + (D - C) * ext 3 (away B.toData) v2 w Y = _; rw [QY]; ring
  have fUZ : ∀ w, toAlg B.toData 4 u v2 w Z = D * w Z := fun w => by
    rw [hU]; show C * w Z + (D - C) * ext 3 (away B.toData) v2 w Z = _; rw [QZ]; ring
  have e1 : toAlg B.toData 4 h v2 (toAlg B.toData 4 u v2 (toAlg B.toData 4
      ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) v2 (sg Z))) Y = 0 := by
    have h1 := congrFun (LinearMap.congr_fun (congrFun (congrArg (toAlg B.toData 4) he) v2)
      (sg Z)) Y
    have h2 : toAlg B.toData 4 x v2 (ext 3 (away B.toData) v2 (sg Z)) Y =
      ext 3 (away B.toData) v2 (toAlg B.toData 4 x v2 (sg Z)) Y := by
      rw [map_mul, map_mul, hQa] at h1; exact h1
    rw [QY, hQsg] at h2
    exact h2
  have e2 : toAlg B.toData 4 h v2 (toAlg B.toData 4
      ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) v2 (sg Z)) Y = 0 := by
    have h1 : (h : Lev B.toData 4) * ((h⁻¹ : unitary (Lev B.toData 4)) : Lev B.toData 4) = 1 :=
      unitary.mul_star_self_of_mem h.2
    have h2 := congrFun (LinearMap.congr_fun (congrFun (congrArg (toAlg B.toData 4) h1) v2)
      (sg Z)) Y
    rw [map_mul, map_one] at h2
    exact h2.trans sZY
  rw [fH, fUY, fUZ, fsY, fsZ] at e1
  rw [fH, fsY, fsZ] at e2
  have e3 : (xc B * γ * ε * (D - C)) * (star B.a + x' * ε ^ 2) = 0 := by
    linear_combination e1 - C * e2
  have e4 := (mul_eq_zero.1 e3).resolve_left
    (mul_ne_zero (mul_ne_zero (mul_ne_zero hx0 hγ0) hε0) (sub_ne_zero.2 (Ne.symm hk)))
  have e5 : B.a + xc B * ε ^ 2 = 0 := by
    have := congrArg star e4
    rwa [star_add, star_star, star_mul', hx', star_star, star_pow, hεs, star_zero] at this
  have e6 : star B.a + (star B.b - star B.a) * (B.δ⁻¹ * ε ^ 2) = 0 := by
    rw [← e4, hx', xc, star_mul', star_inv₀, star_δ, star_sub]; ring
  have e7 : B.a + (B.b - B.a) * (B.δ⁻¹ * ε ^ 2) = 0 := by rw [← e5, xc]; ring
  set t := B.δ⁻¹ * ε ^ 2
  have e8 : 1 - 2 * t = 0 := by
    linear_combination (star B.a * (1 - t)) * e7 - (t * B.b) * e6 - (1 - t) ^ 2 * B.ha +
      t ^ 2 * B.hb
  exact B.hab' (by linear_combination 2 * e7 + (B.b - B.a) * e8)

end Paths

end QOU.PathTower

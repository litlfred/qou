import QOU.Transcendental.InformationTheory.BraidDensity.FourStrands.NotCommute

/-!
# FourPaths.unit mem

A nonzero tangent direction from `Z` to `X` and `Y` gives the unit from `Z` to `X`.

One step of `FourStrands.lean`.

Archimedean step: T3 `FourPaths.unit_mem`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Paths

variable {m : ℕ} (B : Braiding (Fin m))

variable {B} {v2 : Fin m} {X Y Z : P B.toData 4 v2} {α β γ ε : ℂ}

/-- A nonzero tangent direction from `Z` to `X` and `Y` gives the unit from `Z` to `X`. -/
theorem FourPaths.unit_mem (H : FourPaths B v2 X Y Z α β γ ε)
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) :
    (∀ s t : ℂ, s • E X Z + t • E Y Z ∈ tanSpan B 4 → s * α + t * β ≠ 0 →
      α • E X Z + β • E Y Z ∈ tanSpan B 4) ∧
    ∀ {Q : Lev B.toData 4}, toAlg B.toData 4 Q = ext 3 (away B.toData) → ∀ W ∈ cspan (Cl B 4), Q * W = 0 →
      W * Q = W → W ≠ 0 → E X Z ∈ tanSpan B 4 := by
  obtain ⟨hc2, hXY, hXZ, hYZ, hall4, hα0, hβ0, hγ0, hε0, hεs, FX, FY, FZ, GX, GY, GZ, LY, LZ, QX, QY, QZ⟩ := H
  have sYY : (sg Y : P B.toData 4 v2 → ℂ) Y = 1 := sg_self Y
  have sZZ : (sg Z : P B.toData 4 v2 → ℂ) Z = 1 := sg_self Z
  have sXX : (sg X : P B.toData 4 v2 → ℂ) X = 1 := sg_self X
  have sXY : (sg X : P B.toData 4 v2 → ℂ) Y = 0 := sg_ne (Ne.symm hXY)
  have sXZ : (sg X : P B.toData 4 v2 → ℂ) Z = 0 := sg_ne (Ne.symm hXZ)
  have sYX : (sg Y : P B.toData 4 v2 → ℂ) X = 0 := sg_ne hXY
  have sYZ : (sg Y : P B.toData 4 v2 → ℂ) Z = 0 := sg_ne (Ne.symm hYZ)
  have sZX : (sg Z : P B.toData 4 v2 → ℂ) X = 0 := sg_ne hXZ
  have sZY : (sg Z : P B.toData 4 v2 → ℂ) Y = 0 := sg_ne hYZ
  -- products with units that start at `Z`
  have zF : ∀ y : P B.toData 4 v2, E y Z * gen 3 0 = 0 := fun y => by
    rw [E_mul]; exact sum_eq_zero fun v _ => by rw [FZ, zero_smul]
  have zG : ∀ y : P B.toData 4 v2, E y Z * gen 3 1 = 0 := fun y => by
    rw [E_mul]; exact sum_eq_zero fun v _ => by rw [GZ, zero_smul]
  have FXZ : gen 3 0 * E X Z = B.δ • E X Z := by
    rw [mul_E, Fintype.sum_eq_single X, FX, sXX, mul_one]
    intro w hw
    rcases hall4 w with rfl | rfl | rfl
    · exact absurd rfl hw
    · rw [FY, zero_smul]
    · rw [FZ, zero_smul]
  have FYZ : gen 3 0 * E Y Z = 0 := by
    rw [mul_E]
    refine sum_eq_zero fun w _ => ?_
    rcases hall4 w with rfl | rfl | rfl
    · rw [FX, sYX, mul_zero, zero_smul]
    · rw [FY, zero_smul]
    · rw [FZ, zero_smul]
  have GE : ∀ y : P B.toData 4 v2, gen 3 1 * E y Z =
      (α * (sg y : P B.toData 4 v2 → ℂ) X + β * (sg y : P B.toData 4 v2 → ℂ) Y) •
        (α • E X Z + β • E Y Z) := by
    intro y
    rw [mul_E, Fintype.sum_eq_add X Y hXY, GX, GY]
    · module
    · rintro w ⟨h1, h2⟩
      rcases hall4 w with rfl | rfl | rfl
      · exact absurd rfl h1
      · exact absurd rfl h2
      · rw [GZ, zero_smul]
  have fcor : ∀ s t : ℂ, s • E X Z + t • E Y Z ∈ tanSpan B 4 → s ≠ 0 → E X Z ∈ tanSpan B 4 := by
    intro s t hW hs
    have h1 := (corners B 0 hW).1
    have e : gen 3 0 * (s • E X Z + t • E Y Z) * (B.δ • 1 - gen 3 0) =
        (B.δ * B.δ * s) • E X Z := by
      rw [mul_add, mul_smul_comm, mul_smul_comm, FXZ, FYZ, smul_zero, add_zero]
      simp only [mul_sub, smul_mul_assoc, zF, mul_smul_comm, mul_one, smul_zero, sub_zero]
      module
    rw [e] at h1
    exact (Submodule.smul_mem_iff _ (mul_ne_zero (mul_ne_zero B.δ_ne B.δ_ne) hs)).1 h1
  have gcor : ∀ s t : ℂ, s • E X Z + t • E Y Z ∈ tanSpan B 4 → s * α + t * β ≠ 0 →
      α • E X Z + β • E Y Z ∈ tanSpan B 4 := by
    intro s t hW hs
    have h1 := (corners B 1 hW).1
    have e : gen 3 1 * (s • E X Z + t • E Y Z) * (B.δ • 1 - gen 3 1) =
        (B.δ * (s * α + t * β)) • (α • E X Z + β • E Y Z) := by
      rw [mul_add, mul_smul_comm, mul_smul_comm, GE, GE, sXX, sXY, sYX, sYY, mul_sub]
      simp only [add_mul, smul_mul_assoc, zG, mul_smul_comm, mul_one, smul_zero, add_zero, sub_zero]
      module
    rw [e] at h1
    exact (Submodule.smul_mem_iff _ (mul_ne_zero B.δ_ne hs)).1 h1
  refine ⟨gcor, ?_⟩
  -- a nonzero element from `Z` to `X`, `Y` gives the unit
  · intro Q hQa W hW h1 h2 h3
    set W' := toAlg B.toData 4 W with hW'
    have g1 : ext 3 (away B.toData) * W' = 0 := by rw [← hQa, ← map_mul, h1, map_zero]
    have g2 : W' * ext 3 (away B.toData) = W' := by rw [← hQa, ← map_mul, h2]
    have hWm : W' ∈ tanSpan B 4 := ⟨W, hW, rfl⟩
    have e : W' = W' v2 (sg Z) X • E X Z + W' v2 (sg Z) Y • E Y Z := by
      refine alg_ext v2 (fun w => ?_) (fun d hd => ?_)
      · have e1 : ext 3 (away B.toData) v2 w = w Z • sg Z := by
          funext y
          rcases hall4 y with rfl | rfl | rfl
          · rw [QX, Pi.smul_apply, sZX, smul_zero]
          · rw [QY, Pi.smul_apply, sZY, smul_zero]
          · rw [QZ, Pi.smul_apply, sZZ, smul_eq_mul, mul_one]
        have e2 : W' v2 w = w Z • W' v2 (sg Z) := by
          rw [← map_smul, ← e1]; exact (LinearMap.congr_fun (congrFun g2 v2) w).symm
        have e3 : W' v2 (sg Z) Z = 0 := by
          rw [← QZ (W' v2 (sg Z))]; exact congrFun (LinearMap.congr_fun (congrFun g1 v2) (sg Z)) Z
        rw [e2]
        show _ = W' v2 (sg Z) X • E X Z v2 w + W' v2 (sg Z) Y • E Y Z v2 w
        rw [E_self, E_self]
        funext y
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        rcases hall4 y with rfl | rfl | rfl
        · rw [sXX, sYX]; ring
        · rw [sXY, sYY]; ring
        · rw [sXZ, sYZ, e3]; ring
      · show W' d = W' v2 (sg Z) X • E X Z d + W' v2 (sg Z) Y • E Y Z d
        rw [E_ne hd, E_ne hd, smul_zero, smul_zero, add_zero]
        have h4 : ext 3 (away B.toData) d * W' d = 0 := congrFun g1 d
        have h5 : W' d * ext 3 (away B.toData) d = W' d := congrFun g2 d
        by_cases hd0 : d.val = 0
        · have : ext 3 (away B.toData) d = 0 := by
            refine LinearMap.ext fun w => funext fun y => ?_
            induction y using P.cases with | _ a ha y =>
            have h6 := (hA _ _).1 ha
            have h7 : a.val = 1 := by omega
            rw [ext_away_apply, if_pos h7]; rfl
          rw [← h5, this, mul_zero]
        · have : ext 3 (away B.toData) d = 1 := by
            refine LinearMap.ext fun w => funext fun y => ?_
            induction y using P.cases with | _ a ha y =>
            have h6 := (hA _ _).1 ha
            have h7 : a.val ≠ 1 := fun h => by
              have h8 : d.val ≠ 0 := hd0
              have h9 : d.val ≠ 2 := fun h => hd (Fin.ext (h.trans hc2.symm))
              omega
            rw [ext_away_apply, if_neg h7]; rfl
          rw [this, one_mul] at h4; exact h4
    have hWm' := hWm
    rw [e] at hWm'
    by_cases hs : W' v2 (sg Z) X = 0
    · have ht : W' v2 (sg Z) Y ≠ 0 := fun ht => h3 ((toAlg B.toData 4).injective (by
        rw [← hW', e, hs, ht, map_zero]; simp))
      refine fcor _ _ (gcor _ _ hWm' ?_) hα0
      rw [hs, zero_mul, zero_add]; exact mul_ne_zero ht hβ0
    · exact fcor _ _ hWm' hs

end Paths

end QOU.PathTower

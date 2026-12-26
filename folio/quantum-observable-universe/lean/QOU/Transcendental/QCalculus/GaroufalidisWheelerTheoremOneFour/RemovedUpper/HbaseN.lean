/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedUpper.OffOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `hbaseN`

The state integral times this product, over the upper half plane.

Archimedean step: T3 `hbaseN`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem hbaseN [Nonempty ι] (N : ℕ) (k : PlaneIdx ι) (hk : ¬ TruePoleN N k) (x : StateParam ι) (hx : x ∈ UpperPart ι) (hkx : planeMap k x = planeConst k) (hu : ∀ k', planeMap k' x = planeConst k' → k' = k) :
    ∃ y, planeMap k y = planeConst k ∧ (∀ k', planeMap k' y = planeConst k' → k' = k) ∧ ExtendsAt (fun p => residueSum p * poleKiller N p) (planeUnion planeMap planeConst) y ∧ ∀ t : ℂ, x + t • (y - x) ∈ UpperPart ι := by
  by_cases h : TruePole k
  · refine ⟨x, hkx, hu, ?_, fun t => by simpa using hx⟩
    have hx' : 0 < x.2.im := hx
    have hτ0 : x.2 ≠ 0 := by intro h0; rw [h0] at hx'; simp at hx'
    rw [planeMap_eq_iff] at hkx
    have P1 : AnalyticAt ℂ (fun p : StateParam ι => (∏ k ∈ Finset.range (N + 1), (1 - e (p.1.1 + k * p.2)))) x := Finset.analyticAt_fun_prod _ fun k _ => (an_fac x hτ0 k).1
    have P2 : AnalyticAt ℂ (fun p : StateParam ι => (∏ k ∈ Finset.range (N + 1), (1 - e ((secondArg p - k) / p.2)))) x := Finset.analyticAt_fun_prod _ fun k _ => (an_fac x hτ0 k).2.1
    have P3 : AnalyticAt ℂ (fun p : StateParam ι => (∏ k ∈ Finset.range (N + 1), (1 - e ((p.1.1 + k) / p.2))) * ∏ k ∈ Finset.range (N + 1), (1 - e (secondArg p - k * p.2))) x :=
      (Finset.analyticAt_fun_prod _ fun k _ => (an_fac x hτ0 k).2.2.1).mul (Finset.analyticAt_fun_prod _ fun k _ => (an_fac x hτ0 k).2.2.2)
    rcases k with ⟨⟨q⟩ | _ | _, m, n⟩ | k
    · exact absurd h id
    · obtain ⟨h1, h2⟩ := off_one hu (by simp [planeForm]) (by simp [planeForm])
      simp only [TruePole, TruePoleN] at h hk
      obtain ⟨L, rfl⟩ : ∃ L : ℕ, n = -L := ⟨n.natAbs, by omega⟩
      have hL : L ∈ Finset.range (N + 1) := Finset.mem_range.2 (by omega)
      have h3 : ∀ m' n' : ℤ, secondArg x ≠ m' + n' * x.2 := fun m' n' h' => by
        have := hu (.inl (.inr true, m', n')) ((planeMap_eq_iff _ _).2 (by simpa [linForm, planeForm, planeM, planeN, secondArg] using h'))
        simp at this
      have h4 := (ext_first hx' h1 h2 h3 (m := m) (L := L) (by simp only [linForm, planeForm, planeM, planeN, coordZ_apply] at hkx; rw [hkx]; push_cast; ring)).mul
        (.of_analyticAt (((Finset.analyticAt_fun_prod ((Finset.range (N + 1)).erase L) fun k _ => (an_fac x hτ0 k).1).mul P2).mul P3))
      convert h4 using 1
      funext p
      rw [poleKiller, ← Finset.mul_prod_erase _ (fun k : ℕ => 1 - e (p.1.1 + k * p.2)) hL]
      exact (fun s f a b c : ℂ => (by ring : s * (f * a * b * c) = s * f * (a * b * c))) _ _ _ _ _
    · obtain ⟨h1, h2⟩ := off_one hu (by simp [planeForm]) (by simp [planeForm])
      simp only [TruePole, TruePoleN] at h hk
      obtain ⟨L, rfl⟩ : ∃ L : ℕ, m = L := ⟨m.natAbs, by omega⟩
      have hL : L ∈ Finset.range (N + 1) := Finset.mem_range.2 (by omega)
      have h3 : ∀ m' n' : ℤ, x.1.1 ≠ m' + n' * x.2 := fun m' n' h' => by
        have := hu (.inl (.inr false, m', n')) ((planeMap_eq_iff _ _).2 (by simpa [linForm, planeForm, planeM, planeN] using h'))
        simp at this
      have h4 := (ext_second hx' h1 h2 h3 (n := n) (L := L) (by simpa [linForm, planeForm, planeM, planeN, secondArg] using hkx)).mul
        (.of_analyticAt ((P1.mul (Finset.analyticAt_fun_prod ((Finset.range (N + 1)).erase L) fun k _ => (an_fac x hτ0 k).2.1)).mul P3))
      convert h4 using 1
      funext p
      rw [poleKiller, ← Finset.mul_prod_erase _ (fun k : ℕ => 1 - e ((secondArg p - k) / p.2)) hL]
      exact (fun s f a b c : ℂ => (by ring : s * (a * (f * b) * c) = s * f * (a * b * c))) _ _ _ _ _
    · exact absurd trivial hk
  · obtain ⟨y, h1, h2, h3, h4⟩ := base_points k h x hx
    have hy : 0 < y.2.im := by have := h4 1; rwa [one_smul, add_sub_cancel] at this
    exact ⟨y, h1, h2, h3.mul (.of_analyticAt (an_poleKiller N (by intro h0; rw [h0] at hy; simp at hy))), h4⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

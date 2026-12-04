import MathlibExt.VoltageSplit

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — genus zero survives the peel

Thread "Close the Bring surface gaps", bean `qou-gu23`, step (iii) stage 2e.

`G0 s` says the hypermap `(σ, τ)` of a system has genus zero: `V + E + F = D + 2 κ`. Peeling at a
moved dart `a` keeps genus zero (`peel_G0`), adds a `τ`-cycle (`numCycles_peel_τ`), and rules out
the one configuration the two step lemmas do not cover: if `a` and `b = τ⁻¹ a` share a component of
the peeled system, they share its `M₁`-cycle (`peel_M_of_comp`).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift QOU.RiemannSurface.CombinatorialMapQuotient
open QOU.MathlibExt.HypermapEuler (compRel compRel_of_mem rs rt rr numCycles numComp)

section Cyc

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- Multiplying by the transposition of two darts of different cycles joins them. -/
theorem sameCycle_mul_swap_of_not {p : Perm α} {a b : α} (h : ¬ p.SameCycle a b) :
    (p * swap a b).SameCycle a b := by
  rw [mul_swap_eq_swap_mul]
  have hpc : ¬ p.SameCycle (p a) (p b) := by
    rw [Perm.sameCycle_apply_left, Perm.sameCycle_apply_right]; exact h
  have h1 := QOU.MathlibExt.HypermapEuler.sameCycle_swap_mul_of_not hpc
  have ha' : (swap (p a) (p b) * p) a = p b := by simp
  have hb' : (swap (p a) (p b) * p) b = p a := by simp
  have : (swap (p a) (p b) * p).SameCycle ((swap (p a) (p b) * p) b)
      ((swap (p a) (p b) * p) a) := by rw [ha', hb']; exact h1
  exact (Perm.sameCycle_apply_left.mp (Perm.sameCycle_apply_right.mp this)).symm

theorem numCycles_mul_swap_split {p : Perm α} {a b : α} (hne : a ≠ b) (h : p.SameCycle a b) :
    numCycles (p * swap a b) = numCycles p + 1 := by
  rw [mul_swap_eq_swap_mul]
  refine QOU.MathlibExt.HypermapEuler.numCycles_swap_mul_of_sameCycle
    (fun h' => hne (p.injective h')) ?_
  rw [Perm.sameCycle_apply_left, Perm.sameCycle_apply_right]; exact h

theorem numCycles_mul_swap_merge {p : Perm α} {a b : α} (h : ¬ p.SameCycle a b) :
    numCycles (p * swap a b) + 1 = numCycles p := by
  rw [mul_swap_eq_swap_mul]
  refine QOU.MathlibExt.HypermapEuler.numCycles_swap_mul_of_not_sameCycle ?_
  rw [Perm.sameCycle_apply_left, Perm.sameCycle_apply_right]; exact h

end Cyc

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] {s : Sys G E} {a : E}

/-- Genus zero. -/
def G0 (s : Sys G E) : Prop :=
  numCycles s.σ + numCycles s.τ + numCycles (s.σ * s.τ) = Nat.card E + 2 * numComp s.σ s.τ

theorem numCycles_peel_τ (ha : s.τ a ≠ a) : numCycles (s.peel a).τ = numCycles s.τ + 1 := by
  rw [peel_τ]
  refine numCycles_mul_swap_split (pb_ne ha) ?_
  exact ⟨-1, by simp [pb]⟩

open Classical in
theorem numComp_peel_eq :
    numComp (s.peel a).σ (s.peel a).τ =
      numComp s.σ s.τ + if (s.peel a).comp a (s.pb a) then 0 else 1 := by
  classical
  have hτ₁ : (s.peel a).τ = swap a (s.τ a) * s.τ := by
    rw [peel_τ, mul_swap_eq_swap_mul, tau_pb, swap_comm]
  have h := QOU.MathlibExt.HypermapEuler.numComp_peel s.σ s.τ a
  rw [← hτ₁] at h
  rw [peel_σ, h]
  have hb : (s.peel a).comp (s.pb a) (s.τ a) := by
    have := compRel_of_mem (Subgroup.subset_closure (by simp) :
      (s.peel a).τ ∈ Subgroup.closure ({(s.peel a).σ, (s.peel a).τ} : Set (Perm E))) (s.pb a)
    rwa [peel_τ, Perm.mul_apply, swap_apply_right] at this
  have hiff : compRel s.σ (s.peel a).τ a (s.τ a) ↔ (s.peel a).comp a (s.pb a) :=
    ⟨fun h' => rt h' (rs hb), fun h' => rt h' hb⟩
  by_cases hc : (s.peel a).comp a (s.pb a)
  · rw [if_pos (hiff.mpr hc), if_pos hc]
  · rw [if_neg (fun h' => hc (hiff.mp h')), if_neg hc]

theorem peel_M_eq : (s.peel a).σ * (s.peel a).τ = (s.σ * s.τ) * swap a (s.pb a) := by
  rw [peel_σ, peel_τ, mul_assoc]

/-- **Genus zero is preserved**, and the uncovered configuration does not occur. -/
theorem peel_G0 (ha : s.τ a ≠ a) (h : s.G0) :
    (s.peel a).G0 ∧ ((s.peel a).comp a (s.pb a) → ((s.peel a).base .M).SameCycle a (s.pb a)) := by
  classical
  obtain ⟨g₁, hg₁⟩ := QOU.MathlibExt.HypermapEuler.euler (s.peel a).σ (s.peel a).τ
  have hE := numCycles_peel_τ (s := s) ha
  have hκ := numComp_peel_eq (s := s) (a := a)
  have hσ : numCycles (s.peel a).σ = numCycles s.σ := by rw [peel_σ]
  unfold G0 at h ⊢
  rw [hσ, hE]
  show _ ∧ (_ → ((s.peel a).σ * (s.peel a).τ).SameCycle a (s.pb a))
  rw [peel_M_eq] at hg₁ ⊢
  rw [hσ, hE] at hg₁
  by_cases hc : (s.peel a).comp a (s.pb a)
  · rw [if_pos hc, add_zero] at hκ
    rw [hκ] at hg₁ ⊢
    by_cases hM : (s.σ * s.τ).SameCycle a (s.pb a)
    · have := numCycles_mul_swap_split (pb_ne ha) hM
      omega
    · have := numCycles_mul_swap_merge hM
      refine ⟨by omega, fun _ => sameCycle_mul_swap_of_not hM⟩
  · rw [if_neg hc] at hκ
    rw [hκ] at hg₁ ⊢
    refine ⟨?_, fun h' => absurd h' hc⟩
    have hM1 : ¬ ((s.σ * s.τ) * swap a (s.pb a)).SameCycle a (s.pb a) := by
      rw [← peel_M_eq]
      exact fun h' => hc ((s.peel a).comp_of_sameCycle .M h')
    have hM : (s.σ * s.τ).SameCycle a (s.pb a) := by
      by_contra hM
      exact hM1 (sameCycle_mul_swap_of_not hM)
    have := numCycles_mul_swap_split (pb_ne ha) hM
    omega

/-- One step of the measure. -/
theorem measure_peel (ha : s.τ a ≠ a) :
    Nat.card E - numCycles (s.peel a).τ < Nat.card E - numCycles s.τ := by
  have h1 := numCycles_peel_τ (s := s) ha
  have h2 := QOU.MathlibExt.HypermapEuler.numCycles_le (s.peel a).τ
  omega

end Sys

end QOU.RiemannSurface.VoltageMonodromy

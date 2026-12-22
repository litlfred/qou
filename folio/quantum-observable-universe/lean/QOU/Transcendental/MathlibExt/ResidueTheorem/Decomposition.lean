/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.ResidueTheorem.PrincipalPart
import QOU.Transcendental.MathlibExt.ResidueTheorem.Removable

/-!
# Partial fractions: principal parts plus an entire function

Archimedean step: T3 `exists_decomposition`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.ResidueTheorem

open Filter Topology

/-- A function with finitely many poles is the sum of its principal parts and an entire function. -/
theorem exists_decomposition {f : ℂ → ℂ} {P : Finset ℂ} {r : ℂ → ℂ}
    (hd : ∀ z ∉ P, DifferentiableAt ℂ f z) (hr : ∀ p ∈ P, IsResidue f p (r p)) :
    ∃ (N : ℂ → ℕ) (c : ℂ → ℕ → ℂ) (G : ℂ → ℂ), Differentiable ℂ G ∧ (∀ p ∈ P, c p 0 = r p) ∧
      ∀ z ∉ P, f z - ∑ p ∈ P, principal p (N p) (c p) z = G z := by
  choose! N c g hg hc hloc using hr
  have hdiff : ∀ (p : ℂ) (n : ℕ) (d : ℕ → ℂ) (z : ℂ), z ≠ p →
      DifferentiableAt ℂ (principal p n d) z := by
    intro p n d z hz
    unfold principal
    refine DifferentiableAt.fun_sum fun k _ => ?_
    exact (((differentiableAt_id.sub_const p).inv (sub_ne_zero.mpr hz)).pow _).const_mul _
  obtain ⟨G, hG, hfG⟩ := exists_entire P (fun z => f z - ∑ p ∈ P, principal p (N p) (c p) z)
    (fun z hz => (hd z hz).sub (DifferentiableAt.fun_sum fun p hp =>
      hdiff p _ _ z fun e => hz (e ▸ hp)))
    (fun q hq => by
      refine ⟨fun z => g q z - ∑ p ∈ P.erase q, principal p (N p) (c p) z,
        (hg q hq).sub (Finset.analyticAt_fun_sum _ fun p hp => ?_), ?_⟩
      · refine Complex.analyticAt_iff_eventually_differentiableAt.mpr ?_
        filter_upwards [isOpen_ne.mem_nhds (Finset.ne_of_mem_erase hp).symm] with z hz
          using hdiff p _ _ z hz
      · filter_upwards [hloc q hq] with z hz
        rw [hz, ← Finset.add_sum_erase P _ hq]; ring)
  exact ⟨N, c, G, hG, hc, hfG⟩

end QOU.MathlibExt.ResidueTheorem

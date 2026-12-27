import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.ExistsClosed

/-!
# The logarithms of two curves at one cusp

Archimedean step: T3 LabelData.exists_dep_of_cyclic
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The logarithms of two curves that meet** are integral multiples of one number `ω`, if this holds for the changes `m δ c` of the logarithms on the
stabilizer of every vertex `c`. -/
theorem LabelData.exists_dep_of_cyclic (E : LabelData h Γ z) (hcyc : ∀ c, ∃ ω : ℂ, ∀ δ : Γ, δ • c = c → ∃ a : ℤ, E.m δ c = a * ω)
    {l m : (linkSides h).Curve} (hlm : l.crossing m ≠ 0) :
    ∃ (ω : ℂ) (a b : ℤ), l.eval (linkCochain E.L.edgeLog) = a * ω ∧ m.eval (linkCochain E.L.edgeLog) = b * ω := by
  obtain ⟨δl, l1, l2, -⟩ := E.exists_closed l
  obtain ⟨δm, m1, m2, -⟩ := E.exists_closed m
  obtain ⟨i, j, hij⟩ := l.exists_common m hlm (F := fun d : ProperSide n => E.v d.1.1 d.1.2.1) fun _ => rfl
  obtain ⟨ε, e1, -, -⟩ := E.exists_holonomy l.start l.turns i
  obtain ⟨ε', e2, -, -⟩ := E.exists_holonomy m.start m.turns j
  set cl := E.v l.start.1.1 l.start.1.2.1
  set c := E.v m.start.1.1 m.start.1.2.1
  have hc : (ε'⁻¹ * ε) • cl = c := by rw [mul_smul, ← e1, hij, e2, inv_smul_smul]
  set η := ε'⁻¹ * ε
  have hc' : η⁻¹ • c = cl := by rw [← hc, inv_smul_smul]
  have k1 : (η * δl * η⁻¹) • c = c := by rw [mul_smul, mul_smul, hc', l1, hc]
  have k2 : E.m (η * δl * η⁻¹) c = E.m δl cl := by
    have := E.m_mul η η⁻¹ c
    rw [mul_inv_cancel, (E.one c).1, hc'] at this
    rw [E.m_mul, E.m_mul, hc', l1]
    linear_combination -this
  obtain ⟨ω, hω⟩ := hcyc c
  obtain ⟨a, ha⟩ := hω _ k1
  obtain ⟨b, hb⟩ := hω _ m1
  exact ⟨2 * ω, a, b, by rw [l2, ← k2, ha]; ring, by rw [m2, hb]; ring⟩

end QOU.HyperbolicVolume.Neumann

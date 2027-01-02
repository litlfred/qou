import QOU.Core.SurfaceComponents
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.ExistsClosed

/-!
# The logarithms of two curves at one cusp

Archimedean step: T3 LabelData.exists_dep_of_cyclic
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The logarithms of two curves on one vertex link** are integral multiples of one number `ω`, if this holds for the changes `m δ c` of the
logarithms on the stabilizer of every vertex `c`. -/
theorem LabelData.exists_dep_of_cyclic (E : LabelData h Γ z) (hcyc : ∀ c, ∃ ω : ℂ, ∀ δ : Γ, δ • c = c → ∃ a : ℤ, E.m δ c = a * ω)
    (l m : (linkSides h).Curve) (hlm : (linkSides h).Joined l.start m.start) :
    ∃ (ω : ℂ) (a b : ℤ), l.eval (linkCochain E.L.edgeLog) = a • ω ∧ m.eval (linkCochain E.L.edgeLog) = b • ω := by
  obtain ⟨δl, l1, l2, -⟩ := E.exists_closed l
  obtain ⟨δm, m1, m2, -⟩ := E.exists_closed m
  -- the vertices of one link are translates of each other
  have hj : ∀ d e : ProperSide n, (linkSides h).Joined d e → ∃ η : Γ, η • E.v d.1.1 d.1.2.1 = E.v e.1.1 e.1.2.1 := fun d e hde => by
    induction hde with
    | rel d e hde =>
      obtain rfl | rfl := hde
      · exact ⟨1, one_smul _ _⟩
      · exact ⟨E.γ d.1.1 d.1.2.2, (E.v_cross _ _ _ d.2).symm⟩
    | refl d => exact ⟨1, one_smul _ _⟩
    | symm d e _ ih =>
      obtain ⟨η, hη⟩ := ih
      exact ⟨η⁻¹, by rw [← hη, inv_smul_smul]⟩
    | trans d e f _ _ ih ih' =>
      obtain ⟨η, hη⟩ := ih
      obtain ⟨η', hη'⟩ := ih'
      exact ⟨η' * η, by rw [mul_smul, hη, hη']⟩
  obtain ⟨η, hc⟩ := hj _ _ hlm
  set cl := E.v l.start.1.1 l.start.1.2.1
  set c := E.v m.start.1.1 m.start.1.2.1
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
  exact ⟨2 * ω, a, b, by rw [l2, ← k2, ha, zsmul_eq_mul]; ring, by rw [m2, hb, zsmul_eq_mul]; ring⟩

end QOU.HyperbolicVolume.Neumann

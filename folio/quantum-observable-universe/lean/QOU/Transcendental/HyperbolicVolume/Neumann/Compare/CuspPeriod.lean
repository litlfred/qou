import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.CuspPeriod.FilledCusp

/-!
# The periods at a filled cusp

Archimedean step: T1 LabelData.cusp_period
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The periods at a cusp.** The curves `l` and `m` cross, and `u`, `v` are the logarithms of their holonomies. -/
theorem LabelData.cusp_period (E : LabelData h Γ z) {l m : (linkSides h).Curve} (hlm : l.crossing m ≠ 0) {lam : ℂ}
    (hf : IsFilling (m.eval (linkCochain (logParam z))) (l.eval (linkCochain (logParam z))) lam) :
    ∃ t : ℤ, m.eval (linkCochain E.L.edgeLog) * l.eval (linkCochain (logParam z)) - l.eval (linkCochain E.L.edgeLog) * m.eval (linkCochain (logParam z)) =
      -(2 * (Real.pi * I)) * (lam + 2 * (Real.pi * I) * t) := by
  have hzero : ∀ {u v : ℂ}, u = 0 ∧ v = 0 ∧ lam = 0 → ∃ t : ℤ, m.eval (linkCochain E.L.edgeLog) * v - l.eval (linkCochain E.L.edgeLog) * u =
      -(2 * (Real.pi * I)) * (lam + 2 * (Real.pi * I) * t) := by
    rintro u v ⟨rfl, rfl, h0⟩
    exact ⟨0, by rw [h0]; simp⟩
  obtain ⟨h1 | ⟨p, q, r, s, hdet, hpq, hrs⟩, h2 | h2⟩ := hf
  · exact hzero h1
  · exact hzero h1
  · exact hzero h2
  obtain ⟨h4, t, ht⟩ := E.filled_cusp hlm hpq hrs h2
  have hd : (p * s - q * r : ℂ) = 1 := by exact_mod_cast hdet
  refine ⟨t, ?_⟩
  set Xm := m.eval (linkCochain E.L.edgeLog)
  set Xl := l.eval (linkCochain E.L.edgeLog)
  set u := m.eval (linkCochain (logParam z))
  set v := l.eval (linkCochain (logParam z))
  linear_combination -(Xm * v - Xl * u) * hd + (s * v + r * u) * h4 - (r * Xm + s * Xl) * hpq - 2 * (Real.pi * I) * ht

end QOU.HyperbolicVolume.Neumann

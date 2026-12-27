import QOU.Core.CurveCrossing
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Branch
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Holonomy

/-!
# The periods at a filled cusp

Archimedean step: T1 LabelData.cusp_period
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The holonomy of a closed curve.** -/
theorem LabelData.exists_closed (E : LabelData h Γ z) (C : (linkSides h).Curve) : ∃ δ : Γ, δ • E.v C.start.1.1 C.start.1.2.1 = E.v C.start.1.1 C.start.1.2.1 ∧
    C.eval (linkCochain E.L.edgeLog) = 2 * E.m δ (E.v C.start.1.1 C.start.1.2.1) ∧
      exp (C.eval (linkCochain (logParam z))) = E.w δ (E.v C.start.1.1 C.start.1.2.1) ^ 2 := by
  obtain ⟨δ, h1, h2, h3⟩ := E.exists_holonomy C.start C.turns C.length
  rw [C.closed] at h1 h2 h3
  exact ⟨δ, h1.symm, by rw [Sides.Curve.eval, h2, sub_self, zero_add], mul_right_cancel₀ (E.L.length_ne C.start.2) h3⟩

/-- The exponentials of the two logarithms agree along a closed curve. -/
theorem LabelData.exp_eval (E : LabelData h Γ z) (C : (linkSides h).Curve) :
    exp (C.eval (linkCochain E.L.edgeLog)) = exp (C.eval (linkCochain (logParam z))) := by
  obtain ⟨δ, -, h2, h3⟩ := E.exists_closed C
  rw [h2, h3, (E.exp_m _ _).2]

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
  -- both holonomies at one vertex
  obtain ⟨δl, l1, l2, l3⟩ := E.exists_closed l
  obtain ⟨δm, m1, m2, m3⟩ := E.exists_closed m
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
  -- the logarithm is additive on the stabilizer
  let St := MulAction.stabilizer Γ c
  let φ : St →* Multiplicative ℂ := MonoidHom.mk' (fun δ => Multiplicative.ofAdd (E.m δ c)) fun δ δ' => by
    show Multiplicative.ofAdd (E.m ((δ : Γ) * (δ' : Γ)) c) = _
    rw [← ofAdd_add, E.m_mul, (show (δ' : Γ) • c = c from δ'.2)]
  have hφ : ∀ (δ : St) (k : ℤ), Multiplicative.toAdd (φ (δ ^ k)) = k * E.m δ c := fun δ k => by
    rw [map_zpow, toAdd_zpow, zsmul_eq_mul]; rfl
  let A : St := ⟨δm, m1⟩
  let B : St := ⟨η * δl * η⁻¹, k1⟩
  have hAB : ∀ a b : ℤ, 2 * E.m ((A ^ a * B ^ b : St) : Γ) c = a * m.eval (linkCochain E.L.edgeLog) + b * l.eval (linkCochain E.L.edgeLog) := fun a b => by
    have h3 : E.m ((A ^ a * B ^ b : St) : Γ) c = Multiplicative.toAdd (φ (A ^ a * B ^ b)) := rfl
    rw [h3, map_mul, toAdd_mul, hφ, hφ, m2, l2]
    show 2 * (a * E.m δm c + b * E.m (η * δl * η⁻¹) c) = _
    rw [k2]; ring
  have hexp : ∀ a b : ℤ, exp (a * m.eval (linkCochain E.L.edgeLog) + b * l.eval (linkCochain E.L.edgeLog)) =
      exp (a * m.eval (linkCochain (logParam z)) + b * l.eval (linkCochain (logParam z))) := fun a b => by
    rw [exp_add, exp_add, exp_int_mul, exp_int_mul, exp_int_mul, exp_int_mul, E.exp_eval, E.exp_eval]
  have hw : ∀ a b : ℤ, E.w ((A ^ a * B ^ b : St) : Γ) c ^ 2 = exp (a * m.eval (linkCochain (logParam z)) + b * l.eval (linkCochain (logParam z))) := fun a b => by
    rw [← (E.exp_m _ _).2, hAB, hexp]
  have hone : ((A ^ p * B ^ q : St) : Γ) = 1 := by
    refine E.core _ ((A ^ r * B ^ s : St) : Γ) c (A ^ p * B ^ q).2 (A ^ r * B ^ s).2 ?_ fun hn => ?_
    · rw [hw, hpq, ← mul_assoc, exp_two_pi_mul_I]
    · have h3 := congrArg norm (hw r s)
      rw [norm_pow, hn, one_pow, ← hrs, norm_exp] at h3
      exact h2.ne' (Real.exp_eq_one_iff _ |>.1 h3.symm)
  have h4 := hAB p q
  rw [hone, (E.one c).1, mul_zero] at h4
  obtain ⟨t, ht⟩ := exp_eq_exp_iff_exists_int.1 (hexp r s)
  rw [← hrs] at ht
  have hd : (p * s - q * r : ℂ) = 1 := by exact_mod_cast hdet
  refine ⟨t, ?_⟩
  set Xm := m.eval (linkCochain E.L.edgeLog)
  set Xl := l.eval (linkCochain E.L.edgeLog)
  set u := m.eval (linkCochain (logParam z))
  set v := l.eval (linkCochain (logParam z))
  linear_combination -(Xm * v - Xl * u) * hd - (s * v + r * u) * h4 - (r * Xm + s * Xl) * hpq - 2 * (Real.pi * I) * ht

end QOU.HyperbolicVolume.Neumann

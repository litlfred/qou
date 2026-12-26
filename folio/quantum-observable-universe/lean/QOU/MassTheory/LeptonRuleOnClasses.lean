/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Observations.TauConnectorMonodromy

/-!
# A connector rule that depends only on the lepton class sees only the exponent sum

The volume rule reads the connector `x e⁻¹` of a lepton word `x` with the electron word `e`,
through a quantity `f` that conjugate braids share (the volume of the mapping torus). The named
choice N5 gives a lepton as a conjugacy class, not as a word. This file asks what is left of such
a rule if it may depend on the class only.

* `electron_reframed`: `(σ₀ e σ₀⁻¹) e⁻¹ = V`. Two words of the electron itself have the connector
  `V = σ₀σ₁⁻¹`, to which the muon connector `μ e⁻¹` is conjugate.
* `class_rule_expSum`: if `f` is a class function and `f (x e⁻¹)` depends only on the class of `x`,
  then `f` depends only on the exponent sum.
* `class_rule_muon_eq_electron`: such a rule gives the muon and the electron the same value.
* `muon_reframed_trace`, `muon_trace`: the muon words `μ` and `σ₀ μ σ₀⁻¹` have connectors of trace
  `3` and `-2`; one monodromy is hyperbolic and the other is not.

No volume, no `q` and no mass enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LeptonRuleOnClasses

open QOU.Observations.ConnectorVol41Chain QOU.Observations.TauConnectorMonodromy

/-! ### Two words of one lepton -/

/-- `e σ₀ = σ₁ e`, the half twist exchanges the generators. -/
theorem e_mul_s0 : e * σ0 = σ1 * e := by
  have h := braid_relation
  calc e * σ0 = (σ0 * σ1 * σ0) * σ0 := rfl
    _ = σ1 * σ0 * σ1 * σ0 := by rw [h]
    _ = σ1 * (σ0 * σ1 * σ0) := by group
    _ = σ1 * e := rfl

/-- **Two words of the electron differ by the muon's connector `V`.** -/
theorem electron_reframed : (σ0 * e * σ0⁻¹) * e⁻¹ = V := by
  have h' : σ0⁻¹ * e⁻¹ = e⁻¹ * σ1⁻¹ := by
    rw [← mul_inv_rev, ← mul_inv_rev, e_mul_s0]
  calc (σ0 * e * σ0⁻¹) * e⁻¹ = σ0 * e * (σ0⁻¹ * e⁻¹) := by group
    _ = V := by rw [h']; simp only [V]; group

/-! ### What a rule on classes can see -/

/-- `f` takes the same value on conjugate braids. -/
def ClassFn {A : Type*} (f : B3 → A) : Prop := ∀ h x, f (h * x * h⁻¹) = f x

/-- The rule `x ↦ f (x e⁻¹)` depends only on the conjugacy class of `x`. -/
def OnClasses {A : Type*} (f : B3 → A) : Prop :=
  ∀ h x, f (h * x * h⁻¹ * e⁻¹) = f (x * e⁻¹)

variable {A : Type*} {f : B3 → A}

/-- The braids that such a rule cannot see form a normal subgroup. -/
def blind (f : B3 → A) : Subgroup B3 where
  carrier := {k | ∀ a, f (a * k) = f a}
  one_mem' a := by rw [mul_one]
  mul_mem' {j k} hj hk a := by rw [← mul_assoc, hk, hj]
  inv_mem' {k} hk a := by rw [← hk (a * k⁻¹)]; congr 1; group

theorem blind_normal (hf : ClassFn f) : (blind f).Normal :=
  ⟨fun k hk g a => by
    have h1 : f (a * (g * k * g⁻¹)) = f (g⁻¹ * a * g * k) := by
      rw [← hf g⁻¹ (a * (g * k * g⁻¹))]; congr 1; group
    have h2 : f (g⁻¹ * a * g) = f a := by
      have := hf g⁻¹ a; rwa [inv_inv] at this
    rw [h1, hk, h2]⟩

/-- A rule on classes cannot tell `σ₁` from `σ₀`. -/
theorem V_mem_blind (hf : ClassFn f) (hc : OnClasses f) : V ∈ blind f := by
  intro a
  have h := hc σ0 (σ0⁻¹ * a * σ0 * e)
  have h1 : σ0 * (σ0⁻¹ * a * σ0 * e) * σ0⁻¹ * e⁻¹ = a * ((σ0 * e * σ0⁻¹) * e⁻¹) := by group
  have h2 : σ0⁻¹ * a * σ0 * e * e⁻¹ = σ0⁻¹ * a * σ0⁻¹⁻¹ := by group
  rw [h1, electron_reframed, h2, hf] at h
  exact h

/-- Modulo the blind subgroup every braid is a power of `σ₀`. -/
theorem exists_pow_mod_blind (hf : ClassFn f) (hc : OnClasses f)
    (E : B3 →* Multiplicative ℤ) (h0 : E σ0 = Multiplicative.ofAdd 1)
    (h1 : E σ1 = Multiplicative.ofAdd 1) (w : B3) :
    (QuotientGroup.mk w : B3 ⧸ blind f) = QuotientGroup.mk (σ0 ^ (E w).toAdd) := by
  haveI := blind_normal hf
  let F : B3 →* B3 ⧸ blind f := QuotientGroup.mk' (blind f)
  let G : B3 →* B3 ⧸ blind f := (zpowersHom _ (F σ0)).comp E
  have hs : F σ0 = F σ1 := by
    have hv : F V = 1 := (QuotientGroup.eq_one_iff V).mpr (V_mem_blind hf hc)
    simpa [V, mul_inv_eq_one] using hv
  have hFG : F = G := by
    refine PresentedGroup.ext fun x => ?_
    cases x
    · change F σ0 = G σ0
      simp [G, h0]
    · change F σ1 = G σ1
      simp [G, h1, hs]
  have := DFunLike.congr_fun hFG w
  simpa [F, G] using this

/-- **A connector rule on lepton classes is a function of the exponent sum.** `E` is the exponent
sum, the homomorphism with value one on both generators. -/
theorem class_rule_expSum (hf : ClassFn f) (hc : OnClasses f)
    (E : B3 →* Multiplicative ℤ) (h0 : E σ0 = Multiplicative.ofAdd 1)
    (h1 : E σ1 = Multiplicative.ofAdd 1) {x y : B3} (h : E x = E y) : f x = f y := by
  have hq : (QuotientGroup.mk x : B3 ⧸ blind f) = QuotientGroup.mk y := by
    rw [exists_pow_mod_blind hf hc E h0 h1 x, exists_pow_mod_blind hf hc E h0 h1 y, h]
  have hk := QuotientGroup.eq.mp hq x
  rw [mul_inv_cancel_left] at hk
  exact hk.symm

/-- Conversely every function of the exponent sum is such a rule, so the hypotheses are met. -/
theorem expSum_class_rule (E : B3 →* Multiplicative ℤ) (F : Multiplicative ℤ → A) :
    ClassFn (fun x => F (E x)) ∧ OnClasses (fun x => F (E x)) :=
  ⟨fun h x => by simp [mul_comm (E h)], fun h x => by simp [mul_comm (E h)]⟩

/-- **Such a rule gives the muon the electron's value.** -/
theorem class_rule_muon_eq_electron (hf : ClassFn f) (hc : OnClasses f) :
    f (μ * e⁻¹) = f (e * e⁻¹) := by
  have h := hc σ0 e
  rw [electron_reframed] at h
  rw [← h, show μ * e⁻¹ = σ0 ^ 2 * V * (σ0 ^ 2)⁻¹ from g_conj_V, hf]

/-- So a quantity that separates `V` from the trivial braid, as the volume of the mapping torus
does, gives no rule on lepton classes. -/
theorem not_onClasses_of_ne (hf : ClassFn f) (h : f V ≠ f 1) : ¬ OnClasses f := fun hc => h <| by
  have := class_rule_muon_eq_electron hf hc
  rwa [show μ * e⁻¹ = σ0 ^ 2 * V * (σ0 ^ 2)⁻¹ from g_conj_V, hf, mul_inv_cancel] at this

/-! ### Two words of the muon -/

/-- The trace of the monodromy of a braid. -/
def tr (x : B3) : ℤ := Matrix.trace (ρ x).1

/-- The ruled muon word has a connector of trace `3`, a hyperbolic monodromy. -/
theorem muon_trace : tr (μ * e⁻¹) = 3 := by
  simp only [tr, μ, e, map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1]
  decide

/-- The conjugate word `σ₀ μ σ₀⁻¹` has a connector of trace `-2`, which is not hyperbolic. -/
theorem muon_reframed_trace : tr ((σ0 * μ * σ0⁻¹) * e⁻¹) = -2 := by
  simp only [tr, μ, e, map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1]
  decide

/-- The same for the tau: trace `5` for the ruled word, trace `-2` for its conjugate by `σ₀`. -/
theorem tau_traces : tr (tauR * e⁻¹) = 5 ∧ tr ((σ0 * tauR * σ0⁻¹) * e⁻¹) = -2 := by
  constructor <;>
  · simp only [tr, tauR, e, map_mul, map_inv, map_pow, ρ_σ0, ρ_σ1]
    decide

end QOU.MassTheory.LeptonRuleOnClasses

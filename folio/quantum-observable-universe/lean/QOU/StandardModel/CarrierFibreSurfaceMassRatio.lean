/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12

set_option autoImplicit false

/-!
# W and Z carrier masses read on fibre surfaces (`conj:wz-carrier-fibre-surface-mass`)

Pre-fibre `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`, no measured
value). The dressing `D = [2]_q/2` is a ring element with `2 * D = q + q⁻¹`; `q⁻¹` is a ring
element `qi` with `q * qi = 1`. Exponents are natural numbers: `D^{-χ(F_k)} = D^(2k-2)`.

The carrier `X = T(2,2k)` (`W`: `k = 2`, `Z`: `k = 3`, `H`: `k = 4`) is the closure of the
two-strand braid `σ^(2k)`. Its fibre (Seifert) surface `F_k` from the closed-braid diagram has
`s = 2` Seifert circles and `c = 2k` crossings, so `χ(F_k) = s - c = 2 - 2k`.

Three premises, each a zero-instance `Prop` class (no instance is declared anywhere):

* `CarrierMassOnFibreSurface D w`: the weight of carrier `k` is the raw Euler weight of its fibre
  surface, `w k = D^(-χ(F_k)) = D^(2k-2)`. (The sewing axioms of a rank-one two-dimensional TQFT
  force a raw Euler weight `D^{-χ}`; that lemma is in PR #15477 and is cited, not imported. What
  stays a premise is that a carrier's mass is read on its fibre surface at all.)
* `StepFromHeckeTrace h t`: the trace factor of carrier `k` is the folio's two-strand Plancherel
  trace polynomial, `t k = 2 P_k(h)` (`plancherelTwoP k h`).
* `MassLinear m t w`: mass is linear in the weight, with one scale for every carrier:
  `m k = c * t k * w k`.

What is proved (the class carries inputs only; every ratio below is derived):

* `chiFibre`, `negChiFibre_eq`: `-χ(F_k) = 2k - 2`, and the `W → Z` step of `-χ` is `2`.
* `euler_weight_glue`: the raw Euler weight is multiplicative under gluing along circles
  (`χ` is additive there), `D^a * D^b = D^(a+b)`.
* `fibre_weight_ratio`: `w 3 = w 2 * D^2` and `w 4 = w 2 * D^4`.
* `mass_ratio_of_linear`: under `MassLinear`, `m j * (t k * w k) = m k * (t j * w j)`: the ratio of
  masses is the ratio of trace factors times the ratio of weights.
* `wz_mass_ratio`: under the three premises, `m 3 * 2P₂ = m 2 * 2P₃ * D²`,
  i.e. `M_Z/M_W = (P₃/P₂)·([2]_q/2)²`; `wz_mass_ratio_laurent` clears `D`:
  `4 * m 3 * 2P₂ = m 2 * 2P₃ * (q + q⁻¹)²`.
* `hw_mass_ratio`: the same three premises give `m 4 * 2P₂ = m 2 * 2P₄ * D⁴`
  (`H/W = (P₄/P₂)·D⁴`), the recorded negative on `conj:higgs-t28`'s `D^{±1}` anchors.
* `hz_mass_ratio`: `m 4 * 2P₃ = m 3 * 2P₄ * D²`.

-- Ref: [atiyah1988] Topological quantum field theories, Publ. Math. IHÉS 68
-- Ref: [kassel2008] Braid Groups, Springer GTM 247, ch. 4
-/

namespace QOU.StandardModel.CarrierFibreSurfaceMassRatio

open QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12

/-! ## Euler characteristic of the carrier fibre surfaces -/

/-- `χ(F_k) = s - c` for the closed two-strand braid `σ^(2k)`: `s = 2`, `c = 2k`. -/
def chiFibre (k : ℤ) : ℤ := 2 - 2 * k

/-- `-χ(F_k) = 2k - 2 = 2 g(F_k)` with `g = k - 1`. -/
theorem negChiFibre_eq (k : ℤ) : -chiFibre k = 2 * (k - 1) := by
  unfold chiFibre; ring

/-- The `W → Z` step (`k = 2 → 3`) of `-χ` is `2`; the `W → H` step (`k = 2 → 4`) is `4`. -/
theorem negChiFibre_steps :
    -chiFibre 3 - -chiFibre 2 = 2 ∧ -chiFibre 4 - -chiFibre 2 = 4 := by
  unfold chiFibre; constructor <;> norm_num

/-- `χ` is additive under gluing along circles (`χ(S¹) = 0`), so the raw Euler weight
`D^(-χ)` is multiplicative: `D^a * D^b = D^(a+b)`. -/
theorem euler_weight_glue {R : Type*} [CommRing R] (D : R) (a b : ℕ) :
    D ^ a * D ^ b = D ^ (a + b) := (pow_add D a b).symm

/-! ## The three premises (zero-instance hypothesis classes) -/

/-- **Premise 1 (`CarrierMassOnFibreSurface`).** The weight of carrier `T(2,2k)` is the raw Euler
weight of its fibre surface: `w k = D^(-χ(F_k)) = D^(2k-2)` for every carrier `k ≥ 1`. -/
class CarrierMassOnFibreSurface {R : Type*} [CommRing R] (D : R) (w : ℕ → R) : Prop where
  fibre_weight : ∀ k : ℕ, 1 ≤ k → w k = D ^ (2 * k - 2)

/-- **Premise 2 (`StepFromHeckeTrace`).** The trace factor of carrier `k` is the two-strand
Plancherel trace polynomial `2 P_k(h)` of the folio. This is the `W`/`Z`-only orientation bit
(`CarrierMirrorWord`): `2 P_k = τ₀(g^(2k) · g²)`, one extra full twist (`mirror_reading_eq_twist`). -/
class StepFromHeckeTrace {R : Type*} [CommRing R] (h : R) (t : ℕ → R) : Prop where
  hecke_trace : ∀ k : ℕ, t k = plancherelTwoP k h

/-- **Premise 3 (`MassLinear`).** Mass is linear in the weight, with one scale `c` for every
carrier: `m k = c * t k * w k`. -/
class MassLinear {R : Type*} [CommRing R] (m t w : ℕ → R) : Prop where
  linear : ∃ c : R, ∀ k : ℕ, m k = c * t k * w k

/-- **`conj:wz-carrier-fibre-surface-mass`.** The three premises together. No instance is
declared: a downstream result must carry `[WZCarrierFibreSurfaceMass …]` explicitly. -/
class WZCarrierFibreSurfaceMass {R : Type*} [CommRing R] (D h : R) (m t w : ℕ → R) : Prop
    extends CarrierMassOnFibreSurface D w, StepFromHeckeTrace h t, MassLinear m t w

/-- The three premises are jointly consistent (not vacuous): for any `D`, `h`, `c`, the data
`w k = D^(2k-2)`, `t k = 2P_k(h)`, `m k = c · t k · w k` satisfy them. This is a theorem, not an
instance: it says nothing about which ring elements are the physical masses. -/
theorem wzCarrierFibreSurfaceMass_consistent {R : Type*} [CommRing R] (D h c : R) :
    WZCarrierFibreSurfaceMass D h
      (fun k => c * plancherelTwoP k h * D ^ (2 * k - 2)) (fun k => plancherelTwoP k h)
      (fun k => D ^ (2 * k - 2)) :=
  { fibre_weight := fun _ _ => rfl
    hecke_trace := fun _ => rfl
    linear := ⟨c, fun _ => rfl⟩ }

/-! ## Ring identities -/

/-- Fibre weights: `F₃ = F₂ · D²` and `F₄ = F₂ · D⁴` (from `F_k = D^(2k-2)`). -/
theorem fibre_weight_ratio {R : Type*} [CommRing R] (D : R) (w : ℕ → R)
    [CarrierMassOnFibreSurface D w] :
    w 3 = w 2 * D ^ 2 ∧ w 4 = w 2 * D ^ 4 := by
  have h2 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 2 (by norm_num)
  have h3 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 3 (by norm_num)
  have h4 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 4 (by norm_num)
  norm_num at h2 h3 h4
  refine ⟨?_, ?_⟩
  · rw [h3, h2]; ring
  · rw [h4, h2]; ring

/-- Under `MassLinear` alone: the ratio of two masses is the ratio of their trace factors times
the ratio of their weights, `m j · (t k · w k) = m k · (t j · w j)` (cleared). -/
theorem mass_ratio_of_linear {R : Type*} [CommRing R] (m t w : ℕ → R) [MassLinear m t w]
    (j k : ℕ) : m j * (t k * w k) = m k * (t j * w j) := by
  obtain ⟨c, hc⟩ := MassLinear.linear (m := m) (t := t) (w := w)
  rw [hc j, hc k]; ring

/-- **Consequence (`W → Z`).** Under the three premises,
`m_Z · 2P₂(h) = m_W · 2P₃(h) · D²`, i.e. `M_Z/M_W = (P₃/P₂)·([2]_q/2)²`. -/
theorem wz_mass_ratio {R : Type*} [CommRing R] (D h : R) (m t w : ℕ → R)
    [WZCarrierFibreSurfaceMass D h m t w] :
    m 3 * plancherelTwoP 2 h = m 2 * plancherelTwoP 3 h * D ^ 2 := by
  have hw := (fibre_weight_ratio D w).1
  have hr := mass_ratio_of_linear m t w 3 2
  have t2 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 2
  have t3 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 3
  obtain ⟨c, hc⟩ := MassLinear.linear (m := m) (t := t) (w := w)
  rw [hc 3, hc 2, t3, t2, hw]; ring

/-- `wz_mass_ratio` with `D` cleared by `2 * D = q + q⁻¹`:
`4 · m_Z · 2P₂ = m_W · 2P₃ · (q + q⁻¹)²`. -/
theorem wz_mass_ratio_laurent {R : Type*} [CommRing R] (q qi D : R) (hD : 2 * D = q + qi)
    (m t w : ℕ → R) [WZCarrierFibreSurfaceMass D (q - qi) m t w] :
    4 * m 3 * plancherelTwoP 2 (q - qi) = m 2 * plancherelTwoP 3 (q - qi) * (q + qi) ^ 2 := by
  have e := wz_mass_ratio D (q - qi) m t w
  rw [← hD]; linear_combination 4 * e

/-- **Higgs corollary (`W → H`).** The same three premises, applied to `H = T(2,8)`, give
`m_H · 2P₂ = m_W · 2P₄ · D⁴` (`H/W = (P₄/P₂)·D⁴`), not the `D¹` anchor of `conj:higgs-t28`. -/
theorem hw_mass_ratio {R : Type*} [CommRing R] (D h : R) (m t w : ℕ → R)
    [WZCarrierFibreSurfaceMass D h m t w] :
    m 4 * plancherelTwoP 2 h = m 2 * plancherelTwoP 4 h * D ^ 4 := by
  have hw := (fibre_weight_ratio D w).2
  have t2 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 2
  have t4 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 4
  obtain ⟨c, hc⟩ := MassLinear.linear (m := m) (t := t) (w := w)
  rw [hc 4, hc 2, t4, t2, hw]; ring

/-- **Higgs corollary (`Z → H`).** `m_H · 2P₃ = m_Z · 2P₄ · D²` (`H/Z = (P₄/P₃)·D²`), not the
`D⁻¹` anchor of `conj:higgs-t28`. -/
theorem hz_mass_ratio {R : Type*} [CommRing R] (D h : R) (m t w : ℕ → R)
    [WZCarrierFibreSurfaceMass D h m t w] :
    m 4 * plancherelTwoP 3 h = m 3 * plancherelTwoP 4 h * D ^ 2 := by
  have hw := fibre_weight_ratio D w
  have t3 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 3
  have t4 := StepFromHeckeTrace.hecke_trace (h := h) (t := t) 4
  obtain ⟨c, hc⟩ := MassLinear.linear (m := m) (t := t) (w := w)
  rw [hc 4, hc 3, t4, t3, hw.1, hw.2]; ring

/-- The anchor pattern of `conj:higgs-t28` (`H/W ∝ D¹`, `H/Z ∝ D⁻¹`, so exponents
`(e_W, e_Z, e_H) = (a, a+2, a+1)`) is not the fibre-surface pattern `e_k = 2k - 2`:
the fibre rule has `e_H - e_W = 4`, the anchors have `1`. -/
theorem anchors_ne_fibre_rule (a : ℤ) (hW : 2 * 2 - 2 = a) (hH : 2 * 4 - 2 = a + 1) : False := by
  omega

/-! ## Premise 2 is a W/Z-only orientation bit (`CarrierMirrorWord`)

On `H₂` (elements `a + b g`, `g² = 1 + h g`) the symmetrising trace is `τ₀(a + b g) = a`, and on
words `τ₀(g^(2k)) = 2P_(k-1)`. The trace factor `2P_k` of premise 2 is the trace `τₕ` with
`τₕ g = h`, and `τₕ x = τ₀ (x · g²)`: the carrier is read with one extra positive full twist
(`mirror_reading_eq_twist`). This is a W/Z-only bit; read with the same bit as the leptons
(`τ₀`, index `k - 1`) the ratio would be `(P₂/P₁)·D²` (`wz_mass_ratio_shared_bit`). -/

/-- Constant term of `(a + b g)(c + d g)` in `H₂` (`g² = 1 + h g`): `τ₀` of the product. -/
def tau0Mul {R : Type*} [CommRing R] (a b c d : R) : R := a * c + b * d

/-- The mirror-reading trace `τₕ(a + b g) = a + h b`. -/
def tauMirror {R : Type*} [CommRing R] (h a b : R) : R := a + h * b

/-- `τₕ x = τ₀ (x · g²)` with `g² = 1 + h g`: the mirror reading is one extra full twist. -/
theorem mirror_reading_eq_twist {R : Type*} [CommRing R] (h a b : R) :
    tauMirror h a b = tau0Mul a b 1 h := by
  simp only [tauMirror, tau0Mul]; ring

/-- Shared-bit reading: if the trace factor were `t k = 2P_(k-1)` (the lepton bit), premises 1 and 3
would give `m 3 * 2P₁ = m 2 * 2P₂ * D²`, i.e. `M_Z/M_W = (P₂/P₁)·D²`. Recorded, not selected. -/
theorem wz_mass_ratio_shared_bit {R : Type*} [CommRing R] (D h : R) (m t w : ℕ → R)
    [CarrierMassOnFibreSurface D w] [MassLinear m t w]
    (hshared : ∀ k : ℕ, 1 ≤ k → t k = plancherelTwoP (k - 1) h) :
    m 3 * plancherelTwoP 1 h = m 2 * plancherelTwoP 2 h * D ^ 2 := by
  obtain ⟨c, hc⟩ := (MassLinear.linear : ∃ c : R, ∀ k : ℕ, m k = c * t k * w k)
  have h2 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 2 (by norm_num)
  have h3 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 3 (by norm_num)
  have t2 := hshared 2 (by norm_num)
  have t3 := hshared 3 (by norm_num)
  norm_num at h2 h3 t2 t3
  rw [hc 3, hc 2, h2, h3, t2, t3]
  ring

/-! ## The balancing axiom does not fix the extra twist

With `h = q - qi`, `q * qi = 1`, the full twist `g² = 1 + h g` acts by `q²` on the symmetric and by
`qi²` on the antisymmetric channel, and `f` extra twists act by `q^(2f)` and `qi^(2f)`
(`twist_channels_pow`). Balancing `θ_{V⊗V} = c²(θ_V ⊗ θ_V)` identifies these channel values with
ribbon twists for every `f`, so it cannot select `f`; premise 2 is the choice `f = 1` (the carrier
read as the two-strand cable with framing `k + 1`). Reading the spin-1 channel alone instead gives
the trace factor `q^(2k)`, because `S₊ = 1 + q g` satisfies `S₊ g = q S₊` (`symmetriser_eigen`);
under premises 1 and 3 that reading would give `M_Z/M_W = q² D²` (`wz_mass_ratio_spin_one`). -/

/-- Channel values of `f` full twists: `(1 + h q)^f = q^(2f)`, `(1 - h qi)^f = qi^(2f)`. -/
theorem twist_channels_pow {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) (f : ℕ) :
    (1 + (q - qi) * q) ^ f = q ^ (2 * f) ∧ (1 - (q - qi) * qi) ^ f = qi ^ (2 * f) := by
  have e1 : 1 + (q - qi) * q = q ^ 2 := by linear_combination (-1 : R) * hq
  have e2 : 1 - (q - qi) * qi = qi ^ 2 := by linear_combination (-1 : R) * hq
  exact ⟨by rw [e1, ← pow_mul], by rw [e2, ← pow_mul]⟩

/-- `S₊ g = q S₊` for `S₊ = 1 + q g`: the `g`-coefficient of `(1 + q g) g = q + (1 + h q) g`
is `q · q`. -/
theorem symmetriser_eigen {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    1 + (q - qi) * q = q * q := by
  linear_combination (-1 : R) * hq

/-- Spin-1 reading: with trace factor `t k = q^(2k)`, premises 1 and 3 give
`m 3 * q⁴ = m 2 * q⁶ * D²`, i.e. `M_Z/M_W = q² D²`. Recorded, not selected. -/
theorem wz_mass_ratio_spin_one {R : Type*} [CommRing R] (D q : R) (m t w : ℕ → R)
    [CarrierMassOnFibreSurface D w] [MassLinear m t w]
    (hspin : ∀ k : ℕ, t k = q ^ (2 * k)) :
    m 3 * q ^ 4 = m 2 * q ^ 6 * D ^ 2 := by
  obtain ⟨c, hc⟩ := (MassLinear.linear : ∃ c : R, ∀ k : ℕ, m k = c * t k * w k)
  have h2 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 2 (by norm_num)
  have h3 := CarrierMassOnFibreSurface.fibre_weight (D := D) (w := w) 3 (by norm_num)
  norm_num at h2 h3
  rw [hc 3, hc 2, h2, h3, hspin 3, hspin 2]
  ring

end QOU.StandardModel.CarrierFibreSurfaceMassRatio

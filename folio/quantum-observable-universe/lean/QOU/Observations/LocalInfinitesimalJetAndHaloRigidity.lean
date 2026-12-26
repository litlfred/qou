/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Observations.LocalInfinitesimalField
import QOU.Observations.SurrealLimitTransfer
import QOU.Observations.Blowup
import QOU.Observations.ConwayBirthday
import QOU.Core.LawvereCut
import Mathlib.RingTheory.PowerSeries.Inverse

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Valuation-Ring Units, Constructive `ω⁻¹` Models & Falsification Non-Rigidity of `LocalInfinitesimalField`, `[CommRing R]` Formal Jets, and Universal Limit-Transfer Converse No-Go (`cj52`, `hypr`)

This module advances both [`conj:local-infinitesimal-field`](../../../appendix-surreals/local-infinitesimal-field.md)
(`cj52`) and the birthday-free / Conway-birthday algebraic layer of
[`conj:surreal-limit-transfer`](../../../appendix-surreals/surreal-limit-transfer.md) (`hypr`)
with `0 sorry`, `0` custom axioms, zero `[Field]` / `field_simp` binders, and zero
`QOU/Transcendental/` or analytic imports, while strictly preserving `AGENTS.md` §3b-tax
(`0` global instances on `LocalInfinitesimalField` or `SurrealLimitTransfer`):

1. **§1 Valuation-Subring Units & Maximal Infinitesimal Ideal (`Steps 1–2` of `local-infinitesimal-field.md`):**
   - Proves over any `[SurrealBase K]` (`isFinite_inv_of_not_isInfinitesimal` and
     `finiteSubring_isUnit_iff_not_isInfinitesimal`) that $u \in \mathcal{O}_K = \mathrm{finiteSubring}(K)$
     is a unit in $\mathcal{O}_K$ **if and only if** $\neg\,\mathrm{IsInfinitesimal}(u)$
     (equivalently $\mathrm{standardPart}(u) \neq 0$), so non-units of $\mathcal{O}_K$ form an
     additive ideal (`finiteSubring_nonunits_add_closed` — the local-ring property of $\mathcal{O}_K$).
   - Proves that for every `LocalInfinitesimalField X K ε leadingCoeff q₀`, every local aether
     value $q(x) = 1 + \varepsilon(x)$ is an invertible unit of $\mathcal{O}_K$ whose inverse has
     standard part $1$ (`one_add_eps_finiteSubring_isUnit`).

2. **§2 Canonical `ω⁻¹`-Scale Model & Falsification-Path Non-Rigidity (`Steps 3–4` + Falsification Path of `cj52`):**
   - Defines `omegaInvLeadingCoeff z := standardPart (z * omegaSurreal K)` and
     `omegaInvSqSecondCoeff q₀ z := standardPart ((z - ofReal (q₀ - 1) * epsilonSurreal K) * (omegaSurreal K) ^ 2)`.
   - Constructs `localInfinitesimalField_omegaInv_model` (`def` / parameterized theorem, **never**
     global `instance`) for $\varepsilon_\delta(x) = (q_0 - 1)\omega^{-1} + \delta(x)\omega^{-2}$
     whenever $\delta : X \to \mathbb{R}$ is non-constant.
   - Proves **`falsification_infinite_family_without_rigidity`**: directly realizes the second half
     of `local-infinitesimal-field.md`'s **Falsification path** ("infinitely many such sections
     exist without rigidity"): over any `[SurrealBase K]` and `q₀ : ℝ`, there is an injective
     `ℕ`-indexed family of sections $\varepsilon_n : \mathrm{Bool} \to K$, all satisfying
     `LocalInfinitesimalField Bool K (ε_n) omegaInvLeadingCoeff q₀` with identical `st = 0` and
     identical leading `ω⁻¹` coefficient `q₀ - 1` everywhere, yet pairwise distinct at order `ω⁻²`.

3. **§3 `[CommRing R]` Formal Power-Series Jet Sheaf Realization (`PowerSeries R`, `0 ℝ`):**
   - Over an arbitrary commutative ring `[CommRing R]`, constructs `formalJetSection c₁ δ x = C c₁ * X + C (δ x) * X^2 ∈ R[[X]]`,
     proving `constantCoeff (formalJetSection c₁ δ x) = 0`, `IsUnit (1 + formalJetSection c₁ δ x)` in
     `R[[X]]`, uniform first jet `coeff 1 = c₁`, and point-varying second jet `coeff 2 = δ x`.

4. **§4 Universal Converse-Failure No-Go, `evalOmegaRingHom`, Bracket Transfer, & `ω`-Bounded Birthday Obstruction (`hypr`):**
   - Bundles `evalOmega` into `evalOmegaRingHom : (ℕ → ℝ) →+* K`.
   - Proves **`converse_evalOmega_isClose_false`** over **every** `[SurrealBase K] [SurrealLimitTransfer K]`
     (covering both `ℝ*` and Conway's `𝐍𝐨` with zero `Hyperreal` imports!): for `altSeq n = 0, 1, 0, 1, …`,
     idempotence $a_n(1 - a_n) = 0$ forces $\mathrm{evalOmega}(\mathrm{altSeq}) \in \{0, 1\}$, so
     $\exists L \in \{0, 1\}$ with `IsClose (evalOmega altSeq) (ofReal L)` and
     `standardPart (evalOmega altSeq) = L`, whereas `∀ L, ¬ TendstoReal altSeq L`.
   - Proves **`not_forall_birthday_le_omega0`**: in **every** Conway `[SurrealField K]`,
     $\exists z : K,\; \omega_0 < \mathrm{birthday}(z)$ (specifically $\omega$ or $\omega + 1$),
     ruling out simultaneously all $\omega$-bounded candidate birthdays (`flatBirthday`, `dyBirthday`, etc.).

-- Ref: [conway1976] Conway, On Numbers and Games, Academic Press (1976)
-- Ref: [gonshor1986] Gonshor, An Introduction to the Theory of Surreal Numbers, CUP (1986)
-- Ref: [robinson1966] Robinson, Non-standard Analysis, North-Holland (1966)
-- Ref: [ehrlich2012] Ehrlich, Bull. Symbolic Logic 18 (2012) 1-45
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals.JetAndHaloRigidity

open QOU.AppendixSurreals
open SurrealField

universe u v

/-! ## §1 Valuation-Subring Units & Local-Ring Property of `finiteSubring` (`cj52` Steps 1–2) -/

section ValuationSubringUnits

variable {K : Type u} [SurrealBase K]

/-- **Archimedean Lower Bound Away from the Infinitesimal Halo:**
If `u : K` is not infinitesimal, then `u ≠ 0` and its reciprocal `u⁻¹` is bounded by a natural
number (`IsFinite u⁻¹`). Notice this holds even for infinite `u` (where `u⁻¹` is infinitesimal)! -/
theorem isFinite_inv_of_not_isInfinitesimal {u : K} (hnot : ¬ IsInfinitesimal u) :
    IsFinite u⁻¹ := by
  unfold IsInfinitesimal at hnot
  push_neg at hnot
  obtain ⟨ε, hε_pos, hε_le⟩ := hnot
  have hofε_pos : (0 : K) < ofReal (K := K) ε := by
    have h := ofReal_strictMono (K := K) hε_pos
    rwa [map_zero] at h
  have hu_abs_pos : (0 : K) < |u| := lt_of_lt_of_le hofε_pos hε_le
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  have hinvε_pos : (0 : ℝ) < 1 / ε := one_div_pos.mpr hε_pos
  have hn_pos_real : (0 : ℝ) < (n : ℝ) := lt_of_lt_of_le hinvε_pos hn.le
  have h1n_pos_real : (0 : ℝ) < 1 / (n : ℝ) := one_div_pos.mpr hn_pos_real
  have h1n_lt_ε : 1 / (n : ℝ) < ε := (div_lt_iff₀ hn_pos_real).mpr <| by
    have hmul := (div_lt_iff₀ hε_pos).mp hn
    linarith
  have hof1n_lt : (ofReal (K := K) (1 / (n : ℝ)) : K) < ofReal (K := K) ε := ofReal_strictMono h1n_lt_ε
  have hof1n_pos : (0 : K) < ofReal (K := K) (1 / (n : ℝ)) := by
    have h := ofReal_strictMono (K := K) h1n_pos_real
    rwa [map_zero] at h
  have h1n_lt_u : (ofReal (K := K) (1 / (n : ℝ)) : K) < |u| := lt_of_lt_of_le hof1n_lt hε_le
  have hinv_le : |u|⁻¹ ≤ (ofReal (K := K) (1 / (n : ℝ)) : K)⁻¹ :=
    (inv_le_inv₀ hu_abs_pos hof1n_pos).mpr h1n_lt_u.le
  have hof_inv : (ofReal (K := K) (1 / (n : ℝ)) : K)⁻¹ = (n : K) := by
    have hn_ne : (n : ℝ) ≠ 0 := ne_of_gt hn_pos_real
    have h1 : (1 / (n : ℝ)) * (n : ℝ) = 1 := one_div_mul_cancel hn_ne
    have hmap := congrArg (ofReal (K := K)) h1
    rw [map_mul, map_one, map_natCast] at hmap
    exact inv_eq_of_mul_eq_one_right hmap
  refine ⟨n, ?_⟩
  rw [abs_inv]
  exact hinv_le.trans_eq hof_inv

/-- **Unit Characterization of the Valuation Subring $\mathcal{O}_K = \mathrm{finiteSubring}$ (`cj52` Step 1):**
An element `u : finiteSubring (K := K)` is a unit in $\mathcal{O}_K$ if and only if its carrier
value is not infinitesimal (`¬ IsInfinitesimal u.val`). -/
theorem finiteSubring_isUnit_iff_not_isInfinitesimal
    (u : SurrealField.finiteSubring (K := K)) :
    IsUnit u ↔ ¬ IsInfinitesimal u.val := by
  constructor
  · rintro ⟨⟨u, v, huv, _⟩, rfl⟩ hinf
    have hval : u.val * v.val = 1 := congrArg Subtype.val huv
    have h1_inf : IsInfinitesimal (1 : K) := by
      rw [← hval]
      exact hinf.mul_finite v.property
    have hst := standardPart_of_infinitesimal h1_inf
    rw [standardPart_one] at hst
    linarith
  · intro hnot
    have hu_ne : u.val ≠ 0 := fun h0 => hnot (h0 ▸ zero_isInfinitesimal)
    have hinv_fin : IsFinite (u.val)⁻¹ := isFinite_inv_of_not_isInfinitesimal hnot
    refine ⟨⟨u, ⟨(u.val)⁻¹, hinv_fin⟩, ?_, ?_⟩, rfl⟩
    · ext; exact mul_inv_cancel₀ hu_ne
    · ext; exact inv_mul_cancel₀ hu_ne

/-- **Local-Ring Non-Unit Ideal Closure (`cj52` Step 1):**
The non-units of $\mathcal{O}_K$ (precisely the infinitesimals $\mathfrak{m}_K$) are closed under
addition, confirming that $\mathcal{O}_K$ is a local valuation ring with maximal ideal $\mathfrak{m}_K$. -/
theorem finiteSubring_nonunits_add_closed
    (u v : SurrealField.finiteSubring (K := K))
    (hu : ¬ IsUnit u) (hv : ¬ IsUnit v) :
    ¬ IsUnit (u + v) := by
  rw [finiteSubring_isUnit_iff_not_isInfinitesimal] at hu hv ⊢
  push_neg at hu hv ⊢
  exact hu.add hv

/-- **Local Aether Invertibility (`cj52` Step 2):**
Under `LocalInfinitesimalField X K ε leadingCoeff q₀`, at every point `x : X` the local aether
element `1 + ε x` belongs to `finiteSubring`, is a unit of `finiteSubring`, and has standard part `1`. -/
theorem one_add_eps_finiteSubring_isUnit {X : Type v}
    {ε : X → K} {leadingCoeff : K → ℝ} {q₀ : ℝ}
    [h : LocalInfinitesimalField X K ε leadingCoeff q₀] (x : X) :
    ∃ qx : SurrealField.finiteSubring (K := K),
      qx.val = 1 + ε x ∧ IsUnit qx ∧ standardPart qx.val = 1 := by
  have hfin : IsFinite (1 + ε x) := one_isFinite.add (h.infinitesimal x).isFinite
  have hst : standardPart (1 + ε x) = 1 := by
    rw [standardPart_add one_isFinite (h.infinitesimal x).isFinite,
        standardPart_one, standardPart_of_infinitesimal (h.infinitesimal x), add_zero]
  refine ⟨⟨1 + ε x, hfin⟩, rfl, ?_, hst⟩
  rw [finiteSubring_isUnit_iff_not_isInfinitesimal]
  intro hinf
  have h0 := standardPart_of_infinitesimal hinf
  linarith

end ValuationSubringUnits

/-! ## §2 Constructive `ω⁻¹`-Scale Model & Falsification-Path Non-Rigidity (`cj52` Steps 3–4) -/

section OmegaInvModelAndNonRigidity

variable {K : Type u} [SurrealBase K]

/-- Canonical `ω⁻¹` leading-jet functional over any `[SurrealBase K]`:
$$\mathrm{omegaInvLeadingCoeff}(z) := \mathrm{st}(z \cdot \omega).$$ -/
noncomputable def omegaInvLeadingCoeff (z : K) : ℝ :=
  standardPart (z * omegaSurreal K)

/-- Canonical `ω⁻²` second-order fluctuation functional relative to leading slope `q₀ - 1`:
$$\mathrm{omegaInvSqSecondCoeff}_{q_0}(z) := \mathrm{st}\!\big((z - (q_0 - 1)\omega^{-1})\cdot \omega^2\big).$$ -/
noncomputable def omegaInvSqSecondCoeff (q₀ : ℝ) (z : K) : ℝ :=
  standardPart ((z - ofReal (K := K) (q₀ - 1) * epsilonSurreal K) * (omegaSurreal K) ^ 2)

/-- Two-term `ω⁻¹ + ω⁻²` local infinitesimal section over an index type `X`:
$$\varepsilon_\delta(x) := (q_0 - 1)\,\omega^{-1} + \delta(x)\,\omega^{-2}.$$ -/
noncomputable def localSectionOmega2 {X : Type v} (q₀ : ℝ) (δ : X → ℝ) (x : X) : K :=
  ofReal (K := K) (q₀ - 1) * epsilonSurreal K + ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2

theorem ofReal_mul_epsilonSurreal_isInfinitesimal (r : ℝ) :
    IsInfinitesimal (ofReal (K := K) r * epsilonSurreal K) := by
  rw [mul_comm]
  exact (epsilonSurreal_isInfinitesimal K).mul_finite (ofReal_isFinite r)

theorem localSectionOmega2_isInfinitesimal {X : Type v} (q₀ : ℝ) (δ : X → ℝ) (x : X) :
    IsInfinitesimal (localSectionOmega2 (K := K) q₀ δ x) := by
  unfold localSectionOmega2
  have h1 : IsInfinitesimal (ofReal (K := K) (q₀ - 1) * epsilonSurreal K) :=
    ofReal_mul_epsilonSurreal_isInfinitesimal (q₀ - 1)
  have heps2 : IsInfinitesimal ((epsilonSurreal K) ^ 2) := by
    rw [sq]
    exact (epsilonSurreal_isInfinitesimal K).mul_finite (epsilonSurreal_isInfinitesimal K).isFinite
  have h2 : IsInfinitesimal (ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2) := by
    rw [mul_comm]
    exact heps2.mul_finite (ofReal_isFinite (δ x))
  exact h1.add h2

/-- At every point `x : X`, `localSectionOmega2 q₀ δ x` has leading `ω⁻¹` coefficient `q₀ - 1`,
independent of the local fluctuation profile `δ`. -/
theorem localSectionOmega2_leadingCoeff {X : Type v} (q₀ : ℝ) (δ : X → ℝ) (x : X) :
    omegaInvLeadingCoeff (localSectionOmega2 (K := K) q₀ δ x) = q₀ - 1 := by
  unfold omegaInvLeadingCoeff localSectionOmega2
  have hmul :
      (ofReal (K := K) (q₀ - 1) * epsilonSurreal K +
          ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2) * omegaSurreal K =
        ofReal (K := K) (q₀ - 1) + ofReal (K := K) (δ x) * epsilonSurreal K := by
    have heω : epsilonSurreal K * omegaSurreal K = 1 := epsilonSurreal_mul_omegaSurreal K
    calc
      (ofReal (K := K) (q₀ - 1) * epsilonSurreal K +
            ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2) * omegaSurreal K
          = ofReal (K := K) (q₀ - 1) * (epsilonSurreal K * omegaSurreal K) +
              ofReal (K := K) (δ x) * epsilonSurreal K * (epsilonSurreal K * omegaSurreal K) := by
            ring
      _ = ofReal (K := K) (q₀ - 1) + ofReal (K := K) (δ x) * epsilonSurreal K := by
            rw [heω]; ring
  rw [hmul]
  have hinf : IsInfinitesimal (ofReal (K := K) (δ x) * epsilonSurreal K) :=
    ofReal_mul_epsilonSurreal_isInfinitesimal (δ x)
  rw [standardPart_add (ofReal_isFinite (q₀ - 1)) hinf.isFinite,
      standardPart_ofReal, standardPart_of_infinitesimal hinf, add_zero]

/-- At every point `x : X`, `omegaInvSqSecondCoeff` recovers `δ x` exactly. -/
theorem localSectionOmega2_secondCoeff {X : Type v} (q₀ : ℝ) (δ : X → ℝ) (x : X) :
    omegaInvSqSecondCoeff q₀ (localSectionOmega2 (K := K) q₀ δ x) = δ x := by
  unfold omegaInvSqSecondCoeff localSectionOmega2
  have hmul :
      ((ofReal (K := K) (q₀ - 1) * epsilonSurreal K +
            ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2 -
          ofReal (K := K) (q₀ - 1) * epsilonSurreal K) * (omegaSurreal K) ^ 2) =
        ofReal (K := K) (δ x) := by
    have heω : epsilonSurreal K * omegaSurreal K = 1 := epsilonSurreal_mul_omegaSurreal K
    calc
      ((ofReal (K := K) (q₀ - 1) * epsilonSurreal K +
              ofReal (K := K) (δ x) * (epsilonSurreal K) ^ 2 -
            ofReal (K := K) (q₀ - 1) * epsilonSurreal K) * (omegaSurreal K) ^ 2)
          = ofReal (K := K) (δ x) * (epsilonSurreal K * omegaSurreal K) ^ 2 := by ring
      _ = ofReal (K := K) (δ x) := by rw [heω]; ring
  rw [hmul, standardPart_ofReal]

/-- Distinct values of `δ` produce distinct surreal elements in `K`. -/
theorem localSectionOmega2_ne_of_ne {X : Type v} (q₀ : ℝ) {δ : X → ℝ} {x y : X}
    (hne : δ x ≠ δ y) :
    localSectionOmega2 (K := K) q₀ δ x ≠ localSectionOmega2 (K := K) q₀ δ y := by
  intro heq
  have h2 := congrArg (omegaInvSqSecondCoeff (K := K) q₀) heq
  rw [localSectionOmega2_secondCoeff, localSectionOmega2_secondCoeff] at h2
  exact hne h2

/-- **Constructive `SurrealBase` Realization of `LocalInfinitesimalField` (`cj52` Steps 3–4):**
For any `[SurrealBase K]`, aether deformation parameter `q₀ : ℝ`, and non-constant second-order fluctuation
profile `δ : X → ℝ`, `localSectionOmega2 q₀ δ` satisfies all three axioms of `LocalInfinitesimalField`.

⚠ Parameterized theorem (`0` global instances) per `AGENTS.md` §3b-tax. -/
theorem localInfinitesimalField_omegaInv_model {X : Type v} (q₀ : ℝ) (δ : X → ℝ)
    (hvar : ∃ x y : X, δ x ≠ δ y) :
    LocalInfinitesimalField X K
      (localSectionOmega2 (K := K) q₀ δ) (omegaInvLeadingCoeff (K := K)) q₀ where
  infinitesimal := localSectionOmega2_isInfinitesimal q₀ δ
  local_variation := by
    rcases hvar with ⟨x, y, hxy⟩
    exact ⟨x, y, localSectionOmega2_ne_of_ne q₀ hxy⟩
  leadingCoeff_const := localSectionOmega2_leadingCoeff q₀ δ

/-- Indexed family of non-constant profiles on `Bool` witnessing second-order non-rigidity. -/
def indexedFluctuation (n : ℕ) (b : Bool) : ℝ :=
  if b then (n : ℝ) else (n : ℝ) + 1

/-- **Falsification-Path Non-Rigidity Theorem (`local-infinitesimal-field.md` Falsification Path):**
Over **every** `[SurrealBase K]` and for every `q₀ : ℝ`, there exist infinitely many (`ℕ`-indexed,
pairwise distinct) sections `ε_n : Bool → K` that **all** satisfy
`LocalInfinitesimalField Bool K (ε_n) omegaInvLeadingCoeff q₀` — sharing `standardPart = 0` and
leading `ω⁻¹` coefficient `q₀ - 1` everywhere — without uniqueness/rigidity at order `ω⁻²`.
Pinning a unique physical section therefore requires higher-order geometric input beyond the three
axioms of `LocalInfinitesimalField` alone. -/
theorem falsification_infinite_family_without_rigidity (q₀ : ℝ) :
    ∃ fam : ℕ → Bool → K,
      Function.Injective fam ∧
      ∀ n : ℕ, LocalInfinitesimalField Bool K
        (fam n) (omegaInvLeadingCoeff (K := K)) q₀ := by
  refine ⟨fun n => localSectionOmega2 (K := K) q₀ (indexedFluctuation n), ?_, ?_⟩
  · intro m n hmn
    have htrue := congrFun hmn true
    have h2 := congrArg (omegaInvSqSecondCoeff (K := K) q₀) htrue
    rw [localSectionOmega2_secondCoeff, localSectionOmega2_secondCoeff] at h2
    unfold indexedFluctuation at h2
    simp at h2
    exact h2
  · intro n
    apply localInfinitesimalField_omegaInv_model
    refine ⟨true, false, ?_⟩
    unfold indexedFluctuation
    simp

end OmegaInvModelAndNonRigidity

/-! ## §3 `[CommRing R]` Formal Power-Series Jet Sheaf Realization (`PowerSeries R`, `0 ℝ`) -/

section FormalPowerSeriesJetSheaf

variable {R : Type*} [CommRing R]

/-- Formal `R[[X]]` infinitesimal jet section `c₁ · X + δ(x) · X²` over any `[CommRing R]`,
where the indeterminate `X` represents the infinitesimal scale `ε = ω⁻¹`. -/
noncomputable def formalJetSection {Idx : Type*} (c₁ : R) (δ : Idx → R) (x : Idx) :
    PowerSeries R :=
  PowerSeries.C c₁ * PowerSeries.X + PowerSeries.C (δ x) * PowerSeries.X ^ 2

/-- Classical `X = 0` shadow of `formalJetSection` vanishes identically (`q_cl(x) = 1`). -/
@[simp]
theorem formalJetSection_constantCoeff {Idx : Type*} (c₁ : R) (δ : Idx → R) (x : Idx) :
    PowerSeries.constantCoeff (formalJetSection c₁ δ x) = 0 := by
  simp [formalJetSection, sq]

/-- Over **any** `[CommRing R]`, the local deformed parameter `1 + formalJetSection c₁ δ x` is
an invertible unit in `PowerSeries R` (`0 [Field]`). -/
theorem one_add_formalJetSection_isUnit {Idx : Type*} (c₁ : R) (δ : Idx → R) (x : Idx) :
    IsUnit (1 + formalJetSection c₁ δ x) := by
  have hcc : IsUnit (PowerSeries.constantCoeff (1 + formalJetSection c₁ δ x)) := by
    simp [formalJetSection_constantCoeff]
  exact PowerSeries.isUnit_iff_constantCoeff.mpr hcc

/-- Leading `X¹` jet coefficient is globally constant (`= c₁`) across all `x : Idx`. -/
@[simp]
theorem formalJetSection_coeff_one {Idx : Type*} (c₁ : R) (δ : Idx → R) (x : Idx) :
    PowerSeries.coeff 1 (formalJetSection c₁ δ x) = c₁ := by
  simp [formalJetSection, PowerSeries.coeff_X_pow]

/-- Second-order `X²` jet coefficient carries the local fluctuation `δ x`. -/
@[simp]
theorem formalJetSection_coeff_two {Idx : Type*} (c₁ : R) (δ : Idx → R) (x : Idx) :
    PowerSeries.coeff 2 (formalJetSection c₁ δ x) = δ x := by
  simp [formalJetSection]

/-- Distinct second-order coefficients `δ x ≠ δ y` separate the formal jet sections in `R[[X]]`. -/
theorem formalJetSection_ne_of_ne {Idx : Type*} (c₁ : R) {δ : Idx → R} {x y : Idx}
    (hne : δ x ≠ δ y) :
    formalJetSection c₁ δ x ≠ formalJetSection c₁ δ y := by
  intro heq
  have h2 := congrArg (PowerSeries.coeff (R := R) 2) heq
  rw [formalJetSection_coeff_two, formalJetSection_coeff_two] at h2
  exact hne h2

end FormalPowerSeriesJetSheaf

/-! ## §4 Universal Limit-Transfer Converse No-Go, `evalOmegaRingHom`, & `ω`-Bounded Birthday Obstruction (`hypr`) -/

section LimitTransferAndBirthdayObstructions

/-- `SurrealLimitTransfer.evalOmega` packaged as a Mathlib ring homomorphism `(ℕ → ℝ) →+* K`. -/
noncomputable def evalOmegaRingHom (K : Type u) [SurrealBase K] [SurrealLimitTransfer K] :
    (ℕ → ℝ) →+* K where
  toFun := SurrealLimitTransfer.evalOmega (K := K)
  map_one' := SurrealLimitTransfer.evalOmega_one
  map_mul' := SurrealLimitTransfer.evalOmega_mul
  map_zero' := SurrealLimitTransfer.evalOmega_zero
  map_add' := SurrealLimitTransfer.evalOmega_add

/-- Rational bracket transfer across `SurrealLimitTransfer`: for any stagewise rational brackets
`lo ≤ hi : ℕ → ℚ`, `evalOmega` preserves `lo ≤ hi`, and vanishing width `hi N - lo N → 0`
implies surreal monad proximity `IsClose (evalOmega hi) (evalOmega lo)`. -/
theorem evalOmega_rat_brackets_le_and_close {K : Type u} [SurrealBase K] [SurrealLimitTransfer K]
    (lo hi : ℕ → ℚ) (hle : ∀ N : ℕ, lo N ≤ hi N)
    (hw : TendstoReal (fun N => ((hi N - lo N : ℚ) : ℝ)) 0) :
    SurrealLimitTransfer.evalOmega (K := K) (fun N => (lo N : ℝ)) ≤
        SurrealLimitTransfer.evalOmega (K := K) (fun N => (hi N : ℝ)) ∧
      IsClose (SurrealLimitTransfer.evalOmega (K := K) (fun N => (hi N : ℝ)))
        (SurrealLimitTransfer.evalOmega (K := K) (fun N => (lo N : ℝ))) := by
  refine ⟨SurrealLimitTransfer.evalOmega_le_of_eventuallyLE _ _
      ⟨0, fun N _ => Rat.cast_le.mpr (hle N)⟩, ?_⟩
  have hclose0 : IsClose
      (SurrealLimitTransfer.evalOmega (K := K) (fun N => ((hi N : ℝ) - (lo N : ℝ))))
      (ofReal (K := K) 0) := by
    have heq : (fun N => ((hi N : ℝ) - (lo N : ℝ))) =
        (fun N => ((hi N - lo N : ℚ) : ℝ)) := by
      ext N; push_cast; rfl
    rw [heq]
    exact SurrealLimitTransfer.evalOmega_isClose_of_tendstoReal _ 0 hw
  rw [SurrealLimitTransfer.evalOmega_sub, map_zero] at hclose0
  unfold IsClose at hclose0 ⊢
  simpa using hclose0

/-- The `{0, 1}` alternating sequence `altSeq n := if n % 2 = 0 then 0 else 1`. -/
def altSeq (n : ℕ) : ℝ :=
  if n % 2 = 0 then 0 else 1

theorem altSeq_idempotent (n : ℕ) : altSeq n * (1 - altSeq n) = 0 := by
  unfold altSeq
  split_ifs <;> ring

/-- `altSeq` fails ε–N convergence to **every** real number `L : ℝ`. -/
theorem not_tendstoReal_altSeq (L : ℝ) : ¬ TendstoReal altSeq L := by
  intro h
  obtain ⟨N, hN⟩ := h (1 / 2) (by norm_num)
  have h0 := hN (2 * N) (by omega)
  have h1 := hN (2 * N + 1) (by omega)
  have heven : altSeq (2 * N) = 0 := by unfold altSeq; simp
  have hodd : altSeq (2 * N + 1) = 1 := by unfold altSeq; rw [if_neg (by omega)]
  rw [heven] at h0
  rw [hodd] at h1
  rw [abs_lt] at h0 h1
  linarith

/-- In **every** `[SurrealBase K] [SurrealLimitTransfer K]`, `evalOmega altSeq` is an idempotent
of the field `K`, hence equals either `0 = ofReal 0` or `1 = ofReal 1`. -/
theorem evalOmega_altSeq_eq_zero_or_one (K : Type u) [SurrealBase K] [SurrealLimitTransfer K] :
    SurrealLimitTransfer.evalOmega (K := K) altSeq = ofReal (K := K) 0 ∨
      SurrealLimitTransfer.evalOmega (K := K) altSeq = ofReal (K := K) 1 := by
  have hprod :
      SurrealLimitTransfer.evalOmega (K := K) altSeq *
        (1 - SurrealLimitTransfer.evalOmega (K := K) altSeq) = 0 := by
    have h1 : (1 : K) - SurrealLimitTransfer.evalOmega (K := K) altSeq =
        SurrealLimitTransfer.evalOmega (K := K) (fun n => 1 - altSeq n) := by
      rw [SurrealLimitTransfer.evalOmega_sub, SurrealLimitTransfer.evalOmega_one]
    rw [h1, ← SurrealLimitTransfer.evalOmega_mul]
    have hz : (fun n => altSeq n * (1 - altSeq n)) = (fun _ => (0 : ℝ)) := by
      ext n; exact altSeq_idempotent n
    rw [hz, SurrealLimitTransfer.evalOmega_zero]
  rcases mul_eq_zero.mp hprod with h0 | h1
  · left; rw [h0, map_zero]
  · right
    have heq : SurrealLimitTransfer.evalOmega (K := K) altSeq = 1 := by linarith
    rw [heq, map_one]

/-- **Universal Converse-Failure No-Go for `SurrealLimitTransfer` (`hypr` §6 `⚠`):**
In **every** `[SurrealBase K] [SurrealLimitTransfer K]` (both `ℝ*` and Conway's `𝐍𝐨`, proved
purely algebraically with zero `Hyperreal` or filter imports!), there exists a sequence `a : ℕ → ℝ`
and a real `L : ℝ` such that `IsClose (evalOmega a) (ofReal L)` AND
`standardPart (evalOmega a) = L`, yet `¬ TendstoReal a L`.
Hence a single ω-evaluation `st (evalOmega a) = L` **never** certifies `TendstoReal a L`. -/
theorem converse_evalOmega_isClose_false (K : Type u) [SurrealBase K] [SurrealLimitTransfer K] :
    ∃ (a : ℕ → ℝ) (L : ℝ),
      IsClose (SurrealLimitTransfer.evalOmega (K := K) a) (ofReal (K := K) L) ∧
        standardPart (SurrealLimitTransfer.evalOmega (K := K) a) = L ∧
        ¬ TendstoReal a L := by
  rcases evalOmega_altSeq_eq_zero_or_one K with h0 | h1
  · refine ⟨altSeq, 0, ?_, ?_, not_tendstoReal_altSeq 0⟩
    · rw [h0]; exact IsClose.refl _
    · rw [h0, standardPart_ofReal]
  · refine ⟨altSeq, 1, ?_, ?_, not_tendstoReal_altSeq 1⟩
    · rw [h1]; exact IsClose.refl _
    · rw [h1, standardPart_ofReal]

/-- **Universal Trans-`ω` Birthday Lower Bound in Every Conway `SurrealField` (`hypr`):**
In **every** `[SurrealField K]`, either `ω` itself or `ω + 1` has birthday strictly exceeding
`Ordinal.omega0`. -/
theorem exists_birthday_gt_omega0 (K : Type u) [S : SurrealField K] :
    ∃ z : K, Ordinal.omega0 < birthday z := by
  have hle : Ordinal.omega0 ≤ birthday (omegaSurreal K) :=
    SurrealField.omega0_le_birthday_omegaSurreal
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact ⟨omegaSurreal K, hlt⟩
  · refine ⟨omegaSurreal K + 1, ?_⟩
    have hne : omegaSurreal K ≠ omegaSurreal K + 1 := by
      intro e
      have h0 : (0 : K) = 1 := by linear_combination e
      exact zero_ne_one h0
    have hsimp := SurrealField.simplicity (omegaSurreal K) (omegaSurreal K + 1) hne (by
      intro y hy
      rw [← heq] at hy
      obtain ⟨n, hn⟩ := SurrealField.isFinite_of_birthday_lt_omega hy
      have hy_le : y ≤ (n : K) := (le_abs_self y).trans hn
      have h1 : y < omegaSurreal K := lt_of_le_of_lt hy_le (omegaSurreal_gt_natCast K n)
      have h2 : y < omegaSurreal K + 1 := by linarith
      exact ⟨⟨fun _ => h2, fun _ => h1⟩,
        ⟨fun h => absurd h h1.not_gt, fun h => absurd h h2.not_gt⟩⟩)
    rwa [← heq] at hsimp

/-- **Universal Obstruction to `ω`-Bounded Birthdays (`hypr`):**
No `SurrealField K` can satisfy `∀ z : K, birthday z ≤ Ordinal.omega0`. -/
theorem not_forall_birthday_le_omega0 (K : Type u) [S : SurrealField K] :
    ¬ (∀ z : K, birthday z ≤ Ordinal.omega0) := by
  intro hbdd
  obtain ⟨z, hz⟩ := exists_birthday_gt_omega0 K
  exact not_lt_of_ge (hbdd z) hz

end LimitTransferAndBirthdayObstructions

end QOU.AppendixSurreals.JetAndHaloRigidity

import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.GCD.Basic

set_option autoImplicit false

/-!
# Neutral-Word, Lepton-Ladder, and Electroweak Premise Bridges (`qou-nt00`, Stage `T2`)

Division-free commutative-ring, strict-ordered-ring, and discrete braid/torus-link reductions for
three Wave-5 Named-Choice sub-epics under Milestone `qou-nt00` (*N-table to zero*) and Epic
`qou-4iop` (*SM closure*):

1. **Section 1 — Sub-Epic `qou-nt02` (`N1–N3`): Grid-Free `6`D Coxeter `H₃(q)` Algebra, `N2`
   Exchange Neutralisation, and `N3` Two-Photon Bound-State Exclusion Through `k = 5`.**
   * Formalises the six-dimensional `3`-strand Hecke algebra `H3Coxeter R` in the Coxeter basis
     `{1, T₀, T₁, T₀ T₁, T₁ T₀, T₀ T₁ T₀}` over any `[CommRing R]` with zero grid or module
     dependencies (`h3_T0_sq`, `h3_T1_sq`, `h3_T1_mul_inv`, `h3_artin_braid`).
   * Discharges constructively inside `H3Coxeter R` both premises of `TwoPhotonExponent`: the
     cubic relation `V³ = 1 + h² V - h² V²` (`h3_vertex_cubic`) and basis uniqueness of `{1, V, V²}`
     over every `[CommRing R]` (`h3_one_V_Vsq_basis_unique`).
   * Proves `n2_photon_neutral_selection_coxeter` over `[CommRing R] [IsDomain R]` (`h ≠ 0`,
     `h² + 2 ≠ 0`): the four lowest linking-neutrality exchange constraints on a `4`-term photon
     pair `Γ(φ) · Γ(ψ) = V³` force `φ₀ = φ₁ = ψ₀ = ψ₁ = 0` and `{φ₀₁, ψ₀₁} = {q h, -q⁻¹ h}`.
   * Extends two-photon bound-state exclusion through `k = 5`
     (`n3_two_photon_bound_state_through_k5`), formalising in Lean the `k = 5` golden-ratio
     obstruction `h⁴ + h² = 1` (previously noted in `TwoPhotonExponent` as computed outside Lean)
     and refuting both `k = 4` and `k = 5` across `2 h² ≤ 1` (covering our local ambient patch
     benchmark `q₀`, while `q(x) > 1` varies locally across spacetime patches).

2. **Section 2 — Sub-Epic `qou-nt03` (`N5, N8`): Neutrino Single-Component Writhe Uniqueness,
   Stage-`T2` Framed Markov & Sweedler Lifts, and `T(2, 2g)` Lepton Orientation Asymmetry.**
   * Proves `n8_neutrino_unique_two_strand_single_component_len_le_two`: across all `2`-strand
     Artin words of length `≤ 2`, `[σ₀]` (writhe `+1`) and `[σ₀⁻¹]` (writhe `-1`) are the unique
     freely reduced single-component (non-pure) closures with non-zero self-writhe.
   * Hoists `NeutrinoUnknotSweedlerLift` out of field/real division into `[CommRing R]` /
     `[IsStrictOrderedRing R]`: proves framed Markov separation
     `T_cl(σ₀) - T_cl(σ₀⁻¹) = [2]_q (q - q⁻¹)` vs writhe-blind Jones equality
     (`n8_framed_unknot_markov_asymmetry_and_jones_collapse`), the Sweedler-to-Habiro factorisation
     `(q² - 1)^k = (1 - q⁻¹)^k (q(q + 1))^k` and strict hierarchy `0 < m_e ħ_q^{k+1} < m_e ħ_q^k <
     m_e (q² - 1)^k < m_e` (`n8_sweedler_vs_habiro_and_weinberg_seesaw_commRing`), and strict
     positive-vs-mirror trace asymmetry across the `T(2, 2g)` charged-lepton ladder
     (`n5_lepton_ladder_positive_vs_mirror_trace_asymmetry`).

3. **Section 3 — Sub-Epic `qou-nt05` (`N12, N13, N15`): Universal Two-Component Torus-Link
   Classification, Closed-Form `2 P_m(h)`, and Grothendieck Linearity vs `N13/N15` Layer Gap.**
   * Proves universally for `2 ≤ p ≤ r` (`n12_two_component_torus_links_genus_le_three_unique`)
     that `T(2, 4)`, `T(2, 6)`, `T(2, 8)` are the unique `2`-component torus links of Seifert genus
     `1 ≤ g ≤ 3`, while the force-table knot `T(3, 5)` has `1` component and genus `4`.
   * Proves the exact Laurent closed forms `[2]_q · (2 P_m(h)) = q^{2m+1} + q^{-(2m+1)}` for
     `m ∈ {1, 2, 3, 4}` (`n12_ew_loop_polynomial_closed_form`).
   * Proves `n15_power_mean_multiplicative_vs_grothendieck_linear` and
     `n13_vs_n15_pre_post_transcription_layer_gap`: every `p`-th power sum is multiplicative on
     `V ⊗ V`, whereas Grothendieck direct-sum linearity uniquely selects the arithmetic mean
     `M₁ = [2]_q / 2` (strictly bracketed between geometric `M₀ = 1` and quadratic `M₂` by
     `(q - q⁻¹)² > 0`), and quantifies the exact cleared `(q - 1)²` layer separation between
     pre-transcription `1 / [2]_q` (`N13`) and post-transcription `1 / 2` (`N15`) normalisations.
-/

namespace QOU.StandardModel.NeutralLeptonAndElectroweakPremiseBridges

-- ============================================================================
-- § 1. Sub-Epic qou-nt02 (N1–N3): Grid-Free 6D Coxeter H₃(q) & k ≤ 5 Exclusion
-- ============================================================================

section SubEpicNt02NeutralWords

/-- Six-dimensional `3`-strand Hecke algebra element in the Coxeter basis
`{1, T₀, T₁, T₀ T₁, T₁ T₀, T₀ T₁ T₀}` with relations `T_i² = h T_i + 1` and
`T₀ T₁ T₀ = T₁ T₀ T₁`. -/
structure H3Coxeter (R : Type*) where
  c1 : R
  c0 : R
  c1g : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

namespace H3Coxeter

def zeroElem {R : Type*} [CommRing R] : H3Coxeter R :=
  ⟨0, 0, 0, 0, 0, 0⟩

def oneElem {R : Type*} [CommRing R] : H3Coxeter R :=
  ⟨1, 0, 0, 0, 0, 0⟩

def t0Elem {R : Type*} [CommRing R] : H3Coxeter R :=
  ⟨0, 1, 0, 0, 0, 0⟩

def t1Elem {R : Type*} [CommRing R] : H3Coxeter R :=
  ⟨0, 0, 1, 0, 0, 0⟩

def t1InvElem {R : Type*} [CommRing R] (h : R) : H3Coxeter R :=
  ⟨-h, 0, 1, 0, 0, 0⟩

def add {R : Type*} [CommRing R] (A B : H3Coxeter R) : H3Coxeter R :=
  ⟨A.c1 + B.c1, A.c0 + B.c0, A.c1g + B.c1g, A.c01 + B.c01, A.c10 + B.c10, A.c010 + B.c010⟩

def smul {R : Type*} [CommRing R] (r : R) (A : H3Coxeter R) : H3Coxeter R :=
  ⟨r * A.c1, r * A.c0, r * A.c1g, r * A.c01, r * A.c10, r * A.c010⟩

/-- Left multiplication by `T₀` (`T₀² = h T₀ + 1`, `T₀ (T₁ T₀) = T₀ T₁ T₀`). -/
def mulT0 {R : Type*} [CommRing R] (h : R) (X : H3Coxeter R) : H3Coxeter R :=
  ⟨X.c0, X.c1 + h * X.c0, X.c01, X.c1g + h * X.c01, X.c010, X.c10 + h * X.c010⟩

/-- Left multiplication by `T₁` (`T₁² = h T₁ + 1`, `T₁ (T₀ T₁) = T₁ T₀ T₁ = T₀ T₁ T₀`). -/
def mulT1 {R : Type*} [CommRing R] (h : R) (X : H3Coxeter R) : H3Coxeter R :=
  ⟨X.c1g, X.c10, X.c1 + h * X.c1g, X.c010, X.c0 + h * X.c10, X.c01 + h * X.c010⟩

/-- Bilinear product on `H3Coxeter R`. -/
def mul {R : Type*} [CommRing R] (h : R) (A B : H3Coxeter R) : H3Coxeter R :=
  let b0 := mulT0 h B
  let b1 := mulT1 h B
  let b01 := mulT0 h b1
  let b10 := mulT1 h b0
  let b010 := mulT0 h b10
  add (smul A.c1 B)
    (add (smul A.c0 b0)
      (add (smul A.c1g b1)
        (add (smul A.c01 b01)
          (add (smul A.c10 b10)
            (smul A.c010 b010)))))

end H3Coxeter

/-- Chiral photon vertex `V = T₀ T₁⁻¹ = T₀ (T₁ - h · 1)` in `H3Coxeter R`. -/
def vertexV {R : Type*} [CommRing R] (h : R) : H3Coxeter R :=
  H3Coxeter.mul h H3Coxeter.t0Elem (H3Coxeter.t1InvElem h)

/-- `R`-linear combination `α · 1 + β · V + γ · V²` in `H3Coxeter R`. -/
def linCombV {R : Type*} [CommRing R] (h α β γ : R) : H3Coxeter R :=
  let v1 := vertexV h
  let v2 := H3Coxeter.mul h v1 v1
  H3Coxeter.add (H3Coxeter.smul α H3Coxeter.oneElem)
    (H3Coxeter.add (H3Coxeter.smul β v1) (H3Coxeter.smul γ v2))

/-- Four-term photon candidate `Γ(c₀, c₁, c₀₁) = 1 + c₀ T₀ + c₁ T₁ + c₀₁ V` in `H3Coxeter R`. -/
def photon4Term {R : Type*} [CommRing R] (h c0 c1 c01 : R) : H3Coxeter R :=
  ⟨1, c0 - h * c01, c1, c01, 0, 0⟩

/-- Iterated right powers `V^k` in `H3Coxeter R`. -/
def powV {R : Type*} [CommRing R] (h : R) : ℕ → H3Coxeter R
  | 0 => H3Coxeter.oneElem
  | k + 1 => H3Coxeter.mul h (powV h k) (vertexV h)

/-- Product `(1 + x V)(1 + y V)` of two term-wise neutral photons in `H3Coxeter R`. -/
def twoPhotonProd {R : Type*} [CommRing R] (h x y : R) : H3Coxeter R :=
  H3Coxeter.mul h (linCombV h 1 x 0) (linCombV h 1 y 0)

theorem h3_hecke_quadratic_and_artin {R : Type*} [CommRing R] (h : R) :
    H3Coxeter.mul h H3Coxeter.t0Elem H3Coxeter.t0Elem =
      H3Coxeter.add (H3Coxeter.smul h H3Coxeter.t0Elem) H3Coxeter.oneElem ∧
    H3Coxeter.mul h H3Coxeter.t1Elem H3Coxeter.t1Elem =
      H3Coxeter.add (H3Coxeter.smul h H3Coxeter.t1Elem) H3Coxeter.oneElem ∧
    H3Coxeter.mul h H3Coxeter.t1Elem (H3Coxeter.t1InvElem h) = H3Coxeter.oneElem ∧
    H3Coxeter.mul h (H3Coxeter.mul h H3Coxeter.t0Elem H3Coxeter.t1Elem) H3Coxeter.t0Elem =
      H3Coxeter.mul h (H3Coxeter.mul h H3Coxeter.t1Elem H3Coxeter.t0Elem) H3Coxeter.t1Elem := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    · simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add, H3Coxeter.smul,
        H3Coxeter.t0Elem, H3Coxeter.t1Elem, H3Coxeter.t1InvElem, H3Coxeter.oneElem,
        H3Coxeter.mk.injEq]
      exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem vertexV_eq {R : Type*} [CommRing R] (h : R) :
    vertexV h = ⟨0, -h, 0, 1, 0, 0⟩ := by
  simp only [vertexV, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.t0Elem, H3Coxeter.t1InvElem, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_one_raw {R : Type*} [CommRing R] (h : R) :
    powV h 1 = ⟨0, -h, 0, 1, 0, 0⟩ := by
  change H3Coxeter.mul h H3Coxeter.oneElem (vertexV h) = _
  rw [vertexV_eq]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.oneElem, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_two_raw {R : Type*} [CommRing R] (h : R) :
    powV h 2 = ⟨h ^ 2, h ^ 3, -h, -(h ^ 2), 1, 0⟩ := by
  change H3Coxeter.mul h (powV h 1) (vertexV h) = _
  rw [powV_one_raw, vertexV_eq]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_three_raw {R : Type*} [CommRing R] (h : R) :
    powV h 3 = ⟨1 - h ^ 4, -(h ^ 5) - h ^ 3, h ^ 3, h ^ 4 + h ^ 2, -(h ^ 2), 0⟩ := by
  change H3Coxeter.mul h (powV h 2) (vertexV h) = _
  rw [powV_two_raw, vertexV_eq]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_four_raw {R : Type*} [CommRing R] (h : R) :
    powV h 4 = ⟨h ^ 6 + h ^ 4 - h ^ 2, h ^ 7 + 2 * h ^ 5 - h, -(h ^ 5) - h ^ 3,
      -(h ^ 6) - 2 * h ^ 4 + 1, h ^ 4 + h ^ 2, 0⟩ := by
  change H3Coxeter.mul h (powV h 3) (vertexV h) = _
  rw [powV_three_raw, vertexV_eq]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_five_raw {R : Type*} [CommRing R] (h : R) :
    powV h 5 = ⟨-(h ^ 8) - 2 * h ^ 6 + h ^ 4 + 2 * h ^ 2,
      -(h ^ 9) - 3 * h ^ 7 - h ^ 5 + 2 * h ^ 3, h ^ 7 + 2 * h ^ 5 - h,
      h ^ 8 + 3 * h ^ 6 + h ^ 4 - 2 * h ^ 2, -(h ^ 6) - 2 * h ^ 4 + 1, 0⟩ := by
  change H3Coxeter.mul h (powV h 4) (vertexV h) = _
  rw [powV_four_raw, vertexV_eq]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

@[ext]
theorem H3Coxeter.ext {R : Type*} {A B : H3Coxeter R}
    (h1 : A.c1 = B.c1) (h0 : A.c0 = B.c0) (h1g : A.c1g = B.c1g)
    (h01 : A.c01 = B.c01) (h10 : A.c10 = B.c10) (h010 : A.c010 = B.c010) : A = B := by
  cases A; cases B; simp_all

theorem linCombV_raw {R : Type*} [CommRing R] (h α β γ : R) :
    linCombV h α β γ =
      ⟨α + h ^ 2 * γ, -(h * β) + h ^ 3 * γ, -(h * γ), β - h ^ 2 * γ, γ, 0⟩ := by
  dsimp only [linCombV]
  have hv2 : H3Coxeter.mul h (vertexV h) (vertexV h) = ⟨h ^ 2, h ^ 3, -h, -(h ^ 2), 1, 0⟩ := by
    have h2 := powV_two_raw h
    change H3Coxeter.mul h (powV h 1) (vertexV h) = _ at h2
    rw [powV_one_raw, ← vertexV_eq] at h2
    exact h2
  rw [hv2, vertexV_eq]
  ext <;> dsimp [H3Coxeter.add, H3Coxeter.smul, H3Coxeter.oneElem] <;> ring

/-- **Concrete `H₃(q)` Cubic Discharge (`qou-nt02`, `N1–N3`).**
In `H3Coxeter R`, `V = T₀ T₁⁻¹` satisfies `V³ = 1 + h² V - h² V²` unconditionally over every
commutative ring `R`. -/
theorem h3_vertex_cubic {R : Type*} [CommRing R] (h : R) :
    powV h 3 = linCombV h 1 (h ^ 2) (-(h ^ 2)) := by
  rw [powV_three_raw, linCombV_raw]
  ext <;> dsimp <;> ring

/-- **Concrete `H₃(q)` Basis Uniqueness of `{1, V, V²}` (`qou-nt02`, `N3`).**
Because `{1, V, V²}` is unitriangular in the `(1, T₀ T₁, T₁ T₀)` Coxeter coordinates, linear
combinations `α · 1 + β · V + γ · V²` have unique coefficients over *every* `[CommRing R]` without
any abstract linear-independence hypothesis. -/
theorem h3_one_V_Vsq_basis_unique {R : Type*} [CommRing R] (h α β γ α' β' γ' : R) :
    linCombV h α β γ = linCombV h α' β' γ' ↔ (α = α' ∧ β = β' ∧ γ = γ') := by
  rw [linCombV_raw, linCombV_raw]
  constructor
  · intro heq
    have h1 := congrArg H3Coxeter.c1 heq
    have h01 := congrArg H3Coxeter.c01 heq
    have h10 := congrArg H3Coxeter.c10 heq
    dsimp only at h1 h01 h10
    exact ⟨by linear_combination h1 - h ^ 2 * h10, by linear_combination h01 + h ^ 2 * h10, h10⟩
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

theorem twoPhotonProd_eq_linCombV {R : Type*} [CommRing R] (h x y : R) :
    twoPhotonProd h x y = linCombV h 1 (x + y) (x * y) := by
  unfold twoPhotonProd
  rw [linCombV_raw h 1 x 0, linCombV_raw h 1 y 0, linCombV_raw h 1 (x + y) (x * y)]
  simp only [H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1, H3Coxeter.add,
    H3Coxeter.smul, H3Coxeter.mk.injEq]
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

theorem powV_four_eq_linCombV {R : Type*} [CommRing R] (h : R) :
    powV h 4 = linCombV h (-(h ^ 2)) (1 - h ^ 4) (h ^ 2 + h ^ 4) := by
  rw [powV_four_raw, linCombV_raw]
  ext <;> dsimp <;> ring

theorem powV_five_eq_linCombV {R : Type*} [CommRing R] (h : R) :
    powV h 5 = linCombV h (h ^ 2 + h ^ 4) (h ^ 6 + h ^ 4 - h ^ 2) (1 - 2 * h ^ 4 - h ^ 6) := by
  rw [powV_five_raw, linCombV_raw]
  ext <;> dsimp <;> ring

/-- **Grid-Free `N2` Four-Constraint Exchange Neutralisation (`qou-nt02`).**
Over any integral domain `R` with `h ≠ 0` and `h² + 2 ≠ 0` (automatic in every strict ordered ring
for `h ≠ 0`), vanishing of the four lowest non-neutral braid-product coefficients on
`Γ(φ₀, φ₁, φ₀₁) · Γ(ψ₀, ψ₁, ψ₀₁) = V³` forces `φ₀ = φ₁ = ψ₀ = ψ₁ = 0` and
`φ₀₁ + ψ₀₁ = h²`, `φ₀₁ ψ₀₁ = -h²`. -/
theorem n2_photon_neutral_selection_coxeter {R : Type*} [CommRing R] [IsDomain R]
    {h φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R}
    (hh : h ≠ 0) (hh2 : h ^ 2 + 2 ≠ 0)
    (hN1 : φ₀ + ψ₀ + φ₀₁ * ψ₁ = 0)
    (hN2 : φ₁ + ψ₁ = 0)
    (hN3 : φ₀ * ψ₀₁ = 0)
    (hN4 : φ₁ * ψ₀₁ = 0)
    (hfac : H3Coxeter.mul h (photon4Term h φ₀ φ₁ φ₀₁) (photon4Term h ψ₀ ψ₁ ψ₀₁) = powV h 3) :
    φ₀ = 0 ∧ φ₁ = 0 ∧ ψ₀ = 0 ∧ ψ₁ = 0 ∧ φ₀₁ + ψ₀₁ = h ^ 2 ∧ φ₀₁ * ψ₀₁ = -(h ^ 2) := by
  rw [powV_three_raw] at hfac
  have ec0 : h ^ 4 + h ^ 2 * φ₀₁ * ψ₀₁ - h * φ₀ * ψ₀₁ - h * φ₀₁ * ψ₀ + φ₀ * ψ₀ + φ₁ * ψ₁ = 0 := by
    have e := congrArg H3Coxeter.c1 hfac
    dsimp [photon4Term, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1,
      H3Coxeter.add, H3Coxeter.smul] at e
    linear_combination e
  have ec1 : h ^ 5 + h ^ 3 * φ₀₁ * ψ₀₁ + h ^ 3 - h ^ 2 * φ₀ * ψ₀₁ - h ^ 2 * φ₀₁ * ψ₀ +
      h * φ₀ * ψ₀ - h * φ₀₁ - h * ψ₀₁ + φ₀ + φ₀₁ * ψ₁ + ψ₀ = 0 := by
    have e := congrArg H3Coxeter.c0 hfac
    dsimp [photon4Term, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1,
      H3Coxeter.add, H3Coxeter.smul] at e
    linear_combination e
  have ec2 : -h ^ 3 - h * φ₀₁ * ψ₀₁ + h * φ₁ * ψ₁ + φ₀ * ψ₀₁ + φ₁ + ψ₁ = 0 := by
    have e := congrArg H3Coxeter.c1g hfac
    dsimp [photon4Term, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1,
      H3Coxeter.add, H3Coxeter.smul] at e
    linear_combination e
  have ec3 : -h ^ 4 - h ^ 2 * φ₀₁ * ψ₀₁ - h ^ 2 + h * φ₀ * ψ₀₁ + φ₀ * ψ₁ + φ₀₁ + ψ₀₁ = 0 := by
    have e := congrArg H3Coxeter.c01 hfac
    dsimp [photon4Term, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1,
      H3Coxeter.add, H3Coxeter.smul] at e
    linear_combination e
  have ec4 : h ^ 2 - h * φ₁ * ψ₀₁ + φ₀₁ * ψ₀₁ + φ₁ * ψ₀ = 0 := by
    have e := congrArg H3Coxeter.c10 hfac
    dsimp [photon4Term, H3Coxeter.mul, H3Coxeter.mulT0, H3Coxeter.mulT1,
      H3Coxeter.add, H3Coxeter.smul] at e
    linear_combination e
  have hsp_mul : h * (φ₀₁ * ψ₀₁ + φ₀₁ + ψ₀₁) = 0 := by
    linear_combination -(ec1 - h * ec0 - hN1 + ec2 - hN2 - hN3)
  have hsp : φ₀₁ * ψ₀₁ + φ₀₁ + ψ₀₁ = 0 := (mul_eq_zero.mp hsp_mul).resolve_left hh
  have hq01_ne : ψ₀₁ ≠ 0 := by
    intro hq0
    have hp01_0 : φ₀₁ = 0 := by
      rw [hq0] at hsp
      linear_combination hsp
    have hbad : h ^ 2 * (h ^ 2 + 2) = 0 := by
      have ec3' := ec3
      have ec4' := ec4
      have hn1' := hN1
      rw [hp01_0, hq0] at ec3' ec4'
      rw [hp01_0] at hn1'
      linear_combination -ec3' + ec4' - φ₁ * hn1' + φ₀ * hN2
    rcases mul_eq_zero.mp hbad with hhsq | hhsq2
    · exact hh (eq_zero_of_pow_eq_zero hhsq)
    · exact hh2 hhsq2
  have hp0 : φ₀ = 0 := (mul_eq_zero.mp hN3).resolve_right hq01_ne
  have hp1 : φ₁ = 0 := (mul_eq_zero.mp hN4).resolve_right hq01_ne
  have hq1 : ψ₁ = 0 := by rw [hp1, zero_add] at hN2; exact hN2
  have hq0 : ψ₀ = 0 := by rw [hp0, hq1, mul_zero, zero_add, add_zero] at hN1; exact hN1
  have hprod_eq : φ₀₁ * ψ₀₁ = -(h ^ 2) := by
    rw [hp1, hq0] at ec4
    linear_combination ec4
  have hsum_eq : φ₀₁ + ψ₀₁ = h ^ 2 := by
    linear_combination hsp - hprod_eq
  exact ⟨hp0, hp1, hq0, hq1, hsum_eq, hprod_eq⟩

/-- **Concrete `N3` Two-Photon Bound-State Classification Through `k = 5` (`qou-nt02`).**
In `H3Coxeter R`, `(1 + x V)(1 + y V) = V^k` fails unconditionally for `k = 1, 2` (when `1 ≠ 0`),
succeeds at `k = 3` (Borromean `V³`) iff `x + y = h² ∧ x y = -h²`, forces `h² = -1` at `k = 4`,
and forces the golden-ratio skein equation `h⁴ + h² = 1` at `k = 5`; hence over any strict ordered
ring with `2 h² ≤ 1`, `k = 3` is the unique solution among `1 ≤ k ≤ 5`. -/
theorem n3_two_photon_bound_state_through_k5
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h x y : R) (hh_small : 2 * h ^ 2 ≤ 1) :
    twoPhotonProd h x y ≠ powV h 1 ∧
      twoPhotonProd h x y ≠ powV h 2 ∧
      (twoPhotonProd h x y = powV h 3 ↔ (x + y = h ^ 2 ∧ x * y = -(h ^ 2))) ∧
      twoPhotonProd h x y ≠ powV h 4 ∧
      twoPhotonProd h x y ≠ powV h 5 := by
  have hp1 : powV h 1 = linCombV h 0 1 0 := by
    rw [powV_one_raw, linCombV_raw]
    ext <;> dsimp <;> ring
  have hp2 : powV h 2 = linCombV h 0 0 1 := by
    rw [powV_two_raw, linCombV_raw]
    ext <;> dsimp <;> ring
  have hh_nonneg : 0 ≤ h ^ 2 := by simpa [sq] using mul_self_nonneg h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hk1
    rw [twoPhotonProd_eq_linCombV, hp1, h3_one_V_Vsq_basis_unique] at hk1
    exact one_ne_zero hk1.1
  · intro hk2
    rw [twoPhotonProd_eq_linCombV, hp2, h3_one_V_Vsq_basis_unique] at hk2
    exact one_ne_zero hk2.1
  · rw [twoPhotonProd_eq_linCombV, h3_vertex_cubic, h3_one_V_Vsq_basis_unique]
    exact ⟨fun ⟨_, h1, h2⟩ => ⟨h1, h2⟩, fun ⟨h1, h2⟩ => ⟨rfl, h1, h2⟩⟩
  · intro hk4
    rw [twoPhotonProd_eq_linCombV, powV_four_eq_linCombV, h3_one_V_Vsq_basis_unique] at hk4
    linarith [hk4.1]
  · intro hk5
    rw [twoPhotonProd_eq_linCombV, powV_five_eq_linCombV, h3_one_V_Vsq_basis_unique] at hk5
    have hgold : h ^ 2 + h ^ 4 = 1 := hk5.1.symm
    have h4 : 4 * (h ^ 2) ^ 2 ≤ 1 := by nlinarith
    have hpow4 : (h ^ 2) ^ 2 = h ^ 4 := by ring
    linarith

end SubEpicNt02NeutralWords

-- ============================================================================
-- § 2. Sub-Epic qou-nt03 (N5, N8): Neutrino Framed Unknot & T(2, 2g) Asymmetry
-- ============================================================================

section SubEpicNt03LeptonAndNeutrino

/-- Two-strand Artin word over `{σ₀ := true, σ₀⁻¹ := false}`. -/
def isFreelyReduced2 : List Bool → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => (a == b) && isFreelyReduced2 (b :: rest)

def writhe2 : List Bool → ℤ
  | [] => 0
  | true :: rest => 1 + writhe2 rest
  | false :: rest => -1 + writhe2 rest

/-- A `2`-strand word closes to a single component (non-pure braid, outside `N26`) iff its length
is odd, is freely reduced, and carries non-zero self-writhe. -/
def isSingleComponentFramed2 (w : List Bool) : Bool :=
  isFreelyReduced2 w && (w.length % 2 == 1) && (writhe2 w != 0)

/-- **Root/Rung `N8` Neutrino Two-Strand Uniqueness Below Length `3` (`qou-nt03`).**
Among all `2`-strand Artin words `w` of length `≤ 2`, `[true]` (`σ₀`, writhe `+1`) and `[false]`
(`σ₀⁻¹`, writhe `-1`) are the unique freely reduced single-component closures with non-zero
self-writhe (`intro-named-choices.md` row `N5`/`N8`). -/
theorem n8_neutrino_unique_two_strand_single_component_len_le_two (w : List Bool)
    (hlen : w.length ≤ 2) :
    isSingleComponentFramed2 w = true ↔ (w = [true] ∨ w = [false]) := by
  cases w with
  | nil => decide
  | cons a rest =>
      cases rest with
      | nil => cases a <;> decide
      | cons b tail =>
          cases tail with
          | nil => cases a <;> cases b <;> decide
          | cons _ _ =>
              simp only [List.length_cons] at hlen
              omega

/-- **Stage-`T2` Ring Hoist of Framed Markov vs Jones Unknot Stabilization (`qou-nt03`, `N8`).**
Over any `[CommRing R]` with `q * qi = 1` and cleared `2`-strand Convention-D trace values
`T_cl(σ₀) = q²`, `T_cl(σ₀⁻¹) = qi²` (`T_cl = [2]_q · τ₂`, `[2]_q = q + qi`), the framed difference
equals `[2]_q (q - qi)` and `q⁴ · T_cl(σ₀⁻¹) = T_cl(σ₀)`, whereas Jones writhe-normalised readout
collapses both mirror framings identically to `1`. -/
theorem n8_framed_unknot_markov_asymmetry_and_jones_collapse {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) :
    let d := q + qi
    let tcl_pos := q ^ 2
    let tcl_neg := qi ^ 2
    tcl_pos - tcl_neg = d * (q - qi) ∧
      q ^ 4 * tcl_neg = tcl_pos ∧
      qi ^ 2 * tcl_pos = 1 ∧
      q ^ 2 * tcl_neg = 1 := by
  dsimp only
  refine ⟨by ring, ?_, ?_, ?_⟩
  · linear_combination (q ^ 3 * qi + q ^ 2) * hq
  · linear_combination (q * qi + 1) * hq
  · linear_combination (q * qi + 1) * hq

theorem one_lt_pow_of_one_lt_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 1 < x) {k : ℕ} (hk : 1 ≤ k) :
    1 < x ^ k := by
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, k = m + 1 := ⟨k - 1, by omega⟩
  clear hk
  induction m with
  | zero => simpa using hx
  | succ j ih =>
      rw [pow_succ]
      have hx_pos : 0 < x := by linarith
      have h1 : 1 * 1 < x ^ (j + 1) * x :=
        mul_lt_mul ih (le_of_lt hx) zero_lt_one (by linarith)
      simpa using h1

theorem pow_lt_one_of_pos_lt_one_ring
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (h0 : 0 < x) (h1 : x < 1) {k : ℕ} (hk : 1 ≤ k) :
    x ^ k < 1 := by
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, k = m + 1 := ⟨k - 1, by omega⟩
  clear hk
  induction m with
  | zero => simpa using h1
  | succ j ih =>
      rw [pow_succ]
      have hpow_pos : 0 < x ^ (j + 1) := pow_pos h0 (j + 1)
      have hlt : x ^ (j + 1) * x < 1 * 1 :=
        mul_lt_mul ih (le_of_lt h1) h0 zero_le_one
      simpa using hlt

/-- **Stage-`T2` Ring Hoist of Sweedler vs Habiro Unknot Lifts & Weinberg See-Saw (`qou-nt03`).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, `q² < 2`,
`0 < me`, and `1 ≤ k`:
1. `(q² - 1)^k = (1 - qi)^k · (q(q + 1))^k`;
2. `0 < me (1 - qi)^{k+1} < me (1 - qi)^k < me (q² - 1)^k < me`;
3. With cleared inverse-crossing ratio `α_v · v_weak = m_p`, the dimension-`5` Weinberg see-saw
   relation `(α_v³ m_e) · M_R = v_weak²` clears identically to `(m_e m_p³) · M_R = v_weak⁵` when
   multiplied by `v_weak³`. -/
theorem n8_sweedler_vs_habiro_and_weinberg_seesaw_commRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi me α_v mp v_weak m_R : R} (hq : q * qi = 1) (hq1 : 1 < q) (hq2 : q ^ 2 < 2)
    (hme : 0 < me) {k : ℕ} (hk : 1 ≤ k) (hα : α_v * v_weak = mp) :
    (q ^ 2 - 1) ^ k = (1 - qi) ^ k * (q * (q + 1)) ^ k ∧
      0 < me * (1 - qi) ^ (k + 1) ∧
      me * (1 - qi) ^ (k + 1) < me * (1 - qi) ^ k ∧
      me * (1 - qi) ^ k < me * (q ^ 2 - 1) ^ k ∧
      me * (q ^ 2 - 1) ^ k < me ∧
      v_weak ^ 3 * ((α_v ^ 3 * me) * m_R) = (me * mp ^ 3) * m_R := by
  have hstep : q ^ 2 - 1 = (1 - qi) * (q * (q + 1)) := by
    linear_combination (q + 1) * hq
  have hfac : (q ^ 2 - 1) ^ k = (1 - qi) ^ k * (q * (q + 1)) ^ k := by
    rw [hstep, mul_pow]
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith
  have h1qi_eq : 1 - qi = qi * (q - 1) := by linear_combination -hq
  have hhab_pos : 0 < 1 - qi := by
    rw [h1qi_eq]
    exact mul_pos hqi_pos (sub_pos.mpr hq1)
  have hqq1 : 1 < q * (q + 1) := by nlinarith
  have hsw_lt1 : q ^ 2 - 1 < 1 := by linarith
  have hhab_lt_sw : 1 - qi < q ^ 2 - 1 := by
    rw [hstep]
    nlinarith
  have hhab_lt1 : 1 - qi < 1 := lt_trans hhab_lt_sw hsw_lt1
  have hsw_pos : 0 < q ^ 2 - 1 := lt_trans hhab_pos hhab_lt_sw
  have hpow_hab_pos : 0 < (1 - qi) ^ k := pow_pos hhab_pos k
  have hpow_hab_succ_pos : 0 < (1 - qi) ^ (k + 1) := pow_pos hhab_pos (k + 1)
  have hqq_pow_gt1 : 1 < (q * (q + 1)) ^ k := one_lt_pow_of_one_lt_ring hqq1 hk
  have hsw_pow_lt1 : (q ^ 2 - 1) ^ k < 1 := pow_lt_one_of_pos_lt_one_ring hsw_pos hsw_lt1 hk
  refine ⟨hfac, mul_pos hme hpow_hab_succ_pos, ?_, ?_, ?_, ?_⟩
  · have hlt : (1 - qi) ^ (k + 1) < (1 - qi) ^ k := by
      rw [pow_succ]
      simpa using mul_lt_mul_of_pos_left hhab_lt1 hpow_hab_pos
    exact mul_lt_mul_of_pos_left hlt hme
  · rw [hfac]
    have hlt : (1 - qi) ^ k * 1 < (1 - qi) ^ k * (q * (q + 1)) ^ k :=
      mul_lt_mul_of_pos_left hqq_pow_gt1 hpow_hab_pos
    rw [mul_one] at hlt
    exact mul_lt_mul_of_pos_left hlt hme
  · have hlt : me * (q ^ 2 - 1) ^ k < me * 1 := mul_lt_mul_of_pos_left hsw_pow_lt1 hme
    simpa using hlt
  · have hα3 : (α_v * v_weak) ^ 3 = mp ^ 3 := by rw [hα]
    linear_combination (me * m_R) * hα3

theorem pow_gt_inv_pow_of_gt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {m : ℕ} (hm : 1 ≤ m) :
    qi ^ m < q ^ m := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith
  have hqi_lt_q : qi < q := by
    have hdiff : q - qi = qi * (q + 1) * (q - 1) := by linear_combination -q * hq
    have hpos : 0 < qi * (q + 1) * (q - 1) :=
      mul_pos (mul_pos hqi_pos (by linarith)) (sub_pos.mpr hq1)
    linarith
  obtain ⟨j, rfl⟩ : ∃ j : ℕ, m = j + 1 := ⟨m - 1, by omega⟩
  clear hm
  induction j with
  | zero => simpa using hqi_lt_q
  | succ l ih =>
      rw [pow_succ qi (l + 1), pow_succ q (l + 1)]
      have h1 : qi ^ (l + 1) * qi < q ^ (l + 1) * qi := mul_lt_mul_of_pos_right ih hqi_pos
      have h2 : q ^ (l + 1) * qi < q ^ (l + 1) * q :=
        mul_lt_mul_of_pos_left hqi_lt_q (pow_pos hq_pos (l + 1))
      exact lt_trans h1 h2

/-- **Rung `N5` Positive-vs-Mirror `T(2, 2g)` Lepton Trace Asymmetry (`qou-nt03`).**
For every generation `g ≥ 1`, the twice-cleared `2`-strand Convention-D trace
`T₂⁺(g) = q^{2g+2} + q^{2g} + q^{2g-2} + qi^{2g}` and its mirror `T₂⁻(g)` satisfy the exact
cancellation `T₂⁺(g) - T₂⁻(g) = (q^{2g+2} - qi^{2g+2}) + (q^{2g-2} - qi^{2g-2}) > 0` for all
`1 < q`. -/
theorem n5_lepton_ladder_positive_vs_mirror_trace_asymmetry
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) {g : ℕ} (hg : 1 ≤ g) :
    let t_pos := q ^ (2 * g + 2) + q ^ (2 * g) + q ^ (2 * g - 2) + qi ^ (2 * g)
    let t_neg := qi ^ (2 * g + 2) + qi ^ (2 * g) + qi ^ (2 * g - 2) + q ^ (2 * g)
    t_pos - t_neg =
        (q ^ (2 * g + 2) - qi ^ (2 * g + 2)) + (q ^ (2 * g - 2) - qi ^ (2 * g - 2)) ∧
      0 < t_pos - t_neg := by
  dsimp only
  refine ⟨by ring, ?_⟩
  have h1 : qi ^ (2 * g + 2) < q ^ (2 * g + 2) :=
    pow_gt_inv_pow_of_gt_one hq hq1 (by omega)
  rcases Nat.eq_zero_or_pos (2 * g - 2) with h0 | hpos
  · rw [h0]
    simp only [pow_zero]
    linarith
  · have h2 : qi ^ (2 * g - 2) < q ^ (2 * g - 2) :=
      pow_gt_inv_pow_of_gt_one hq hq1 hpos
    linarith

end SubEpicNt03LeptonAndNeutrino

-- ============================================================================
-- § 3. Sub-Epic qou-nt05 (N12, N13, N15): Torus Carriers & N13/N15 Layer Call
-- ============================================================================

section SubEpicNt05ElectroweakAndStates

/-- Number of link components `gcd(p, r)` of a torus link `T(p, r)`. -/
def torusComponents (p r : ℕ) : ℕ :=
  Nat.gcd p r

/-- Twice the Seifert genus `2 g(T(p, r)) = (p - 1)(r - 1) + 1 - gcd(p, r)`. -/
def twiceTorusSeifertGenus (p r : ℕ) : ℕ :=
  (p - 1) * (r - 1) + 1 - Nat.gcd p r

/-- **Universal Two-Component Torus-Link Classification Below Genus `4` (`qou-nt05`, `N12`).**
Among all torus links `T(p, r)` with `2 ≤ p ≤ r`, those having `2` components (`N26` applied to the
rank-`2` weak doublet `V`) and Seifert genus `1 ≤ g ≤ 3` (`2 ≤ 2 g ≤ 6`, strictly below Bring's
genus `4`) are *uniquely* `T(2, 4)`, `T(2, 6)`, and `T(2, 8)`; meanwhile the force-table knot
`T(3, 5)` has `1` component and genus `4` (`2 g = 8`). -/
theorem n12_two_component_torus_links_genus_le_three_unique {p r : ℕ}
    (hp : 2 ≤ p) (hpr : p ≤ r) :
    (torusComponents p r = 2 ∧ 2 ≤ twiceTorusSeifertGenus p r ∧ twiceTorusSeifertGenus p r ≤ 6) ↔
      (p = 2 ∧ (r = 4 ∨ r = 6 ∨ r = 8)) := by
  constructor
  · rintro ⟨hgcd, hlo, hhi⟩
    dsimp [torusComponents] at hgcd
    dsimp [twiceTorusSeifertGenus] at hlo hhi
    rw [hgcd] at hlo hhi
    have hp_lt4 : p < 4 := by
      by_contra hge4
      push_neg at hge4
      have hr4 : 4 ≤ r := le_trans hge4 hpr
      have hmul : 3 * 3 ≤ (p - 1) * (r - 1) := Nat.mul_le_mul (by omega) (by omega)
      omega
    have hp2 : p = 2 := by
      have hp23 : p = 2 ∨ p = 3 := by omega
      rcases hp23 with h2 | rfl
      · exact h2
      · exfalso
        have hdvd : Nat.gcd 3 r ∣ 3 := Nat.gcd_dvd_left 3 r
        rw [hgcd] at hdvd
        omega
    subst hp2
    have hr_bounds : 4 ≤ r ∧ r ≤ 8 := by omega
    obtain ⟨hr4, hr8⟩ := hr_bounds
    interval_cases r
    · exact ⟨rfl, Or.inl rfl⟩
    · exfalso; revert hgcd; decide
    · exact ⟨rfl, Or.inr (Or.inl rfl)⟩
    · exfalso; revert hgcd; decide
    · exact ⟨rfl, Or.inr (Or.inr rfl)⟩
  · rintro ⟨rfl, rfl | rfl | rfl⟩ <;> decide

theorem n12_force_table_t35_one_component_genus_four :
    torusComponents 3 5 = 1 ∧ twiceTorusSeifertGenus 3 5 = 8 := by
  decide

/-- **Closed-Form Laurent Identity for Electroweak Loop Polynomials `2 P_m(h)` (`qou-nt05`, `N12`).**
Over any `[CommRing R]` with `q * qi = 1`, `d = q + qi`, and `h = q - qi`, `[2]_q · (2 P_m(h)) =
q^{2m+1} + qi^{2m+1}` for the carrier rungs `m ∈ {1, 2, 3, 4}`. -/
theorem n12_ew_loop_polynomial_closed_form {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) :
    let d := q + qi
    let h := q - qi
    d * (1 + h ^ 2) = q ^ 3 + qi ^ 3 ∧
      d * (1 + 3 * h ^ 2 + h ^ 4) = q ^ 5 + qi ^ 5 ∧
      d * (1 + 6 * h ^ 2 + 5 * h ^ 4 + h ^ 6) = q ^ 7 + qi ^ 7 ∧
      d * (1 + 10 * h ^ 2 + 15 * h ^ 4 + 7 * h ^ 6 + h ^ 8) = q ^ 9 + qi ^ 9 := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-q - qi) * hq
  · linear_combination (-3 * q ^ 3 + 2 * q ^ 2 * qi + 2 * q * qi ^ 2 - q - 3 * qi ^ 3 - qi) * hq
  · linear_combination
      (-5 * q ^ 5 + 9 * q ^ 4 * qi - 5 * q ^ 3 * qi ^ 2 - 6 * q ^ 3 - 5 * q ^ 2 * qi ^ 3 +
        5 * q ^ 2 * qi + 9 * q * qi ^ 4 + 5 * q * qi ^ 2 - q - 5 * qi ^ 5 - 6 * qi ^ 3 - qi) * hq
  · linear_combination
      (-7 * q ^ 7 + 20 * q ^ 6 * qi - 28 * q ^ 5 * qi ^ 2 - 15 * q ^ 5 + 14 * q ^ 4 * qi ^ 3 +
        35 * q ^ 4 * qi + 14 * q ^ 3 * qi ^ 4 - 21 * q ^ 3 * qi ^ 2 - 10 * q ^ 3 -
        28 * q ^ 2 * qi ^ 5 - 21 * q ^ 2 * qi ^ 3 + 9 * q ^ 2 * qi + 20 * q * qi ^ 6 +
        35 * q * qi ^ 4 + 9 * q * qi ^ 2 - q - 7 * qi ^ 7 - 15 * qi ^ 5 - 10 * qi ^ 3 - qi) * hq

/-- **Power-Mean Multiplicativity vs Grothendieck Linearity on `{q, q⁻¹}` (`qou-nt05`, `N15`).**
For *every* exponent `p ∈ ℕ`, the `p`-th power sum on `{q, q⁻¹}` is multiplicative on the tensor
square `{q², 1, 1, q⁻²}` (`(q^p + qi^p)² = q^{2p} + 2 + qi^{2p}`), so tensor multiplicativity does
not select a power mean; adding Grothendieck direct-sum linearity (`4 M² = q² + 2 + qi²` with
`0 ≤ M`, `0 < q + qi`) uniquely selects `2 M = q + qi` (`M₁ = [2]_q / 2`), whereas quadratic RMS
(`2 M₂² = q² + qi²`) and geometric (`M₀ = 1`) means differ by `(q - qi)² > 0` for `q ≠ ±1`. -/
theorem n15_power_mean_multiplicative_vs_grothendieck_linear
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi m_lin m2_sq : R} (hq : q * qi = 1) (hd_pos : 0 < q + qi)
    (hm_nonneg : 0 ≤ m_lin) (h2 : 2 * m2_sq = q ^ 2 + qi ^ 2) (p : ℕ) :
    (q ^ p + qi ^ p) ^ 2 = q ^ (2 * p) + 2 + qi ^ (2 * p) ∧
      (4 * m_lin ^ 2 = q ^ 2 + 2 + qi ^ 2 ↔ 2 * m_lin = q + qi) ∧
      4 * m2_sq - (q + qi) ^ 2 = (q - qi) ^ 2 ∧
      (q + qi) ^ 2 - 4 * (1 : R) ^ 2 = (q - qi) ^ 2 := by
  have hqp : q ^ p * qi ^ p = 1 := by
    rw [← mul_pow, hq, one_pow]
  have hdsq : (q + qi) ^ 2 = q ^ 2 + 2 + qi ^ 2 := by
    linear_combination 2 * hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hq2p : (q ^ p) ^ 2 = q ^ (2 * p) := by rw [← pow_mul, mul_comm]
    have hqi2p : (qi ^ p) ^ 2 = qi ^ (2 * p) := by rw [← pow_mul, mul_comm]
    linear_combination 2 * hqp - hq2p - hqi2p
  · rw [← hdsq]
    constructor
    · intro hsq
      have hdiff : (2 * m_lin - (q + qi)) * (2 * m_lin + (q + qi)) = 0 := by
        linear_combination hsq
      rcases mul_eq_zero.mp hdiff with h1 | h2_neg
      · linear_combination h1
      · exfalso
        linarith
    · intro hlin
      calc 4 * m_lin ^ 2 = (2 * m_lin) ^ 2 := by ring
        _ = (q + qi) ^ 2 := by rw [hlin]
  · linear_combination 2 * h2
  · calc (q + qi) ^ 2 - 4 * (1 : R) ^ 2 = (q - qi) ^ 2 + 4 * (q * qi - 1) := by ring
      _ = (q - qi) ^ 2 := by rw [hq]; ring

/-- **Cleared Pre- vs Post-Transcription `N13 / N15` Layer Separation (`qou-nt05`).**
Clears the exact `-(q - 1)² / (q² + 1)` (`-0.5419%` at our local ambient patch benchmark `q₀`)
difference between pre-transcription Ocneanu–Jones quantum-dimension normalisation (`1 / [2]_q`,
giving `1` on `q + q⁻¹`) and post-transcription fibre-rank normalisation (`1 / dim τ(V₁) = 1 / 2`,
giving `[2]_q / 2`), proving strict positivity whenever `0 < q` and `q ≠ 1`. -/
theorem n13_vs_n15_pre_post_transcription_layer_gap
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_pos : 0 < q) (hq_ne : q ≠ 1) :
    q * ((q + qi) - 2) = (q - 1) ^ 2 ∧
      0 < (q + qi) - 2 := by
  have hid : q * ((q + qi) - 2) = (q - 1) ^ 2 := by
    linear_combination hq
  refine ⟨hid, ?_⟩
  have hsq_pos : 0 < (q - 1) ^ 2 := by
    have hne0 : q - 1 ≠ 0 := sub_ne_zero.mpr hq_ne
    rcases lt_or_gt_of_ne hne0 with hlt | hgt
    · have hn : 0 < -(q - 1) := neg_pos.mpr hlt
      have hmul : 0 < (-(q - 1)) * (-(q - 1)) := mul_pos hn hn
      have heq : (-(q - 1)) * (-(q - 1)) = (q - 1) ^ 2 := by ring
      linarith
    · have hmul : 0 < (q - 1) * (q - 1) := mul_pos hgt hgt
      have heq : (q - 1) * (q - 1) = (q - 1) ^ 2 := by ring
      linarith
  rw [← hid] at hsq_pos
  by_contra hle
  push_neg at hle
  have : q * ((q + qi) - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
  linarith

end SubEpicNt05ElectroweakAndStates

end QOU.StandardModel.NeutralLeptonAndElectroweakPremiseBridges

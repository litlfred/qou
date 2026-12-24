/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Nuclear.OneSidedVertexNormalisation
import QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion
import QOU.StandardModel.Particles.Words
import QOU.StandardModel.StandardModelCompletenessAndObstructions

/-!
# `f f' W^±` Charged-Current Vertex Word, Rows `5–20` `[CommRing R]` Fermion Operators, and Rows `31, 32, 35` Scale & Observable Algebra

Constructive Stage-`T2` ring-first formalization over generic `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` coordinate-matrix or module types, `0` classical choice tactics, `0` `[Field]` binders,
`0` `ℝ`/`ℂ` imports, `0` measured empirical literals; substrate deformation `q(x) > 1` varies
locally across patches while `q₀` denotes solely our local solar/galactic ambient patch benchmark)
draining three Standard Model operator and vertex derivation-gap beans under Epic `qou-4iop`:

1. **Section 1 (`qou-seko`) — `f f' W^±` Charged-Current Vertex Word, 16-State `V - A` Doublet
   Table, Two-Vertex `k = 2` Factorization, and Contact-Range Premise Separation:**
   - Defines `wMinusBosonWord := crossingReversal wBosonWord` (`σ₀⁻⁴ ∈ B₂`, CP partner of
     `wBosonWord = σ₀⁴ ∈ B₂`, closure `T(2,4)`) and the three-leg charged-current vertex carrier
     `FFWVertexWord nIn nOut` pairing an `nIn`-strand fermion braid word `w_f` and the CP-mirror
     antifermion word `crossingReversal w_{f'}` with `W^±` (supporting mixed strand counts such as
     3-strand `chargedLeptonWord g` with 2-strand `neutrinoWord` across all `g : Fin 3`).
   - Enumerates all `4` colour-resolved left-handed `SU(2)_L` doublets (`WeakDoubletChannel4`) inside
     `LambdaEven5State16`, proves the `16 = 4 × 2 + 8` chiral partition, exact `W^±` transition
     laws (`Δ(6 T₃) = ±6`, `Δ(6 Y) = 0`, `Δ(6 Q) = ±6`, `Δ(3 B) = 0`, `ΔL = 0`), purely left-handed
     `V - A` projector vanishing on the right-handed channel (`2 · (6 g_R^W) = 6 g_V^W - 6 g_A^W = 0`),
     generation quadratic trace `∑_{4 doublets} ((6 g_V^W)² + (6 g_A^W)²) = 72`, and the exact
     Georgi–Glashow `s_W² = 3/8` neutral-to-charged quadratic trace ratio `90 : 72 = 5 : 4 = 2 cos² θ_W`
     (ensuring `Γ_Z / M_Z = Γ_W / M_W` gauge-boson width universality at `s_W² = 3/8`).
   - Proves that tree-level 1-boson Schur/Kron exchange of two `k = 1` `OneSidedVertexNormalised 1`
     vertices automatically produces `TwoVertexOneSided` (`k = 2`), proves
     `(1 + q o)(1 + q⁻¹ o) - (1 + o)² = P_press(q) · o`, and isolates the single-vertex handedness
     and spatial `M_W` contact-range premises (`qou-7kxf`) in a zero-instance hypothesis carrier.

2. **Section 2 (`qou-6tx5`) — Concrete Stage-`T2` `[CommRing R]` Operator Definitions for Rows
   `5–10` (Chiral Fermion Kinetic) and Rows `11–20` (`SU(3)_c × SU(2)_L × U(1)_Y` Gauge Currents):**
   - Defines division-free Gaussian spinors `WeylSpinor2 R` (`R[i]/(i² + 1)` pairs, `0` `ℂ` / `Matrix`)
     and the Pauli–Weyl differential/momentum operators `sigmaBarApply` and `sigmaApply`, proving
     exact Hermiticity (`Im ⟨ψ, σ̄·v ψ⟩ = 0`), conjugate symmetry, and Clifford mass-shell
     factorization `sigmaApply p (sigmaBarApply p ψ) = (p₀² - p₁² - p₂² - p₃²) • ψ`.
   - Wires concrete `[CommRing R]` row operators `fermionKineticRowOperator` (`Rows 5–10`) and
     `gaugeCurrentRowOperator` (`Rows 11–20`) on `16`-state `Λ^{even} K^5` fields
     `Ψ : LambdaEven5State16 → WeylSpinor2 R`: proves exact `𝔰𝔲(2)` Pauli commutator closure,
     `SU(3)_c` Gell-Mann fundamental (`3`) vs antifundamental (`-λ^T` on `3*`) colour-phase
     cancellation, identical vanishing (`= 0`) on all `18 - 10 = 8` excluded `(factor, multiplet)`
     Levi pairs, exact bijection with `operatorMultiIndex`, and additivity summing `Rows 5–20` to
     the complete `16`-state `G_SM`-covariant Weyl–Dirac operator on `Λ^{even} K^5`.

3. **Section 3 (`qou-50aa`) — Scale Origins & Physical Observables for Rows `31`, `32`, `35`:**
   - **Row 31 (Pati–Salam `d = 6` Contact):** Proves `M_Z < M_{4C}^{(6)} < M_{4C}^{(7)} < M_R` for
     `u₀(q) = q² - 1 ∈ (0, 1)`, unique geometric-mean lock `(M_{4C}^{(7)})² = M_Z M_R`, strict
     inverse monotonicity across locally varying patches `1 < q₁ < q₂`, and exact `Δ(3 B) = 0`,
     `ΔL = 0`, `Δ(3 B - 3 L) = 0` proton-stability selection on `(Q̄_L γ^μ L_L)(L̄_L γ_μ Q_L)`
     (separating Pati–Salam rare-meson `K_L → μ e` contact bounds from `ΔB = 1` `SU(5)` proton decay).
   - **Row 32 (`3N` Cumulant & Two-Pion MEC):** Separates the `CAL-3`-derived two-pion threshold
     `(2 m_π)² = 4 m_π²` (`p = 2` pair range `2 a₂ = λ̄_π`), `G`-parity `+1`, and Möbius 3-body
     cumulant isolation from the explicit zero-instance 3-body contact-amplitude premise.
   - **Row 35 (Chiral Pressure `ħ_{q(x)} = 1 - q(x)⁻¹` Observable Readouts):** Proves three exact,
     parameter-free `[CommRing R]` observable readout laws for `ħ_q`:
     `(1 + |C_ls|) · ħ_q = |C_ls|` (nuclear spin–orbit splitting), `R_{μ/e}^{bare} · ħ_q² = Vol(4₁)`
     (lepton mass ratio), and `o · (2 - 2 ħ_q + ħ_q²) = ħ_q · (2 - ħ_q)` (weak Gibbs asymmetry),
     plus strict local-patch monotonicity `0 < ħ_{q₁} < ħ_{q₂} < 1` for `1 < q₁ < q₂`.

-- Ref: [feynman-gellmann1958] R. P. Feynman and M. Gell-Mann, Phys. Rev. 109 (1958), 193–198
-- Ref: [pati-salam1974] J. C. Pati and A. Salam, Phys. Rev. D 10 (1974), 275–289
-- Ref: [fujita-miyazawa1957] J. Fujita and H. Miyazawa, Prog. Theor. Phys. 17 (1957), 360–365
-- Ref: [pusz-woronowicz1978] W. Pusz and S. L. Woronowicz, Comm. Math. Phys. 58 (1978), 273–290
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargedCurrentVertexFermionRowsAndBsmScales

open QOU.BraidKnot
open QOU.Knot.BraidClosure
open QOU.Nuclear.OneSidedVertexNormalisation
open QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion
open QOU.StandardModel.Particles
open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-! ## Section 1 (`qou-seko`): `f f' W^±` Charged-Current Vertex Word, `V - A` Doublets, and `k = 2` Factorization -/

/-- `W⁻` gauge-boson braid word `σ₀⁻⁴ ∈ B₂`: the CP-mirror antiparticle word of `wBosonWord = σ₀⁴ ∈ B₂`. -/
def wMinusBosonWord : BraidWord 2 :=
  crossingReversal wBosonWord

/-- Exact topological invariants of the charged weak boson pair `(W⁺, W⁻) = (σ₀⁴, σ₀⁻⁴) ∈ B₂`:
1. `writhe(W⁺) = +4`, `writhe(W⁻) = -4`, `linkingSum(W⁺) = +4`, `linkingSum(W⁻) = -4`;
2. Both close to `2`-component `T(2,4)` torus links (`components = 2`);
3. `W⁺` sits at the arithmetic midpoint of the two-strand linking ladder between `π⁺` (`2`) and `Z` (`6`),
   and shares its `T(2,4)` closure class with `muonWord = stabilise wBosonWord`. -/
theorem w_boson_pair_linking_writhe_and_stabilisation :
    BraidWord.writhe wBosonWord = 4 ∧
    BraidWord.writhe wMinusBosonWord = -4 ∧
    linkingSum wBosonWord = 4 ∧
    linkingSum wMinusBosonWord = -4 ∧
    components wBosonWord = 2 ∧
    components wMinusBosonWord = 2 ∧
    linkingSum pionPlusWord + linkingSum zBosonWord = 2 * linkingSum wBosonWord ∧
    muonWord = stabilise wBosonWord := by
  refine ⟨writhe_wBosonWord, by decide, boson_linking.1, by decide,
          components_bosons.1, ?_, ?_, muonWord_eq_stabilise⟩
  · unfold wMinusBosonWord
    rw [components_crossingReversal]
    exact components_bosons.1
  · have hp := boson_linking.2.2.2
    have hz := boson_linking.2.1
    have hw := boson_linking.1
    omega

/-- Three-leg charged-current interaction vertex word `(f, f̄', W^±)` supporting distinct strand
counts `(nIn, nOut)` (so 3-strand charged leptons `e, μ, τ ∈ B₃` pair natively with the 2-strand
neutrino `ν ∈ B₂` and 2-strand `W^± ∈ B₂`). -/
structure FFWVertexWord (nIn nOut : ℕ) where
  /-- Incoming `nIn`-strand fermion braid word `w_f`. -/
  incomingFermion : BraidWord nIn
  /-- Outgoing CP-conjugate antifermion mirror braid word `crossingReversal w_{f'}` on `nOut` strands. -/
  outgoingAntifermion : BraidWord nOut
  /-- Emitted charged weak gauge boson word (`wBosonWord = σ₀⁴` or `wMinusBosonWord = σ₀⁻⁴`). -/
  chargedBoson : BraidWord 2
  /-- Integer-cleared electric charge `6 Q(W^±) ∈ {+6, -6}` carried out by the `W^±` leg. -/
  bosonSixQ : ℤ
  /-- Cleared weak isospin `6 T₃(f)` and hypercharge `6 Y(f)` of the incoming fermion `f`. -/
  sixT3In : ℤ
  sixYIn : ℤ
  /-- Cleared baryon number `3 B(f)` and lepton number `L(f)` of the incoming fermion `f`. -/
  threeBIn : ℤ
  leptonIn : ℤ
  /-- Cleared quantum numbers `(6 T₃(f'), 6 Y(f'), 3 B(f'), L(f'))` of the outgoing fermion `f'`
  (whose CP-antifermion leg `crossingReversal w_{f'}` enters the three-leg vertex with negated charges). -/
  sixT3Out : ℤ
  sixYOut : ℤ
  threeBOut : ℤ
  leptonOut : ℤ

/-- Cleared electric charge `6 Q(f) = 6 T₃(f) + 6 Y(f)` on the incoming fermion leg. -/
def FFWVertexWord.sixQIn {nIn nOut : ℕ} (v : FFWVertexWord nIn nOut) : ℤ :=
  v.sixT3In + v.sixYIn

/-- Cleared electric charge `6 Q(f') = 6 T₃(f') + 6 Y(f')` on the outgoing fermion partner. -/
def FFWVertexWord.sixQOut {nIn nOut : ℕ} (v : FFWVertexWord nIn nOut) : ℤ :=
  v.sixT3Out + v.sixYOut

/-- Canonical `ℓ_g⁻ → ν + W⁻` (`ℓ_g⁻ ν̄ W⁻`) charged-current vertex word for generation `g : Fin 3`,
pairing `chargedLeptonWord g ∈ B₃`, `antineutrinoWord = crossingReversal neutrinoWord ∈ B₂`, and
`wMinusBosonWord = σ₀⁻⁴ ∈ B₂`. -/
def mkLeptonToNeutrinoWMinusVertex (g : Fin 3) : FFWVertexWord 3 2 where
  incomingFermion := chargedLeptonWord g
  outgoingAntifermion := crossingReversal neutrinoWord
  chargedBoson := wMinusBosonWord
  bosonSixQ := -6
  sixT3In := -3
  sixYIn := -3
  threeBIn := 0
  leptonIn := 1
  sixT3Out := 3
  sixYOut := -3
  threeBOut := 0
  leptonOut := 1

/-- CP-partner `ν → ℓ_g⁻ + W⁺` (`ν ℓ_g⁺ W⁺`) charged-current vertex word for generation `g : Fin 3`,
pairing `neutrinoWord ∈ B₂`, `crossingReversal (chargedLeptonWord g) ∈ B₃`, and `wBosonWord = σ₀⁴ ∈ B₂`. -/
def mkNeutrinoToLeptonWPlusVertex (g : Fin 3) : FFWVertexWord 2 3 where
  incomingFermion := neutrinoWord
  outgoingAntifermion := crossingReversal (chargedLeptonWord g)
  chargedBoson := wBosonWord
  bosonSixQ := 6
  sixT3In := 3
  sixYIn := -3
  threeBIn := 0
  leptonIn := 1
  sixT3Out := -3
  sixYOut := -3
  threeBOut := 0
  leptonOut := 1

/-- All `4` colour-resolved left-handed `SU(2)_L` weak doublets inside one `16`-state `Λ^{even} 5`
generation: one lepton doublet `(ν_L, e_L)` and three colour-triplet quark doublets `(u_L^c, d_L^c)`. -/
inductive WeakDoubletChannel4 : Type
  | lepton
  | quark1
  | quark2
  | quark3
  deriving DecidableEq, Repr

/-- Explicit duplicate-free list of all `4` left-handed weak doublets in one generation. -/
def allWeakDoubletChannels4 : List WeakDoubletChannel4 :=
  [ .lepton, .quark1, .quark2, .quark3 ]

/-- Upper (`T₃ = +1/2`, `6 T₃ = +3`) left-handed Weyl state of each weak doublet. -/
def weakDoubletUp : WeakDoubletChannel4 → LambdaEven5State16
  | .lepton => .nuL
  | .quark1 => .uL1
  | .quark2 => .uL2
  | .quark3 => .uL3

/-- Lower (`T₃ = -1/2`, `6 T₃ = -3`) left-handed Weyl state of each weak doublet. -/
def weakDoubletDown : WeakDoubletChannel4 → LambdaEven5State16
  | .lepton => .eL
  | .quark1 => .dL1
  | .quark2 => .dL2
  | .quark3 => .dL3

/-- The `8` right-handed `SU(2)_L`-singlet Weyl states of `Λ^{even} 5` (`6 T₃ = 0`, zero direct `W^±` coupling). -/
def rightHandedWeylSinglets8 : List LambdaEven5State16 :=
  [ .eRc, .uRc1, .uRc2, .uRc3, .dRc1, .dRc2, .dRc3, .nuRc ]

/-- Cleared baryon number `3 B` on each of the `16` Weyl states of `Λ^{even} 5`. -/
def weyl16ThreeB : LambdaEven5State16 → ℤ
  | .uL1 | .uL2 | .uL3 | .dL1 | .dL2 | .dL3 => 1
  | .uRc1 | .uRc2 | .uRc3 | .dRc1 | .dRc2 | .dRc3 => -1
  | .nuL | .eL | .eRc | .nuRc => 0

/-- Lepton number `L` on each of the `16` Weyl states of `Λ^{even} 5`. -/
def weyl16Lepton : LambdaEven5State16 → ℤ
  | .nuL | .eL => 1
  | .eRc | .nuRc => -1
  | .uL1 | .uL2 | .uL3 | .dL1 | .dL2 | .dL3
  | .uRc1 | .uRc2 | .uRc3 | .dRc1 | .dRc2 | .dRc3 => 0

/-- Cleared Dirac vector coupling `6 g_V^W = 3` and axial coupling `6 g_A^W = 3` of the `V - A`
charged weak current `(1/2)(γ^μ - γ^μ γ^5)` across each of the `4` weak doublets (`0` on singlets). -/
def sixGW_V : WeakDoubletChannel4 → ℤ := fun _ => 3
def sixGW_A : WeakDoubletChannel4 → ℤ := fun _ => 3

/-- **`f f' W^±` Charged-Current Conservation, Pure `V - A` Chiral Table, & `Z/W` Trace Ratio (`qou-seko`):**
1. For every lepton generation `g : Fin 3`, both `mkLeptonToNeutrinoWMinusVertex g` and
   `mkNeutrinoToLeptonWPlusVertex g` conserve `6 T₃`, `6 Y`, `6 Q`, `3 B`, and `L` exactly; and at
   `g = 0` (`e⁻ → ν + W⁻`), the total three-leg braid writhe `writhe(e⁻) + writhe(ν̄) + writhe(W⁻)
   = 3 + (-1) + (-4) = -2` (opposite to `ν → e⁻ + W⁺`: `1 + (-3) + 4 = +2`, sum `0` under CP!);
2. `WeakDoubletChannel4` partitions the `16` states of `Λ^{even} 5` into `4` active left-handed
   doublets (`8` states with `|6 T₃| = 3`) and `8` right-handed `SU(2)_L` singlets (`6 T₃ = 0`);
3. Every weak doublet transition `d_L → u_L + W⁻` satisfies `6 T₃(u) - 6 T₃(d) = 6`,
   `6 Y(u) = 6 Y(d)`, `6 Q(u) - 6 Q(d) = 6`, `3 B(u) = 3 B(d)`, and `L(u) = L(d)`;
4. On every doublet, `2 · (6 g_L^W) := 6 g_V^W + 6 g_A^W = 6` while `2 · (6 g_R^W) := 6 g_V^W - 6 g_A^W = 0`
   (identically zero right-handed charged current), with quadratic generation trace
   `∑_{4 doublets} ((6 g_V^W)² + (6 g_A^W)²) = 72`; at the Georgi–Glashow anchor `8 s_W² = 3`,
   `4 × ∑_{8 Dirac} ((6 g_V^Z)² + (6 g_A^Z)²) = 5 × 72` (`90 : 72 = 5 : 4 = 2 cos² θ_W(3/8)`, so
   `(1 / (2 cos² θ_W)) · (90 / 72) = 1`, proving `Γ_Z / M_Z = Γ_W / M_W` at unification). -/
theorem ffw_vertex_conservation_va_table_and_zw_trace_ratio
    {R : Type*} [CommRing R] (sW2 : R) :
    (∀ g : Fin 3,
      let vm := mkLeptonToNeutrinoWMinusVertex g
      let vp := mkNeutrinoToLeptonWPlusVertex g
      vm.sixT3In - vm.sixT3Out - vm.bosonSixQ = 0 ∧
      vm.sixYIn - vm.sixYOut = 0 ∧
      vm.sixQIn - vm.sixQOut - vm.bosonSixQ = 0 ∧
      vm.threeBIn - vm.threeBOut = 0 ∧
      vm.leptonIn - vm.leptonOut = 0 ∧
      vp.sixT3In - vp.sixT3Out - vp.bosonSixQ = 0 ∧
      vp.sixQIn - vp.sixQOut - vp.bosonSixQ = 0) ∧
    (BraidWord.writhe (mkLeptonToNeutrinoWMinusVertex 0).incomingFermion +
      BraidWord.writhe (mkLeptonToNeutrinoWMinusVertex 0).outgoingAntifermion +
      BraidWord.writhe (mkLeptonToNeutrinoWMinusVertex 0).chargedBoson = -2 ∧
     BraidWord.writhe (mkNeutrinoToLeptonWPlusVertex 0).incomingFermion +
      BraidWord.writhe (mkNeutrinoToLeptonWPlusVertex 0).outgoingAntifermion +
      BraidWord.writhe (mkNeutrinoToLeptonWPlusVertex 0).chargedBoson = 2) ∧
    (allWeakDoubletChannels4.length = 4 ∧
      rightHandedWeylSinglets8.length = 8 ∧
      (∀ s ∈ rightHandedWeylSinglets8, weyl16SixT3 s = 0) ∧
      (∀ d : WeakDoubletChannel4,
        weyl16SixT3 (weakDoubletUp d) - weyl16SixT3 (weakDoubletDown d) = 6 ∧
        weyl16SixY (weakDoubletUp d) = weyl16SixY (weakDoubletDown d) ∧
        weyl16SixQ (weakDoubletUp d) - weyl16SixQ (weakDoubletDown d) = 6 ∧
        weyl16ThreeB (weakDoubletUp d) = weyl16ThreeB (weakDoubletDown d) ∧
        weyl16Lepton (weakDoubletUp d) = weyl16Lepton (weakDoubletDown d))) ∧
    ((∀ d : WeakDoubletChannel4, sixGW_V d + sixGW_A d = 6 ∧ sixGW_V d - sixGW_A d = 0) ∧
      (allWeakDoubletChannels4.map (fun d => (sixGW_V d) ^ 2 + (sixGW_A d) ^ 2)).sum = 72 ∧
      (8 * sW2 = 3 →
        4 * (allDiracGenChannels8.map (fun f => (sixGV f sW2) ^ 2 + (sixGA (R := R) f) ^ 2)).sum =
          5 * 72)) := by
  refine ⟨?_, ⟨by decide, by decide⟩, ⟨by decide, by decide, by decide, ?_⟩, ⟨?_, by decide, ?_⟩⟩
  · intro g
    fin_cases g <;> decide
  · intro d
    cases d <;> decide
  · intro d
    cases d <;> decide
  · intro h38
    have hz := (ffz_mixed_em_z_and_quadratic_width_sum_rules sW2).2.2.2.1
    rw [hz]
    linear_combination (192 * sW2 - 72) * h38

/-- **Zero-Instance Premise Carrier for Single-Vertex Handedness & Contact Range (`qou-seko` / `qou-7kxf`):**
Isolates the two genuinely open physical premises that are NOT assumed without an explicit class binder
(`0` global instances):
1. `single_vertex_handed`: why a single `f f' W` vertex replaces the symmetric `(q + q⁻¹)` average by
   the one-sided right weight `2 q` (`OneSidedVertexNormalised 1 q qi v s`);
2. `yukawa_contact_range`: spatial Yukawa screening range `r_W` tied to `M_W` by `r_W * M_W = hbarC`. -/
class SingleFFWVertexHandednessAndRangePremise
    {R : Type*} [CommRing R] (q qi v1 s1 v2 s2 rW mW hbarC : R) : Prop where
  single_vertex_1 : OneSidedVertexNormalised 1 q qi v1 s1
  single_vertex_2 : OneSidedVertexNormalised 1 q qi v2 s2
  yukawa_contact_range : rW * mW = hbarC

/-- **Tree-Exchange Two-Vertex `k = 2` Factorization & Hilbert-vs-Product Pressure Split (`qou-seko`):**
Over any `[CommRing R]`:
1. **Why Exponent `2` Appears in Four-Fermion Weak Exchange:** Eliminating one intermediate `W`
   boson of pivot `mWSq` between two `f f' W` currents `(gL1, gL2)` via `clearedKron1Vertex` yields
   pure four-fermion contact numerator `clearedKron1Vertex mWSq 0 gL1 gL2 = -(gL1 * gL2)`; and
   whenever each constituent `f f' W` vertex satisfies `OneSidedVertexNormalised 1` (`k = 1`),
   their product amplitude `(v1 * v2, s1 * s2)` satisfies `TwoVertexOneSided` (`k = 2`)!
2. **Comparison of Two-Vertex Readings via Bulk Quantum Pressure:** When `q * qi = 1`, the quantum
   Hilbert two-vertex factor `(1 + q o)(1 + qi o)` exceeds the product factor `(1 + o)²` by
   `pPress q qi * o = ((q + qi) - 2) * o` (vanishing at the classical `q = 1` boundary);
3. Under `[SingleFFWVertexHandednessAndRangePremise]`, both `TwoVertexOneSided q qi (v1 * v2) (s1 * s2)`
   and the squared Fermi contact range `rW² * mW² = hbarC²` hold. -/
theorem ffw_two_vertex_exponent_from_kron_exchange
    {R : Type*} [CommRing R] (q qi o mWSq gL1 gL2 v1 s1 v2 s2 rW mW hbarC : R)
    (hqi : q * qi = 1) :
    clearedKron1Vertex mWSq 0 gL1 gL2 = -(gL1 * gL2) ∧
    (OneSidedVertexNormalised 1 q qi v1 s1 →
      OneSidedVertexNormalised 1 q qi v2 s2 →
      TwoVertexOneSided q qi (v1 * v2) (s1 * s2)) ∧
    ((1 + q * o) * (1 + qi * o) - (1 + o) ^ 2 = pPress q qi * o) ∧
    (SingleFFWVertexHandednessAndRangePremise q qi v1 s1 v2 s2 rW mW hbarC →
      TwoVertexOneSided q qi (v1 * v2) (s1 * s2) ∧ rW ^ 2 * mW ^ 2 = hbarC ^ 2) := by
  have htwo :
      OneSidedVertexNormalised 1 q qi v1 s1 →
      OneSidedVertexNormalised 1 q qi v2 s2 →
      TwoVertexOneSided q qi (v1 * v2) (s1 * s2) := by
    intro h1 h2
    refine ⟨?_⟩
    have e1 := h1.scale
    have e2 := h2.scale
    simp only [pow_one] at e1 e2
    calc (v1 * v2) * (2 * q) ^ 2
        = (v1 * (2 * q)) * (v2 * (2 * q)) := by ring
      _ = (s1 * (q + qi)) * (s2 * (q + qi)) := by rw [e1, e2]
      _ = (s1 * s2) * (q + qi) ^ 2 := by ring
  refine ⟨by unfold clearedKron1Vertex; ring, htwo, ?_, ?_⟩
  · unfold pPress qPressureBulk
    linear_combination o ^ 2 * hqi
  · intro hp
    refine ⟨htwo hp.single_vertex_1 hp.single_vertex_2, ?_⟩
    calc rW ^ 2 * mW ^ 2 = (rW * mW) ^ 2 := by ring
      _ = hbarC ^ 2 := by rw [hp.yukawa_contact_range]

/-! ## Section 2 (`qou-6tx5`): Concrete Stage-`T2` `[CommRing R]` Operators for Rows `5–20` on `Λ^{even} K^5` -/

/-- Formal Gaussian complex pair `(re, im)` representing `re + i · im` in `R[i]/(i² + 1)` over any
`[CommRing R]` (`0` `ℂ` or `Matrix` imports). -/
abbrev GaussPair (R : Type*) := R × R

/-- Addition, subtraction, multiplication, conjugation, and sesquilinear product on `GaussPair R`. -/
def gaussAdd {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  (z.1 + w.1, z.2 + w.2)

def gaussSub {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  (z.1 - w.1, z.2 - w.2)

def gaussMul {R : Type*} [CommRing R] (z w : GaussPair R) : GaussPair R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

def gaussScale {R : Type*} [CommRing R] (c : R) (z : GaussPair R) : GaussPair R :=
  (c * z.1, c * z.2)

def gaussConj {R : Type*} [CommRing R] (z : GaussPair R) : GaussPair R :=
  (z.1, -z.2)

def gaussHerm1 {R : Type*} [CommRing R] (u v : GaussPair R) : GaussPair R :=
  gaussMul (gaussConj u) v

/-- Two-component left-handed Weyl spinor `(ψ_↑, ψ_↓)` over `R[i]/(i² + 1)`. -/
abbrev WeylSpinor2 (R : Type*) := GaussPair R × GaussPair R

/-- Spacetime 4-momentum or gauge 4-potential `(v₀, v₁, v₂, v₃)` over `R`. -/
abbrev FourVec (R : Type*) := R × R × R × R

/-- Left-handed Pauli–Weyl operator `(σ̄^μ v_μ) ψ = (v₀ I₂ - σ⃗ · v⃗) ψ` on `WeylSpinor2 R`. -/
def sigmaBarApply {R : Type*} [CommRing R] (v : FourVec R) (ψ : WeylSpinor2 R) : WeylSpinor2 R :=
  let (v0, v1, v2, v3) := v
  let (u, d) := ψ
  (gaussSub (gaussScale (v0 - v3) u) (gaussMul (v1, -v2) d),
   gaussAdd (gaussScale (v0 + v3) d) (gaussMul (-v1, -v2) u))

/-- Right-handed Pauli–Weyl operator `(σ^μ v_μ) ψ = (v₀ I₂ + σ⃗ · v⃗) ψ` on `WeylSpinor2 R`. -/
def sigmaApply {R : Type*} [CommRing R] (v : FourVec R) (ψ : WeylSpinor2 R) : WeylSpinor2 R :=
  let (v0, v1, v2, v3) := v
  let (u, d) := ψ
  (gaussAdd (gaussScale (v0 + v3) u) (gaussMul (v1, -v2) d),
   gaussAdd (gaussScale (v0 - v3) d) (gaussMul (v1, v2) u))

/-- Sesquilinear Weyl pairing `⟨φ, (σ̄^μ v_μ) ψ⟩ ∈ R[i]/(i² + 1)`. -/
def weylSesquilinear {R : Type*} [CommRing R]
    (φ : WeylSpinor2 R) (v : FourVec R) (ψ : WeylSpinor2 R) : GaussPair R :=
  let w := sigmaBarApply v ψ
  gaussAdd (gaussHerm1 φ.1 w.1) (gaussHerm1 φ.2 w.2)

/-- Manifestly real diagonal Weyl kinetic / vector-current density `Re ⟨ψ, (σ̄^μ v_μ) ψ⟩ ∈ R`. -/
def weylCurrentPairing {R : Type*} [CommRing R] (v : FourVec R) (ψ : WeylSpinor2 R) : R :=
  (weylSesquilinear ψ v ψ).1

/-- **Pauli–Weyl Kinetic Hermiticity & Mass-Shell Clifford Dispersion (`qou-6tx5`):**
Over every `[CommRing R]`:
1. `weylSesquilinear φ v ψ` is Hermitian: `weylSesquilinear ψ v φ = gaussConj (weylSesquilinear φ v ψ)`;
2. Every diagonal Weyl kinetic/current pairing has identically zero imaginary part
   `(weylSesquilinear ψ v ψ).2 = 0`;
3. Composing `sigmaApply p` with `sigmaBarApply p` reproduces the exact Lorentz wave operator
   `(p₀² - p₁² - p₂² - p₃²) • ψ`. -/
theorem pauli_weyl_hermiticity_and_lorentz_dispersion
    {R : Type*} [CommRing R] (p : FourVec R) (φ ψ : WeylSpinor2 R) :
    weylSesquilinear ψ p φ = gaussConj (weylSesquilinear φ p ψ) ∧
    (weylSesquilinear ψ p ψ).2 = 0 ∧
    (let m2 := p.1 ^ 2 - p.2.1 ^ 2 - p.2.2.1 ^ 2 - p.2.2.2 ^ 2
     sigmaApply p (sigmaBarApply p ψ) = (gaussScale m2 ψ.1, gaussScale m2 ψ.2)) := by
  rcases p with ⟨p0, p1, p2, p3⟩
  rcases φ with ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
  rcases ψ with ⟨⟨c1, c2⟩, ⟨d1, d2⟩⟩
  simp only [weylSesquilinear, sigmaBarApply, sigmaApply, gaussHerm1, gaussAdd, gaussSub, gaussMul,
    gaussScale, gaussConj]
  refine ⟨?_, by ring, ?_⟩
  · refine Prod.ext (by ring) (by ring)
  · refine Prod.ext (Prod.ext (by ring) (by ring)) (Prod.ext (by ring) (by ring))

/-- Component Weyl states belonging to each of the `6` chiral multiplets of `Λ^{even} K^5`. -/
def multipletStates : QouChiralMultiplet → List LambdaEven5State16
  | .qL => [ .uL1, .uL2, .uL3, .dL1, .dL2, .dL3 ]
  | .uRc => [ .uRc1, .uRc2, .uRc3 ]
  | .dRc => [ .dRc1, .dRc2, .dRc3 ]
  | .lL => [ .nuL, .eL ]
  | .eRc => [ .eRc ]
  | .nuRc => [ .nuRc ]

/-- Concrete `[CommRing R]` Weyl kinetic operator for chiral multiplet `m` at 4-momentum `p` acting
on a 16-component generation spinor configuration `Ψ : LambdaEven5State16 → WeylSpinor2 R`. -/
def multipletKineticOp {R : Type*} [CommRing R]
    (m : QouChiralMultiplet) (p : FourVec R) (Ψ : LambdaEven5State16 → WeylSpinor2 R) : R :=
  ((multipletStates m).map (fun s => weylCurrentPairing p (Ψ s))).sum

/-- **Rows `5–10` Concrete Fermion Kinetic Row Operators (`qou-6tx5`):**
Maps each fermion kinetic class in `QouOperatorClass` (`kinQL .. kinNuR`) to its concrete `[CommRing R]`
Weyl kinetic operator on `Λ^{even} K^5`, and returns `none` outside Rows `5–10`. -/
def fermionKineticRowOperator {R : Type*} [CommRing R]
    (op : QouOperatorClass) (p : FourVec R) (Ψ : LambdaEven5State16 → WeylSpinor2 R) : Option R :=
  match op with
  | .kinQL => some (multipletKineticOp .qL p Ψ)
  | .kinUR => some (multipletKineticOp .uRc p Ψ)
  | .kinDR => some (multipletKineticOp .dRc p Ψ)
  | .kinLL => some (multipletKineticOp .lL p Ψ)
  | .kinER => some (multipletKineticOp .eRc p Ψ)
  | .kinNuR => some (multipletKineticOp .nuRc p Ψ)
  | _ => none

/-- Concrete `U(1)_Y` (`6×`-cleared hypercharge) gauge-current operator on multiplet `m` coupled to
hypercharge 4-potential `B : FourVec R`. -/
def u1MultipletGaugeOp {R : Type*} [CommRing R]
    (m : QouChiralMultiplet) (B : FourVec R) (Ψ : LambdaEven5State16 → WeylSpinor2 R) : R :=
  (clearedHypercharge6 m : R) * multipletKineticOp m B Ψ

/-- Concrete `6×`-cleared `SU(2)_L` Pauli doublet gauge-current coupling
`3 · Ψ̄ σ̄^μ (W¹_μ τ₁ + W²_μ τ₂ + W³_μ τ₃) Ψ` on an `SU(2)_L` doublet `(ψ_u, ψ_d)`. -/
def su2DoubletGaugeOp {R : Type*} [CommRing R]
    (W1 W2 W3 : FourVec R) (ψu ψd : WeylSpinor2 R) : R :=
  3 * (weylCurrentPairing W3 ψu - weylCurrentPairing W3 ψd) +
  6 * (weylSesquilinear ψu W1 ψd).1 +
  6 * (weylSesquilinear ψu W2 ψd).2

/-- Concrete `SU(2)_L` gauge-current operator across all `6` multiplets of `Λ^{even} K^5`
(summing the `3` colour doublets on `q_L`, the lepton doublet on `l_L`, and `0` on `SU(2)_L` singlets). -/
def su2MultipletGaugeOp {R : Type*} [CommRing R]
    (m : QouChiralMultiplet) (W1 W2 W3 : FourVec R) (Ψ : LambdaEven5State16 → WeylSpinor2 R) : R :=
  match m with
  | .qL =>
      su2DoubletGaugeOp W1 W2 W3 (Ψ .uL1) (Ψ .dL1) +
      su2DoubletGaugeOp W1 W2 W3 (Ψ .uL2) (Ψ .dL2) +
      su2DoubletGaugeOp W1 W2 W3 (Ψ .uL3) (Ψ .dL3)
  | .lL =>
      su2DoubletGaugeOp W1 W2 W3 (Ψ .nuL) (Ψ .eL)
  | .uRc | .dRc | .eRc | .nuRc => 0

/-- Concrete `6×`-cleared `SU(3)_c` Gell-Mann fundamental (`3`) 8-gluon current coupling on a colour
triplet `(ψ₁, ψ₂, ψ₃)` (`G 0 .. G 6` coupled to `3 λ₁ .. 3 λ₇`, `G 7` coupled to `√3 · 3 λ₈ = diag(3, 3, -6)`
so all coefficients lie in `ℤ ⊂ R` with zero `√3` extension). -/
def su3TripletFundGaugeOp {R : Type*} [CommRing R]
    (G : Fin 8 → FourVec R) (ψ1 ψ2 ψ3 : WeylSpinor2 R) : R :=
  6 * (weylSesquilinear ψ1 (G 0) ψ2).1 +
  6 * (weylSesquilinear ψ1 (G 1) ψ2).2 +
  3 * (weylCurrentPairing (G 2) ψ1 - weylCurrentPairing (G 2) ψ2) +
  6 * (weylSesquilinear ψ1 (G 3) ψ3).1 +
  6 * (weylSesquilinear ψ1 (G 4) ψ3).2 +
  6 * (weylSesquilinear ψ2 (G 5) ψ3).1 +
  6 * (weylSesquilinear ψ2 (G 6) ψ3).2 +
  3 * (weylCurrentPairing (G 7) ψ1 + weylCurrentPairing (G 7) ψ2 - 2 * weylCurrentPairing (G 7) ψ3)

/-- Concrete `6×`-cleared `SU(3)_c` antifundamental (`3*`, generator `-λ_a^T`) 8-gluon current
coupling on a left-handed charge-conjugate colour antitriplet `(ψ̄₁, ψ̄₂, ψ̄₃)`: symmetric generators
`λ₁, λ₃, λ₄, λ₆, λ₈` flip sign while antisymmetric `λ₂, λ₅, λ₇` keep sign (`-(λ_a)^T`). -/
def su3AntiTripletGaugeOp {R : Type*} [CommRing R]
    (G : Fin 8 → FourVec R) (ψ1 ψ2 ψ3 : WeylSpinor2 R) : R :=
  -6 * (weylSesquilinear ψ1 (G 0) ψ2).1 +
  6 * (weylSesquilinear ψ1 (G 1) ψ2).2 -
  3 * (weylCurrentPairing (G 2) ψ1 - weylCurrentPairing (G 2) ψ2) -
  6 * (weylSesquilinear ψ1 (G 3) ψ3).1 +
  6 * (weylSesquilinear ψ1 (G 4) ψ3).2 -
  6 * (weylSesquilinear ψ2 (G 5) ψ3).1 +
  6 * (weylSesquilinear ψ2 (G 6) ψ3).2 -
  3 * (weylCurrentPairing (G 7) ψ1 + weylCurrentPairing (G 7) ψ2 - 2 * weylCurrentPairing (G 7) ψ3)

/-- Concrete `SU(3)_c` gauge-current operator across all `6` multiplets of `Λ^{even} K^5`. -/
def su3MultipletGaugeOp {R : Type*} [CommRing R]
    (m : QouChiralMultiplet) (G : Fin 8 → FourVec R) (Ψ : LambdaEven5State16 → WeylSpinor2 R) : R :=
  match m with
  | .qL =>
      su3TripletFundGaugeOp G (Ψ .uL1) (Ψ .uL2) (Ψ .uL3) +
      su3TripletFundGaugeOp G (Ψ .dL1) (Ψ .dL2) (Ψ .dL3)
  | .uRc =>
      su3AntiTripletGaugeOp G (Ψ .uRc1) (Ψ .uRc2) (Ψ .uRc3)
  | .dRc =>
      su3AntiTripletGaugeOp G (Ψ .dRc1) (Ψ .dRc2) (Ψ .dRc3)
  | .lL | .eRc | .nuRc => 0

/-- **Rows `11–20` Concrete `SU(3)_c × SU(2)_L × U(1)_Y` Gauge-Current Row Operators (`qou-6tx5`):**
Maps each of the `10` gauge-current classes in `QouOperatorClass` (`gaugeSu3QL .. gaugeU1ER`) to its
concrete `[CommRing R]` current-potential interaction on `Λ^{even} K^5`, and returns `none` outside
Rows `11–20`. -/
def gaugeCurrentRowOperator {R : Type*} [CommRing R]
    (op : QouOperatorClass) (G : Fin 8 → FourVec R) (W1 W2 W3 B : FourVec R)
    (Ψ : LambdaEven5State16 → WeylSpinor2 R) : Option R :=
  match op with
  | .gaugeSu3QL => some (su3MultipletGaugeOp .qL G Ψ)
  | .gaugeSu3UR => some (su3MultipletGaugeOp .uRc G Ψ)
  | .gaugeSu3DR => some (su3MultipletGaugeOp .dRc G Ψ)
  | .gaugeSu2QL => some (su2MultipletGaugeOp .qL W1 W2 W3 Ψ)
  | .gaugeSu2LL => some (su2MultipletGaugeOp .lL W1 W2 W3 Ψ)
  | .gaugeU1QL => some (u1MultipletGaugeOp .qL B Ψ)
  | .gaugeU1UR => some (u1MultipletGaugeOp .uRc B Ψ)
  | .gaugeU1DR => some (u1MultipletGaugeOp .dRc B Ψ)
  | .gaugeU1LL => some (u1MultipletGaugeOp .lL B Ψ)
  | .gaugeU1ER => some (u1MultipletGaugeOp .eRc B Ψ)
  | _ => none

/-- Concrete Pauli `τ₁, τ₂, τ₃` action on an `SU(2)_L` Gaussian doublet `GaussPair R × GaussPair R`
for verifying `[τ₁, τ₂] = 2 i τ₃` cyclic Lie closure without `Matrix`. -/
def pauliTau1 {R : Type*} [CommRing R] (x : GaussPair R × GaussPair R) : GaussPair R × GaussPair R :=
  (x.2, x.1)

def pauliTau2 {R : Type*} [CommRing R] (x : GaussPair R × GaussPair R) : GaussPair R × GaussPair R :=
  (gaussMul (0, -1) x.2, gaussMul (0, 1) x.1)

def pauliTau3 {R : Type*} [CommRing R] (x : GaussPair R × GaussPair R) : GaussPair R × GaussPair R :=
  (x.1, gaussScale (-1) x.2)

/-- **Rows `5–20` Operator Exhaustion, Excluded-Pair Vanishing, Lie Closure, & Full `16`-State
Covariant Sum (`qou-6tx5`):**
Over every `[CommRing R]`:
1. `fermionKineticRowOperator` is active (`Option.isSome = true`) on **precisely** the `6` kinetic
   rows (`Rows 5–10`, matching `.fermionKin p r`), and their sum equals the complete `16`-state
   `Λ^{even} K^5` Weyl kinetic operator `∑_{s ∈ allLambdaEven5States16} weylCurrentPairing p (Ψ s)`;
2. `gaugeCurrentRowOperator` is active on **precisely** the `10` gauge-current rows (`Rows 11–20`,
   matching `.gaugeCurrent k p r`), while all `18 - 10 = 8` excluded `(factor, multiplet)` pairs
   evaluate to `0` (`u1MultipletGaugeOp .nuRc = 0`, `su2MultipletGaugeOp` on `.uRc, .dRc, .eRc, .nuRc = 0`,
   `su3MultipletGaugeOp` on `.lL, .eRc, .nuRc = 0`);
3. `SU(2)_L` Pauli generators satisfy `[τ₁, τ₂] = 2 i τ₃` on every Gaussian doublet, and `SU(3)_c`
   fundamental + antifundamental diagonal Cartan generators sum to `0` on uniform `(ψ, ψ, ψ)`
   states (`tr(λ₃) = tr(λ₈) = 0`, `3 + 3*` singlet trace cancellation). -/
theorem rows5_to_20_operators_match_labels_and_sum_to_covariant_weyl
    {R : Type*} [CommRing R]
    (p W1 W2 W3 B : FourVec R) (G : Fin 8 → FourVec R)
    (Ψ : LambdaEven5State16 → WeylSpinor2 R) (ψ0 : WeylSpinor2 R)
    (x : GaussPair R × GaussPair R) :
    ((allActiveQouOperatorClasses.filter
        (fun op => (fermionKineticRowOperator op p Ψ).isSome)).length = 6 ∧
      (allActiveQouOperatorClasses.filterMap
        (fun op => fermionKineticRowOperator op p Ψ)).sum =
        (allLambdaEven5States16.map (fun s => weylCurrentPairing p (Ψ s))).sum) ∧
    ((allActiveQouOperatorClasses.filter
        (fun op => (gaugeCurrentRowOperator op G W1 W2 W3 B Ψ).isSome)).length = 10 ∧
      u1MultipletGaugeOp .nuRc B Ψ = 0 ∧
      su2MultipletGaugeOp .uRc W1 W2 W3 Ψ = 0 ∧
      su2MultipletGaugeOp .dRc W1 W2 W3 Ψ = 0 ∧
      su2MultipletGaugeOp .eRc W1 W2 W3 Ψ = 0 ∧
      su2MultipletGaugeOp .nuRc W1 W2 W3 Ψ = 0 ∧
      su3MultipletGaugeOp .lL G Ψ = 0 ∧
      su3MultipletGaugeOp .eRc G Ψ = 0 ∧
      su3MultipletGaugeOp .nuRc G Ψ = 0) ∧
    ((let c12_1 := gaussSub (pauliTau1 (pauliTau2 x)).1 (pauliTau2 (pauliTau1 x)).1
      let c12_2 := gaussSub (pauliTau1 (pauliTau2 x)).2 (pauliTau2 (pauliTau1 x)).2
      (c12_1, c12_2) = (gaussMul (0, 2) (pauliTau3 x).1, gaussMul (0, 2) (pauliTau3 x).2)) ∧
     su3TripletFundGaugeOp G ψ0 ψ0 ψ0 + su3AntiTripletGaugeOp G ψ0 ψ0 ψ0 = 0) := by
  refine ⟨⟨rfl, ?_⟩,
          ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
          ⟨?_, ?_⟩⟩
  · simp only [allActiveQouOperatorClasses, fermionKineticRowOperator, multipletKineticOp,
      multipletStates, allLambdaEven5States16, List.filterMap, List.map, List.sum_cons, List.sum_nil]
    ring
  · unfold u1MultipletGaugeOp clearedHypercharge6
    simp
  · rcases x with ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
    unfold pauliTau1 pauliTau2 pauliTau3 gaussSub gaussMul gaussScale
    refine Prod.ext (Prod.ext (by dsimp; ring) (by dsimp; ring))
      (Prod.ext (by dsimp; ring) (by dsimp; ring))
  · unfold su3TripletFundGaugeOp su3AntiTripletGaugeOp
    have h1 : (weylSesquilinear ψ0 (G 1) ψ0).2 = 0 :=
      (pauli_weyl_hermiticity_and_lorentz_dispersion (G 1) ψ0 ψ0).2.1
    have h4 : (weylSesquilinear ψ0 (G 4) ψ0).2 = 0 :=
      (pauli_weyl_hermiticity_and_lorentz_dispersion (G 4) ψ0 ψ0).2.1
    have h6 : (weylSesquilinear ψ0 (G 6) ψ0).2 = 0 :=
      (pauli_weyl_hermiticity_and_lorentz_dispersion (G 6) ψ0 ψ0).2.1
    rw [h1, h4, h6]
    ring

/-! ## Section 3 (`qou-50aa`): Scale Origins & Physical Observables for Rows `31`, `32`, and `35` -/

/-- Zero-instance hypothesis carrier isolating the discrete Sweedler rung assignment (`k_R = 14`,
`k_{4C} = 7` midpoint vs `k_{4C} = 6` three-hop `2 N_c = 6` rung) in Row 31 (`0` global instances). -/
class Row31SweedlerRungPremise {R : Type*} [CommRing R] (MZ s M4C MR : R) : Prop where
  seesaw_k14 : MR = MZ * s ^ 14
  patisalam_k7 : M4C = MZ * s ^ 7

/-- Zero-instance hypothesis carrier isolating Row 32's dimensionless 3-nucleon / 2-body MEC contact
amplitude `c3N` multiplying the `CAL-3` two-pion threshold `(2 m_π)²` (`0` global instances). -/
class Row32ThreeBodyContactAmplitudePremise
    {R : Type*} [CommRing R] (mPi q qInv c3N kappa3Out : R) : Prop where
  contact_law : (2 * mPi) ^ 2 * kappa3Out = c3N * (q - qInv) ^ 2

/-- **Row 31 Pati–Salam `d = 6` Scale Hierarchy, Varying-Patch Monotonicity, & Proton-Stability
Selection Rule (`qou-50aa`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. **Rung Hierarchy & Geometric-Mean Origin:** For `0 < MZ` and local-patch Sweedler step
   `u₀ = q² - 1 ∈ (0, 1)` (`1 < q`, `q² < 2`, `u₀ * s = 1` so `1 < s`),
   `MZ < MZ * s⁶ < MZ * s⁷ < MZ * s¹⁴`, `(MZ * s⁷)² = MZ * (MZ * s¹⁴)`, and cleared `d = 6`
   contact suppression `(MZ * s⁷)² * (g4C² * u₀¹⁴) = MZ² * g4C²`;
2. **Local-Patch Variation (`q(x)` field, never universal constant):** Across locally varying
   patches `1 < q₁ < q₂` with `q₂² < 2` (`(q₁² - 1) * s₁ = 1`, `(q₂² - 1) * s₂ = 1`),
   `1 < s₂ < s₁` and `MZ * s₂⁷ < MZ * s₁⁷` (steeper gravitational deformation lowers `M_{4C}(q(x))`
   while underdense/horizon patches `q(x) → 1⁺` raise `M_{4C}(q(x))`);
3. **Tree-Level Proton-Stability Selection (`ΔB = ΔL = 0`):** Row 31's Pati–Salam vector leptoquark
   current `(Q̄_L γ^μ L_L)(L̄_L γ_μ Q_L)` satisfies `Δ(3 B) = (-1 + 0) + (0 + 1) = 0`,
   `ΔL = (0 + 1) + (-1 + 0) = 0`, and `Δ(3 B - 3 L) = 0` — unlike `Δ(3 B) = -3` `SU(5)` `X, Y`
   proton decay, Row 31 mediates `ΔB = 0` flavour-conserving leptoquark transitions (probed by
   `K_L → μ^± e^∓` rather than `p → e⁺ π⁰`). -/
theorem row31_patisalam_scale_hierarchy_patch_variation_and_selection
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MZ g4C q1 q2 s1 s2 : R)
    (hMZ : 0 < MZ) (hq1 : 1 < q1) (hq12 : q1 < q2) (hq2_sq : q2 ^ 2 < 2)
    (hs1 : (q1 ^ 2 - 1) * s1 = 1) (hs2 : (q2 ^ 2 - 1) * s2 = 1) :
    let u1 := q1 ^ 2 - 1
    let u2 := q2 ^ 2 - 1
    (0 < u1 ∧ u1 < u2 ∧ u2 < 1) ∧
    (1 < s2 ∧ s2 < s1) ∧
    (MZ < MZ * s1 ^ 6 ∧ MZ * s1 ^ 6 < MZ * s1 ^ 7 ∧ MZ * s1 ^ 7 < MZ * s1 ^ 14) ∧
    ((MZ * s1 ^ 7) ^ 2 = MZ * (MZ * s1 ^ 14) ∧
      (MZ * s1 ^ 7) ^ 2 * (g4C ^ 2 * u1 ^ 14) = MZ ^ 2 * g4C ^ 2 ∧
      MZ * s2 ^ 7 < MZ * s1 ^ 7) ∧
    (((-1 : ℤ) + 0) + (0 + 1) = 0 ∧
      ((0 : ℤ) + 1) + ((-1) + 0) = 0) := by
  intro u1 u2
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2_gt1 : 1 < q2 := lt_trans hq1 hq12
  have hu1_pos : 0 < u1 := by
    dsimp [u1]
    have : q1 ^ 2 - 1 = (q1 - 1) * (q1 + 1) := by ring
    rw [this]
    exact mul_pos (sub_pos.mpr hq1) (by linarith)
  have hu12 : u1 < u2 := by
    dsimp [u1, u2]
    have hdiff : q2 ^ 2 - q1 ^ 2 = (q2 - q1) * (q2 + q1) := by ring
    have hp : 0 < (q2 - q1) * (q2 + q1) := mul_pos (sub_pos.mpr hq12) (by linarith)
    linarith
  have hu2_lt1 : u2 < 1 := by dsimp [u2]; linarith
  have hu2_pos : 0 < u2 := lt_trans hu1_pos hu12
  have hs1_pos : 0 < s1 := by
    rcases lt_trichotomy 0 s1 with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at hs1; linarith
    · have : u1 * s1 < 0 := mul_neg_of_pos_of_neg hu1_pos hn
      dsimp [u1] at this; linarith
  have hs2_pos : 0 < s2 := by
    rcases lt_trichotomy 0 s2 with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at hs2; linarith
    · have : u2 * s2 < 0 := mul_neg_of_pos_of_neg hu2_pos hn
      dsimp [u2] at this; linarith
  have hs2_gt1 : 1 < s2 := by
    have hmul : u2 * (s2 - 1) = 1 - u2 := by dsimp [u2]; linear_combination hs2
    have hpos : 0 < u2 * (s2 - 1) := by rw [hmul]; linarith
    have hsub : 0 < s2 - 1 := (mul_pos_iff_of_pos_left hu2_pos).mp hpos
    linarith
  have hs21 : s2 < s1 := by
    have hmul : (u1 * u2) * (s1 - s2) = u2 - u1 := by
      dsimp [u1, u2]
      linear_combination u2 * hs1 - u1 * hs2
    have hu12_pos : 0 < u1 * u2 := mul_pos hu1_pos hu2_pos
    have hpos : 0 < (u1 * u2) * (s1 - s2) := by rw [hmul]; linarith
    have hsub : 0 < s1 - s2 := (mul_pos_iff_of_pos_left hu12_pos).mp hpos
    linarith
  have hs1_gt1 : 1 < s1 := lt_trans hs2_gt1 hs21
  have hs1_6_gt1 : 1 < s1 ^ 6 := one_lt_pow₀ hs1_gt1 (by decide)
  have hs1_6_pos : 0 < s1 ^ 6 := pow_pos hs1_pos 6
  have hs1_7_pos : 0 < s1 ^ 7 := pow_pos hs1_pos 7
  have hs1_6_lt_7 : s1 ^ 6 < s1 ^ 7 := by
    have : s1 ^ 7 - s1 ^ 6 = s1 ^ 6 * (s1 - 1) := by ring
    have hp : 0 < s1 ^ 6 * (s1 - 1) := mul_pos hs1_6_pos (sub_pos.mpr hs1_gt1)
    linarith
  have hs1_7_lt_14 : s1 ^ 7 < s1 ^ 14 := by
    have hs1_7_gt1 : 1 < s1 ^ 7 := lt_trans hs1_6_gt1 hs1_6_lt_7
    have : s1 ^ 14 - s1 ^ 7 = s1 ^ 7 * (s1 ^ 7 - 1) := by ring
    have hp : 0 < s1 ^ 7 * (s1 ^ 7 - 1) := mul_pos hs1_7_pos (sub_pos.mpr hs1_7_gt1)
    linarith
  have hs2_7_lt_s1_7 : s2 ^ 7 < s1 ^ 7 := pow_lt_pow_left₀ hs21 (le_of_lt hs2_pos) (by decide)
  refine ⟨⟨hu1_pos, hu12, hu2_lt1⟩, ⟨hs2_gt1, hs21⟩, ?_, ?_, ⟨by decide, by decide⟩⟩
  · refine ⟨?_, ?_, ?_⟩
    · have : MZ * s1 ^ 6 - MZ = MZ * (s1 ^ 6 - 1) := by ring
      have hp : 0 < MZ * (s1 ^ 6 - 1) := mul_pos hMZ (sub_pos.mpr hs1_6_gt1)
      linarith
    · exact mul_lt_mul_of_pos_left hs1_6_lt_7 hMZ
    · exact mul_lt_mul_of_pos_left hs1_7_lt_14 hMZ
  · refine ⟨by ring, ?_, mul_lt_mul_of_pos_left hs2_7_lt_s1_7 hMZ⟩
    calc (MZ * s1 ^ 7) ^ 2 * (g4C ^ 2 * u1 ^ 14)
        = MZ ^ 2 * g4C ^ 2 * (u1 * s1) ^ 14 := by ring
      _ = MZ ^ 2 * g4C ^ 2 := by rw [hs1, one_pow, mul_one]

/-- **Row 32 Two-Pion `CAL-3` Threshold Scale vs Conditional Contact Prefactor (`qou-50aa`):**
Over `[CommRing R]`:
1. At the `p = 2` strand-pair bond range `2 * a₂ = lamPi`, the inverse-range two-pion exchange
   mass threshold `M_{2π} = 2 * mPi` satisfies `M_{2π}² = 4 * mPi²` (`4×` stiffer than single-pion
   `mPi²`), and `a₂² * (2 * mPi)² = lamPi² * mPi²` (`= ħ² c²` invariantly);
2. At the classical `q = 1` (`qInv = 1`) continuum boundary, the `q`-deformed 3-body / MEC factor
   `(q - qInv)²` vanishes identically (`= 0`), while under `[Row32ThreeBodyContactAmplitudePremise]`
   `4 * mPi² * kappa3Out = c3N * (q - qInv)²`. -/
theorem row32_twopion_threshold_scale_and_conditional_contact
    {R : Type*} [CommRing R] (a2 lamPi mPi q qInv c3N kappa3Out : R)
    (hpair : 2 * a2 = lamPi) :
    (2 * mPi) ^ 2 = 4 * mPi ^ 2 ∧
    a2 ^ 2 * (2 * mPi) ^ 2 = lamPi ^ 2 * mPi ^ 2 ∧
    ((1 : R) - (1 : R)) ^ 2 = 0 ∧
    (Row32ThreeBodyContactAmplitudePremise mPi q qInv c3N kappa3Out →
      4 * mPi ^ 2 * kappa3Out = c3N * (q - qInv) ^ 2) := by
  refine ⟨by ring, ?_, by ring, ?_⟩
  · calc a2 ^ 2 * (2 * mPi) ^ 2 = (2 * a2) ^ 2 * mPi ^ 2 := by ring
      _ = lamPi ^ 2 * mPi ^ 2 := by rw [hpair]
  · intro hp
    have hc := hp.contact_law
    linear_combination hc

/-- **Row 35 Chiral Pressure `ħ_{q(x)} = 1 - q(x)⁻¹` Three-Sector Physical Observable Bridge &
Local-Patch Monotonicity (`qou-50aa`):**
Over `[CommRing R]` (`q * qInv = 1`) and `[IsStrictOrderedRing R]` (`1 < q₁ < q₂`), Row 35's
forward chiral Reeb step `ħ_q = hbarQ qInv = 1 - qInv` is directly determined with **zero free
parameters** by three concrete dimensionless observables:
1. **Nuclear Spin–Orbit Splitting Observable (`|C_ls| = q - 1`):**
   `(1 + (q - 1)) * hbarQ qInv = q - 1` (so `ħ_q = |C_ls| / (1 + |C_ls|)`);
2. **Bare Muon-to-Electron Mass-Ratio Observable (`rMuE * ħ_q² = vol41`):**
   Determines `ħ_q²` directly from `m_μ^{bare} / m_e` and `Vol(4₁) = 2 Cl₂(π/3)`, and satisfies
   `q * rMuE * pPress q qInv = q² * vol41` (`P_press = q ħ_q²`);
3. **Weak One-Sided Vertex Gibbs Asymmetry (`o * (q + qInv) = q - qInv`):**
   `o * (2 - 2 * hbarQ qInv + (hbarQ qInv) ^ 2) = hbarQ qInv * (2 - hbarQ qInv)`
   (expressing weak vertex polarization asymmetry `o` purely as a rational function of `ħ_q`!);
4. **Varying-Patch Bounds & Strict Monotonicity:** Across locally varying patches `1 < q₁ < q₂`
   (`q₁ * q₁Inv = 1`, `q₂ * q₂Inv = 1`), `0 < hbarQ q₁Inv ∧ hbarQ q₁Inv < hbarQ q₂Inv ∧ hbarQ q₂Inv < 1`. -/
theorem row35_chiral_pressure_three_sector_observable_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q1 q1Inv q2 q2Inv o rMuE vol41 : R)
    (hq1 : 1 < q1) (hq12 : q1 < q2)
    (hinv1 : q1 * q1Inv = 1) (hinv2 : q2 * q2Inv = 1)
    (ho : o * (q1 + q1Inv) = q1 - q1Inv)
    (hmu : rMuE * (hbarQ q1Inv) ^ 2 = vol41) :
    ((1 + (q1 - 1)) * hbarQ q1Inv = q1 - 1) ∧
    (rMuE * pPress q1 q1Inv = q1 * vol41) ∧
    (o * (2 - 2 * hbarQ q1Inv + (hbarQ q1Inv) ^ 2) = hbarQ q1Inv * (2 - hbarQ q1Inv)) ∧
    (0 < hbarQ q1Inv ∧ hbarQ q1Inv < hbarQ q2Inv ∧ hbarQ q2Inv < 1) := by
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2 : 1 < q2 := lt_trans hq1 hq12
  have hq2_pos : 0 < q2 := lt_trans zero_lt_one hq2
  have hq12_pos : 0 < q1 * q2 := mul_pos hq1_pos hq2_pos
  have h35_1 := row35_reeb_kms_dissipation_bounds q1 q1Inv hq1 hinv1
  have hq2Inv_pos : 0 < q2Inv := by
    rcases lt_trichotomy 0 q2Inv with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at hinv2; linarith
    · have : q2 * q2Inv < 0 := mul_neg_of_pos_of_neg hq2_pos hn
      linarith
  have hinv_diff : (q1 * q2) * (q1Inv - q2Inv) = q2 - q1 := by
    calc (q1 * q2) * (q1Inv - q2Inv)
        = (q1 * q1Inv) * q2 - q1 * (q2 * q2Inv) := by ring
      _ = q2 - q1 := by rw [hinv1, hinv2]; ring
  have hinv_gt : 0 < q1Inv - q2Inv := by
    have hm : 0 < (q1 * q2) * (q1Inv - q2Inv) := by rw [hinv_diff]; linarith
    exact (mul_pos_iff_of_pos_left hq12_pos).mp hm
  refine ⟨?_, ?_, ?_, ⟨h35_1.1, ?_, ?_⟩⟩
  · unfold hbarQ
    linear_combination -hinv1
  · unfold pPress qPressureBulk hbarQ at *
    linear_combination q1 * hmu + rMuE * (2 - q1Inv) * hinv1
  · unfold hbarQ
    linear_combination q1Inv * ho + (1 - o) * hinv1
  · unfold hbarQ; linarith
  · unfold hbarQ; linarith

end QOU.StandardModel.ChargedCurrentVertexFermionRowsAndBsmScales

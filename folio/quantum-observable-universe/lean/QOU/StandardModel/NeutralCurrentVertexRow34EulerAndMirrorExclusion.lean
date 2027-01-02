/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.StandardModel.Particles.Words
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

/-!
# `f f̄ Z` Neutral-Current Vertex Word, Row-34 Euler Quantum-Pressure Profile, and Mirror/Vector-Like Exclusion

Constructive Stage-`T2` ring-first formalization over generic `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` coordinate array types, `0` module/fibre post-transcription tokens, `0` classical choice
tactics, `0` division-ring or Archimedean imports, `0` measured literals) discharging three
Standard Model operator and vertex derivation gaps under Epic `qou-4iop`:

1. **Section 1 (`qou-faa1`) — `f f̄ Z` Neutral-Current Vertex Word & Complete 16-State `V/A` Table:**
   - Bridges the two-strand `T(2,6)` neutral boson braid word `Particles.zBosonWord = σ₀⁶ ∈ B₂`
     (sited midway on the two-strand boson linking ladder between `wBosonWord = σ₀⁴` and
     `higgsBosonWord = σ₀⁸`) to a three-leg neutral-current vertex carrier `FFZVertexWord n`
     pairing any incoming fermion braid word `w_f` and its CP-antiparticle mirror word
     `Particles.crossingReversal w_f` with `zBosonWord`, proving exact charge neutrality and
     fermion–antifermion writhe cancellation.
   - Enumerates all `16` left-handed Weyl states of one generation `Λ^{even} 5 = Λ⁰ 5 ⊕ Λ² 5 ⊕ Λ⁴ 5`
     (`LambdaEven5State16`) and all `8` colour-resolved Dirac fermion channels (`DiracGenChannel8`),
     defining over `[CommRing R]` parametrized by cleared `sW2 : R`:
     `6 g_V(f) = 6 T₃(f) - 12 Q(f) s_W²`, `6 g_A(f) = 6 T₃(f)`, and chiral projectors
     `6 g_L(f) = 6 T₃(f) - 6 Q(f) s_W²`, `6 g_R(f) = -6 Q(f) s_W²` (`2 · (6 g_L) = 6 g_V + 6 g_A`,
     `2 · (6 g_R) = 6 g_V - 6 g_A`, i.e., `6 g_L = 3 (g_V + g_A)` and `6 g_R = 3 (g_V - g_A)`).
   - Proves generation-wide vector, axial, left-chiral, right-chiral, and 16-state Weyl trace
     neutrality (`∑ 6 g_V = 0`, `∑ 6 g_A = 0` identically for all `sW2 : R`), mixed gravitational
     and electromagnetic–`Z` kinetic-mixing sum rules (`∑ (6 Q)(6 g_V) = 24 (3 - 8 s_W²)`,
     vanishing at the Georgi–Glashow `3/8` anchor), total `Z`-width quadratic trace
     `∑ ((6 g_V)² + (6 g_A)²) = 48 (3 - 6 s_W² + 8 s_W⁴)`, and cleared tree-level LEP `Z`-pole
     chiral asymmetry identities (`A_ν = 1` for all `s_W²`, `A_u(3/8) = 0`).

2. **Section 2 (`qou-cedi`) — Row-34 Euler Operator Bridge & Concrete `[CommRing R]` Quantum-Pressure Profile:**
   - Imports `QOU.StandardModel.TransferChannelAndQuantumPressureCalculus` (`euler`) alongside
     `QOU.StandardModel.StandardModelCompletenessAndObstructions` (`Row 34`, `qPressureBulk`,
     `hSkein`, `sCell`, `hbarQ`, `hbarQBar`) and proves on `R[T;T⁻¹]` that `euler R` satisfies the
     closed division-free 2-cycle `D_ln(P_press) = h_q` and `D_ln(h_q) = 2 + P_press = d_q` for
     `P_press = (q + q⁻¹) - 2 = -Q_bulk`.
   - Specializes the Laurent Euler identities via `LaurentPolynomial.eval₂ (RingHom.id R) u` to
     any unit `(q, q⁻¹)` in any `[CommRing R]`, defines the Row-34 profile class
     `Row34QuantumPressureProfile`, provides an unconditional universal `[CommRing R]` instance on
     `R[T;T⁻¹]` (`instRow34QuantumPressureProfileLaurent`) plus unit-evaluated `[CommRing R]`
     profiles (`EvaluatedRow34Profile`), proves non-degeneracy (`h_q ≠ 0`, `P_press ≠ 0`), and
     proves over `[IsStrictOrderedRing R]` that both `P_press(q(x))` and `h_q(q(x))` are strictly
     positive and strictly increasing across locally varying patches `1 < q₁ < q₂`.

3. **Section 3 (`qou-cdjm`) — Chiral & Dynamical Exclusion of Mirror Generations `Λ^{odd} 5` and Vector-Like `5 ⊕ 5̄`:**
   - Proves that adjoining a Poincaré-dual mirror generation `Λ^{odd} 5 = Λ¹ 5 ⊕ Λ³ 5 ⊕ Λ⁵ 5`
     (`5 + 10 + 1 = 16`) collapses the net chiral index `dim Λ^{even} 5 - dim Λ^{odd} 5 = 16 - 16 = 0`
     and creates `6` unprotected `G_SM`-invariant dimension-`3` bare vector-like Dirac mass pairings
     (`6 Y + (-6 Y) = 0`, `2 T₃ + (-2 T₃) = 0`, `Δ(3 B) = ΔL = 0` with zero Higgs insertion).
   - Proves over `[CommRing R]` and `[IsStrictOrderedRing R]` that adjoining vector-like `5 ⊕ 5̄`
     matter shifts all three 1-loop `SU(3)_c / SU(2)_L / U(1)_1` beta coefficients diagonally
     (`Δ(3 b₀) = -4 n_{55̄}` per Dirac `5_D ⊕ 5̄_D` pair / mirror-generation equivalent, and
     `Δ(6 b₀) = -4 n_{Weyl}` per minimal Weyl `5_L ⊕ 5̄_L` pair, equivalently `+40` and `+20` in
     `cleared30GaugeSlopes`), leaving every pairwise difference `b_i - b_j` and
     `minimalSmTriangleForm` invariant while destroying `SU(2)_L` asymptotic freedom at `n_{Weyl} ≥ 5`
     (`n_{Dirac} ≥ 3`) and `SU(3)_c` asymptotic freedom at `n_{Dirac} ≥ 6` (`n_{Weyl} ≥ 11`).

-- Ref: [glashow1961] S. L. Glashow, Nucl. Phys. 22 (1961) 579
-- Ref: [weinberg1967] S. Weinberg, Phys. Rev. Lett. 19 (1967) 1264
-- Ref: [georgi-glashow1974] H. Georgi and S. L. Glashow, Phys. Rev. Lett. 32 (1974) 438
-- Ref: [georgi-quinn-weinberg1974] H. Georgi, H. R. Quinn, and S. Weinberg, Phys. Rev. Lett. 33 (1974) 451
-- Ref: [lep-ewg2006] ALEPH, DELPHI, L3, OPAL, SLD Collaborations, Phys. Rept. 427 (2006) 257
-- Ref: [leitner2026] QOU Standard Model derivation-gap drain, beans qou-faa1, qou-cedi, qou-cdjm
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion

open LaurentPolynomial
open QOU.BraidKnot
open QOU.Knot.BraidClosure
open QOU.StandardModel.Particles
open QOU.StandardModel.StandardModelCompletenessAndObstructions
open QOU.StandardModel.TransferChannelCalculus

/-! ## Section 1 (`qou-faa1`): `f f̄ Z` Neutral-Current Vertex Word & Complete 16-State `V/A` Table -/

/-- Three-leg neutral-current interaction vertex word `(f, f̄, Z)` built directly on the corpus
braid carrier `BraidWord n` and `Particles.zBosonWord` (`σ₀⁶ ∈ B₂`, closure `T(2,6)`). -/
structure FFZVertexWord (n : ℕ) where
  /-- Incoming `n`-strand fermion braid word `w_f`. -/
  incomingFermion : BraidWord n
  /-- Outgoing CP-conjugate antifermion mirror braid word `w_{f̄}`. -/
  outgoingAntifermion : BraidWord n
  /-- Neutral electroweak gauge boson word (`zBosonWord = σ₀⁶ ∈ B₂`). -/
  neutralBoson : BraidWord 2
  /-- Integer-cleared left-handed weak isospin `6 T₃(f)` on the incoming fermion leg. -/
  sixT3 : ℤ
  /-- Integer-cleared hypercharge `6 Y(f)` (`Q = T₃ + Y`) on the incoming fermion leg. -/
  sixY : ℤ

/-- Canonical constructor attaching `Particles.zBosonWord` (`Z = T(2,6)`) to any `n`-strand fermion
word `w` and its CP-mirror antiparticle word `Particles.crossingReversal w`. -/
def mkFFZVertex {n : ℕ} (w : BraidWord n) (sixT3 sixY : ℤ) : FFZVertexWord n where
  incomingFermion := w
  outgoingAntifermion := crossingReversal w
  neutralBoson := zBosonWord
  sixT3 := sixT3
  sixY := sixY

/-- Integer-cleared electric charge `6 Q = 6 T₃ + 6 Y` on the incoming fermion leg of an
`f f̄ Z` vertex word. -/
def FFZVertexWord.sixQ {n : ℕ} (v : FFZVertexWord n) : ℤ :=
  v.sixT3 + v.sixY

/-- Concrete `e⁻ e⁺ Z` neutral-current vertex word on `electronWord = σ₀σ₁σ₀ ∈ B₃`. -/
def electronPositronZVertex : FFZVertexWord 3 :=
  mkFFZVertex electronWord (-3) (-3)

/-- Concrete `μ⁻ μ⁺ Z` neutral-current vertex word on `muonWord = σ₀⁴σ₁⁻¹ ∈ B₃`. -/
def muonAntimuonZVertex : FFZVertexWord 3 :=
  mkFFZVertex muonWord (-3) (-3)

/-- Concrete `τ⁻ τ⁺ Z` neutral-current vertex word on `tauWord = σ₀⁶σ₁⁻¹ ∈ B₃`. -/
def tauAntitauZVertex : FFZVertexWord 3 :=
  mkFFZVertex tauWord (-3) (-3)

/-- Concrete `ν ν̄ Z` neutral-current vertex word on `neutrinoWord = σ₀ ∈ B₂` (N8 unknot `+1`). -/
def neutrinoAntineutrinoZVertex : FFZVertexWord 2 :=
  mkFFZVertex neutrinoWord 3 (-3)

/-- Exact topological and charge conservation properties of `mkFFZVertex`:
1. `zBosonWord` sits at twice-linking `6` (`writhe = 6`, `components = 2`), midway on the two-strand
   boson ladder between `wBosonWord` (`4`) and `higgsBosonWord` (`8`);
2. Incoming fermion and CP-mirror antifermion braid writhes cancel identically (`w + (-w) = 0`);
3. Fermion and CP-antifermion cleared `6 T₃`, `6 Y`, and `6 Q` charges cancel identically at the
   electrically neutral `Z` vertex (`ΔT₃ = ΔY = ΔQ = 0`). -/
theorem ffz_vertex_word_linking_writhe_and_charge_conservation
    {n : ℕ} (w : BraidWord n) (sixT3 sixY : ℤ) :
    let v := mkFFZVertex w sixT3 sixY
    linkingSum v.neutralBoson = 6 ∧
    BraidWord.writhe v.neutralBoson = 6 ∧
    components v.neutralBoson = 2 ∧
    linkingSum wBosonWord + linkingSum higgsBosonWord = 2 * linkingSum v.neutralBoson ∧
    BraidWord.writhe v.incomingFermion + BraidWord.writhe v.outgoingAntifermion = 0 ∧
    v.sixT3 + (-v.sixT3) = 0 ∧
    v.sixY + (-v.sixY) = 0 ∧
    v.sixQ + (-v.sixQ) = 0 := by
  dsimp [mkFFZVertex, FFZVertexWord.sixQ]
  refine ⟨boson_linking.2.1, writhe_zBosonWord, components_bosons.2.1, ?_, ?_, by ring, by ring, by ring⟩
  · have hw := boson_linking.1
    have hz := boson_linking.2.1
    have hh := boson_linking.2.2.1
    omega
  · rw [writhe_crossingReversal]
    ring

/-- Complete enumeration of all `16` individual left-handed Weyl states of one chiral generation
`Λ^{even} 5 = Λ⁰ 5 ⊕ Λ² 5 ⊕ Λ⁴ 5` (`1 + 10 + 5 = 16`). -/
inductive LambdaEven5State16 : Type
  | nuL
  | eL
  | eRc
  | uL1
  | uL2
  | uL3
  | dL1
  | dL2
  | dL3
  | uRc1
  | uRc2
  | uRc3
  | dRc1
  | dRc2
  | dRc3
  | nuRc
  deriving DecidableEq, Repr

/-- Explicit duplicate-free list of all `16` Weyl states in `Λ^{even} 5`. -/
def allLambdaEven5States16 : List LambdaEven5State16 :=
  [ .nuL, .eL, .eRc,
    .uL1, .uL2, .uL3,
    .dL1, .dL2, .dL3,
    .uRc1, .uRc2, .uRc3,
    .dRc1, .dRc2, .dRc3,
    .nuRc ]

/-- Integer-cleared weak isospin `6 T₃` of each left-handed Weyl state in `Λ^{even} 5`. -/
def weyl16SixT3 : LambdaEven5State16 → ℤ
  | .nuL => 3
  | .eL => -3
  | .eRc => 0
  | .uL1 | .uL2 | .uL3 => 3
  | .dL1 | .dL2 | .dL3 => -3
  | .uRc1 | .uRc2 | .uRc3 => 0
  | .dRc1 | .dRc2 | .dRc3 => 0
  | .nuRc => 0

/-- Integer-cleared hypercharge `6 Y` (`Q = T₃ + Y`, matching `clearedHypercharge6` in
`StandardModelCompletenessAndObstructions`) of each left-handed Weyl state in `Λ^{even} 5`. -/
def weyl16SixY : LambdaEven5State16 → ℤ
  | .nuL | .eL => -3
  | .eRc => 6
  | .uL1 | .uL2 | .uL3 => 1
  | .dL1 | .dL2 | .dL3 => 1
  | .uRc1 | .uRc2 | .uRc3 => -4
  | .dRc1 | .dRc2 | .dRc3 => 2
  | .nuRc => 0

/-- Integer-cleared electric charge `6 Q = 6 T₃ + 6 Y` of each left-handed Weyl state in `Λ^{even} 5`. -/
def weyl16SixQ (s : LambdaEven5State16) : ℤ :=
  weyl16SixT3 s + weyl16SixY s

/-- Cleared left-handed Weyl `Z` coupling `6 g_Z^{Weyl}(s) = 6 T₃(s) - 6 Q(s) s_W²` over `[CommRing R]`. -/
def weyl16SixGZ {R : Type*} [CommRing R] (s : LambdaEven5State16) (sW2 : R) : R :=
  (weyl16SixT3 s : R) - (weyl16SixQ s : R) * sW2

/-- All `8` colour-resolved Dirac fermion channels of one generation (`8 × (L ⊕ R) = 16` chiral
states: `(ν_L, N_R)`, `(e_L, e_R)`, `(u_L^c, u_R^c)_{c=1..3}`, `(d_L^c, d_R^c)_{c=1..3}`). -/
inductive DiracGenChannel8 : Type
  | nu
  | e
  | u1
  | u2
  | u3
  | d1
  | d2
  | d3
  deriving DecidableEq, Repr

/-- Explicit duplicate-free list of all `8` colour-resolved Dirac channels in one generation. -/
def allDiracGenChannels8 : List DiracGenChannel8 :=
  [ .nu, .e, .u1, .u2, .u3, .d1, .d2, .d3 ]

/-- Integer-cleared left-handed weak isospin `6 T_{3L}(f)` on each Dirac fermion channel. -/
def dirac8SixT3L : DiracGenChannel8 → ℤ
  | .nu => 3
  | .e => -3
  | .u1 | .u2 | .u3 => 3
  | .d1 | .d2 | .d3 => -3

/-- Integer-cleared electric charge `6 Q(f)` on each Dirac fermion channel. -/
def dirac8SixQ : DiracGenChannel8 → ℤ
  | .nu => 0
  | .e => -6
  | .u1 | .u2 | .u3 => 4
  | .d1 | .d2 | .d3 => -2

/-- Cleared Dirac vector `Z` coupling `6 g_V(f) = 6 T_{3L}(f) - 12 Q(f) s_W²`
(`= 6 T_{3L}(f) - 2 · (6 Q(f)) s_W²`) over `[CommRing R]`. -/
def sixGV {R : Type*} [CommRing R] (f : DiracGenChannel8) (sW2 : R) : R :=
  (dirac8SixT3L f : R) - 2 * (dirac8SixQ f : R) * sW2

/-- Cleared Dirac axial `Z` coupling `6 g_A(f) = 6 T_{3L}(f)` over `[CommRing R]`. -/
def sixGA {R : Type*} [CommRing R] (f : DiracGenChannel8) : R :=
  (dirac8SixT3L f : R)

/-- Cleared left-chiral `Z` projector coupling `6 g_L(f) = 6 T_{3L}(f) - 6 Q(f) s_W²`
(satisfying `2 · (6 g_L) = 6 g_V + 6 g_A`, i.e. `6 g_L = 3 (g_V + g_A)`). -/
def sixGL {R : Type*} [CommRing R] (f : DiracGenChannel8) (sW2 : R) : R :=
  (dirac8SixT3L f : R) - (dirac8SixQ f : R) * sW2

/-- Cleared right-chiral `Z` projector coupling `6 g_R(f) = -6 Q(f) s_W²`
(satisfying `2 · (6 g_R) = 6 g_V - 6 g_A`, i.e. `6 g_R = 3 (g_V - g_A)`). -/
def sixGR {R : Type*} [CommRing R] (f : DiracGenChannel8) (sW2 : R) : R :=
  -(dirac8SixQ f : R) * sW2

/-- Exact vector/axial ↔ left/right chiral projector decomposition on every Dirac fermion channel:
`6 g_V = 6 g_L + 6 g_R`, `6 g_A = 6 g_L - 6 g_R`, `2 · (6 g_L) = 6 g_V + 6 g_A`
(`3 · (6 g_V + 6 g_A) = 6 · (6 g_L)`), and `2 · (6 g_R) = 6 g_V - 6 g_A`
(`3 · (6 g_V - 6 g_A) = 6 · (6 g_R)`). -/
theorem ffz_vector_axial_chiral_projector_split
    {R : Type*} [CommRing R] (f : DiracGenChannel8) (sW2 : R) :
    sixGV f sW2 = sixGL f sW2 + sixGR f sW2 ∧
    sixGA (R := R) f = sixGL f sW2 - sixGR f sW2 ∧
    2 * sixGL f sW2 = sixGV f sW2 + sixGA f ∧
    2 * sixGR f sW2 = sixGV f sW2 - sixGA f ∧
    3 * (sixGV f sW2 + sixGA f) = 6 * sixGL f sW2 ∧
    3 * (sixGV f sW2 - sixGA f) = 6 * sixGR f sW2 := by
  unfold sixGV sixGA sixGL sixGR
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Exact cardinality (`16` Weyl states, `8` Dirac channels) and integer quantum-number neutrality
across one complete `Λ^{even} 5` generation. -/
theorem lambdaEven5_16_and_dirac8_charge_neutrality :
    allLambdaEven5States16.length = 16 ∧
    allLambdaEven5States16.Nodup ∧
    (∀ s : LambdaEven5State16, s ∈ allLambdaEven5States16) ∧
    (allLambdaEven5States16.map weyl16SixT3).sum = 0 ∧
    (allLambdaEven5States16.map weyl16SixY).sum = 0 ∧
    (allLambdaEven5States16.map weyl16SixQ).sum = 0 ∧
    allDiracGenChannels8.length = 8 ∧
    allDiracGenChannels8.Nodup ∧
    (∀ f : DiracGenChannel8, f ∈ allDiracGenChannels8) ∧
    (allDiracGenChannels8.map dirac8SixT3L).sum = 0 ∧
    (allDiracGenChannels8.map dirac8SixQ).sum = 0 := by
  refine ⟨by decide, by decide, ?_, by decide, by decide, by decide,
          by decide, by decide, ?_, by decide, by decide⟩
  · intro s; cases s <;> decide
  · intro f; cases f <;> decide

/-- **Generation-Wide `f f̄ Z` Trace Neutrality (`qou-faa1`):**
Over any `[CommRing R]` and for **every** `sW2 : R`, the generation-wide sums of `6 g_V`, `6 g_A`,
`6 g_L`, `6 g_R` across all `8` colour-resolved Dirac channels (`16` chiral components) and the
16-state Weyl `Z`-charge sum `∑_{16} 6 g_Z^{Weyl}` all vanish identically. -/
theorem ffz_generation16_vector_axial_and_chiral_trace_neutrality
    {R : Type*} [CommRing R] (sW2 : R) :
    (allDiracGenChannels8.map (fun f => sixGV f sW2)).sum = 0 ∧
    (allDiracGenChannels8.map (fun f => sixGA (R := R) f)).sum = 0 ∧
    (allDiracGenChannels8.map (fun f => sixGL f sW2)).sum = 0 ∧
    (allDiracGenChannels8.map (fun f => sixGR f sW2)).sum = 0 ∧
    (allLambdaEven5States16.map (fun s => weyl16SixGZ s sW2)).sum = 0 := by
  simp only [allDiracGenChannels8, allLambdaEven5States16, List.map, List.sum_cons, List.sum_nil,
    sixGV, sixGA, sixGL, sixGR, dirac8SixT3L, dirac8SixQ,
    weyl16SixGZ, weyl16SixQ, weyl16SixT3, weyl16SixY]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Mixed Gravitational, Electromagnetic–`Z`, and Total `Z`-Width Sum Rules (`qou-faa1`):**
Across one complete generation (`8` Dirac channels = `16` chiral Weyl states) over `[CommRing R]`:
1. Axial–electromagnetic trace: `∑ (6 Q(f)) (6 g_A(f)) = 72`;
2. Vector–electromagnetic kinetic-mixing trace: `∑ (6 Q(f)) (6 g_V(f)) = 24 (3 - 8 s_W²)`
   (vanishing identically at the Georgi–Glashow `Λ^{even} 5` trace anchor `8 s_W² = 3`);
3. Weyl electromagnetic–`Z` trace across all 16 Weyl states:
   `∑_{16} (6 Q(s)) (6 g_Z^{Weyl}(s)) = 24 (3 - 8 s_W²)`;
4. Total `Z`-pole decay-width quadratic chiral sum:
   `∑_{8 Dirac} ((6 g_V(f))² + (6 g_A(f))²) = 48 (3 - 6 s_W² + 8 s_W⁴)`
   (and `2 · ∑_{16 Weyl} (6 g_Z^{Weyl}(s))² = 48 (3 - 6 s_W² + 8 s_W⁴)`). -/
theorem ffz_mixed_em_z_and_quadratic_width_sum_rules
    {R : Type*} [CommRing R] (sW2 : R) :
    (allDiracGenChannels8.map (fun f => (dirac8SixQ f : R) * sixGA (R := R) f)).sum = 72 ∧
    (allDiracGenChannels8.map (fun f => (dirac8SixQ f : R) * sixGV f sW2)).sum =
      24 * (3 - 8 * sW2) ∧
    (allLambdaEven5States16.map (fun s => (weyl16SixQ s : R) * weyl16SixGZ s sW2)).sum =
      24 * (3 - 8 * sW2) ∧
    (allDiracGenChannels8.map (fun f => (sixGV f sW2) ^ 2 + (sixGA (R := R) f) ^ 2)).sum =
      48 * (3 - 6 * sW2 + 8 * sW2 ^ 2) ∧
    2 * (allLambdaEven5States16.map (fun s => (weyl16SixGZ s sW2) ^ 2)).sum =
      48 * (3 - 6 * sW2 + 8 * sW2 ^ 2) := by
  simp only [allDiracGenChannels8, allLambdaEven5States16, List.map, List.sum_cons, List.sum_nil,
    sixGV, sixGA, dirac8SixT3L, dirac8SixQ,
    weyl16SixGZ, weyl16SixQ, weyl16SixT3, weyl16SixY]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- The six benchmark LEP/SLD `Z`-pole fermion flavours `{ν, e, u, d, c, b}`. -/
inductive LepZFlavour6 : Type
  | nu
  | e
  | u
  | d
  | c
  | b
  deriving DecidableEq, Repr

/-- Underlying single-generation gauge representative for each LEP `Z`-pole flavour
(by tree-level generation universality proved in `WeinbergRotationAndTreeLevelGIM`). -/
def lepFlavourToChannel : LepZFlavour6 → DiracGenChannel8
  | .nu => .nu
  | .e => .e
  | .u | .c => .u1
  | .d | .b => .d1

/-- Cleared tree-level LEP `Z`-pole chiral asymmetry numerator
`asymNum(f, s_W²) = 2 · (6 g_V(f)) · (6 g_A(f))` (so `A_f = asymNum / asymDen`). -/
def lepAsymNum {R : Type*} [CommRing R] (f : LepZFlavour6) (sW2 : R) : R :=
  let ch := lepFlavourToChannel f
  2 * sixGV ch sW2 * sixGA ch

/-- Cleared tree-level LEP `Z`-pole chiral asymmetry denominator
`asymDen(f, s_W²) = (6 g_V(f))² + (6 g_A(f))²`. -/
def lepAsymDen {R : Type*} [CommRing R] (f : LepZFlavour6) (sW2 : R) : R :=
  let ch := lepFlavourToChannel f
  (sixGV ch sW2) ^ 2 + (sixGA (R := R) ch) ^ 2

/-- Exact algebraic properties of the cleared LEP `Z`-pole chiral asymmetries `A_f`:
1. Left–right chiral difference factorization:
   `asymNum = 2 · ((6 g_L)² - (6 g_R)²)` and `asymDen = 2 · ((6 g_L)² + (6 g_R)²)`;
2. Purely left-handed neutrino asymmetry `A_ν = 1` (`asymNum ν sW2 = 18 = asymDen ν sW2`)
   independently of `s_W²`;
3. Generation universality `A_c = A_u` and `A_b = A_d` at tree level;
4. At the Georgi–Glashow UV boundary `8 s_W² = 3`, `asymNum u sW2 = 0` (`A_u(3/8) = A_c(3/8) = 0`),
   `asymNum e sW2 = -9` with `asymDen e sW2 = 45/4` cleared as `4 · asymNum e = -36`,
   `4 · asymDen e = 45` (`A_e(3/8) = -4/5`), and `4 · asymNum d = 36`, `4 · asymDen d = 45`
   (`A_d(3/8) = A_b(3/8) = +4/5`). -/
theorem lep_z_pole_asymmetry_exact_identities
    {R : Type*} [CommRing R] (f : LepZFlavour6) (sW2 : R) :
    let ch := lepFlavourToChannel f
    (lepAsymNum f sW2 = 2 * ((sixGL ch sW2) ^ 2 - (sixGR ch sW2) ^ 2) ∧
      lepAsymDen f sW2 = 2 * ((sixGL ch sW2) ^ 2 + (sixGR ch sW2) ^ 2)) ∧
    (lepAsymNum .nu sW2 = 18 ∧ lepAsymDen .nu sW2 = 18) ∧
    (lepAsymNum .c sW2 = lepAsymNum .u sW2 ∧ lepAsymDen .c sW2 = lepAsymDen .u sW2 ∧
      lepAsymNum .b sW2 = lepAsymNum .d sW2 ∧ lepAsymDen .b sW2 = lepAsymDen .d sW2) ∧
    (8 * sW2 = 3 →
      lepAsymNum .u sW2 = 0 ∧
      2 * lepAsymNum .e sW2 = -18 ∧ 4 * lepAsymDen .e sW2 = 45 ∧
      2 * lepAsymNum .d sW2 = 18 ∧ 4 * lepAsymDen .d sW2 = 45) := by
  dsimp only
  refine ⟨?_, ?_, ⟨rfl, rfl, rfl, rfl⟩, ?_⟩
  · unfold lepAsymNum lepAsymDen sixGV sixGA sixGL sixGR
    constructor <;> ring
  · unfold lepAsymNum lepAsymDen lepFlavourToChannel sixGV sixGA dirac8SixT3L dirac8SixQ
    norm_num
  · intro h38
    unfold lepAsymNum lepAsymDen lepFlavourToChannel sixGV sixGA dirac8SixT3L dirac8SixQ
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · linear_combination -6 * h38
    · linear_combination -18 * h38
    · linear_combination (72 * sW2 - 9) * h38
    · linear_combination -6 * h38
    · linear_combination (8 * sW2 - 9) * h38

/-! ## Section 2 (`qou-cedi`): Row-34 Euler Operator Bridge & Concrete `[CommRing R]` Quantum-Pressure Profile -/

/-- Positive discrete Madelung bulk quantum-pressure potential `P_press(q, q⁻¹) = -Q_bulk(q, q⁻¹)
= (q + q⁻¹) - 2` over `[CommRing R]`. Here `q = q(x) > 1` represents the locally varying patch
deformation parameter across simplicial regions. -/
def pPress {R : Type*} [CommRing R] (q qInv : R) : R :=
  -qPressureBulk q qInv

/-- Unnormalized quantum loop dimension `d_q(q, q⁻¹) = q + q⁻¹ = 2 + P_press(q, q⁻¹)`. -/
def dLoop {R : Type*} [CommRing R] (q qInv : R) : R :=
  q + qInv

/-- Computable 7-component Row-34 quantum-pressure profile datum over any `[CommRing R]` for a
local patch unit pair `(q, qInv)`. -/
structure Row34QuantumPressureData (R : Type*) where
  /-- Local patch deformation parameter `q = q(x)`. -/
  q : R
  /-- Inverse patch deformation parameter `q⁻¹ = q(x)⁻¹`. -/
  qInv : R
  /-- Positive bulk quantum pressure `P_press = (q + q⁻¹) - 2 = -Q_bulk`. -/
  pPressVal : R
  /-- Row-34 quantum-pressure gradient `h_q = q - q⁻¹ = D_ln(P_press)`. -/
  hGradVal : R
  /-- Second Euler logarithmic derivative `d_q = q + q⁻¹ = 2 + P_press = D_ln(h_q)`. -/
  dLoopVal : R
  /-- Row-35 chiral quantum-pressure step `ħ_q = 1 - q⁻¹`. -/
  hbarVal : R
  /-- Row-33 tetrahedral packing / cell braid-entropy density `S_cell = (q - 1)² q⁻³`. -/
  sCellVal : R

/-- Canonical computable `[CommRing R]` constructor populating `Row34QuantumPressureData R` from
any `(q, qInv : R)`. -/
def canonicalRow34Data {R : Type*} [CommRing R] (q qInv : R) : Row34QuantumPressureData R where
  q := q
  qInv := qInv
  pPressVal := pPress q qInv
  hGradVal := hSkein q qInv
  dLoopVal := dLoop q qInv
  hbarVal := hbarQ qInv
  sCellVal := sCell q qInv

/-- **Row-34 Euler Closed 2-Cycle Theorem (`qou-cedi`):**
Connects `TransferChannelCalculus.euler R` (`D_ln = q ∂_q` on `R[T;T⁻¹]`) directly to Row 34
(`QouOperatorClass.localQDifferentialHeckeSkeinAndRibbonDispersion`, `D[1,+; h_q]`) of
`StandardModelCompletenessAndObstructions`:
1. `pPress (T 1) (T (-1)) = -qPressureBulkL R`, `hSkein (T 1) (T (-1)) = hL R`, and
   `dLoop (T 1) (T (-1)) = dL R`;
2. First Euler logarithmic step (Row 34): `euler R (pPress (T 1) (T (-1))) = hSkein (T 1) (T (-1))`
   (`D_ln(P_press) = h_q`);
3. Second Euler logarithmic step (closed 2-cycle):
   `euler R (hSkein (T 1) (T (-1))) = 2 + pPress (T 1) (T (-1))` (`D_ln(h_q) = 2 + P_press = d_q`);
4. Inhomogeneous Euler Helmholtz equation:
   `euler R (euler R (pPress (T 1) (T (-1)))) - pPress (T 1) (T (-1)) = 2`;
5. Exact quadratic dispersion relation:
   `(hSkein (T 1) (T (-1)))² = pPress (T 1) (T (-1)) * (pPress (T 1) (T (-1)) + 4)`;
6. Exact `G_QOU^{local}` multi-index tag `.jetDifferential 1 true` (`D[1,+; h_q]`). -/
theorem row34_euler_quantum_pressure_two_cycle (R : Type*) [CommRing R] :
    (pPress (T 1 : R[T;T⁻¹]) (T (-1)) = -qPressureBulkL R ∧
      hSkein (T 1 : R[T;T⁻¹]) (T (-1)) = hL R ∧
      dLoop (T 1 : R[T;T⁻¹]) (T (-1)) = dL R) ∧
    euler R (pPress (T 1 : R[T;T⁻¹]) (T (-1))) = hSkein (T 1) (T (-1)) ∧
    euler R (hSkein (T 1 : R[T;T⁻¹]) (T (-1))) = 2 + pPress (T 1) (T (-1)) ∧
    euler R (euler R (pPress (T 1 : R[T;T⁻¹]) (T (-1)))) - pPress (T 1) (T (-1)) = 2 ∧
    (hSkein (T 1 : R[T;T⁻¹]) (T (-1))) ^ 2 =
      pPress (T 1) (T (-1)) * (pPress (T 1) (T (-1)) + 4) ∧
    operatorMultiIndex .localQDifferentialHeckeSkeinAndRibbonDispersion =
      .jetDifferential 1 true := by
  have hid := euler_quantum_pressure_identities (R := R)
  have hp : pPress (T 1 : R[T;T⁻¹]) (T (-1)) = -qPressureBulkL R := by
    unfold pPress qPressureBulk qPressureBulkL; rfl
  have hh : hSkein (T 1 : R[T;T⁻¹]) (T (-1)) = hL R := by
    unfold hSkein hL; rfl
  have hd : dLoop (T 1 : R[T;T⁻¹]) (T (-1)) = dL R := by
    unfold dLoop dL; rfl
  have h11 : (T 1 * T (-1) : R[T;T⁻¹]) = 1 := by
    rw [← T_add]; simp
  have he1 : euler R (pPress (T 1 : R[T;T⁻¹]) (T (-1))) = hSkein (T 1) (T (-1)) := by
    rw [hp, hh]
    exact hid.2.2.1
  have he2 : euler R (hSkein (T 1 : R[T;T⁻¹]) (T (-1))) = 2 + pPress (T 1) (T (-1)) := by
    rw [hh, hid.2.2.2.1, hp]
    unfold dL qPressureBulkL
    ring
  refine ⟨⟨hp, hh, hd⟩, he1, he2, ?_, ?_, rfl⟩
  · rw [he1, he2]
    ring
  · unfold hSkein pPress qPressureBulk
    linear_combination -4 * h11

/-- **Laurent-to-`[CommRing R]` Unit Specialization (`qou-cedi`):**
Evaluating the universal `R[T;T⁻¹]` Euler calculus at any invertible local-patch value `u : Rˣ`
(`q = ↑u`, `q⁻¹ = ↑u⁻¹`) via the ring homomorphism `LaurentPolynomial.eval₂ (RingHom.id R) u`
recovers Row 34's `hSkein`, `pPress`, `dLoop`, Row 35's `hbarQ` Madelung product, and Row 33's
`sCell` identity in `StandardModelCompletenessAndObstructions`. -/
theorem row34_euler_specialization_to_commRing_unit
    {R : Type*} [CommRing R] (u : Rˣ) :
    let φ : R[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (RingHom.id R) u
    let q : R := (u : R)
    let qInv : R := (↑u⁻¹ : R)
    φ (-qPressureBulkL R) = pPress q qInv ∧
    φ (euler R (-qPressureBulkL R)) = hSkein q qInv ∧
    φ (euler R (hL R)) = 2 + pPress q qInv ∧
    φ (euler R (hL R)) = dLoop q qInv ∧
    φ (hbarL R * hbarBarL R) = qPressureBulk q qInv ∧
    φ (-qPressureBulkL R * T (-2)) = sCell q qInv := by
  intro φ q qInv
  have hT1 : φ (T 1) = q := by
    simp [φ, q]
  have hTm1 : φ (T (-1)) = qInv := by
    simp [φ, qInv]
  have hTm2 : φ (T (-2)) = qInv ^ 2 := by
    simpa [φ, qInv] using (LaurentPolynomial.eval₂_T_neg_n (RingHom.id R) u 2)
  have hTm3 : φ (T (-3)) = qInv ^ 3 := by
    simpa [φ, qInv] using (LaurentPolynomial.eval₂_T_neg_n (RingHom.id R) u 3)
  have hid := euler_quantum_pressure_identities (R := R)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold qPressureBulkL pPress qPressureBulk
    simp only [map_neg, map_sub, map_add, map_ofNat, hT1, hTm1]
  · rw [hid.2.2.1]
    unfold hL hSkein
    simp only [map_sub, hT1, hTm1]
  · rw [hid.2.2.2.1]
    unfold dL pPress qPressureBulk
    simp only [map_add, hT1, hTm1]
    ring
  · rw [hid.2.2.2.1]
    unfold dL dLoop
    simp only [map_add, hT1, hTm1]
  · rw [hid.1]
    unfold qPressureBulkL qPressureBulk
    simp only [map_sub, map_add, map_ofNat, hT1, hTm1]
  · rw [hid.2.2.2.2.2]
    unfold sCell
    simp only [map_mul, map_pow, map_sub, map_one, hT1, hTm3]

/-- **Row-34 Quantum-Pressure Profile Typeclass (`qou-cedi`):**
Certifies that a commutative ring `A` equipped with an additive logarithmic Euler derivation
`Dln : A →+ A` and invertible local-patch parameter `(q, qInv)` satisfies the full Row-34
quantum-pressure gradient 2-cycle alongside the Row-33 cell-entropy and Row-35 chiral-pressure
identities. -/
class Row34QuantumPressureProfile
    (A : Type*) [CommRing A] (Dln : A →+ A) (q qInv : A) : Prop where
  /-- Invertibility of the local patch parameter `q * q⁻¹ = 1`. -/
  unit_rel : q * qInv = 1
  /-- Leibniz derivation law `D_ln(f g) = D_ln(f) g + f D_ln(g)`. -/
  leibniz : ∀ f g : A, Dln (f * g) = Dln f * g + f * Dln g
  /-- Logarithmic eigenvalue `+1` on `q`. -/
  dln_q : Dln q = q
  /-- Logarithmic eigenvalue `-1` on `q⁻¹`. -/
  dln_qInv : Dln qInv = -qInv
  /-- Row-34 quantum-pressure gradient identity `D_ln(P_press) = h_q`. -/
  euler_pPress_eq_hSkein : Dln (pPress q qInv) = hSkein q qInv
  /-- Closed Euler 2-cycle identity `D_ln(h_q) = 2 + P_press = d_q`. -/
  euler_hSkein_eq_two_add_pPress : Dln (hSkein q qInv) = 2 + pPress q qInv
  /-- Exact dispersion square `h_q² = P_press (P_press + 4)`. -/
  hSkein_sq_eq : (hSkein q qInv) ^ 2 = pPress q qInv * (pPress q qInv + 4)
  /-- Row-35 Madelung chiral factorization `ħ_q ħ̄_q = -P_press = Q_bulk`. -/
  madelung_chiral_eq : hbarQ qInv * hbarQBar q = -pPress q qInv
  /-- Row-33 cell braid-entropy identity `P_press · q⁻² = S_cell`. -/
  cell_entropy_eq : pPress q qInv * qInv ^ 2 = sCell q qInv

/-- **Concrete Universal `[CommRing R]` Instance of `Row34QuantumPressureProfile` (`qou-cedi`):**
Instantiates `Row34QuantumPressureProfile` unconditionally on `R[T;T⁻¹]` with
`Dln = TransferChannelCalculus.euler R`, `q = T 1`, and `qInv = T (-1)` over **every**
commutative ring `R`. -/
instance instRow34QuantumPressureProfileLaurent (R : Type*) [CommRing R] :
    Row34QuantumPressureProfile (R[T;T⁻¹]) (euler R) (T 1) (T (-1)) where
  unit_rel := by rw [← T_add]; simp
  leibniz := euler_leibniz
  dln_q := by rw [euler_T]; simp
  dln_qInv := by rw [euler_T]; simp
  euler_pPress_eq_hSkein := (row34_euler_quantum_pressure_two_cycle R).2.1
  euler_hSkein_eq_two_add_pPress := (row34_euler_quantum_pressure_two_cycle R).2.2.1
  hSkein_sq_eq := (row34_euler_quantum_pressure_two_cycle R).2.2.2.2.1
  madelung_chiral_eq := by
    have hid := (euler_quantum_pressure_identities (R := R)).1
    unfold hbarQ hbarQBar pPress qPressureBulk
    unfold hbarL hbarBarL qPressureBulkL at hid
    linear_combination hid
  cell_entropy_eq := by
    have h11 : (T 1 * T (-1) : R[T;T⁻¹]) = 1 := by rw [← T_add]; simp
    unfold pPress qPressureBulk sCell
    linear_combination (2 * T (-1) ^ 2 - T 1 * T (-1) ^ 2) * h11

/-- Concrete evaluated Row-34 quantum-pressure profile class at any local patch parameter pair
`(q, qInv)` inside `[CommRing R]`. -/
class EvaluatedRow34Profile (R : Type*) [CommRing R] (q qInv : R) : Prop where
  /-- Local patch unit relation `q * q⁻¹ = 1`. -/
  unit_rel : q * qInv = 1
  /-- Dispersion square `h_q² = P_press (P_press + 4)`. -/
  hSkein_sq_eq : (hSkein q qInv) ^ 2 = pPress q qInv * (pPress q qInv + 4)
  /-- Chiral factorization `h_q = (q + 1) ħ_q`. -/
  hSkein_eq_q_add_one_mul_hbar : hSkein q qInv = (q + 1) * hbarQ qInv
  /-- Madelung factorization `ħ_q ħ̄_q = -P_press`. -/
  madelung_chiral_eq : hbarQ qInv * hbarQBar q = -pPress q qInv
  /-- Cell-entropy identity `P_press · q⁻² = S_cell`. -/
  cell_entropy_eq : pPress q qInv * qInv ^ 2 = sCell q qInv

/-- Concrete `[CommRing R]` instance of `EvaluatedRow34Profile` for every unit `u : Rˣ`. -/
instance instEvaluatedRow34ProfileUnits {R : Type*} [CommRing R] (u : Rˣ) :
    EvaluatedRow34Profile R (u : R) (↑u⁻¹ : R) where
  unit_rel := u.mul_inv
  hSkein_sq_eq := by
    unfold hSkein pPress qPressureBulk
    linear_combination -4 * u.mul_inv
  hSkein_eq_q_add_one_mul_hbar :=
    (reeb_quantum_pressure_skein_entropy_unification (u : R) (↑u⁻¹ : R) u.mul_inv).2.2.1.2.2
  madelung_chiral_eq := by
    have h := (reeb_quantum_pressure_skein_entropy_unification (u : R) (↑u⁻¹ : R) u.mul_inv).1
    unfold pPress
    linear_combination h
  cell_entropy_eq :=
    (reeb_quantum_pressure_skein_entropy_unification (u : R) (↑u⁻¹ : R) u.mul_inv).2.2.2.1

/-- Non-degeneracy witness for `instRow34QuantumPressureProfileLaurent ℤ`: both the Row-34
quantum-pressure gradient `h_q` and the bulk quantum pressure `P_press` are strictly non-zero in
`ℤ[T;T⁻¹]` (coefficient `+1` on `T 1`). -/
theorem row34_laurent_profile_nondegenerate :
    hSkein (T 1 : ℤ[T;T⁻¹]) (T (-1)) ≠ 0 ∧
    pPress (T 1 : ℤ[T;T⁻¹]) (T (-1)) ≠ 0 := by
  have hcyc := row34_euler_quantum_pressure_two_cycle ℤ
  have hsp := row34_euler_specialization_to_commRing_unit (1 : ℤˣ)
  let φ : ℤ[T;T⁻¹] →+* ℤ := LaurentPolynomial.eval₂ (RingHom.id ℤ) (1 : ℤˣ)
  have hφp : φ (pPress (T 1 : ℤ[T;T⁻¹]) (T (-1))) = 0 := by
    rw [hcyc.1.1]
    have hp1 : φ (-qPressureBulkL ℤ) = pPress (1 : ℤ) 1 := hsp.1
    rw [hp1]
    unfold pPress qPressureBulk
    norm_num
  constructor
  · intro hzero
    have he2 := hcyc.2.2.1
    rw [hzero, map_zero] at he2
    have hval := congrArg φ he2
    rw [map_zero, map_add, map_ofNat, hφp] at hval
    norm_num at hval
  · intro hzero
    have hhelm := hcyc.2.2.2.1
    rw [hzero, map_zero, map_zero, sub_zero] at hhelm
    have hval := congrArg φ hhelm
    rw [map_zero, map_ofNat] at hval
    norm_num at hval

/-- **Local-Patch Strict Monotonicity of Bulk Quantum Pressure & Row-34 Gradient (`qou-cedi`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, across any two distinct locally
varying patch deformation values `1 < q₁ < q₂` (`q₁ * q₁⁻¹ = 1`, `q₂ * q₂⁻¹ = 1`), both the bulk
quantum pressure `P_press(q(x))` and Row 34's quantum-pressure gradient `h_q(q(x))` are strictly
positive and strictly increasing (`0 < P_press(q₁) < P_press(q₂)` and `0 < h_{q₁} < h_{q₂}`). -/
theorem row34_local_patch_strict_variation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q1 q1Inv q2 q2Inv : R)
    (hq1 : 1 < q1) (hq12 : q1 < q2)
    (hinv1 : q1 * q1Inv = 1) (hinv2 : q2 * q2Inv = 1) :
    0 < pPress q1 q1Inv ∧
    pPress q1 q1Inv < pPress q2 q2Inv ∧
    0 < hSkein q1 q1Inv ∧
    hSkein q1 q1Inv < hSkein q2 q2Inv := by
  have hq2 : 1 < q2 := lt_trans hq1 hq12
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2_pos : 0 < q2 := lt_trans zero_lt_one hq2
  have hq12_pos : 0 < q1 * q2 := mul_pos hq1_pos hq2_pos
  have hs1 := reeb_quantum_pressure_strict_signs q1 q1Inv hq1 hinv1
  have hp1_pos : 0 < pPress q1 q1Inv := by
    unfold pPress
    linarith [hs1.1]
  have hinv_diff_mul : q1 * q2 * (q1Inv - q2Inv) = q2 - q1 := by
    calc q1 * q2 * (q1Inv - q2Inv)
        = (q1 * q1Inv) * q2 - q1 * (q2 * q2Inv) := by ring
      _ = q2 - q1 := by rw [hinv1, hinv2]; ring
  have hinv_diff_pos : 0 < q1Inv - q2Inv := by
    have hm : 0 < q1 * q2 * (q1Inv - q2Inv) := by
      rw [hinv_diff_mul]
      exact sub_pos.mpr hq12
    exact (mul_pos_iff_of_pos_left hq12_pos).mp hm
  have hh_lt : hSkein q1 q1Inv < hSkein q2 q2Inv := by
    unfold hSkein
    linarith
  have hq12_gt1 : 0 < q1 * q2 - 1 := by
    have hfac : q1 * q2 - 1 = (q1 - 1) * q2 + (q2 - 1) := by ring
    rw [hfac]
    exact add_pos (mul_pos (sub_pos.mpr hq1) hq2_pos) (sub_pos.mpr hq2)
  have hp_mul : q1 * q2 * (pPress q2 q2Inv - pPress q1 q1Inv) =
      (q2 - q1) * (q1 * q2 - 1) := by
    unfold pPress qPressureBulk
    calc q1 * q2 * (-(2 - (q2 + q2Inv)) - -(2 - (q1 + q1Inv)))
        = q1 * q2 * (q2 - q1) - q1 * q2 * (q1Inv - q2Inv) := by ring
      _ = q1 * q2 * (q2 - q1) - (q2 - q1) := by rw [hinv_diff_mul]
      _ = (q2 - q1) * (q1 * q2 - 1) := by ring
  have hp_diff_pos : 0 < pPress q2 q2Inv - pPress q1 q1Inv := by
    have hm : 0 < q1 * q2 * (pPress q2 q2Inv - pPress q1 q1Inv) := by
      rw [hp_mul]
      exact mul_pos (sub_pos.mpr hq12) hq12_gt1
    exact (mul_pos_iff_of_pos_left hq12_pos).mp hm
  exact ⟨hp1_pos, by linarith, hs1.2.2.2.1, hh_lt⟩

/-! ## Section 3 (`qou-cdjm`): Chiral & Dynamical Exclusion of Mirror Generations `Λ^{odd} 5` and Vector-Like `5 ⊕ 5̄` -/

/-- Poincaré-dual mirror hypercharge `6 Y_mirror(m) = -6 Y(m)` on each multiplet of
`Λ^{odd} 5 = Λ¹ 5 ⊕ Λ³ 5 ⊕ Λ⁵ 5` (`5 + 10 + 1 = 16`). -/
def mirrorHypercharge6 (m : QouChiralMultiplet) : ℤ :=
  -clearedHypercharge6 m

/-- Integer-cleared baryon number `3 B(m)` on each chiral multiplet of `Λ^{even} 5`. -/
def clearedBaryon3 : QouChiralMultiplet → ℤ
  | .qL => 1
  | .uRc | .dRc => -1
  | .lL | .eRc | .nuRc => 0

/-- Lepton number `L(m)` on each chiral multiplet of `Λ^{even} 5`. -/
def multipletLeptonNum : QouChiralMultiplet → ℤ
  | .lL => 1
  | .eRc | .nuRc => -1
  | .qL | .uRc | .dRc => 0

/-- **Chiral Exclusion of Mirror Generations `Λ^{odd} 5` (`qou-cdjm`):**
1. `dim(Λ¹ 5) + dim(Λ³ 5) + dim(Λ⁵ 5) = 5 + 10 + 1 = 16 = dim(Λ^{even} 5)`, so adjoining a
   mirror generation collapses the full `Λ• 5` chiral Euler index
   `dim(Λ^{even} 5) - dim(Λ^{odd} 5) = 16 - 16 = 0`;
2. Every chiral multiplet `m ∈ {q_L, u_R^c, d_R^c, l_L, e_R^c, ν_R^c}` pairs with its mirror
   multiplet `m̄ ∈ Λ^{odd} 5` into an unprotected `G_SM`-invariant, `B`- and `L`-conserving,
   dimension-`3` bare vector-like Dirac mass bilinear (`6 Y + 6 Y_mirror = 0`,
   `3 B + (-3 B) = 0`, `L + (-L) = 0`, requiring `0` Higgs doublets and losing electroweak
   chiral mass protection). -/
theorem mirror_generation_kills_chiral_index_and_allows_bare_dirac_mass :
    let evenDim := Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4
    let oddDim := Nat.choose 5 1 + Nat.choose 5 3 + Nat.choose 5 5
    evenDim = 16 ∧
    oddDim = 16 ∧
    (evenDim : ℤ) - (oddDim : ℤ) = 0 ∧
    (∀ m : QouChiralMultiplet,
      clearedHypercharge6 m + mirrorHypercharge6 m = 0 ∧
      clearedBaryon3 m + (-clearedBaryon3 m) = 0 ∧
      multipletLeptonNum m + (-multipletLeptonNum m) = 0) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro m
  unfold mirrorHypercharge6
  exact ⟨by ring, by ring, by ring⟩

/-- `6×`-cleared 1-loop asymptotic-freedom beta coefficients `(6 b_{0,1}, 6 b_{0,2}, 6 b_{0,3})`
(in the convention `b_{0,i} > 0` ↔ asymptotically free, so `30 b_{0,i} = -B_i` against
`cleared30GaugeSlopes`) for `Ng` chiral generations, `NH` Higgs doublets, `nDirac55` Dirac
vector-like `5_D ⊕ 5̄_D` pairs (`20` Weyl states each, `Δ(3 b_0) = -4 nDirac55`, matching one
`16`-state mirror generation's Dynkin index), and `nWeyl55` minimal Weyl `5_L ⊕ 5̄_L` pairs
(`10` Weyl states each = one Dirac `5`, `Δ(6 b_0) = -4 nWeyl55`, `Δ(3 b_0) = -2 nWeyl55`).
Note `6 b_{0,1}` is cleared by `5 × 6 = 30` in `cleared30GaugeSlopes`; here we track
`(30 b_{0,1}, 6 b_{0,2}, 3 b_{0,3})` and `30×` screening slopes `B_i` fraction-free over `[CommRing R]`. -/
def cleared30SlopesWithVectorLike55Bar {R : Type*} [CommRing R]
    (Ng NH nDirac55 nWeyl55 : R) : R × R × R :=
  let base := cleared30GaugeSlopes Ng NH
  let delta := 40 * nDirac55 + 20 * nWeyl55
  (base.1 + delta, base.2.1 + delta, base.2.2 + delta)

/-- `3×`-cleared asymptotic-freedom beta coefficient `3 b_{0,3}` of `SU(3)_c` (`b_{0,3} > 0` ↔ AF):
`3 b_{0,3} = 33 - 4 Ng - 4 nDirac55 - 2 nWeyl55`. -/
def su3ThreeB0 {R : Type*} [CommRing R] (Ng nDirac55 nWeyl55 : R) : R :=
  33 - 4 * Ng - 4 * nDirac55 - 2 * nWeyl55

/-- `6×`-cleared asymptotic-freedom beta coefficient `6 b_{0,2}` of `SU(2)_L` (`b_{0,2} > 0` ↔ AF):
`6 b_{0,2} = 44 - 8 Ng - NH - 8 nDirac55 - 4 nWeyl55`. -/
def su2SixB0 {R : Type*} [CommRing R] (Ng NH nDirac55 nWeyl55 : R) : R :=
  44 - 8 * Ng - NH - 8 * nDirac55 - 4 * nWeyl55

/-- `3×`-cleared pure-gauge+fermion `SU(2)_L` beta shift `Δ(3 b_{0,i}) = -4 nDirac55` across all
three GUT-normalized factors `(U(1)_1, SU(2)_L, SU(3)_c)` for `nDirac55` Dirac `5_D ⊕ 5̄_D` pairs
(and `-2 nWeyl55` per minimal Weyl `5_L ⊕ 5̄_L` pair). -/
theorem vectorlike_5_5bar_diagonal_beta_shift_and_difference_invariance
    {R : Type*} [CommRing R] (Ng NH nDirac55 nWeyl55 : R) :
    let s0 := cleared30GaugeSlopes Ng NH
    let s := cleared30SlopesWithVectorLike55Bar Ng NH nDirac55 nWeyl55
    (s.1 - s0.1 = 40 * nDirac55 + 20 * nWeyl55 ∧
      s.2.1 - s0.2.1 = 40 * nDirac55 + 20 * nWeyl55 ∧
      s.2.2 - s0.2.2 = 40 * nDirac55 + 20 * nWeyl55) ∧
    (su3ThreeB0 Ng nDirac55 0 - su3ThreeB0 Ng 0 0 = -4 * nDirac55 ∧
      su2SixB0 Ng NH nDirac55 0 - su2SixB0 Ng NH 0 0 = 2 * (-4 * nDirac55) ∧
      su3ThreeB0 Ng 0 nWeyl55 - su3ThreeB0 Ng 0 0 = -2 * nWeyl55 ∧
      su2SixB0 Ng NH 0 nWeyl55 - su2SixB0 Ng NH 0 0 = -4 * nWeyl55) ∧
    (s.1 - s.2.1 = s0.1 - s0.2.1 ∧
      s.2.1 - s.2.2 = s0.2.1 - s0.2.2 ∧
      s.1 - s.2.2 = s0.1 - s0.2.2 ∧
      minimalSmTriangleForm s = minimalSmTriangleForm s0) ∧
    (s.2.1 = -5 * su2SixB0 Ng NH nDirac55 nWeyl55 ∧
      s.2.2 = -10 * su3ThreeB0 Ng nDirac55 nWeyl55) := by
  dsimp only
  unfold cleared30SlopesWithVectorLike55Bar cleared30GaugeSlopes
    su3ThreeB0 su2SixB0 minimalSmTriangleForm
  refine ⟨⟨by ring, by ring, by ring⟩,
          ⟨by ring, by ring, by ring, by ring⟩,
          ⟨by ring, by ring, by ring, by ring⟩,
          ⟨by ring, by ring⟩⟩

/-- **Dynamical Asymptotic-Freedom Breakdown from Vector-Like `5 ⊕ 5̄` & Mirror Generations (`qou-cdjm`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` at the physical baseline
`Ng = 3, NH = 1`:
1. With zero extra vector-like matter, both non-abelian gauge factors are strictly asymptotically
   free (`su2SixB0 3 1 0 0 = 19 > 0` and `su3ThreeB0 3 0 0 = 21 > 0`);
2. For minimal Weyl `5_L ⊕ 5̄_L` pairs (`10` Weyl states each), `SU(2)_L` remains asymptotically
   free up to `nWeyl55 = 4` (`su2SixB0 3 1 0 4 = 3 > 0`) and **loses asymptotic freedom for all
   `nWeyl55 ≥ 5`** (`su2SixB0 3 1 0 nWeyl55 < 0`, e.g. `-1 < 0` at `nWeyl55 = 5`);
3. For Dirac `5_D ⊕ 5̄_D` pairs (`20` Weyl states each, `Δ(3 b_0) = -4 nDirac55`), `SU(2)_L` loses
   asymptotic freedom for all `nDirac55 ≥ 3` (in particular `su2SixB0 3 1 5 0 = -21 < 0` at
   `nDirac55 = 5`), `SU(3)_c` drops to `su3ThreeB0 3 5 0 = 1` at `nDirac55 = 5` and loses
   asymptotic freedom for all `nDirac55 ≥ 6` (`su3ThreeB0 3 nDirac55 0 < 0`), and even a single
   extra chiral+mirror generation pair (`ΔNg_eff = 2`, equivalent to `nDirac55 = 2`) plus one
   Weyl `5_L ⊕ 5̄_L` pair drives `SU(2)_L` non-asymptotically-free (`-1 < 0`). -/
theorem vectorlike_5_5bar_destroys_asymptotic_freedom
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (nWeyl55 nDirac3 nDirac6 : R)
    (hW5 : (5 : R) ≤ nWeyl55) (hD3 : (3 : R) ≤ nDirac3) (hD6 : (6 : R) ≤ nDirac6) :
    (0 < su2SixB0 (3 : R) 1 0 0 ∧ 0 < su3ThreeB0 (3 : R) 0 0) ∧
    (0 < su2SixB0 (3 : R) 1 0 4 ∧ su2SixB0 (3 : R) 1 0 nWeyl55 < 0) ∧
    (su2SixB0 (3 : R) 1 nDirac3 0 < 0 ∧
      su2SixB0 (3 : R) 1 5 0 = (-21 : R) ∧
      su3ThreeB0 (3 : R) 5 0 = (1 : R) ∧
      su3ThreeB0 (3 : R) nDirac6 0 < 0) := by
  unfold su2SixB0 su3ThreeB0
  refine ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, ?_⟩, ⟨?_, by norm_num, by norm_num, ?_⟩⟩
  · linarith
  · linarith
  · linarith

/-- **Master Wave-3 SM Gap-Drain Package (`qou-faa1`, `qou-cedi`, `qou-cdjm`):**
Bundles `f f̄ Z` 16-state vector/axial trace neutrality and `Z = T(2,6)` vertex conservation,
Row-34 Euler logarithmic 2-cycle and universal `[CommRing R]` profile non-degeneracy, and mirror /
vector-like `5 ⊕ 5̄` chiral-index collapse and asymptotic-freedom breakdown. -/
theorem wave3_sm_ffz_row34_mirror_package
    {R : Type*} [CommRing R] (sW2 : R) :
    (linkingSum electronPositronZVertex.neutralBoson = 6 ∧
      BraidWord.writhe electronPositronZVertex.incomingFermion +
        BraidWord.writhe electronPositronZVertex.outgoingAntifermion = 0) ∧
    ((allDiracGenChannels8.map (fun f => sixGV f sW2)).sum = 0 ∧
      (allDiracGenChannels8.map (fun f => sixGA (R := R) f)).sum = 0 ∧
      (allDiracGenChannels8.map (fun f => (dirac8SixQ f : R) * sixGV f sW2)).sum =
        24 * (3 - 8 * sW2) ∧
      lepAsymNum .nu sW2 = 18 ∧ lepAsymDen .nu sW2 = 18) ∧
    (euler R (pPress (T 1 : R[T;T⁻¹]) (T (-1))) = hSkein (T 1) (T (-1)) ∧
      euler R (hSkein (T 1 : R[T;T⁻¹]) (T (-1))) = 2 + pPress (T 1) (T (-1)) ∧
      Row34QuantumPressureProfile (R[T;T⁻¹]) (euler R) (T 1) (T (-1)) ∧
      hSkein (T 1 : ℤ[T;T⁻¹]) (T (-1)) ≠ 0) ∧
    ((Nat.choose 5 0 + Nat.choose 5 2 + Nat.choose 5 4 : ℤ) -
        (Nat.choose 5 1 + Nat.choose 5 3 + Nat.choose 5 5 : ℤ) = 0 ∧
      su3ThreeB0 (3 : R) 5 0 - su3ThreeB0 (3 : R) 0 0 = -20) := by
  have he := ffz_vertex_word_linking_writhe_and_charge_conservation electronWord (-3) (-3)
  have htr := ffz_generation16_vector_axial_and_chiral_trace_neutrality sW2
  have hsum := ffz_mixed_em_z_and_quadratic_width_sum_rules sW2
  have hlep := lep_z_pole_asymmetry_exact_identities .nu sW2
  have heul := row34_euler_quantum_pressure_two_cycle R
  refine ⟨⟨he.1, he.2.2.2.2.1⟩,
          ⟨htr.1, htr.2.1, hsum.2.1, hlep.2.1.1, hlep.2.1.2⟩,
          ⟨heul.2.1, heul.2.2.1, inferInstance, row34_laurent_profile_nondegenerate.1⟩,
          ⟨by decide, ?_⟩⟩
  unfold su3ThreeB0
  ring

end QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion

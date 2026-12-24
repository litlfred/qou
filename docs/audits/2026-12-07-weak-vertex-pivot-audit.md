# Weak-vertex non-commutative factor audit (read-only, 2026-12-07)


Owner request, 2026-12-07: *"check all uses of weak vertex, do audit"*, *"anything similar missing in compute, lean, paper?"*. Companion to `QOU/Nuclear/PivotVertexCommutation.lean` and `computations/probes/pivot_vertex_qbeta/`.

## Literature

The relations K E K⁻¹ = q² E, K F K⁻¹ = q⁻² F and the pivotal (quantum) trace tr(K ·), whose value on the fundamental is [2]_q, are standard: Kassel, *Quantum Groups* (GTM 155), §VI.1 and §XIV; Turaev, *Quantum Invariants of Knots and 3-Manifolds*, ch. I (ribbon/pivotal trace). Nothing here is new mathematics; the audit is of where the corpus uses them.
Checkout: `/home/claude/wt-sgaps` (litlfred/qou, HEAD a31eca11d9).
Paths: Lean under `folio/quantum-observable-universe/lean/QOU/`, paper under `folio/quantum-observable-universe/`, compute under `computations/`.

The checks are: (a) pivot ordering, (b) dimension count, (c) coproduct tails, (d) bar/R direction, (e) other ordering-dependent factors.
Each check gets OK, DROPPED, N/A or UNCLEAR.
Numbers are at q0 = 1.1099785827513808: q^-2 = 0.811654, [2] = 2.010897, ([2]/2)^3 = 1.016435, c = q^-2([2]/2)^3 = 0.824993, (1+o)^-2 = q^-2([2]/2)^2 = 0.820522, q^2 = 1.232052, q^4 = 1.517953.

## Summary

| layer | uses audited | DROPPED (a) | DROPPED (b) | DROPPED (c) | DROPPED (d) | DROPPED (e) | UNCLEAR (any) |
|---|---|---|---|---|---|---|---|
| Lean | 26 | 2 | 1 | 0 | 0 | 0 | 11 |
| compute | 21 | 3 | 2 | 0 | 0 | 0 | 8 |
| paper | 18 | 2 | 2 | 0 | 0 | 0 | 8 |
| **total** | **65** | **7** | **5** | **0** | **0** | **0** | **27** |

Several DROPPED rows are one defect seen in three layers. There are two independent defects:

1. The one-way vertex's q^-2 is missing from the static ε functional. The functional is used in Lean, compute and paper.
2. The per-state normaliser counts classically, so the ([2]/2)^3 factor is missing. Two side defects are also counted: the integrality claim in `beta-decay-skein-properties.md` leaves out the rank factor, and the scored number in `neutron-qvalue-symbolic.md` is stale.

No Lean `sorry` and no `axiom` occur in any audited file. Each hit was a docstring saying "no sorry". The weak-vertex results rest on hypothesis classes, listed at the end.

**Biggest open risk (d):** the side of the vertex. `PivotVertexCommutation.lean:13` calls `F = E₂₁` "the `p → n` direction". `neutron-qvalue-symbolic.md:86,100` uses "the β⁻ vertex is F", which follows the 2026-12-05 label ruling (d/e⁻ on the K = q line, so F: d→u). These two disagree, and the choice changes c by q^4 = 1.518.

---

## Lean

| # | file:line | vertex | (a) pivot | (b) dimension | (c) coproduct | (d) bar / R | (e) other |
|---|---|---|---|---|---|---|---|
| L1 | MassTheory/BetaDecay.lean:99-105 | word `T_β = σ₀σ₁⁻¹` encoded as `two_T_pn`, cleared Markov `tracedVolCleared` | N/A (2×2 transfer matrices, no K) | UNCLEAR: docstring `Q_bare = |log_q(P_dau/P_par)|·ℏ_q·m_e/3` (l.207) has a classical /3. The `(t+t⁻¹)` clearing is quantum | N/A | N/A | OK: `σ₁⁻¹ = σ₁ − (q−q⁻¹)` (l.33) |
| L2 | MassTheory/QValueTransition.lean:59 | none (mass-difference form) | N/A | N/A | N/A | N/A | N/A |
| L3 | Confinement/T35WeakVertexTrace.lean:96,103 | word `(σ₁σ₂)⁵` on W₋ | OK: braid word commutes with K^{⊗3}, so the trace is a weighted character sum | OK: `y₃=(q⁴+1)/(q²+1)²`, `y₂₁=q²/(q²+1)²` | N/A | N/A (mirror not computed here) | OK |
| L4 | Confinement/QBetaLabelBDecayChannel.lean:72-99, 240 | `weakAt σ₃ = σ₃ − h·P_L(σ₃)`, round trip `trace(Ja·W·Jb·W)` | UNCLEAR: the side is an ansatz. The opposite side `W' = q²W` multiplies the round trip by q^4 = 1.518. Plain `Matrix.trace` inside the Hecke rep | Noted: `roundTrip_B_weak_ratio` is `(2/(q²+1))² = q⁻²(2/[2])² = 0.8029` against the bare letter. The q⁻² appears here per vertex pair | N/A | UNCLEAR (see a) | OK |
| L5 | QBeta/ClaspTrace.lean:132-148 | clasp σ² (not a weak vertex) | N/A | N/A | N/A | N/A | N/A |
| L6 | StandardModel/Su2Generators.lean:176 | none: binary dihedral group Dic₃, no E/F/K | N/A | N/A | N/A | N/A | N/A |
| L7 | StandardModel/WeakDecayKMSPassivityAndCouplings.lean:104, 153, 362-380 | g_A⁽⁰⁾, V_ud, rate law | N/A | UNCLEAR: `g_A⁽⁰⁾ = (5/3)(1 − [2]⁻²)` puts the classical SU(6) 5/3 (Sym³ℚ⁴) on a q-weight. Rate `(1 + 3 g_A²)·m_e⁵` uses the classical 3. `V_ud² = [2]²/([2]²+4h²)` is quantum | N/A | N/A | N/A |
| L8 | Nuclear/FlavourWeightSplit.lean (header l.10-25; `epsFlavour_V3_eq`) | static T³ split `ε_p = q·tr_{W_p}/[2]³`, `ε_n = q⁻¹·tr_{W_n}/[2]³` | **DROPPED**: K is read at each sector's own weight. No one-way F, so the `KFK⁻¹ = q⁻²F` factor is absent: ×0.811654 | OK: ÷[2]³ is the pivotal (Markov) normaliser | N/A | OK: `epsP_bar_eq_epsN`, bar-odd | OK: `trace_commutator_eq_zero` (photon order) |
| L9 | Nuclear/FlavourDecayIsospinCommutator.lean:87 | `epsIso = −(Tr(K^{⊗3}[E,F]M_p) + Tr(K^{⊗3}[E,F]M_n))/[2]³` | **DROPPED** (same factor as L8): `[E,F]` is Cartan and commutes with K, so the round trip hides the one-way q^∓2. Internally consistent | OK | OK: `Δ(E)=E⊗K+1⊗E`, `Δ(F)=F⊗1+K⁻¹⊗F`. The tails are in the `EFp/FEn` matrices (NucleonWeightSpaceSecondOrder.lean:34-40, entries q⁻¹, q) | OK: `orientation_swap_photonPair` (l.174) | OK |
| L10 | Nuclear/DecayConjectures.lean:68-80 | classes C1 `DecayFunctionalIsWeightTrace`, C2, C3 | UNCLEAR: header l.25-28 says the vertex is `q^{∓1}J` with "placement open" | OK (÷[2]³) | N/A | N/A | N/A |
| L11 | Nuclear/SectorStateNormalisation.lean:33-45 | per-state `ε̂ = ([2]³/3)·ε_share` | N/A | **DROPPED/mixed**: the numerator is pivotal (`K^{⊗3}`) but the divisor is classical `dim W = 3`. The pivotal sector dimension `3q^{±1}` gives the zero split (l.66-70). The 2026-12-07 `([2]/2)³ = 1.016435` sits on this cell and is not formalised | N/A | OK (`[2]³/3` is bar-invariant) | N/A |
| L12 | Nuclear/PivotVertexCommutation.lean:41,46,51,59 | `F = E₂₁`, `E = E₁₂`, `K = diag(q,qi)` | OK: `pivot_conj_lower` `K F K⁻¹ = q⁻²F` | OK: `pivot_trace_three` `[2]³` against `identity_trace_three` `2³` | N/A | **UNCLEAR**: `bar_lower_eq_raise_coeff` is fine, but docstring l.13 says F is "the `p → n` direction". Under the 2026-12-05 ruling F is d→u, which is n→p = β⁻. If β⁻ = E, the factor is q^{+2} and c changes by ×q^4 = 1.518 | Reading not formalised (l.18-19) |
| L13 | Nuclear/NPSplittingSignOrientation.lean:176-216, 340 | β⁻ exchange `h·(E⊗F)` | N/A | OK: `classicalNum = 2(c₃+2c₂₁)` over `[2]³|₁ = 8`, giving 3/4 | OK: exchange term taken from the Jimbo Ř directly, two strands | OK: label bit and crossing sign tied (`positive_betaMinus_forces_swapped`) | OK |
| L14 | Nuclear/ChargedCurrentChiralitySelection.lean:101-109, header §2 | `P Ř₊ − R₀₊ = h(E⊗F)`, `−h(F⊗E)` | UNCLEAR: the Placement-C readout `Q_β = −E₀ ln(tr_plain_n/tr_plain_p)` uses the plain trace, with no K | N/A | OK | OK | N/A |
| L15 | Nuclear/QuarkWeightTrace.lean:48 | `Δ(F) = F⊗K + 1⊗F` | OK | N/A | **UNCLEAR**: this coproduct convention differs from the corpus's `F⊗1 + K⁻¹⊗F` (L9, L16). The theorem (trace equality, `ε_p = q²ε_n`) does not depend on the tails, but an amplitude read in the two conventions differs by q^{±1} per spectator | N/A | N/A |
| L16 | Confinement/IsospinRaisingRoundTrip.lean:73-77; BraidsAndKnots/NucleonIsospinExclusions.lean:161 | `F₃ = F⊗1⊗1 + K⁻¹⊗F⊗1 + K⁻¹⊗K⁻¹⊗F` | N/A | N/A | OK: tails kept | N/A | N/A |
| L17 | StandardModel/MirrorInvariantNeutron.lean:28 | `Δ(F)` via hypothesis `hcomm` | N/A | N/A | OK: convention checked numerically (defect 1e-51; the opposite coproduct gives 0.7) | N/A | N/A |
| L18 | Nuclear/OneSidedVertexNormalisation.lean:26 | handed vertex weight `q` against average `(q+qi)/2` | OK (handed weight explicit) | **UNCLEAR**: k = 2 gives `(1+o)⁻² = q⁻²([2]/2)²` but the 2026-12-07 factor is `q⁻²([2]/2)³`. They differ by `[2]/2 = 1.00545`, and the exponent is not derived | N/A | UNCLEAR: not bar-invariant (L19) | N/A |
| L19 | Nuclear/NeutronStaticReading.lean:28,44,52 | premise R: a static factor on bar-odd ε must be bar-invariant | N/A | N/A | N/A | **UNCLEAR (conflict)**: `c(q)` maps to `q²([2]/2)³` under bar, a ratio of q^4. Under premise R it is excluded as a static factor. The paper adopts it as a comparison anyway (P5) | N/A |
| L20 | Nuclear/WeakCurrentInsertedTrace.lean (header) | loop `Δ(F)Δ(E)` on W_n, `Δ(E)Δ(F)` on W_p | OK: the loop's q^∓2·q^±2 cancel | OK: block weights `([2]², 1)` | OK: tails included | N/A | OK: the other loop order is recorded as not used |
| L21 | Confinement/WeakVertexLeftProjector.lean:93,134 | `W − σ = −h·P_L`, `W = q⁻¹J` | UNCLEAR: the side is an ansatz (paper P6). The opposite side is `qJ`, ×q² = 1.232 per vertex | N/A | N/A | UNCLEAR (side) | N/A |
| L22 | BraidsAndKnots/WeakVertexT35TraceClosedForm.lean:223,243 | `tr_M((σ₀σ₁)⁵) = q²(q¹²+q⁸−1)/(q²+1)²`, W(1) = 1/4 | OK | OK | N/A | N/A | OK |
| L23 | BraidsAndKnots/WeakVertexCouplingNormalisation.lean:70 | `s² = [2] − 2` | N/A | OK (explicit quantum − classical) | N/A | N/A | N/A |
| L24 | MassTheory/tau_leptonic_universality.lean:50 | class `TauLeptonicContext`, ratio of rates | N/A (vertex cancels in the ratio) | N/A | N/A | N/A | N/A |
| L25 | MassTheory/NucleonSplittingLegendreCoulomb.lean:38-40, 65 | own-sector shift `a₀_n = q⁻²·c`, class `TwoChannelNucleonSplittingHypothesis` | UNCLEAR: a q⁻² is posited here, not derived from `KFK⁻¹`. It risks double counting with c(q) | N/A | N/A | OK: `z(q⁻¹) = q⁻⁴z(q)` | N/A |
| L26 | Nuclear/NeutronHeavierSign.lean (R5/R6 table) | flips of K ↦ K⁻¹ | OK (one flip swaps p/n, two flips invariant) | N/A | N/A | OK | N/A |

## Compute

| # | file:line | vertex | (a) | (b) | (c) | (d) | (e) |
|---|---|---|---|---|---|---|---|
| C1 | computations/derived_masses.py:615-629 `eps_flavour_v3` | static split `(q²−1)P/(q⁴(q²+1)³)` | **DROPPED**: q⁻² absent (as L8) | OK (÷[2]³) | N/A | OK (bar-odd) | N/A |
| C2 | derived_masses.py:632-644 `eps_flavour_v3_per_state` | `(q²+1)³/(3q³)·ε` | N/A | **DROPPED**: classical divisor 3. `([2]/2)³ = 1.016435` not applied | N/A | OK | N/A |
| C3 | derived_masses.py:647-680 `q_beta_scored_mev` | `|ε|·E₀` | **DROPPED**: ×0.811654 | **DROPPED**: ×1.016435 | N/A | N/A | N/A |
| C4 | derived_masses.py:587-612 `q_beta_predicted_mev` (retired Form A, z = 1) | Δ = h²/2 γ − h/2 σ₀ − h/2 σ₁ | N/A | UNCLEAR: z = 1 classical; retired | N/A | N/A | UNCLEAR: mixed crossing as ½(σ+σ⁻¹) (P1) |
| C5 | derived_masses.py:555-584 two-term / Kashiwara N=2 (retired) | `cos(α − bħ²/2)` phase | N/A | N/A | N/A | N/A | N/A |
| C6 | computations/markov/weak_vertex_t35_trace.py:95-115 | `(σ₀σ₁)⁵` Markov trace | OK (braid word) | OK (y-weights) | N/A | N/A | OK |
| C7 | markov/weak_vertex_jones_markov_normalisation.py (doc l.10-28) | `tr_M = q^{2e} V(q⁻²)/[2]^{n−1}` | OK: framing q^{2e} explicit | OK: rank [2]^{n−1} explicit | N/A | OK: mirror pairs T(3,5)/T(5,3) checked | N/A |
| C8 | markov/weak_vertex_coupling_normalisation_probe.py (doc §1) | `s² = [2]_q − [2]_1` | N/A | OK | N/A | N/A | N/A |
| C9 | markov/weak_vertex_substitution_scale_probe.py:132-135 | engine fixed to canonical recursion | OK | OK | N/A | N/A | OK (stale z^len rule retired) |
| C10 | computations/probes/pivot_vertex_qbeta/probe.py:43-47 | `c = q⁻²([2]/2)³` on cells A and B | OK (the fix) | OK | N/A | UNCLEAR: side fixed by β⁻ = F (see L12) | comparison only, not wired |
| C11 | probes/flavour/weak_current_inserted_trace_probe.py:17-30 | `E3, F3` with tails, `K3` | OK (loops) | OK | OK: commutation with s1, s2 asserted | N/A | OK (both loop orders printed) |
| C12 | probes/np_splitting/np_second_order_weak_fe_ef_probe.py (doc) | FE, EF inserted with `K^{⊗3}`/[2]³ | OK | OK | OK: the coproduct is selected by a commutation assert | N/A | OK |
| C13 | computations/qbeta/qbeta_label_c_single_quark_flip_probe.py:41-62 | `A = Σ E_k P_n F_k`, `Tr(K³AJ)/Tr(K³A)` | OK (round trip, ratio) | UNCLEAR: `Q = (h[2]/2)·τ_A(J)·E₀` carries a `[2]/2` factor | OK: bare and `E⊗K`-dressed agree | N/A | N/A |
| C14 | probes/axial_qwe/np_charged_current_probe.py:19-30 | `A_+ = Σ σ_z⊗E_i` (undeformed), `n = Δ(F)p` | UNCLEAR: plain transpose inner product, with no K-twisted form | N/A | UNCLEAR: single-site `E_i` without K tails (labelled "undeformed") | N/A | N/A |
| C15 | probes/qbeta_lepton_strand/qbeta_lepton_factor_probe.py:85-86 | `ε_p = q tr/[2]³`, `ε_n = q⁻¹ tr/[2]³`, F3: `ε_n = ε_p/q²` | DROPPED (inherits C1) | OK | N/A | N/A | OK (candidate table not selected) |
| C16 | probes/qbeta_shared_factor/qbeta_shared_factor_probe.py | `ε_p/ε_n = q²` word by word | OK (static ratio) | N/A | OK (Δⁿ(F) commutation checked) | N/A | N/A |
| C17 | probes/h2_weak_vertex_electron (results.md) | `W = (σ+σ⁻¹)/(q[2])`, `W' = q²W` | OK: side = q² rescaling identified | N/A | N/A | OK | N/A |
| C18 | probes/neutron_vertex_factor, neutron_static_reading | `(1+o)⁻²` candidates | handed | UNCLEAR: exponent 2 against 3 in c(q) | N/A | UNCLEAR (premise R, L19) | selection disclosed |
| C19 | probes/n4_weak_vertex_decay_probe.py (doc "Scope") | `W(σ₃)` on positive letters only | N/A | N/A | N/A | UNCLEAR: vertex on σ⁻¹ letters "not ruled, not tested" | N/A |
| C20 | computations/qbeta/qbeta_e0.py:143-158 `class_unit_scaled`, `canonical` | E₀ = m_e(q⁴+1)/(q²(q²−1))/(1−ħ²) | UNCLEAR: E₀ already carries a 1/q². The static-reading audit says E₀ is "the only static home" of q⁻². Risk of counting q⁻² twice once c(q) is wired | N/A | N/A | N/A | N/A |
| C21 | probes/np_splitting_qbeta_legendre_coulomb_probe.py (doc) | posited "q⁻² proper-time / own-sector" scaling | UNCLEAR (as L25) | N/A | N/A | N/A | N/A |

## Paper

| # | file:line | vertex | (a) | (b) | (c) | (d) | (e) |
|---|---|---|---|---|---|---|---|
| P1 | nuclear-interactions/neutron-qvalue-symbolic.md:6 | mixed ud crossing `½(σ+σ⁻¹)` | N/A | UNCLEAR: classical ½ average. The Hecke weak vertex is `W = (σ+σ⁻¹)/(q[2]) = q⁻¹(2/[2])·½(σ+σ⁻¹)`, ×0.896036 | N/A | OK (bar-symmetric) | UNCLEAR |
| P2 | same file:34-42 | `tr_M(Δ)` at z_D | N/A (braid words) | OK | N/A | N/A | N/A |
| P3 | same file:61-73 | scored `|ε_flavour(V³)|E₀ = 0.3254 MeV (−58.40 %)` | DROPPED (q⁻²) | **inconsistent**: the code default is per-state 0.9483442 MeV (+21.2 %), and its Markov backup is 0.3498790 (−55.3 %, new E₀). The block still states the pre-2026-12-05 Markov value | N/A | N/A | N/A |
| P4 | same file:75-82 | `ε = −hχ(V³)/[2]³` via `[E,F]` | **DROPPED** (as L9) | OK | N/A | N/A | N/A |
| P5 | same file:84-100 | `KFK⁻¹ = q⁻²F`, c(q) = 0.82499 | OK | OK | N/A | UNCLEAR: "the β⁻ vertex is F" conflicts with the Lean docstring (L12). It is also not bar-invariant (L19) | comparison only |
| P6 | predicted-spectra/weak-vertex-left-projector.md:6, 39-48 | `W = σ⁻¹P_L + σP_R = q⁻¹J` | UNCLEAR: the side is chosen (l.39-40). Opposite side is `qJ`, ×q² | N/A | N/A | UNCLEAR | N/A |
| P7 | same file:30-35 | `tr_M((σ₁σ₂)⁵P_R) = −q²/(q²+1)³` | OK | OK | N/A | N/A | OK |
| P8 | observations/one-sided-vertex-normalisation.md:1,7,17 | `(1+o)⁻²` with avg `[2]/2` per vertex | handed | **UNCLEAR**: `([2]/2)²` here against `([2]/2)³` in P5. The two blocks give different factors (0.82052 against 0.82499) | N/A | flagged (l.17) | N/A |
| P9 | predicted-spectra/beta-decay-skein-properties.md:26 | `𝒲(q) = tr_Markov((σ₁σ₂)⁵) ∈ ℤ[q^{±1/2}]` | N/A | **DROPPED**: the convention-D value has the rank denominator `(q²+1)² = q²[2]²` (Lean `zD_T35`). The block's own l.141 gives it, so l.26 is a stale convention-C claim | N/A | N/A | N/A |
| P10 | same file:60-66 | β⁻ `q[L₊]` ↔ β⁺ `q⁻¹[L₊]` | N/A | N/A | N/A | OK | N/A |
| P11 | same file:72-80 | `S_ab = (qμ_a + q⁻¹μ_b)/(q^{1/2}+q^{-1/2})` | N/A | **DROPPED/UNCLEAR**: the weights q, q⁻¹ sum to `[2]_q` but the normaliser is `[2]_{q^{1/2}}`, a mismatch of ×1.004082. Re-derivation is flagged open at l.80 | N/A | OK (bar-symmetric) | N/A |
| P12 | same file:128 | `Q = Δ(R2 steps)·h·scale` | N/A (schematic) | N/A | N/A | N/A | N/A |
| P13 | mass-theory/beta-decay-transfer-matrix.md:36-73 | `T_mix` from `½(σ+σ⁻¹)`, `Δ_β = ½h·𝕀` | moot (scalar) | UNCLEAR: classical ½ (as P1) | N/A | N/A | UNCLEAR |
| P14 | braids-and-knots/quantum-su2.md:1-8 | defines `KEK⁻¹ = q²E`, `KFK⁻¹ = q⁻²F`, `[E,F]` | OK (relations stated) | N/A | UNCLEAR: no coproduct fixed, and two conventions are in use (L9/L16 against L15) | UNCLEAR: domain `0<|q|≤1` but the corpus evaluates at q0 > 1 and P6 assumes |q| > 1 | N/A |
| P15 | predicted-spectra/hadron-half-life-proof.md:26-37, 56 | `t₁ = [2]⁻³Σ_m q^m Tr_{W_m}ρ(X)`; `[2]_q` replaces 2 | N/A (closed braid trace) | OK | N/A | N/A | N/A |
| P16 | predicted-spectra/hadron-half-life-fermi.md:3 | crossing energy `½(q−q⁻¹)` | N/A | UNCLEAR (classical ½) | N/A | N/A | N/A |
| P17 | predicted-spectra/tau-leptonic-universality.md:1,22; -proof.md:18 | `|M|² = |tr_M(T₃,₅)|²` | N/A (cancels in ratios) | N/A | N/A | N/A | OK: the non-commutative `tr(T₂,ₙ·T₃,₅·T₂,₇)` reading is noted (0.69) and not used |
| P18 | predicted-spectra/hadron-half-life.md:12-21 | `|𝒲₂|²·μ₀/(2π³)·[2]_q` | N/A | OK | N/A | N/A | N/A |

## Hypotheses (no sorry, no axiom anywhere audited)

- `DecayConjectures`: C1 `DecayFunctionalIsWeightTrace` (now a theorem for the sector functional), C2 `NucleonElementsAreGammaGammaBase`, C3 `DecayEnergyScale`. The scored Q_β rests on C2 and C3.
- `LabelBDecayChannel` (QBetaLabelBDecayChannel.lean:240), open.
- `OneSidedVertexNormalised` / `TwoVertexOneSided`, `ComposedRapidityVertex`, `QuantumHilbertVertex` (OneSidedVertexNormalisation.lean:26, 133, 149).
- `WeakAxialAndCabibboCayleyClass`, `NeutronLifetimeWeakBridgeClass` (WeakDecayKMSPassivityAndCouplings.lean:314, 362).
- `SpectralDecompositionQValue` (BetaDecay.lean:229; inhabited only definitionally).
- `TwoChannelNucleonSplittingHypothesis` (NucleonSplittingLegendreCoulomb.lean:65).
- `TauLeptonicContext` (tau_leptonic_universality.lean:50).
- `MirrorFixed` plus `hcomm` (MirrorInvariantNeutron.lean:28).
- The c(q) reading itself is not formalised (PivotVertexCommutation.lean:18-19).

## DROPPED, ranked by numerical impact on Q_β

1. **Per-state normaliser counts strands classically** (C2, C3, L11): `([2]/2)³ = 1.016435`, +1.64 %. Alone it moves 0.948344 to 0.963930 MeV. It is in the same cell as item 2, and together they give 0.782377 MeV (+0.0056 %).
2. **One-way vertex q⁻² missing from the static ε** (L8, L9, C1, C3, C15, P3, P4): ×0.811654, −18.8 %. Alone it gives 0.769727 MeV (−1.61 %). This is the biggest factor, and it is the one already found. No other independent site drops it.
3. **Rank factor left out of the integrality claim** (P9): `𝒲 ∈ ℤ[q^{±1/2}]` leaves out `[2]⁻²·q⁻²`. This is a statement error, not a scored number.
4. **Pair-skein normaliser mismatch** (P11): `[2]_q/[2]_{q^{1/2}} = 1.004082`, 0.41 % on the weak asymmetry. Flagged open in the block.

Not DROPPED but larger in size than item 1: the **vertex side** (L4, L12, L21, P5, P6). Under one consistent label, choosing E against F for β⁻ changes c by q^4 = 1.518, and `W'` against `W` changes each vertex by q² = 1.232. `PivotVertexCommutation.lean:13` ("F … p → n") and `neutron-qvalue-symbolic.md:86` ("β⁻ is F") disagree. There is also a double-counting risk: E₀'s class unit already carries 1/q² (C20), and `NucleonSplittingLegendreCoulomb` posits its own q⁻² (L25).

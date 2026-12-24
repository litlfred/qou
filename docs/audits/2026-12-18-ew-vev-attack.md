# Electroweak-vev fixed point: second attack (2026-12-18)

Subject: the conditional row `ident:electroweak-vev-fixed-point`
([block](../../folio/quantum-observable-universe/observations/electroweak-vev-fixed-point.md)),

$$
\frac{1}{\alpha_v} = q\,\frac{[2]_q}{2}[4]_q[6]_q[8]_q + \frac{1}{\pi} + \sigma\,\alpha_v H\,(1 - c\,\alpha_v),
\qquad H = \frac{[2]_q}{8\pi},\quad \sigma_{\mathrm{vev}} = -1,\quad v = m_p/\alpha_v .
$$

Two rounds of parallel agents (A, B, C, D, E1, E2, E4, plus a literature agent and an ingest
agent) each attacked one slot. Nothing closed outright. Every slot now rests on at most one
named premise, and several routes converge on the same premise. No measured value enters any
derivation; every comparison was preregistered before it ran.

## Owner ruling applied in this PR

**c = h², the corpus skein contraction** (`hecke_skein_bar_contraction`, the same contraction
as the EM relation), by owner ruling 2026-12-18 (decision card
`cmsg_01CLiYvjTLE97k3bqmy2GDQMGLsLejG3ScD2TnZv1EWLvZ`, 14:35Z): the law is bar-invariant, so
ℏ_q² = (1 − q⁻¹)² is excluded. The change is numerically inert: N_v moves by +0.15 ppb, and the
v_weak residual goes from −29.37 ppb to −29.22 ppb (−0.114 σ either way).

Where it lands:

- Lean: `ewLoopContraction q = (q − q⁻¹)²` with `ewLoopContraction_nonneg` and
  `ewLoopContraction_bar` in
  [`ElectroweakBringSchwingerBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean);
  every vev definition (`IsElectroweakVevFixedPointP`, `ewFixedPointCubicP`, their ℝ forms,
  `EwVevHypotheses.c_loop`, the ℚ witnesses, `ewClearedFixedPointCubicUnit`) now uses it.
- ℚ cut: `ewNvProtonCut` in
  [`ElectroweakConditionalDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakConditionalDischarge.lean)
  is re-certified as `[2624181688584, 2624181688587]/10¹⁰` (same width 3·10⁻¹⁰) with the
  enclosure `cH = h²H ∈ [1748489689/(5·10¹¹), 3496979379/10¹²]` (the box the EM certificate
  already used for h²H). Endpoints were computed exactly (Fraction arithmetic) at the proton pin.
- Producers re-run: `computations/master_atlas_jacobian_80dps.py`,
  `computations/probes/electroweak_bring_schwinger_bridge_probe.py`,
  `computations/probes/accuracy_conditional_discharge_probe.py`,
  `computations/probes/scorecard_vewd_mk_mpi_audit_probe.py`; then
  `scripts/generate-accuracy-scorecard.py --write` (ACCURACY.md, accuracy-headlines witness).
- The preregistered exploratory probes `ew_vev_gaps_probe.py` and
  `ew_vev_fixed_point_slot_sensitivity_probe.py` still evaluate the former form
  (`c = hbar_q^2`, labelled "as published" there); they record past results and were not re-run.

## Results by slot

| slot | before | now | named premise | Lean |
|---|---|---|---|---|
| self-consistency κ | "m_p/v is not a gauge coupling" (no-go) | the cubic is the planar Dyson / resolvent equation; α_v is a dressed propagator; contraction, uniqueness and loop expansion **proved** | P_res → P_rate: the law is a signed free compound Poisson law with rate [2]·μ₁, μ₁ = 1/(π b₁) | [`VevResolventContraction`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/VevResolventContraction.lean), [`VevFreeLawStructure`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/VevFreeLawStructure.lean) |
| loop sign σ | a fit of one sign (4.4σ / 8.9σ) | three independent routes give the same premise: Frobenius–Schur (B), negated cumulants (E2), w₂-twisted q-2DYM (E1) | `EwLoopContentIsDoublet`: the loop runs over the weak doublet V, closed by ε | drafts B, E1 (not built) |
| c = ℏ² vs h² | inert choice | h² **forced** under P_bar (bar-invariant law) or under a uniform jump law (EM already uses h²); ℏ² excluded by both; **applied in this PR** | P_bar | `ewLoopContraction_bar` |
| dressing e = 1 | isolated by data, not derived | ([2]/2)^(n−2) on S_{0,n} from q-2DYM with classical bulk and quantum boundary (the only one of 2232 amplitudes that gives both trees) | `CarrierStateNotSewn` (replaces `BulkClassicalBoundaryQuantum`, which breaks sewing; R3a) | drafts A, E1, R3a |
| factor q | not derived | framing, writhe and Casimir **refuted**; one abelian unit twist (= one ordered Haar weight) | `OneAbelianUnitTwist` = `TreeOrderedSingletWeight` | drafts D, E1 |
| zero mode 1/π | value proved, rule fitted | standard 2DYM gives no 1/π; U(1)^n gives n/(2e²A) | `AbelianZeroModeCoupling` (e² = 1/8) | draft E1 |
| archimedean step | — | π enters once (1/Area = 1/(12p)); the cubic is linear in p; certificate with rational π bounds | none beyond a rational π enclosure | draft E4 |
| G_F | — | √2 G_F m_p² = α_v² is kinematic given v = m_p/α_v (linear-in-mass resolvent) | P_lin | `VevFreeLawStructure.fermi_kinematics` |

The drafts of agents A, B, D, E1 and E4 (`OneIntegerSectorRule`, `LoopSignGrading`,
`ChiralMarkovTorus`, `QDeformed2DYMTree`, `VevArchimedeanStep`) were not built and are not in
this PR; E1's draft has one `sorry`.

### What the two compiled modules state

Both are ring-first (strictly ordered commutative ring, or commutative ring / domain): the
agents' field-valued drafts were restated with inverses as named elements (`F x · D x = 1`,
`a·ainv = 1`) and `x ≤ 2/T` as `x·T ≤ 2`.

`VevResolventContraction` (generic T, H, c ≥ 0):
the map F(α) = 1/(T − αH(1 − cα)) sends [0, 2/T] into [1/T, 2/T] (given 4H ≤ T², 2c ≤ T), is
Lipschitz with constant 4H/T² (stated cleared, T²|Fx − Fy| ≤ 4H|x − y|), so its n-th iterate is
within (4H/T²)ⁿ of the fixed point
(iteration is the loop expansion), and the fixed point is unique when 4H < T². The fixed point is
equivalent to the R-transform form T = 1/a + R(a), R(w) = Hw − cHw² (free cumulants κ₂ = H,
κ₃ = −cH); for c = 0 the root is the semicircle resolvent 2/(T + √(T² − 4H)). Loop counting:
a connected 1PI two-point graph has V = 2L with cubic vertices and V = L with quartic ones.

`VevFreeLawStructure`: (E1) rescaling obstruction: κ₂(X)·r² = c²s³, so with c ≠ 0 no rescaled
element over ℚ(q) carries the law (0, H, −cH), H ∉ ℚ(q); (E2) the EM form is the same resolvent
equation with all free cumulants negated; (E3) the Wick-rotated EW equation reproduces the real
EM form only at c = 0; (E4) the Hecke relation σ² = hσ + 1 with τ(1) = 1, τ(σ) = 0 gives free
cumulants (κ₂, κ₃) = (1, h); (E5) M_W = gv/2 and G_F = √2g²/(8M_W²) give √2 G_F m² = (m/v)²
(with s² = 2 standing for √2 and inverses of g, v, 2 as named elements).

## Refutations

- Loop sign from (−1)^F, from bar parity, or from a Euclidean rotation: refuted (B, E2).
- Factor q from framing, writhe or a Casimir weight: refuted (D; Hikami's framing prefactors
  lie in q^{(3/2)ℤ}; no SU(2)_q twist ratio equals q^{±1}).
- Standard 2DYM as the source of 1/π: refuted (Witten 1992 gives π only in even powers).
- ℏ_q² as the loop contraction: excluded by bar invariance (applied above).

## Tensions

- Per-carrier dressings consistent with the corpus mass-ratio exponents sum to 0 mod 3, so e = 1
  must be a sector-level object (E4).
- With N12: a CP-self-conjugate Higgs in A₊ gives the wrong loop sign; the A₊ part of σ⁸ is a
  scalar (B and the N12 thread).

- **W/Z dressing exponent (from the sin²θ_W(M_Z) thread, `/mnt/project-files/sin2-thetaw-2026-12-18/round3-report.md`).** Applied consistently, `BulkClassicalBoundaryQuantum` (cylinder-normalised, genus-blind) gives the W/Z dressing exponent e = 0, not the data-selected e = 2 used for m_Z/m_W. Every rule found that gives e = 2 counts fibre-surface crossings (2Δg = Δcrossings = Δb₁ = −Δχ) and needs four premises this attack does not make (`CarrierMassOnFibreSurface`, `RawEulerWeight`, `StepFromHeckeTrace`, `MassLinear`). The two countings (carriers here, fibre surfaces there) are incompatible: gluing fibre surfaces into the vev's S_{0,3} gives D¹³, not D¹. This is an open tension between two Conditional rows. Choosing between them by their miss is not allowed, so neither row changes here.

- **Resolution of the W/Z clash (R3, `/mnt/project-files/ew-vev-attack-2026-12-18/R3/`).**
  - *Sewing (R3a).* In the doublet sector of a 2D TQFT with amplitudes λ^χ μ^n, the sewing axioms plus "cylinder = identity" and Z(S_{0,3}) = D leave only (λ, μ) = (±D⁻¹, ±1), a raw Euler weight D^{−χ}. `BulkClassicalBoundaryQuantum` as first stated (cylinder-normalised at every genus) breaks the sewing axiom, so its W/Z exponent 0 is withdrawn.
  - *Both counts hold.* Under λ = D⁻¹, carriers entering the vev as boundary states [c]·e, not sewn, give the vev tree D^{n−2}·Π[c] (e_EM = 0, e_EW = 1). Fibre surfaces F_k give D^{2k−2}, so Z/W = D² follows and `RawEulerWeight` becomes a consequence. The D¹³ arises only if the F_k are sewn into S_{0,3}, and nothing forces that.
  - *New premise.* `CarrierStateNotSewn` replaces `BulkClassicalBoundaryQuantum`.
  - *Remaining tension (N12).* The same weight gives H/W = D⁴, while the folio uses D¹.
  - *Mixing reading (R3c), refuted.* D² is not Weinberg mixing: D⁴ − 1 = h²(q⁴+6q²+1)/(16q²) is not a square in ℚ(q), and the same obstruction holds for the whole m_Z/m_W. So the categorical θ_W conjecture (cos θ in ℚ(q)) and the mass map cannot both hold at ρ = 1.

- **Literature check of the sewing result (owner uploads, qou-private f553fab9; `docs/audits/2026-12-18-ew-vev-ingest/uploads-f553fab9/`).**
  - *Structure confirmed.* The sewing amplitudes are a pure Euler weight with one pairing (Witten CMP 141 (1991) (2.63), (2.66), (2.68); Oeckl hep-th/0608218 (27), (32)–(34)). The cylinder-normalised form is excluded.
  - *Value not confirmed.* Standard 2D YM has dim^{+χ}, with Z(S_{0,3}) = 1/dim (Witten (2.66); Blau–Thompson (2.96); Buffenoir–Roche (96)–(99)). Boundary normalisation cannot flip the sign (Witten (2.80) changes only μ).
  - *What can flip it.* The Euler counterterm e^{Δv·χ}, a known free parameter of the theory (Witten (2.9), (3.13); Buffenoir–Roche t_α). With e^{Δv} = D⁻² it yields D^{−χ}. So the content of the raw Euler weight is the named premise `DoubletSectorEulerCounterterm`.
  - *Unsewn carriers.* `CarrierStateNotSewn` is consistent (carriers as labelled boundary regions, Oeckl §5.2 (36); Witten (2.74)–(2.80)) but not derived.
  - *Zero mode.* No 1/π or g/Area term arises in 2D YM (Witten (3.11), (4.114); Blau–Thompson (2.93)).
  - *Factor q.* Twists are q^{2j(j+1)} and framing goes as θ^{writhe} (Reshetikhin–Turaev; Stevan; Hahn), so no natural single q appears and `OneAbelianUnitTwist` stays a premise.

## Third sector and predictions

The corpus has exactly two relations of the shape tree + zero mode + loop (EM and the vev);
no third sector exists to test against (E4). The post-hoc rules of A (RA), B (RB) and D (RD)
therefore survive untested. Predictions recorded in advance (σ in the convention
1/α = T + σαH(1 − cα)):

| hypothetical sector | RA: e, z, σ | RB: σ | RD: dressing |
|---|---|---|---|
| colour, T(2,9) | −1, 1/(3π), −1 | +1 | [3]/3 |
| colour, T(3,5) | −1, 1/(3π), −1 | −1 | [3]/3 |
| colour, T(2,9) + T(3,5) | 0, 2/(3π), +1 (this is the EM relation) | +1 | [3]/3 |
| Higgs quartic, T(2,8) | −1, 1/(3π), −1 | −1 | [2]/2 (e = +1) |
| θ_W, slots W and B | 0, 2/(3π), +1 | −1 | [2]/2 |
| gravity | −2, 0, +1 | −1 | none |

A colour sector on T(2,9) and θ_W separate RA from RB; the Higgs quartic separates RA from RD.
None becomes a test until the corpus fixes a carrier set, a scale-fixed observable, that the
observable obeys tree + zero mode + loop with the same H and c, and the tree functional.


### Higgs quartic test (owner's choice, Dec 18 2026; `/mnt/project-files/ew-vev-attack-2026-12-18/HQ/`)

Predictions were frozen before any comparison. Observable: N_λ = 1/λ, with m_H² = 2λv², tree q·D^e·[8], zero mode 1/(3π), H = [2]/(8π), c = h².

- Rules A, B, the doublet-loop rule and the sewing-forced weight coincide: N_λ = 9.97383, m_H/v = 0.44780. Rule D gives 0.44540, and the H†H-closure variant 0.44744.
- Structural step, decided without data:
  - the corpus does not force λ into a tree + zero mode + loop form (C_loop in `higgs-t28` is multiplicative);
  - m_H/v = [3]/6 is itself a premise (`six_mHPl_eq`);
  - every frozen fixed point differs from 72/[3]² by (q − 1)·(non-zero) in ℚ(q), so they agree only at q = 1.
- Data column, which did not decide: every frozen rule misses m_H/v by about 12% (−136σ to −141σ; −5.4σ to −5.7σ with a ±5% scheme band). The Plancherel reference sits at −2.7σ.
- Reading: transcribing the vev rules to the Higgs quartic is refuted. The rules on the vev are untouched, but nothing yet shows that they extend beyond the EM and EW sectors.


### Round 3: the remaining premises (`/mnt/project-files/ew-vev-attack-2026-12-18/P1`–`P4`)

| premise before | result | premise now |
|---|---|---|
| `DoubletSectorEulerCounterterm` | Euler counterterm = classical Migdal bulk d^χ × 1/[2]², the Markov/Ocneanu singlet weight, which the corpus already has. The classical half is forced (Witten's Z(S²) = 1 at q = 1 gives 1/d²). Pivotal, pure Markov, Z(S²) = 1 at q, the N18 mean and Buffenoir–Roche t_α are refuted. | `MarkovSingletCounterterm` |
| `CarrierStateNotSewn` | Its form is derived: a Wilson loop is a labelled empty cylinder, χ = 0 (Oeckl eq. (36)). Genuine spin labels give 0 for c = 4, 6, 8, 9, 10. Only the principal-holonomy character [c] works. | `CarrierLabelPrincipalHolonomy` |
| `P_rate` | Equal weight per harmonic form is PROVED: H⁰(Ω_Bring) = std⊗sgn is irreducible and real. The 1/π needs the Cauchy-kernel pairing, because other natural kernels differ by 2. Gauss–Bonnet is refuted. The heat-kernel route agrees only at g = 4. [2] and the EW sign both come from the ε-closure (−[2]) of the doublet. | `ArakelovCauchyPairing` + `EwLoopContentIsDoublet` |
| `OneAbelianUnitTwist` | Hypercharge/electric ribbon twists are REFUTED: no single invariant form gives q¹ in both sectors. Magnitude 1 is structural (one ordered Haar weight). Its sign is the χ bit (time/mirror), not C (qou-h0zz). χ is owner-open, so it must not be fixed by fit. | `TreeOrderedSingletWeight` (χ = +1) |
| `AbelianZeroModeCoupling` | e² = 1/(2g) is not derived and depends on the readout (−∂_t vs −∂_A). The zero mode and H do not unify. Reducible-connection term refuted as the 1/π source. g = 4 makes μ₁ = 1/(8π) and 1/(πb₁) coincide. | `JacobianModeEquipartition` |


### The χ bit behind the factor q (owner card "Derive χ first", Dec 18 2026; `/mnt/project-files/ew-vev-attack-2026-12-18/CHI/`)

- Swapping α↔δ together with q→q⁻¹ is an algebra isomorphism O_q → O_{q⁻¹}, and h_q(δα) = h_{q⁻¹}(αδ) = q/[2]. So "δα at q₀" is a convention unless it is restated. The relabelling-proof form is: the tree carries the larger Haar weight, [2]·max = max(q₀, q₀⁻¹).
- Candidates for fixing the ordering:
  - KMS/modular direction: circular.
  - N18 passivity, the Plancherel and Markov orderings: blind, since all are invariant under q ↔ q⁻¹.
  - Hecke root labelling: circular (sign of h).
  - Reeb orientation: circular.
  - Bring orientation: blind (it is C, not χ).
- χ is physical, not a convention: the two readings differ by exactly q₀² in both trees.
- Named premise `TreeCarriesDominantHaarWeight` (replaces `TreeOrderedSingletWeight`). Not adopted; χ stays "record both, adopt none".


### Walking the two corpus sign bits (owner: "walk it from there"; `/mnt/project-files/ew-vev-attack-2026-12-18/BITS/`)

- **Tree factor q** depends only on χ, through q ↦ q⁻¹ (`ewTreeF_bar`). C is invisible at real q₀ (`conj_not_inversion_at_real`).
  - χ = +1: N_v = 262.4181689, α⁻¹ = 137.0359991.
  - χ = −1: both trees are smaller by q₀² (N_v = 213.05, α⁻¹ = 111.27).
  - The two values of C give identical numbers row by row.
- **Loop sign σ** depends on neither bit. χ (A ↦ A⁻¹) and χ·C (A ↦ −A) both leave d = −A² − A⁻² fixed. Flipping d needs q ↦ −q, which q₀ > 0 rules out (`TLSignTwist.positivity_fixes_sign`). So σ is the Frobenius–Schur indicator of the loop content, which stays `EwLoopContentIsDoublet`.
- **Observation tie (2026-12-11 ruling).** For the EM tree, `prop:em-coupling-projection` takes q from the same T(3,5) and aether parameter that `def:beta-decay-skein` inserts as the positive β⁻ vertex. β⁺ is its mirror (q ↔ q⁻¹), and `NPSplittingSignOrientation` gives β⁻ positive ⇒ m_n > m_p ⟺ q > 1. So "the neutron β⁻-decays" ties the EM tree to the dominant weight, as a choice tied to an observation (N5), inheriting N5's open conditions. The vev tree is tied only through "same orientation in both sectors".
- **What survives.** On observations alone one set of values survives: the published trees, χ = +1, with C unconstrained and numerically irrelevant. Nothing is adopted.
- **Wording to check.** `NPSplittingSignOrientation` files the β⁻ label under the C/isospin bit, while the 2026-12-11 ruling ties N5 to χ.


### Frobenius/dagger test of the dominant weight (owner question; `/mnt/project-files/ew-vev-attack-2026-12-18/FROB/`)

**Scope-(a) negative.** There is no contradiction with the dagger or involution if the tree carries the smaller weight.

- **The convention-keeping relabelling.** R' = (α↔δ, β↔γ, q→q⁻¹) is an algebra isomorphism. It respects the involution (α* = δ, β* = −qγ) on all four generators, preserves the Haar state on all 16 degree-2 monomials, and fixes [2]h(δα) = q. CHI's relabelling (β, γ fixed) does not respect the involution; its conclusion stands with R'.
- **Positivity.** h(δα) = ‖α‖² and h(αδ) = ‖δ‖² are both GNS norms, and R' swaps them. The modular operator Δ only says which weight is dominant, not that the tree must use it.
- **Dagger braiding.** At real q, σ† = σ in both readings. Unitary braiding fails for both unless |q| = 1, so no sign is forced.
- **Special Frobenius algebra.** K = diag(q, q⁻¹) and K = diag(q⁻¹, q) are both positive and special (μμ† = [2]·id). The Nakayama twist has eigenvalues q^{±2}, so picking "the one > 1" names a matrix slot.

Only a structure that picks a crossing can decide χ, such as the β⁻-vertex tie in the sign-bit walk.

## Lean and doc hygiene in this PR

- `ElectroweakConditionalDischarge`: the docstrings no longer call the loop sign discharged. It
  is the premise `sector_group` of `EwVevReducedHypotheses`, built into the statements of
  `MinimalElectroweakVevBridgeClass` and `BringZeroModeScaleIdentification` and closed by `rfl`.
  The π-valued reductions (which reach π through `ewHabiroNorm` and `perCarrierZeroMode`)
  moved behind the boundary, one archimedean step per module:
  [`ElectroweakConditionalDischargeReal/MinimalBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/ElectroweakConditionalDischargeReal/MinimalBridge.lean)
  (`MinimalElectroweakVevBridgeClass`) and
  [`ElectroweakConditionalDischargeReal.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/ElectroweakConditionalDischargeReal.lean)
  (`BringZeroModeScaleIdentification`), names unchanged. The CommRing Haar-dressing theorem and
  the π-free `ElectroweakDressingFactor` lemmas stay in the base module (§6, §7), which no longer
  imports any `QOU/Transcendental/` module, so its "zero transcendental tokens" is now true.
- `Archimedean step: T1` → `T3` on the seven electroweak Real modules: there π is the
  Gauss–Bonnet area of Σ₄ (a geometric step), not a Bohr–Mollerup continuation. With a rational
  π enclosure it would be T2.
- `docs/audits/2026-11-20-ew-vev-gaps.md` and the `ElectroweakVevGaps` docstrings said the sign
  rule is s = −sgn b₀. With b₀ = −(11/3)C_A + … (negative for SU(2)_L) and `signRule b = sgn b`,
  the Lean computes s = +sgn b₀; the prose now says so.

Still open from the hygiene list: E4's gap G1 (the ℚ cut certificate quantifies over a box for
T, H, cH; nothing in Lean proves T(q₀, π) lies in that box) and the ℝ use of
`ElectroweakVevGaps` (`treeK`, `su2_coupling_not_selfConsistent`, no π) could be restated over an
ordered field.

## Literature

Prior art (literature-first rule): the finite-QED eigenvalue programme (Johnson–Baker–Willey
1964, Adler 1972, Gell-Mann–Low 1954; the caution of Acharya–Narayana Swamy, hep-th/9910008);
gap-equation and condensate determinations of v (Nambu–Jona-Lasinio, Miransky–Tanabashi–Yamawaki
1989, Bardeen–Hill–Lindner 1990, the Hill–Simmons review hep-ph/0203079, Quigg–Shrock 0901.3958);
technicolor (Weinberg 1976/79, Susskind 1979); mass sum rules (López Castro–Pestieau); q-deformed
2DYM (Aganagic–Ooguri–Saulina–Vafa hep-th/0411280; Witten 1991/1992); screening rules across
U(1) and SU(2) (Martín–Ruiz Ruiz hep-th/0007131, Nink–Reuter 1208.0031); torus-link invariants
(Rosso–Jones 1993, open restatement Stevan 1003.2861; Hikami 2004).

Added to `references.bib` (arXiv-verified authors and title; unverified fields named in each
entry's note, all `[unreviewed]`): `acharya-narayanaswamy-1997`, `quigg-shrock-2009`,
`lopezcastro-pestieau-2007`, `lopezcastro-pestieau-2013`, `martin-ruizruiz-2001`,
`witten1992-2d-revisited`, `aganagic-ooguri-saulina-vafa-2005`, `hill-simmons-2003`,
`nink-reuter-2013`, `stevan2010`.

**To verify before adding** (54 entries, full BibTeX with per-field notes in
[`2026-12-18-ew-vev-ingest/references-to-add.bib`](2026-12-18-ew-vev-ingest/references-to-add.bib)):
adler1972, johnson-baker-willey1964, gellmann-low1954, nambu-jonalasinio1961,
miransky-tanabashi-yamawaki1989, bardeen-hill-lindner1990, weinberg1976, weinberg1979,
susskind1979, finkelstein2012-slq2-sm, finkelstein2009-slq2-substructure, beck2002,
gross-wilczek1973, politzer1973, nielsen1981-af-spin, hughes1980, hughes1981,
martin-sanchezruiz-1999, witten1991-2d-qgt, arxiv-hep-th-0509167, thooft1974, schwinger1962,
pagels-stokar1979, miransky-yamawaki1997, holdom1981, yamawaki-bando-matumoto1986,
appelquist-karabali-wijewardhana1986, meissner-nicolai2007, hur-ko2011,
holthausen-kubo-lim-lindner2013, agrawal-barr-donoghue-seckel1998, graham-kaplan-rajendran2015,
shaposhnikov-wetterich2010, froggatt-nielsen1996, veltman1981, ferrara-girardello-palumbo1979,
gross-taylor1993, gross-taylor1993b, cordes-moore-ramgoolam1995, migdal1975, rusakov1990,
mckean-singer1967, faltings1984, wyler1969, robertson1971, dirac1937, eddington1946,
bleher-lyubich1991, derrida-deseze-itzykson1983, nink-reuter-2013b, bilson-thompson2025,
gavrilik-kachurik-tertychnyj2004, buniy-kephart2003, buniy-kephart2005.

Open: Biane's Jucys–Murphy/semicircle paper (Adv. Math. 138, 1998) was not ingested.
Correction: hep-th/9910008 is by Acharya and Narayana Swamy, not Baker–Johnson (the agents'
literature list misattributed it).

Fair-use triage summaries of eleven papers (no full text; not `library/` extractions) are in
[`2026-12-18-ew-vev-ingest/`](2026-12-18-ew-vev-ingest/README.md).

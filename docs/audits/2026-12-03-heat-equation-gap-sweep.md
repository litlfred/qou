# Heat-equation gap sweep (2026-12-03)

Issue #11048. Owner card 2026-12-03: "Top three together". Preregistration and probe: `computations/probes/heat_gap_sweep/` (preregistered before any compute; all four checks held). Lean: `QOU/Nuclear/TowerDissipativeReadings.lean`, `QOU/BringsSurface/BringHeatTrace.lean`, `QOU/MassTheory/LogDetThreeBodySign.lean`. Item 1 of the card (the brane-tower bound) is PR #11046.


Basis: PR #11039 (merged). The corpus q-heat equation ∂ₜu = −Δ_q u is dissipative, so on a mode with
x = ħ_q²λ the brane tower is the resolvent form x/(1+x), bounded on every mode.
Exact probe: `computations/probes/heat_gap_sweep/probe.py`.

## Probe results (proton pin q₀ = 1.10997858275…, ħ_q² = 0.0098171865)
- H1 (E₀ tower, bean qou-y3bm). Ruled all-plus factor 1/(1−x): +0.99145 %. Dissipative readings:
  A = (1+2x)/(1+x): +0.97217 % (0.0193 points from the ruled factor); B = 1/(1+x): −0.97217 %.
  Held. The ruled all-plus series has the sign #11039 rules out; which reading replaces it is a named choice. Owner ruling 2026-12-03: keep the ruled 1/(1−x); neither reading is adopted; both are kept as labelled backup alternatives (owner: "Keep the other Tower as back up").
- H2 (spectral-determinant assembly). B_N = log det(L_{K_N} + g) − N log g, r = w/g:
  b2 = ln(1+2r), b3 = ln((1+3r)²/(1+2r)³), b4 = ln((1+2r)⁶(1+4r)³/(1+3r)⁸).
  (1+3r)² − (1+2r)³ = −3r² − 8r³ < 0, so b3 has the opposite sign to b2 for every r > 0, under either overall
  sign. Held. AME has b2, b3, b4 all positive, so this assembly joins Mayer (b3 < 0) and the pairwise log
  (b3 = 0). Scope (a): uniform complete-graph weights.
- H3. x/(1+x) and 1/(1+x) lie in [0,1], so no dissipative resummation supplies a Q_β factor above 1
  (F_required 1.759 on z_D order-zero, 1.200 on the scored cell). Held (inequality).
- H4. Kac/Weyl heat-trace expansion gives a V-dependent boundary term of the form λ_T·|∂U|/V for the ideal
  gas, not the conjectured ħ_q²⟨S^ex⟩/[2]_q. Held (literature: Kac 1966; Balian–Bloch 1970).

## Ranked table

| # | Gap | Heat-equation form | What it would derive | New named choice? | Verdict |
|---|---|---|---|---|---|
| 1 | `brane-tower-q-laplacian-decay` boxed bound (fails at mode k=2, #11039 B4) | resolvent x/(1+x) per mode | remainder ≤ ħ_q⁴‖Δ²ρ‖ (Lean `resolventMode_sub_le`, already on main) | no (tower = resolvent at s = ħ⁻² stays an input) | **closes** (statement repair, block edit needs OK) |
| 2 | E₀ tower factor, bean qou-y3bm (series assumed, not derived) | dissipative tower at λ₁ = 1 | A: +0.972 % (≈ ruled) or B: −0.972 %; matches #8648 finding that levels need signs | yes: sign of the n = 1 term; λ₁ = 1 premise still open | **partial** |
| 3 | Bring graph resistance / heat trace, bean qou-pu8v | heat trace 1+11e^{−2t}+5e^{−4t}+4e^{−5t}+5e^{−6t}+4e^{−7t}; Laplace at s=0 = discrete-sunset G | remark: R_edge = 29/60, Kirchhoff 3761/14, sunset G is the s=0 resolvent | no | **closes** (exposition; no accuracy move) |
| 4 | Ideal-gas boundary correction (stated "not proved") | Kac/Weyl heat trace, Dirichlet or Neumann | a V-dependent ln Z term ∝ λ_T|∂U|/V | yes: boundary condition (sets the sign) | **partial**; contradicts the stated form |
| 5 | Closed-loop self-energy core a (2 ln(R/a) divergence, a_q undefined) | heat-kernel cut-off at one Planck step t_P | a = diffusion length at t_P, in bond units | yes: cut-off time; bond length still needed | partial (selection risk) |
| 6 | Magnetic κ (needs 0.750093) | ½[X,[X,·]] is a dephasing generator; semigroup e^{−t·ad_X²/2} | κ as a dephasing time | yes: t, unnamed | no unless t is derived (else a fit) |
| 7 | Action-term labels | spectral action: heat-trace coefficients a₀, a₁, a₂ of Δ_ξ | labels for cosmological / Einstein / Yang–Mills terms | yes: cut-off f and Λ | partial (labels only) |
| 8 | Coulomb heavy-pair drift (−21..−24 %) | letter-weighted Green function / screened resolvent | uniform weight rescales by 1/κ (Lean `greenFunction_uniform_weight`): no A-shape change; screening needs s | s would be fitted | **no** |
| 9 | Coulomb cell c, pressure radius | R_Q = 1/√λ₀ is already the slowest heat-decay rate | nothing new; q has no length | — | **no** |
| 10 | Positive 3-body cumulant (qou-edt7, qou-brng) | zeta-determinant (heat-trace Mellin) assembly | b3 opposite sign to b2 (H2) | — | **no** (new negative) |
| 11 | Q_β ladder factor above 1 (qou-cds1) | any dissipative resummation | factors ≤ 1 (H3) | — | **no** |
| 12 | Neutron lifetime by relaxation | spectral gap of the dispersal chain | already done (#10926): 21 orders short | — | no |
| 13 | Colour β₀ sign via heat time (qou-bwwr) | heat time as RG time | already done (#9059): miss | — | no |
| 14 | C9-Λ energy scale | KMS / Gibbs heat kernel | already the one-temperature arm (+11.7 %) | — | no new |
| 15 | Collision / q-Gamow | resolvent poles | needs a q>1 connection formula, not supplied | — | no |
| 16 | g_A / axial | — | no mechanism found | — | no |

## Bottom line
The dissipative sign closes one statement (row 1), gives exposition for one (row 3), and turns one ruled
assumption into a named choice (row 2). It does not move the Coulomb drift, the binding sign, Q_β, g_A or
lifetimes. It adds one proved negative (row 10).

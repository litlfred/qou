# F9 claim table: M_tower derivation status (epic qou-mfx2, PR #10489), 2026-11-30

Lean status re-verified 2026-11-30 on this branch: all 13 cited files compile (lean-direct exit 0), no
`sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound}. "in-tree" = library module (lakefile glob);
Probe Lean files backing PROVED rows were moved to `QOU/MassTheory/MTower/` (owner, 2026-11-30, "Move into library").
Production code stays on S (owner rulings 2026-11-30); nothing here changes the bond letters (2026-11-21) or the γγ card-1 cheapest-passing selection (2026-11-25, #9426)
or the cheapest-passing selection (2026-11-25).

| # | Claim | Status | Evidence | Lean-able? (EXACT-NUMERIC rows) |
|---|---|---|---|---|
| A1 | Telescoping: Π_k R_k = N(x)/τ(x)², Z = Π 1/R_k = \|τx\|²/τ(x†x); 1/R_k = cos²θ_k | PROVED (in an abstract Markov tower whose axioms are structure fields) | `QOU/MassTheory/MTower/Links12.lean` (`telescope_prod`, `Z_eq`, `inv_ratio_cos_sq`) | — |
| A2 | Piece locality: ratios multiply across a cut; Z multiplicative; gluing pairing | PROVED (same structure) | `QOU/MassTheory/MTower/Links12.lean` (`ratio_mul`, `Z_mul`, `ratio_gluing`) | — |
| A3 | R_k ≥ 1, and for monotone g, R ≥ 1 ⇒ B_der ≤ 0 under the upward reading | PROVED | in-tree `TowerRatioSign.lean` (`one_le_ratio`, `binding_nonpos`) | — |
| A4 | R_k = τ(y†y)/τ(e y† e y), y = E_k(x), e = q − σ (TL quotient) | PROVED for TL₃, TL₄ sandwiches; general n EXACT-NUMERIC | `QOU/MassTheory/MTower/JonesGluing.lean` (`glue_sq`, `jones_TL3_*`, `jones_TL4_*`) | general n: needs a TL_n conditional expectation in Lean (medium) |
| A5 | Inversion: f(x)+f(1/x) = h ln Σ q^{−n²}xⁿ − h ln(q⁻²;q⁻²)_∞ | CONDITIONAL on the Jacobi triple product (hypothesis `hJTP`) | `QOU/MassTheory/MTower/InversionDual.lean` | discharge JTP: needs Mathlib JTP (infrastructure) |
| B1 | q-base coefficients: 1/(n[n]_q) = ((q−q⁻¹)/n) Σ_m q^{−(1+2m)n} | PROVED | in-tree `QDilogCoeffHasSum.lean` (`hasSum_coeff`) | — |
| B2 | −Li₂^q(−x) = h Σ_m ln(1+xq^{−(2m+1)}) | PROVED as the symmetric Jackson integral: the product solves F(qx)−F(x/q) = h ln(1+x), coefficients forced to (−1)^{n+1}/(n[n]_q), solution continuous at 0 unique. Conditional only on the symmetric q-integer (corpus convention) | `QOU/MassTheory/MTower/SuqHaar.lean` (`towerSum_symm_qdiff`, `symm_coeff_forced`); probe `f11_consistency_audit.lean` (`symJackson_unique`) | — |
| B3 | Σ_m q^{−(2m+1)} = 1/(q−q⁻¹) = 1/h | PROVED (new) | in-tree `MTowerPrefactor.lean` (`radial_weights_hasSum`) | — |
| B4 | z_D = q − 1/[2] = q³/(q²+1) (Markov weight = SU_q(2) quantum-dimension point) | PROVED (new); identification with quantum Schur–Weyl is cited, not proved | `MTowerPrefactor.lean` (`markov_param_convD`); `f3e`(`markov_norm_convD`) | — |
| C1 | Markov move x ↦ xσ_n^{±1} keeps R_1..R_n and appends universal R_± = [4]q^{∓3}; R_+ = m_e | PROVED (the two ratio values); "keeps R_1..R_n" EXACT-NUMERIC | `QOU/MassTheory/MTower/MarkovRatio.lean` | the keep-part: yes, via A2 `ratio_below` once σ_n is in the tower (cheap-medium) |
| C2 | Grouped Markov two-slot trace factorises (cumulant ≡ 0) | PROVED (H₃) | `QOU/MassTheory/MTower/CumulantH3.lean` (`markovWeights_two_slot_factor`) | — |
| C3 | Ursell regrouping; vacuum-blind binding; free-strand stability of T_conn | PROVED | in-tree `TowerUrsellConnected.lean` | — |
| C4 | F6(c) Σ[D(R_k/[4])−D(q³)] invariant under S±, not under conjugation (spread 0.104) | S± part PROVED (`symm_invariant`); conjugation failure REFUTED-(a) by numeric counterexample | `f6_markov_invariant_rk*.{lean,out.txt}` | counterexample: transcendental (f), no |
| C5 | No-go: among spectral class functions τ(F(x)) on H_n, only linear τ is Markov- and conjugation-invariant | REFUTED-(a) for the tested F (counterexample τ((xσ)²)/τ(x²) not universal); general statement OPEN | `f6b_spectral_slot_probe.out.txt` | the counterexample: yes, finite rational in Q(q) on H₃ (cheap-medium) |
| C6 | Production per-generator V̂ is not conjugation-invariant | REFUTED-(a) numeric | `f3_presentation_invariance_probe.out.txt` | finite rational on H₃: yes (cheap-medium) |
| D1 | Framed coloured traces Ĵ_k invariant under conjugation and S±; convention D = SU(2)_q point (colour (1,1) trivial) | EXACT-NUMERIC (+ standard RT theory, cited) | `f6b_colored_trace_probe`, `f6b_colour_tower_probe` | no: needs coloured RT invariants in Lean (infrastructure) |
| D2 | Connected-sum lemma J_k(nucleus) = J_p^Z J_n^N/[k+1]^{A−1}; no link invariant sees a single-crossing bond sign | k = 1 PROVED under cut factorisation (`colour_one_connected_sum`); general k REFUTED-(b)/standard knot theory | `QOU/MassTheory/MTower/MassTowerExact.lean`; `f6b_colour_tower_probe.out.txt` | general k: infrastructure |
| D3 | Ribbon bond lemma J^fr(X l Y) = J^fr(X)J^fr(Y) β_k/[k+1], β_k = aθ_k + b/θ_k | PROVED at k = 1 (hypotheses explicit); k ≤ 2 EXACT-NUMERIC (1e-69); k ≥ 3 OPEN | `QOU/MassTheory/MTower/RibbonBond.lean` (`ribbon_bond_colour_one`, `bond_twist_weight`) | k = 2: needs cabled trace (medium-hard) |
| D4 | Growth δ_p = 4k(k+1), δ_n = 6k(k+1) | EXACT-NUMERIC (k ≤ K) | `f6b_growth_probe.out.txt` | no (per k only, infrastructure) |
| D5 | Orientation: r diverges, 1/r converges, stable at K = 6 | NUMERIC | `f6b_tower_variants_probe_K6.out.txt` | no (transcendental) |
| D6 | Three-term colour recurrence ⇒ continued fraction = one star-mesh (Kron) rung; JW fixed point q | PROVED (order two) | in-tree `LadderContinuedFraction.lean`; block `rem:colour-tower-ladder` | — |
| E1 | C1: 1 − 1/R_k = (E_Kron + E_off)/‖y‖², Ocneanu-weight conductances | PROVED (star defect = mesh energy; nucleon slot k = 3) | `QOU/MassTheory/MTower/BratteliKron.lean` (`star_defect_eq_mesh`, `slot3_defect`) | — |
| E2 | Unknot ladder DtN conductance 1 − 1/q; chain transfer rank one | PROVED | `BratteliKron.lean` (`unknot_dtn`, `chain_rank_one`); `LadderContinuedFraction.lean` | — |
| E3 | Graph topology is not the ⁴He lever (chain 1.37 / ring 1.60 / K₄ 1.73 MeV) | REFUTED-(a) numeric (diagnostic vs AME) | f8 out | no |
| F1 | γγ bond V(s)³ (2026-11-21 letters, 2026-11-25 card-1 selection #9426) links the nucleons (Borromean-type, pairwise lk 0) yet carries ~0 binding in every chart (β ≈ [k+1]) | NUMERIC, recorded under the CURRENT rule; revisit OPEN (no rule change) | `f2c_gg_bond_links_probe.out.txt` | lk 0: yes (finite, cheap) |
| G1 | Radial weights q^{−(2m+1)} = def:mass-identity framing factor q^{−n−2w} at n=1, writhe m (R1) | EXACT (identity of exponents) | `f3f_radial_tensor_probe.out.txt` | trivial |
| G2 | (conditional on P = bar covariance of the tower functional; owner 2026-11-30) f = Tr_{M(−ρ)} ln(1+xK)/Tr K; h = 1/Tr K; offset q⁻¹ ↔ −ρ (shifted-Weyl fixed point); node = geometric midpoint of the Jackson cell | PROVED (conditional only on the symmetric q-integer) → block prop:mtower-radial-trace-log (was conj; owner 2026-11-30) | `SuqHaar.lean` (`verma_qdim_hasSum`, `dot_action_fixed_iff`, `midpoint_weight`) | — |
| G3 | The strand tower cannot supply the radial weights (R3); no single Frobenius pairing yields E(1/R_k) | REFUTED-(b) | `QOU/MassTheory/MTower/SlotTransport.lean` (`functional_affine`) | — |
| G4 | def:mass-identity picks M(−ρ)/the symmetric [n]_q (K = one-strand framing factors) | NAMED CONJECTURE conj:mtower-verma-origin (F10c working); strand-tower route REFUTED-(b) (`functional_affine`) | f3f; `SlotTransport.lean` | — |
| H1 | ident:mass-endomorphism-tower's Li₂^q is NOT derived from def:mass-identity; sign of Σf(R_k) undetermined | OPEN (owner: "Record the gap as open") | rulings 2026-11-30 | — |
| H2 | q-Askey type (little q-Jacobi / q-Bessel) of nucleon colour recurrences | OPEN (bean qou-mtrc) | — | — |
| H3 | Scale gap: B/A 0.48/0.56/0.57 (²H/⁴He/¹²C, dimensionless) 5–15× short for ⁴He, ¹²C | OPEN (diagnostic only) | F6 audit | — |
| I1 | Woronowicz Haar reading of the tower term | REFUTED-(a): coefficients q^j/(j[j+1]) ≠ 1/(j[j]) (PROVED `haar_coeff`) | probe `f11_consistency_audit.lean`; f10 out | — |
| I2 | Plain (non-symmetric) Jackson reading | REFUTED: gives (1/q)F(qx) (PROVED `plainJackson_term`) | f11 probe | — |
| I3 | Pentagon cross-term on adjacent Hecke letters (S12) | REFUTED-(a): trivial character forces r = 1 (PROVED `no_qWeyl_of_character`) | `SuqHaar.lean` | — |
| I4 | Kron-only (star-mesh) ratio is conjugation-invariant | REFUTED-(a), numeric (F8 K) | f8 out | — |
| I5 | Q1 Σg(1/R_k) as the carried form | NOT CARRIED (owner 2026-11-30: fails Markov moves and conjugation); research column | rulings | — |
| L | Labels | Every binding number on single-crossing letters is a "bond-count diagnostic (superseded letters, 2026-11-21)" (owner, F11 card 4): D-rows B/A, E3, H3 | rulings | — |
| G5 | F10b: F = h ln det(1 + xJ/q), J = little q-Jacobi (a=b=1) ladder of the Haar/Jackson measure; q-difference is not a Kron rung; = ASEP one-site shift | log-det EXACT (spectral argument) + NUMERIC (60 rungs, 1e-5); not-a-Kron-rung and site shift PROVED (`kron_rung_forces_point_mass`, `gas_site_shift`) → rem:mtower-ladder-log-det | `SuqHaar.lean`; `f10b_network_probe.out.txt` | log-det: needs spectral theory of Jacobi operators (infrastructure) |

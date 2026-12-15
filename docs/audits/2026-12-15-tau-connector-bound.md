# The tau connector bound and the loop form of the lepton rule (2026-12-15)

Thread "Restate the muon premise pre-archimedean". Owner card "Record the tau bound, then search";
owner asked "can we write that rule in terms of cap/cup/vacuum ring?" and "lean prove all you can".

## Literature
Floyd–Hatcher and Guéritaud 2006 (layered triangulation of a once-punctured torus bundle: one
tetrahedron per letter of the monodromy word in R, L; the layered complex is canonical);
Thurston 1978 (Anosov monodromy gives a hyperbolic bundle; a straightened ideal tetrahedron has
volume at most v_tet = 1.01494...); Neumann–Zagier 1985 (Bloch invariant). The corpus already had
the layering code (QOU/Observations/LayeredTriangulation.lean) and the muon connector chain
(ConnectorVol41Chain.lean); the tau computation reuses both.

## Proved (Lean, ring level)
TauConnectorMonodromy.lean:
- connector_conj: sigma0^-2 (sigma0^n sigma1^-1 e^-1) sigma0^2 = sigma0^(n-3) sigma1^-1 for all n.
  One conjugator for muon (n = 4) and tau (n = 6).
- rho(sigma0^k sigma1^-1) = R^k L; rho(tau e^-1) = R^2 (R^3 L) R^-2, so tau connector ~ R^3 L (trace 5 via the layering closing map). Group equations only, no coordinate matrices (matrix-use ratchet).
- tau mu^-1 = sigma0^2 (image R^2, parabolic).
- layering of LLLR: four tetrahedra, closing map R^3 L, edges assigned, faces match.
- tau_le_two_mu: under one rule hbar^2 m_x = m_e Vol for both, with Vol(mu) = 2v and
  Vol(tau) <= 4v, m_tau <= 2 m_mu. No q.
MassRuleVacuumLoop.lean:
- q hbar_q^2 = -(d + 2), d = cap o cup the loop (Kauffman sign, q root of t^2 + d t + 1).
- hbar_q unit iff d + 2 unit; the restated muon premise is equivalent to
  -(d + 2) mu = q m_e iota(2[zeta]); the cone sum satisfies -(d + 2) phi(C) = q; the same identity
  in End(1) of any preadditive monoidal category, for any cup and cap.

## The bound against measurement (here only, never in a proof)
| quantity | volume rule | measured | factor |
|---|---|---|---|
| m_tau / m_mu | <= 2 (q-free) | 16.817 (PDG) | >= 8.4 short |
| m_tau / m_e at the production q0 | <= 2 x 206.77 = 413.5 | 3477.2 | >= 8.4 short |
So the volume rule cannot be the single lepton rule. The stale tau word in ConnectorVol41Chain.lean
(sigma0^2 sigma1^-1 sigma0 sigma1^-1, connector parabolic) and the "tau connector parabolic" note
in cone-jackson.md predate the 2026-12-04 ruling; under the ruled word the connector is hyperbolic
but too small.

## Cup/cap reading of the rule
hbar_q^2 = -q^-1 (cap o cup + 2): the step is the loop's departure from its classical value -2,
times the chirality q^-1. So the rule needs the loop, q and one weight per connector. The volume
weight is the regulator of a Bloch class (the only archimedean step); the next candidates are
closure weights (Markov trace, Jones, Burau trace), all vacuum-ring scalars from cup and cap.

## Next
Preregistered search: computations/probes/lepton_trace_weight_rule/PREREG.md (not yet run).

## Result of the preregistered trace-weight search (run once, 2026-12-15)
Probe: computations/probes/lepton_trace_weight_rule/probe.py (exact sympy), output probe.out.txt.
Validation: F_Bor(1) = 6, and the production pin 2·Vol/ħ²·F_Bor − 12 reproduces r_pe to 12 digits,
so the H_3 convention-D trace in the probe is the production one.

All 13 candidate rows fail. No weight gets the tau within 85 %:
| weight | best m_tau/m_mu over all rows | measured |
|---|---|---|
| W1 Markov trace × [3]!/q³ (as F_Bor) | 1.30 | 16.82 |
| W2 Jones of the closure | 1.20 | 16.82 |
| W3 Burau trace | 1.50 | 16.82 |
| W4 volume (control, upper bound) | 2.00 | 16.82 |
Re-pinning q0 with each candidate's own muon value brings the muon to within 2–8 % (W1 column B:
+1.8 %), but never moves the tau.

Why, structurally: every candidate weight is a Laurent polynomial in q of low degree, and the
generation step τμ⁻¹ = σ₀² changes it by a factor near q^{±2} ≈ 1.2–1.5 at q0 ≈ 1.11. A factor of
16.8 per generation cannot come from a bounded-degree vacuum-ring weight at this q. So a single
rule "weight/ħ²" with one ħ for all leptons is ruled out for these four weights; a single rule
would need the generation to enter through something that scales like a power of 1/ħ (≈ 10 per
power at q0) or of the twist at much larger degree. Neither is derived; no candidate is selected.

## Calibration and length scales (owner asked 2026-12-15: "recall different length scales and CAL123... are they applied approtiatley here?")
- CAL-1 (m_e, λ_C): every rule is a ratio m_x/m_e; no absolute mass. Correct.
- CAL-2 (q₀, L-β): in the canonical layer q₀ is defined by m_μ/m_e = Vol(4₁)/ħ², so a muon row is not a
  test there; only m_τ/m_μ is. The search used the proton-pinned production q₀ (physical-layer
  precision substitution), and its column (b) re-pin is a selection move, reported but not evidence.
- CAL-3 (m_π, λ̄_π): not used. Using it for the tau would be a fourth calibration.
- Robustness: m_τ/m_μ for every trace weight across 1 < q ≤ 2 stays ≤ 7 (≈ 1.2–1.5 at q ≈ 1.11; scan
  over q = 1.01…2.0). The volume bound is q-free. So no choice of length scale for q rescues these
  rules. prop:generation-twist-trace explains why: a linear trace weight changes by a factor tending
  to q² per generation. A per-generation factor ≈ 16.8 would need the generation to enter through a
  different scale per generation (e.g. a factor ≈ 1/ħ ≈ 10), which would have to be derived.

## Exact volumes of the generation connectors (SnapPy census, punctured-torus bundles `b++<word>`)
| connector | word | census | volume |
|---|---|---|---|
| μ e⁻¹ | LR | m004 (4₁) | 2.029883 |
| (R²L) | LLR | m009 | 2.666745 |
| τ e⁻¹ | LLLR | m023 | 2.989120 |
| generation 4 | L⁵R | s000 | 3.296902 |
So under the volume rule m_τ/m_μ = 2.98912/2.02988 = 1.473 exactly-up-to-census (bound was 2).
Volumes grow sublinearly in the word length, which strengthens the negative.

## Per-generation partition functions (PREREG computations/probes/generation_partition_functions, run once)
Owner: "each generation has derivable paritition function for scales?"; "all".
| rule | m_τ/m_μ at q0 | over 1 < q ≤ 2 | verdict |
|---|---|---|---|
| A1 full cone ℕ² (C = ħ⁻² for every generation) | 1.473 | 1.473 (q-free) | fail |
| A2 fundamental domain ℕ² \ M_k ℕ² | 1.698 | 1.68–1.73 | fail |
| B state sum, leading order (= census volumes) | 1.473 | q-free | fail |
| C Hecke level 2g, all partitions | 1.009 | 1.00–1.31 | fail |
| C Hecke level 2g, ≤ 2 rows | 0.314 | 0.31–0.32 | fail |
Measured 16.82. Structural reading: the cone of every connector is the same ℕ² (two Jackson
directions, so ħ⁻² for every generation); its fundamental domain and the level-2g Plancherel sums move
the scale by O(1), never by a factor ~10. None of the three derivable partition functions supplies a
per-generation scale.

## A separate length scale per generation (PREREG computations/probes/generation_length_scale, run once)
Owner: "try... separate length scale. or q factor in length scale?"; "keep pushing".
| rule | m_τ/m_μ at q0 | m_τ/m_e at q0 | verdict |
|---|---|---|---|
| S1 Vol_g/ħ^g (one Jackson direction per generation) | 14.86 | 3073 | fail, −11.6 % |
| S2 Vol_g/ħ^(2g−2) (one direction per tetrahedron) | 150.0 | 31015 | fail |
| S3 Vol_g/ħ_{q^(2g−3)}² (q-power step per twist) | 0.20 | 41 | fail |
| S4+ Vol_g/ħ² · ℓ(q)^(g−2), ℓ = L-β/λ_C | 1.69 | 350 | fail |
| S4− Vol_g/ħ² · ℓ(q)^−(g−2) | 1.28 | 265 | fail |
Measured: 16.82 and 3477. S1 is the only rule of the right size; it is 11.6 % low and strongly
q-dependent (16.2 at q = 1.1, 8.8 at q = 1.2), so it is not robust and is not selected. Lean
`GenerationConeSeries.lean` proves its structural reading: the cone sum in n directions inverts
(1 − p)ⁿ, so each extra direction is one more 1/ħ.
Diagnostic only (a fit, never a result): the volume rule would need q_τ = 1.0302 for the τ,
log q_τ / log q0 = 0.285.

## Post-hoc observation (NOT preregistered; recorded at the owner's request, 2026-12-15)
Found after the length-scale run, by looking at the measured ratio, so it is not a test of
anything. Keep S1's extra 1/ħ but weight by the connector trace instead of the volume. The traces
are proved: tr ρ(x e⁻¹) = tr(R^k L) = k + 2, so μ gives 3 and τ gives 5 (`layer_tau_trace`). Then
m_τ/m_μ = (5/3)/ħ_q = 16.8211 at the production q0. PDG 2024 gives 16.81769 ± 0.00085, so the
miss is +205 ppm (4.0 σ). Equivalently, the τ "volume" S1 would need is 3.3826, and
(5/3)·Vol(4₁) = 3.3831. Against it:
- it is post hoc;
- it is 4 σ off, far outside σ_pred ≤ σ_exp/100;
- it fails for the electron (g = 1, k = −1, trace 1, giving m_e/m_e ≈ 6.8);
- neither the extra 1/ħ nor the constant Vol(4₁)/3 is derived.
Status: an observation only. A derivation of the extra direction would have to come first, and
be preregistered, before this could be tested.

## Step-by-step folding on the Hecke tower (PREREG computations/probes/lepton_folding_tower, diagnostic, run once)
Owner: "do tetrahedra folding step by step ... full strands, track q^k on the tower. we must have
dropped a vertex operator". Exact H_3(q) expansion (probe.out.txt). Findings:
1. The tower x_k = σ0^k σ1⁻¹ obeys x_{k+2} = x_k + h·x_{k+1} (from σ0² = 1 + hσ0). Each generation
   step multiplies χ_(3) by q², χ_(1,1,1) by q⁻², and the (2,1) block by a matrix with eigenvalues q², q⁻².
2. The τ connector (conjugate to σ0³σ1⁻¹) is NOT a single vertex: σ0³σ1⁻¹ = V + h·σ0²σ1⁻¹, with
   V = σ0σ1⁻¹ the photon's vertex term and the μ connector. So the τ carries one extra channel,
   σ0²σ1⁻¹ (monodromy R²L, census m009), weighted by one power of the step h = q − q⁻¹. The volume rule
   gives the τ connector one geometric weight and so drops this h-weighted vertex.
3. q-tracking the traces: |χ_(2,1)| of the connectors is (q^{2n}+1)/(q^{n−1}(q²+1)), with n = 3 (μ)
   and 5 (τ). It equals 3 and 5 only at q² = −1, which is the SL₂(ℤ) specialisation. At q0 it is 1.0437
   and 1.1330, a ratio of 1.0856, not 5/3. So the post-hoc (5/3)/ħ observation does not survive
   tracking q.
4. Tetrahedra: μ (RL) has 2 regular tetrahedra, D = 1.014942 each. τ (R³L) has 4 tetrahedra in
   two mirror pairs, D = 0.915891, 0.578669, 0.578669, 0.915891 (sum 2.989120 = Vol). The layering
   is palindromic.
No rule is proposed here. Testing reading 2 needs its own PREREG.

## Two-channel τ (PREREG computations/probes/tau_two_channel, owner card, run once)
Lean `GenerationTwistTrace.tower_split` proves x_{k+2} = x_k + h·x_{k+1} in any ring with
s² = h·s + 1 (h central), and `tau_connector_split` the case σ0³σ1⁻¹ = V + h·σ0²σ1⁻¹. Treating the τ
as additive over the two channels, with p extra Jackson directions on the h-channel:
| rule | m_τ/m_μ at q0 | error |
|---|---|---|
| C(0) connector split | 1.275 | −92 % |
| C(1) | 3.77 | −78 % |
| C(2) | 28.98 | +72 % |
| F(0) full-word split | 1.217 | −93 % |
| F(1) | 3.19 | −81 % |
| F(2) | 23.10 | +37 % |
All fail (measured 16.82). The split is exact, but an additive channel rule overshoots or
undershoots by integer powers of ħ, since h ≈ 0.21 and 1/ħ ≈ 10. The dropped vertex is real
algebra; additivity is not the right way to put it back.

## What a derivation must produce (owner: "try to derive", 2026-12-15)
- Rigidity (proved: rem:hbar-square-cone-jackson, GenerationConeSeries): a cone sum in n directions
  of any F with F(0) = 0 gives F(1)/ħⁿ. So a cone rule for the τ reads m_τ/m_e = F_τ(1)/ħⁿ.
- At q0 the τ needs F_τ(1) = 34.14 (n = 2), 3.3823 (n = 3), 0.3351 (n = 4). 0.335 is below the minimum
  cusped hyperbolic volume (2.0299, Cao–Meyerhoff), and 34.1 is above every volume in the R^kL family
  (bounded by 2·v_oct). So n = 3 is forced by size (inference using the measured m_τ; audit only).
- Target: F_τ(1) = 3.3823 = 1.1315·Vol(R³L). Census R^kL volumes: k = 4, 3.1773; k = 5, 3.2969;
  k = 6, 3.3776; k = 7, 3.4345. Post-hoc near-misses (not claimed): (5/3)·Vol(4₁) = 3.3831 (+254 ppm);
  Vol(R⁶L) = 3.3776 (−0.14 %), the τ word's own monodromy, which conflicts with the μ using its
  connector.

## Routes A, B, C (owner: "A B C", 2026-12-15; each preregistered, run once)
- C, literature: Bonahon–Wong–Yang (arXiv:2112.12852) build the quantum trace of a punctured-torus
  mapping class flip by flip, one quantum dilogarithm per diagonal exchange. Its leading growth is
  vol/(4π); the subleading terms are 1-loop (torsion) invariants (Dimofte–Garoufalidis). No
  convention ties their expansion parameter to ħ_q, so this route gives no testable rule yet.
- A, multiplicative step (computations/probes/tau_multiplicative_step): m_τ/m_μ = R·λ/ħ with
  λ ∈ {1, q², q⁻², (q²+q⁻²)/2} and R ∈ {1, Vol ratio}. Best: R = Vol ratio with λ = (q²+q⁻²)/2,
  15.19 (−9.7 %); then λ = q², 18.31 (+8.9 %). All 8 fail.
- B, vertex inside the trace (computations/probes/tau_vertex_in_trace): m_τ/m_μ = R·W_τ/W_μ/ħ with
  W ∈ {|tr_M|, |χ_(2,1)|} of the whole connector element. Best: χ_(2,1) with the volume ratio,
  16.13 (−4.1 %). All 4 fail.
Net: the closest rule so far is −4.1 %, and it is still ~800 σ from PDG. No derivation of the τ
scale has been found.

## 1-loop (torsion) dressing (PREREG computations/probes/tau_one_loop, run once)
Dimofte–Garoufalidis 1-loop invariant (arXiv:1202.6268, Def. 1.2), computed exactly from the
SnapPy Neumann–Zagier data with an integer flattening (Smith form). It is unchanged by a 2–3 move
(N = 2 → 3 and 4 → 5), and on the knot 4_1 it gives √3/2 at the knot meridian, which is the
published normalisation. The peripheral row SnapPy calls "meridian" on b++ bundles is the fibre
boundary.
| | RL (μ) | R³L (τ) |
|---|---|---|
| fibre-boundary row | 3 | 14.6023 |
| other row | 0.8660 | 12.8065 |
Rule T(e) = S1 · |τ_τ/τ_μ|^e: T(−½) = 6.74 (−60 %), T(0) = 14.86 (S1), T(+½) = 32.79 (+95 %).
With the other row, it is 3.86 and 57.2. All fail. The 1-loop term moves the τ by factors of 2–4,
not the 13 % that is missing.

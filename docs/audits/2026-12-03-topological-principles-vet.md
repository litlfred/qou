# Vetting the "five topological principles" proposal and its M_tower derivation (2026-12-03)

Checked against litlfred/qou main at 2e3eaab67. Every "already done" row cites a file on main.

## Verdict table

| # | Claim in the proposal | Verdict | Evidence |
|---|---|---|---|
| M | −Li₂^q(−x) is h·ln of a q-Pochhammer product | **Correct, already closed in Lean.** Step q⁻², offset q⁻¹, prefactor h: −Li₂^q(−x) = h Σ_m ln(1 + x q^{−(2m+1)}). A q⁻¹-step product is a different function. Origin (symmetric Jackson integral / Verma M(−ρ)) is closed-Lean conditional only on the symmetric [n]_q. | `QDilogCoeffHasSum.lean`, `MTowerPrefactor.lean`, `MTower/SuqHaar.lean`; numeric agreement 1.3e-65 in `f1_qbase_jensen_vacuum_probe.out.txt` |
| M′ | The real M_tower gaps | **Open, and they are not the q-step.** (i) Chart mixing: f is applied to |V̂|, a linear-trace volume, inside a log-type function. cal1_unique proves additivity forces the log chart, and the linear chart is not additive (`linear_trace_chart_not_additive`). (ii) Jensen: mixing Wedderburn blocks before vs after f moves T/A by 0.13–0.49 per nucleon, the same size as the binding. (iii) The z² cross term is the disconnected moment; the grouped 2-slot Markov cumulant is exactly 0 and the code's pair term survives an identity slot. (iv) The single and cross terms violate stabilisation (tensoring a free strand) by 0.82 and 1.45 m_e. | `ElectronCategoricalEnergy.lean`; f1 probe §G3; `CumulantH3.lean`, f2 probe §6; f5 probe violators table |
| P1 | Binding = face gluing = TL surgery e = q − σ, not a braid word | **Algebra correct; as a binding rule it hits a cap.** (q−σ)/[2] is the P₋ idempotent and τ_D(P₋) = 1/[2]² exactly. New probe: Jones multiplicativity holds exactly (τ(p₀p₁p₀) = τ(p₀)/[2]², τ(p₀p₁) = [2]⁻⁴), so TL-monomial gluing is exactly additive in the log chart: no connected 3- or 4-body term. Any per-face-constant rule gives B(⁴He)/B(²H) ≤ C(4,2) = 6 against AME 12.72. Refuted-(a) for monomial gluing. It does escape the F17 L1 cap (that cap is for invertible words). | `f19_face_glue_probe.py`; Lean `f19_face_gluing_cap.lean`; F17 audit, `exchangeDet_pow_two_le_four` |
| P2 | A^{2/3} surface term from bulk vs rim face counting | **Gives the shape, not the magnitude; partly done.** Face counting is a per-face-constant rule, so P1's cap of 6 applies at A ≤ 4. The isoperimetric A^{2/3} is asymptotic and says nothing at A ≤ 12. "Minimise exposed area" is a selection rule. Also an arithmetic slip: A tetrahedra have 4A faces, not 2A. Production already moved to 3D q-tetrahedral binding (#10865); Ehrhart counts closed (Q10). | #10865, open-questions Q10, Q13 (B.2 parked) |
| P3 | GNS / Pimsner–Popa normalisation, stabilisation invariance | **The principle is sound and was already audited (Track B.3, F5).** Its useful output is negative for current code (M′ iv). But (a) the bar-* form is not positive on H₃ (eigenvalue −0.0086), so "the unique GNS inner product" is not available as stated; (b) the paired word adds nothing beyond the linear trace (κ = ρ², Lean); (c) a normalised transition probability is dimensionless, so it does not remove the energy-map question in β-decay; (d) "cal1's factor 3 = electron on 3 strands" is a reading after the fact. | F5 probe; F10n (`kappa_eq_trace_ratio_sq`); electron-categorical-weight audit |
| P4 | Faddeev state integral gives the Li₂ window and the α/2π prefactor | **Half done, half unsupported.** f = h ln φ_b + O(1.7e-42) is already found (F3c); the modular-double partner nome is dead at real q (F10g). ∫_{q⁻²}^1 Li₂(t)/t dt = Li₃(1) − Li₃(q⁻²) is one cell of the same q⁻² lattice: suggestive, not derived. α/2π is the Schwinger term, i.e. imported QED, the very habit the proposal rejects. | open-questions Q3, Q6 |
| P5 | Particles = minimisers of one complexity functional | **Owner call, parked (B.5).** Legitimate only if the functional is fixed before any comparison; otherwise it is selection against the target. | open-questions Q13 |
| τ | Tau / Koide paste | Standard facts correct: Δ² acts as q⁶, 1, q⁻⁶ on [3], [2,1], [1³]; C = σ₁σ₀ has C³ = I and χ = −1 on [2,1]; TL₃'s Gelfand–Tsetlin algebra has dimension 3. Identifying that 3 with generations is a choice. The 0.5054 : 0.4946 vs "1/3 or 1/2" step picks a normalisation after seeing Koide. Route B's "q² step gives 16.8" fails: q₀² = 1.232. m_μ/m_e is CAL-2, so only m_τ/m_μ would be a prediction. | — |

## New probe (preregistered in the file header, run once)

`computations/probes/mtower/f19_face_glue_probe.py` / `.out.txt`. P1, P2 exact (sympy). P3 combinatorial. P4 energy per P₋ projector in the cal1 log chart: 1.9329 MeV (m_e is CAL-1; AME is comparison only). With 1 or 3 projectors per face, ²H = 1.93 or 5.80 MeV; ⁴He = 7.7–34.8 MeV depending on 4 or 6 faces. **None of these is selected**; the 1-projector ²H value lying near AME is not evidence, because the ratio cap of 6 fails every option.

## Follow-up run (owner chose "run both", 2026-12-03)

### Lean: `computations/probes/mtower/f19_face_gluing_cap.lean`

Generic `[Field R]` (cap: ordered field). Braid relation on the two-row block;
`P₋` idempotent; Temperley–Lieb relation `P₀P₁P₀ = [2]⁻² P₀`; convention-D
`τ(P₋) = [2]⁻²`; `τ(P₀P₁) = τ(P₀)τ(P₁)`; `τ(P₀P₁P₀) = τ(P₀)/[2]²`.
Cap: any per-face-constant energy on `A` cells is at most `C(A,2)` single-face
energies (two cells share at most one face, so the face graph is simple);
`A = 4` gives 6. No measured value appears in any statement. The comparison
with AME (⁴He/²H = 12.72) is made here in prose only.

Scope: the H₃ result is the smallest case of Jones' multiplicativity; the cap
covers every TL-monomial gluing rule and nothing else.

### Probe: `computations/probes/mtower/f19_jw_block_probe.py`

Preregistered in the file header. For the central idempotents `z_j` of `TL_n`
(block with `j` through-strands, `d_j` states, weight `[j+1]/[2]ⁿ`), the excess
over monomial face counting is `Δ(z_j) = ln([2]^j / ([j+1] d_j))`. Normalisation
`Σ_j d_j[j+1] = [2]ⁿ` checked symbolically for n = 2..10.

| expectation | outcome |
|---|---|
| E1: the fully glued block has `Δ = −ln Catalan(n/2) < 0` | **holds** (n = 4: −0.693; n = 10: −3.738) |
| E2: `JW_n` has `Δ > 0` but no cups | **holds** (n = 4: +1.142) |
| E3: no central idempotent has a positive excess on a block with cups | **fails.** One cup among many through-strands is positive from n = 8 (n = 8, j = 6: +0.214; n = 10, j = 8: +1.053). Also, the last cup at n = 8 raises Δ (j = 2 → 0: −3.048 → −2.639). |

Reading: the positive excess grows with the number of un-glued through-strands
(the JW part, `ln([2]^j/[j+1])`), and the pairing multiplicity `ln d_j` pulls it
down. So the central idempotents do give non-additive terms of both signs. Using
them for nuclei needs a map from a nucleus to `(n, j)`, which nothing in the
corpus derives. Choosing `(n, j)` to match ²H and ⁴He would be selection against
the target, so no nuclear number is computed here.

## Status

- Monomial face gluing: excluded as a source of ⁴He/²H > 6 (proved).
- Central idempotents: open; blocked on a derived nucleus → `(n, j)` map.
- Non-central non-monomial elements: untested.

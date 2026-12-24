# Which classical constants survive where a q-number belongs (2026-12-06)

**Issue:** #12415 · **Preregistration (committed first):** [`PREREGISTRATION.md`](../../computations/probes/classical_vs_quantum_unit_audit/PREREGISTRATION.md) · **Probe:** `classical_vs_quantum_unit_probe.py`, output `classical-vs-quantum-unit.out.json` (q₀ = 1.1099785827513808, mpmath 50 digits). Scope (a). Nothing wired, nothing fitted. Extends [the 2026-12-05 q-deformation audit](2026-12-05-q-deformation-audit-of-binding-coefficients.md) (PR 12147), whose Z(Z−1), [T][T+1] and edge-share trials are not repeated.

## Reading of the request
"Pew" matches nothing in the repo. I read the request as: are q-tetrahedra, q-integers and quantum dimensions used wherever the theory calls for them, and is any constant silently set to a classical 1, 2, 1/2 where a quantum value belongs (Dirac operator scale factors included)? If "Pew" meant a specific formula, say which and I will add it.

## Literature first
The standard fact used throughout: for real q > 1, [n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹) is the dimension of a spin-(n−1)/2 representation, and a **quantum dimension is bar-symmetric** (unchanged by q → 1/q), so it differs from n only at order λ², λ = ln q₀ = 0.1043 (Kirillov–Reshetikhin; Jimbo; held in `library/`, checked in the 2026-12-05 audit). A **framing or twist factor** qᵏ is bar-asymmetric and differs at order λ. Nothing new beyond the 2026-12-05 audit's reading of nucl-th/0703068, 9512017, 9605013, 0311097.

## Result 1: a screening rule that predicts which swaps matter (P0 held)
| factor | classical → q-analogue | ratio at q₀ | bar-symmetric |
|---|---|---|---|
| [2]/2, [3]/3, [4]/4, [5]/5 | n → [n]_q | 1.0054, 1.0146, 1.0274, 1.0441 | yes |
| [2]²/4 (degeneracy g = 4) | 4 → [2]² | 1.0109 | yes |
| pair weight 1/4 | → q²/(q²+1)² | 0.9892 | yes |
| edge share ½ | → 1/[2]_q | 0.9946 | yes |
| edge share ½ | → **z_D = q²/[2]_q** | **1.2254** | **no** |
| spin-orbit (q−1)/2 | → (q−1)/[2]_q | 0.9946 | yes |
| spin-orbit (q−1)/2 | → q−1 (corpus two-field) | 2.000 | no |
| uniform-ball 3/5 | → [3]/[5] | 0.9717 | yes |
| uniform-ball 3/5 | → Jackson (1−p³)/(1−p⁵), p = 1/q | 1.1020 | no |

Every bar-symmetric swap moves a number by 0.5–3 %; every swap that moves a scored number by 10 % or more is bar-asymmetric. **The identity z_D = q³/(q²+1) = q²/[2]_q (already in the corpus: `HyperbolicMesonClaspAndDiquarkSplit.lean:230`) says the whole +22.5 % of the edge-share change is the framing factor q², not the quantum dimension.** The quantum 1/2, 1/[2]_q, changes nothing (median error 11.1 % unchanged, PR 12147 TS2). So "quantum dimension everywhere" is not where the effect sits; the open question for the share is whether a q² framing weight belongs on a lone edge, which PR 12185 derived for the lone edge only.

## Result 2: scored trials
**TB, uniform-ball Coulomb coefficient 3/5 (production Coulomb for A > 16 uses the classical ball).** The probe reproduces production Coulomb to 2e−69 MeV before swapping. Median predicted/AME mirror displacement (30 odd-A pairs, 17 ≤ A ≤ 80):

| band | n | TB0 classical 3/5 | TB1 [3]/[5] | TB2 Jackson |
|---|---|---|---|---|
| A 17–40 | 12 | 0.7835 | 0.7614 | 0.8635 |
| A 41–80 | 18 | 0.7569 | 0.7355 | 0.8341 |

P-B1 held: the bar-symmetric q-analogue lowers Coulomb by 2.8 % and moves **away** from AME (production is already 22–24 % short). The Jackson variant raises it 10.2 % and moves toward AME, **which is not evidence**: the ratio is a ratio of q-integral moments chosen after seeing the sign, and §NO FITTING ranks it as a selection hazard. Neither is a derived replacement; the missing 22–24 % is the radius-law problem (qou-usft).

**TG, degeneracy g = 4 → [2]_q².** a_kin ∝ g^(−2/3), so the Pauli-ladder curvature scales by exactly (4/[2]²)^(2/3) = 0.99278 (−0.72 %) in every band. P-G held. (The a_kin flag, 8.025 vs 11.677 MeV, is a 45 % discrepancy and dwarfs this.)

**TR, radius constant √(q₀/2).** 2 → [2]_q changes R by 0.27 %, but only in the evaluator's alternative columns `coul_cas_MeV` / `coul_beta_MeV`; production Coulomb does not use it. Unscored.

**TK, spin-orbit premise.** The 1/2 in κ = (q₀−1)/2 = 0.05499: (q−1)/[2]_q = 0.05469 and (q−1)/(q+1) = 0.05212 are both inside the Nilsson window 0.05–0.08, as is the premise; q−1 = 0.1100 and q⁻²(q−1) = 0.0893 are outside. So **a quantum 2 reproduces the premise to 0.5 % without deriving it**; the factor stays an underived reading (PR 12145), and the shell term is excluded from every scored number.

## Result 3: located suspects, by status
| suspect | where | verdict |
|---|---|---|
| edge share ½ | `strong_contact_budget_mev` (`s = 1/2`) | quantum dimension 1/[2] does nothing; z_D = q²/[2]_q changes median error 10.8 → 3.2 % (PR 12147), owner call, lone-edge derivation only (PR 12185) |
| E₀ = m_e/(q(q−1)) | `docs/audits/2026-12-04-e0-scale-derivation.md` | **no classical limit exists** (singular at q = 1), so no classical formula is vestigial here; T3 already tested ℏ_q, q−1, h |
| 3/8 = C(3,1)/2³ in Q_β classical value | `QBetaGapClassicalLocalization.lean:76` | C(3,1) is a **count of weight vectors** and correctly stays a count; the normaliser is already [2]³ in the quantum form (3/[2]³ = 0.3689, ratio 0.984) |
| `markov_sector_mirror` | `IsospinWeightMultiplicity.lean:167` | the even part of the sector weight is C(N,k)² with no q, proved: a symmetry energy cannot see q-dimensions, only the odd factor q^{2T_z} |
| 1/h = 4.783 | EM linking note | h = 2 sinh λ, so 1/h = 1/(2λ)·(1 − 0.2 %): no q-specific content beyond h; stays numerology |
| n–p unit ×2 | corpus open blocker | 2 → [2]_q is 0.5 %, against a ~×2 gap: cannot be the missing factor |
| pairing level dim 27 → 29.43 | qou-r6r0 | the Reading is a bar-symmetric q-dimension, 9 % up; value quoted from the corpus note, not recomputed |
| classical Wigner/CG | 16 probes under `computations/` import `sympy.physics.wigner` | **not classified here**; the scored evaluator uses the q-6j slot-1 invariants and q-integers (`qn`, `rho_q1`, `eta_tv`), so none of the 16 feeds a scored number as far as the imports show |
| `(2j+1)` | 40 Python files, 20 Lean files | **not classified individually**; the shell term's `2(2l+1)` and `2j+1` are state counts, correct as counts |

## Not located
* The "lattice r = h/2 vs 0.73" item: the only 0.73 in the recent audits is a chance expectation (`2026-12-06-bond-length-half-rule-consistency.md`) and an unrelated −0.73 %. If a lattice weight is meant, name the file.
* "D₊ − D₋ = h·1" as a Dirac scale factor: the Dirac files I read (`categorical-dirac-operator.lean` family and the `FramingSpinOrbitDiracScale` reading in PR 12145) carry weights q⁻¹ and 1 − q⁻¹, not h·1. Not found by the greps run; not claimed absent.
* "Markov step per triangle": covered by `2026-12-05-markov-step-per-cell-exponent.md`; not rerun.

## Classical-formula remark (owner rule 2026-12-03)
The audit recovers one classical statement worth recording: a q-number is a dimension, so replacing a classical **count** by it is wrong (TC1/TC2, PR 12147), while replacing a classical **trace normaliser** by it is right and already done. No chapter intro edited here: nothing in this audit is a derived key result.

## Readings and options (scope a; none wired)
* **Recommendation (judgement, not a finding):** do not swap any further classical constant for its quantum dimension; the effects are 0.5–3 % and bar-symmetric, below every scored gap. Put effort into the three bar-asymmetric choices (edge-share framing q², spin-orbit factor ½ versus q−1, ball moment), each of which is a framing-weight question, not a dimension question.
* If nothing is decided: the classical values stay in production; this audit changes no number.

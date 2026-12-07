# What is salvageable from the 2026-12-03 reviews of pasted discussions

Sources (all reviewed 2026-12-03 against `main` 2e3eaab67):
`topological-principles-vet/verdict.md`, `tau-orbit-probe/result.md`,
`energy-bridge-decay-phase/findings.md`, `quantum-pressure/2026-12-03-gist-review.md`
(epic `qou-lcdm`), `nine-gap-review/2026-12-03-review.md` (beans `qou-35z9`, `qou-jtei`).

Each row gives the corrected statement, why the original was wrong, what it would close,
what it needs, how tractable it is, and whether it is a derivation (D), an exclusion (X),
exposition (E) or a fit/selection risk (F). Convention D, proton pin. No measured value enters
any proof below.

## 1. Salvage table

| # | Corrected statement | Why the original was wrong | Would close | Needs | Tract. | Kind |
|---|---|---|---|---|---|---|
| S1 | `E = c·ln τ(x†x)` is forced **iff** E factors through `τ(x†x)`, the factor is continuous, and the trace is fixed. | The literature map claimed uniqueness outright (Tomita–Takesaki / Cauchy). The Markov trace is tracial, so its modular flow is trivial; the Cauchy step needs the three premises. | Row 9b "Extensivity" becomes two named smaller premises. | Lean (done here, §P1). | high | D (conditional) |
| S2 | Under convention D, TL-monomial gluing is exactly log-additive: `τ(P₋) = [2]⁻²`, `τ(P₋⁰P₋¹) = [2]⁻⁴`, no connected term. So a per-face-constant rule gives `B(⁴He)/B(²H) ≤ C(4,2) = 6`. | Proposal P1 said face gluing by `e = q − σ` gives nuclear binding. The algebra is right, the binding rule is capped. | A scope-(b) exclusion of every monomial gluing rule, once proved for all `n`. | Lean at `n = 3` (done here, §P2); general `n` via Jones normal form. | medium | X |
| S3 | The only escape from S2 is a non-monomial TL element (Jones–Wenzl, 4-face star). | — | Either a connected 4-body term or the exclusion of face gluing. | A preregistered JW probe (run in another thread). | medium | D or X |
| S4 | Quantum pressure is `Q_A = −(Δa)_A/a_A` (second order). The gist's `Φ_B − Φ_A` is the osmotic velocity. Categorically `Q_A = deg(A) − d_X`. | Wrong order of derivative; wrong object named. | Exposition next to `madelung-fluid`; a test object for C9-H (S5). Dimensionless, so no energy unit. | Lean `qou-0r9y`; Young-lattice check (done here, §P3). | high | D, E |
| S5 | C9-H holds iff the pre-split γγ sector has zero Fisher energy, **if** rest energy is postulated to be `Σ a²Q`. | #10880 assumed `E_Ω = 0` (self-assuming projection). | C9-H would become a checkable equation; expected to refute it. | A sector graph and amplitude fixed in advance (`qou-84z7`). The identification is a postulate. | medium | D under a postulate |
| S6 | Braid words on edges as a lattice connection: holonomy = plaquette word product, curvature = holonomy − I. | The "Dirac operator" `D_∇` has no checked square; ⋆-self-adjointness fails. | Exposition of "braid word ↔ transfer matrix ↔ connection". | Owner approval for content (`qou-9a1x`). | high | E |
| S7 | The `T(w) − I = q⁻¹Π_cons + ℏ_qΠ_ξ` split holds for any Laurent matrix and is not unique. | Treated as a canonical chiral/radiative split. | Nothing; prevents a fitted `g_A = tr Π_ξ / tr Π_cons`. | — | — | F (rejected) |
| S8 | `q⁻²` is the q-Pochhammer step (closed in Lean); the real `M_tower` gaps are chart mixing, Jensen, the `z²` cross term, stabilisation. | Proposal located the gap in the q-step. | (iii): the grouped 2-slot Markov cumulant is exactly 0, so the code's pair term has no Markov-trace origin. (iv): a stabilisation-invariant single/cross term. | Owner call to change the `M_tower` producer. | medium | D |
| S9 | The stabilisation (GNS / Pimsner–Popa) principle is sound as a **test**; the bar-⋆ form is not positive on `H₃`, so there is no unique GNS product. | P3 claimed a unique GNS inner product. | Flags `M_tower` violators (0.82, 1.45 `m_e`). | As S8. | medium | X (test) |
| S10 | `A^{2/3}` surface shape is asymptotic; `A` tetrahedra have `4A` faces, not `2A`. | Arithmetic slip; magnitude claimed at small `A`. | Nothing new; production already on 3D q-tetrahedral binding (#10865). | — | — | E |
| S11 | Faddeev: `f = h ln φ_b` is known (F3c); the Li₂ window is one cell of the `q⁻²` lattice; `α/2π` is imported QED. | Treated the Schwinger term as derived. | Nothing; keep the lattice remark as exposition. | — | — | F (α/2π rejected) |
| S12 | Tau orbit `C = σ₁σ₀` cannot give the hierarchy: `m(Cx) ≤ q⁴m(x)` for every `x`. The Koide split `y₍₃₎ : 2y₍₂,₁₎` is already proved (`tl3_strict_departure_from_two_thirds`). | Orbit ignored the operator-norm bound. | Nothing new; only `m_τ/m_μ` would be a prediction. | — | — | X |
| S13 | `α = (z−1)h/2` is the `O(h)` coefficient of `ln((1−h/2)/(1−zh/2))`, an energy-type log, not an eigenphase of any JM or Markov wrap. | Treated as an eigenphase. | Reframes `qou-pdix`; off the L2 path (cosine cap). | Optional small Lean identity. | high | D (reframing) |
| S14 | Colour cubic `h₃ = 0` is isomorphic over ℚ to Cremona 50a1 (flex `[−1:1:0]`, `j = −25/2`, point counts at 9 primes). | Doc mislabelled it G3. | The gap in `color-elliptic-proof.md`. | Lean rational map (`qou-35z9`). | high | D |
| S15 | Bring complete intersection is smooth when 2, 3, 5 are units (minors `6·Vandermonde`, at most two distinct values). | Doc's case list and `30(a−b)⁶` certificate were wrong. | Polynomial Jacobian criterion only. | Lean (`qou-jtei`). | high | D |
| S16 | `y₃` from the 9-strand conditional expectation, and `g_A` from the Gram-inverse dual pairing on `TL₃`: both are blind computations. | `y₃ = 0.8865` was chosen from seven candidates. | Q_β `ε` and `g_A` if the blind number lands. | Probe `qou-8t9i`; preregistered. | medium | D |
| S17 | `λ̄_π = ħc/m_π` (CAL-3) as the EM charge-term length is a hypothesis only with the coefficient fixed in advance. | `3/4·α m_π` picked after seeing 0.7638. | The charge-term energy unit (n–p, ³He–³H). | Preregistered formula (`qou-uk3z`). | high | F risk |
| S18 | Deuteron Verma measures 1954 / 2169 / 271 are three candidates; `Σ(2m+1)²q^{−2m−1}` is 880 raw, 184 normalised. | Doc derived 2169 by a wrong sum and picked it because it lands on AME. | Deuteron binding, if a principle fixes the measure before comparison. | A derivation of which Verma measure is physical. | low | F risk |
| S19 | Score `τ_n / Ft` as a ratio: inner `Δ_R` and `V_ud` cancel. | — | A cleaner comparison row. | Dashboard edit. | high | comparison |

Rejected outright (no salvage): `[2]²/4 g_A`, Sirlin box at 2.09 % (it is 4.17 %), `×2169`,
`α·m_π·3/4`, `α/6π` muon, `y₃ = 0.8865`, Kotecký–Preiss "small cumulant" (ratio 2.005),
Wigner SU(4) in `H₃A`, ribbon-twist `2 × 2 = 4`, projector bridges `αP₋ + βP₊`.

## 2. Picked for work now (preregistered before any run)

Preregistration: `/mnt/project-files/review-salvage/preregistration.md`, copied in §4.

### P1 (S1). Lean: continuous log-uniqueness — **result: proved**
`QOU/MassTheory/ReviewSalvage/EnergyBridgeLogUniqueness.lean`:
`eq_mul_log_of_continuousOn`, `energy_eq_c_log`, `energy_additive`. Sorry-free.
The premises "E factors through τ" and "g continuous" are hypotheses; `c` is not fixed;
plain versus paired trace is not chosen. This matches the expectation.

### P2 (S2). Lean: TL-monomial log-additivity in `H₃` — **result: proved, with one prereg error**
`QOU/MassTheory/ReviewSalvage/TLMonomialLogAdditivityH3.lean`:
`τ(P₋) = (q − z)/[2]` for every `z`; `= [2]⁻²` at `z_D`; `P₋² = P₋`;
`τ(P₋⁰P₋¹) = τ(P₋⁰)τ(P₋¹) = [2]⁻⁴`; `τ(P₋⁰P₋¹P₋⁰) = τ(P₋⁰P₋¹)` for every `z`.

**Preregistration error, recorded rather than hidden.** The preregistration said
`τ(p₀p₁p₀) = [2]⁻⁶` and that this needs `w₍₁³₎ = 0`. Both were wrong. The value is `[2]⁻⁴`
(the vetting verdict had it right: `τ(p₀p₁p₀) = τ(p₀)/[2]²`), and it holds at **every** `z`
by cyclicity and idempotence alone. Convention D enters only through `τ(P₋) = [2]⁻²`
(the Jones point), which is where the "per projector" energy `2 ln [2]` comes from.

Scope: this is the `n = 3` instance. The general cap needs the Jones normal form on `TL_n`;
the count that enters is then `k + n − #loops`, not simply the number of projectors.

### P3 (S4). Exact: quantum pressure on the convention-D Young lattice — **result: mixed**
`computations/probes/review_salvage/young_lattice_quantum_pressure_probe.py` (+ `.out.txt`),
exact over ℚ(q), shapes up to `n = 8`.

| Expectation | Outcome |
|---|---|
| E3.1 conv D kills ≥3-row shapes; graph is the two-row Bratteli graph | **held**: `w₍₁³₎ = 0`, `w₍₃₎ = [4]/[2]³`, `w₍₂,₁₎ = [2]/[2]³` |
| E3.2 with `a = [n−2r+1]` the bulk pressure is `2 − [2] = −(q^{1/2} − q^{−1/2})²` | **held in doubled form**: each bulk vertex has two up and two down edges, so `Q = 4 − 2[2] = −2(q^{1/2} − q^{−1/2})²` (`Q = deg − d_X` with `d_X` counted on both sides) |
| E3.3 with level-normalised Markov weights, `Q_up = 1` and the bulk `Q` is **not** constant | **half failed**: `Q_up = 1` exactly, but the bulk `Q` **is** constant: `Q_A = 3 − [2]² = 2 − [3] = −(1 + h²)`, `h = q − q⁻¹` (−1.04371 at `q₀`). Boundary rows differ (`(n,0)` varies with `n`; `(r,r)` gives `−[3]`). |

Neither amplitude gives the single carrier `−(q^{1/2} − q^{−1/2})²`. Both are dimensionless.
So the quantum pressure supplies no energy unit and no link to the C9-Λ scale; it stays an
exposition item and a test object for S5.

## 3. Recommended next

1. S14 (`qou-35z9`, 50a1 map): closes a stated gap, pure algebra. 2. S2 general `n`.
3. S5 with a sector graph fixed in advance. 4. S16 blind `y₃`. S17 and S18 only with the
coefficient or measure fixed before any comparison.

## 4. Preregistration (verbatim copy, written before the runs)

Copied unchanged to `computations/probes/review_salvage/preregistration.md`.

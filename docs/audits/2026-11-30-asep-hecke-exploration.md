# The ASEP reading of the corpus Hecke algebra (epic `qou-asep`)

**Owner, 2026-11-30, verbatim:** *"epxlore the ASEP too"*.

ASEP is the asymmetric simple exclusion process. This audit asks, in six directions, what
that reading buys QOU.

**Origin.** Probe C8 of the ν_q research child (PR #10495, session
`session_01EucfRm6SxmV46zcaaJMjVb`) found that the corpus Hecke relation
σ² = (q − q⁻¹)σ + 1 is the two-site ASEP with hop ratio p/r = q². It also found that σ/q is
the only stochastic normalisation: right hop 1, left q⁻², stay 1 − q⁻². The ν_q value
question stays with that child and its route-B session. This audit does not re-derive ν.

**Artefacts.**
- Exact probe [`computations/asep_hecke_probe.py`](../../computations/asep_hecke_probe.py),
  checks A1–A10, all pass. Arithmetic is sympy-exact. The two numerical checks (A2c, A9)
  are mpmath at 60 dps at the proton pin; there is no float64.
- Lean [`QOU/BraidsAndKnots/HeckeASEP.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeASEP.lean),
  9 theorems over a generic field, sorry-free. It was checked with `scripts/lean-verify.sh` (lean-direct).

**Conventions used.**
- Photon γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ (not used here).
- Convention D: z_D = q³/(q²+1).
- The proton pin `qou_substrate.constants.Q_50_DIGIT_STR`.
- ℏ_q = (q − 1)/q.
- No parameter is fitted anywhere below.

## 1. Results

### R1. The Markov property on the exclusion state space forces convention D (derived, Lean)

Give each site the weight `diag(1, t)`, so a particle carries weight t. The partial trace
of the two-site crossing over the second site is

  `diag(q + (q − q⁻¹)t, q t)`.

It is scalar iff **t = q²**, which is the hop ratio. The normalised value is then
q·q²/(1+q²) = **q³/(q²+1) = z_D**. The solution is unique.

- Lean: `markovPartialTrace_scalar_iff`, `markovPartialTrace_zD`.
- Probe A2: the forcing. Probe A2b: the full Markov property tr(x σ_{n−1}) = z_D tr(x) for
  every T_w, w ∈ S_{n−1}, at n = 3, 4.
- Probe A2c: the grand-canonical trace of β_Bor = (σ₀σ₁⁻¹)³ on (C²)^{⊗3} has the closed
  form −(q¹² − 3q¹⁰ + 2q⁸ − 4q⁶ + 2q⁴ − 3q² + 1)/(q⁴(q²+1)²). At the proton pin it is
  0.998562163836787265951…, which equals the
  [trace-convention registry](../coordination/trace-convention-registry.md) convention-D
  entry to 21 digits.
- Probe A2d: exclusion kills the q-antisymmetriser of H₃, so y_(1³) = 0. This is the
  registry's third weight.

**Prior art.** Sufficiency is already in the corpus, in the Jimbo-Ř gauge and at every
level:
[`BraidKnotOctonion/TensorMarkovModel.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/TensorMarkovModel.lean)
`trace_markov` proves tr(W·X·S_k) = z_D·tr(W·X) with W = diag(∏ w), w = (1, q²).
`QuantumTrace.lean` calls this weight "the K = diag(1,q²) of the corpus's Schur–Weyl
normalisation". The completed bean `qou-ssz6` already reads (1+Q)^n as a grand partition
function with fugacity Q = q₀², occupancy Q/(1+Q).

**New here:**
- the **converse**: no other site weight gives a Markov trace (`…_scalar_iff`);
- the same statement in the **stochastic ASEP gauge** σ/q;
- the m-state family (R1b);
- the Bernoulli identity (R2).

**Reading.** The registry lists D as "SU(2)/Temperley–Lieb (Jones)" and
"forced-given-premise". ASEP supplies that premise as a physical rule: **at most one
particle per site** (two local states), together with the Markov move. The particle
fugacity is not chosen: the Markov property forces it to equal the hop asymmetry q².

### R1b. m local states give the sl_m point z_m = q^m/[m]_q (exact)

Use multi-species exclusion with m local states: holes plus m − 1 particle species. The
crossing still satisfies the Hecke quadratic and the braid relation (A6). The Markov
property forces the weights `diag(1, q², q⁴, …, q^{2(m−1)})` and

  **z_m = q^m/[m]_q**, with tr σ⁻¹ / tr σ = q^{−2m}

(A6b, m = 2, 3, 4; every m in Lean since 2026-12-22, `weights_forced` and `markov_value` in
`QOU/BraidsAndKnots/HeckeASEPMultiState.lean`). So **convention D is the m = 2 case.** The excised convention C,
z = 1/(q^{1/2}+q^{−1/2}), is not z_m for any m.

### R2. tr_D is a Bernoulli average of return amplitudes (exact; Lean for the density)

Normalise the forced weight: K_D/(1+q²) = diag(1 − ρ_D, ρ_D), with

  **ρ_D = q²/(1+q²) = z_D/q**

(Lean `bernoulli_density_eq`). Hence

  tr_D(x) = Σ_η μ_{ρ_D}(η) ⟨η|ρ(x)|η⟩,

the expected return amplitude of the braid word under the Bernoulli product measure at
density ρ_D (A10). Bernoulli(ρ) is stationary for ASEP on a ring for **every** ρ (A10,
L = 3, 4, 5). The Markov property picks ρ_D out of that family. In particular
tr_D(σ/q) = ρ_D: under μ_{ρ_D}, one stochastic tick leaves the configuration unchanged
with probability ρ_D.

### R3. The M_tower q-product is the ASEP blocking-measure grand partition function (exact identity; reading is a conjecture)

Take the reflecting chain. Its stationary state is the blocking measure ∝ Q^{Σ x η_x}
(Lean, every length: `blocking_stationary` in `QOU/BraidsAndKnots/HeckeASEPMultiState.lean`).
Its partition function in the N-particle sector is the Gaussian binomial
Q^{N(N−1)/2}[L, N]_Q, the Poincaré polynomial of S_L/(S_N × S_{L−N}) (A3, L ≤ 6, all N).

Measure from the reflecting wall, put the sites at half-integers y + ½, and give each
particle fugacity x. The grand partition function is then

  Ξ_L(x) = ∏_{y<L} (1 + x q^{−1−2y}).

The M_tower term of epic `qou-mtwr` (`computations/_li_2_q_util.py`) is
−Li₂^q(−x) = h · ln ∏_{m≥0}(1 + x q^{−1−2m}). So

  **−Li₂^q(−x) = h · ln Ξ_∞(x)**,  with h = q − q⁻¹ = q · (drift 1 − q⁻²).

This is checked symbolically for L ≤ 6 and against `li_2_q` at the proton pin to 10⁻⁴⁵
(A9). The identity is exact. **That the tower *is* a log partition function of the
blocking measure is a conjecture.** The q-step q⁻² = r/p and the half-integer offset
q⁻¹ are both read off the corpus code, not chosen. What is missing is a reason for the
half-integer sites and for the prefactor h. Handed to `qou-mtwr`.

### R4. Spectral gap: N-independent and equal to ℏ_q² in infinite volume (exact; Lean for the limit)

The reflecting ASEP with rates (1, q⁻²) has the same spectral gap in every particle
sector:

  (1 + q⁻²) − 2q⁻¹ cos(π/L)

(A4: exact char-poly divisibility at q = 2, and the minimum root at 40 dps, L ≤ 6). This
is the Koma–Nachtergaele / Caputo phenomenon (records only, not read). As L → ∞ the gap
is (√p − √r)² = (1 − q⁻¹)² = **ℏ_q²** (Lean `gap_limit_eq_hbar_sq`).

Consequence: the corpus ν_q = ℏ_q/2 equals √gap / 2. This is a numerical coincidence of
closed forms, **not a derivation of ν_q**. It goes to the ν_q children as a lead.

### R5. Self-duality; its one-particle case is Gärtner's microscopic Cole–Hopf (exact)

On the reflecting chain, take

  D(η, ξ) = ∏_{x∈ξ} (1 − η_x) Q^{−N_{>x}(η)}.

It intertwines the ASEP with the reversed-asymmetry ASEP on k dual particles:
G_η D = D G_ξᵀ (A5: L = 5 with k = 1, 2; L = 4 with k = 3). This is the Schütz (1997) /
Borodin–Corwin–Sasamoto (2014, arXiv:1207.5035) duality, here with the holes as dual
walkers. At k = 1 it is Gärtner's (1988) transform: Q^{−N_{>x}} solves a closed
discrete heat equation. That is the lattice form of the ν_q child's route C
(Cole–Hopf / Burgers).

### R6. Symmetric gauge: XXZ with Δ = [2]_q/2 (exact; Lean)

A diagonal similarity turns the two-site generator into the U_q(sl₂)-symmetric XXZ
pair with Δ = (p+r)/(2√(pr)) = (q + q⁻¹)/2 (A8, Lean `xxz_anisotropy_eq`). This is
Sandow–Schütz / Pasquier–Saleur (records only). **Prior art:** TL = open
U_q(sl₂)-symmetric XXZ with the same Δ is already proved in
[`QOU/Confinement/TLIsXXZChain.lean`](../../folio/quantum-observable-universe/lean/QOU/Confinement/TLIsXXZChain.lean)
(`xxzAnisotropy_eq`), with block `braids-and-knots/tl-is-the-xxz-chain.md`. Only the
rate form (p+r)/(2√(pr)) is new. The C8 bare viscosity is
(1+q⁻²)/2 = Δ/q.

### R7. One open boundary gives a type-B relation (exact; the QOU meaning is open)

The boundary generator B (injection α, extraction γ) satisfies B² = (α+γ)B. The element
s₀ = λ + μB satisfies s₀σ₁s₀σ₁ = σ₁s₀σ₁s₀ with μ ≠ 0 **iff λ = −αμ** (A7, solved
symbolically). Normalised, s₀ has eigenvalues −√(α/γ) and √(γ/α), so its boundary Hecke
parameter is γ/α. Nothing in the corpus fixes α or γ. Choosing them to match data would
be fitting.

## 2. Direction table

| # | Direction | Verdict | Evidence |
|---|---|---|---|
| 1 | Literature | **partial.** References verified by arXiv ID. Full intake (PDF to qou-private, KG text public) filed as bean. Baik's KPZ survey is already in `library/arxiv-2206.14086v3`. | §4 |
| 2 | Stationary measure ↔ Markov trace | **derived-Lean** (R1, R2). Sufficiency was already in the corpus (`TensorMarkovModel.trace_markov`, `qou-ssz6`). New: the converse, the stochastic gauge and the Bernoulli identity. z_D *does* appear, and it is forced. Scope note: the trace is the Bernoulli/ring stationary family at ρ_D, not the reflecting blocking measure and not the open-ASEP DEHP matrix-product state. | A2, A2b–d, A10, Lean |
| 3 | Hydrodynamic limit (Burgers) | **scope-limited (a).** Bare ν = Δ/q and the drift are exact (C8, owned by ν_q). The Burgers limit needs weak asymmetry q → 1; at fixed q in 1-D the transport is KPZ, so ν is bare only. Gap = ℏ_q² is exact (R4). Gärtner Cole–Hopf is exact (R5). | A4, A5, A8 |
| 4 | U_q(sl₂) duality, q-moments | **exact** (self-duality, R5); **exact identity + conjecture** (tower q-product = blocking grand partition function, R3). Matching BCS q-moment contour formulas to the tower's Li₂ is **open**: no computation done. | A5, A9 |
| 5 | Open vs periodic; boundary | **exact** type-B relation (R7). Ring ↔ Markov trace reading (R2) is a **conjecture**. Which QOU object is the boundary (Bring surface, closure) is **open**, and fitting α, γ is ruled out. | A7, A10 |
| 6 | Multi-species; type B/C/affine | **exact**: m-state exclusion forces z_m = q^m/[m]_q, the sl_m point (R1b). Type-B relation exact (R7). Affine/type-C (two boundaries, Koornwinder) **not probed**. | A6, A6b, A7 |

Negatives, classified:
- (3) Burgers at fixed q is scope (a). The statement holds in the weak-asymmetry window,
  not at the proton pin in 1-D.
- (5) The QOU boundary is scope (a): the corpus has no object for it yet.
- Nothing was refuted.

## 3. What ASEP buys QOU: options

Each option says what would change, its tier, and its cost. The recommended first
option comes first. These are research options, not edits: content changes go to the
owner (`ask-owner-before-changing`).

| Option | What it buys | Tier | Cost / risk |
|---|---|---|---|
| **A (Recommended). State R1/R1b as the physical reading of convention D**: exclusion (two states per site) plus the Markov move force z_D, with the fugacity forced to equal the hop ratio. | Turns the registry's "forced-given-premise" into a named premise, with the converse Lean-checked. The corpus already proves sufficiency (`TensorMarkovModel`). It explains y_(1³) = 0 and gives the sl_m family. | derived (Lean: 2-site converse; corpus: all-level sufficiency) + exact (n = 3, 4; m ≤ 4) | One remark block next to `tl-is-the-xxz-chain` plus Lean links. Owner sign-off needed. Reversible. |
| B. Bernoulli-average reading of every mass trace (R2) | Each tr_D value becomes an expected return amplitude under a stationary measure. This gives a probabilistic meaning to the mass traces and a route to Monte-Carlo-free bounds. | exact | Interpretation only. It risks over-reading: the "amplitudes" of non-positive words are signed. |
| C. Tower = h · log blocking-measure partition function (R3) → `qou-mtwr` | A candidate statistical-mechanics derivation of the q-product form. The q-step and offset are read off, not fitted. | exact identity; reading is a conjecture | Needs a reason for the half-integer sites and for h. Could be a coincidence of q-Pochhammer forms. |
| D. Gap = ℏ_q², duality = lattice Cole–Hopf → ν_q children | Two exact anchors for the ν_q routes. ν_q = √gap/2 is a lead. | exact; reading is a conjecture | Owned by the ν_q sessions. Do not duplicate. |
| E. Open boundary / type-B / Koornwinder (R7) | A Hecke-algebraic home for boundaries (type B, two-boundary affine C). It may touch the askey/Koornwinder threads. | exact relation; QOU boundary open | Without a corpus boundary object, α and γ would be fitted, which is forbidden. Park until such an object exists. |

**Default on silence:** keep everything as audit and beans. Change no paper content.

## 4. Literature (verified IDs; intake bean filed)

- F. C. Alcaraz, V. Rittenberg, *Phys. Lett. B* 314 (1993) 377, "Reaction-diffusion
  processes as physical realizations of Hecke algebras" (record).
- S. Sandow, G. M. Schütz, *Europhys. Lett.* 26 (1994) 7, U_q(su₂) symmetry of ASEP
  (record).
- B. Derrida, M. R. Evans, V. Hakim, V. Pasquier, *J. Phys. A* 26 (1993) 1493, matrix
  product ansatz (record).
- G. M. Schütz, *J. Stat. Phys.* 86 (1997) 1265, duality relations for ASEP (record).
- A. Borodin, I. Corwin, T. Sasamoto, arXiv:1207.5035, "From duality to determinants for
  q-TASEP and ASEP".
- C. A. Tracy, H. Widom, arXiv:0704.2633, "Integral formulas for the asymmetric simple
  exclusion process".
- S. Corteel, L. Williams, arXiv:0910.1858, "Tableaux combinatorics for the asymmetric
  exclusion process and Askey–Wilson polynomials".
- L. Cantini, J. de Gier, M. Wheeler, arXiv:1505.00287, "Matrix product formula for
  Macdonald polynomials".
- J. Gärtner, *Stoch. Proc. Appl.* 27 (1988) 233, the microscopic Cole–Hopf transform
  (record).
- C. Kipnis, C. Landim, *Scaling Limits of Interacting Particle Systems* (1999), the
  hydrodynamic limit (record).
- T. Koma, B. Nachtergaele, *Lett. Math. Phys.* 40 (1997) 1, gap of the XXZ kink chain;
  P. Caputo, 2004, spectral gap of ASEP (records).
- A. Bufetov, arXiv:2003.02730 (Hecke algebras and ASEP). It is registered as
  `[bufetov2020]` in `folio/schema/references.ts:1253` but is **not in library/**. It is the
  natural primary source for R1, R4–R6; intake bean `qou-asp4`.
- In corpus: J. Baik, "KPZ limit theorems", `library/arxiv-2206.14086v3` (sec. 2.4,
  hydrodynamic and KPZ limits).

## 5. Corpus-grep (paths 0–7)

Run by the `corpus-grepper` agent: greps over folio/, Lean, computations/, beans/,
docs/, library/ (sections and ocr/). Path 0 (`corpus_search` MCP) was not run.

| Claim | Verdict | Where |
|---|---|---|
| z_D = weighted trace, w = (1, q²), on (C²)^⊗n | **already in corpus (sufficiency)** | `lean/BraidKnotOctonion/TensorMarkovModel.lean` `trace_markov`; `QuantumTrace.lean:192`; bean `qou-99qc` |
| Fugacity / grand partition (1+Q)^n, occupancy Q/(1+Q) | **already in corpus** | bean `qou-ssz6` (completed); `computations/probes/fugacity_conjugate_sector_probe.py` |
| Converse (only w = (1, q²) works); stochastic gauge; tr_D = Bernoulli average; sl_m family | **new** (this PR) | A2, A6b, A10; `HeckeASEP.lean` |
| TL/Hecke = U_q(sl₂) XXZ, Δ = (q+q⁻¹)/2 | **already in corpus** | `lean/QOU/Confinement/TLIsXXZChain.lean`; `braids-and-knots/tl-is-the-xxz-chain.md` |
| Earlier "ASEP / Mallows" reading of `prop:hecke-markov-transition` | **corrected in corpus.** K_i = p₊·id + p₋·s_i is doubly stochastic with a uniform law. This is a *different* operator from σ/q here, which is column-stochastic only and has the blocking/Bernoulli measures. | `mass-theory/hecke-markov-transition-proof.md:15-25`; `docs/audits/2026-09-16-q-stochastic-phase-space-shadow-prices-analysis.md` |
| Tower q-product as grand partition function | **absent**, so new (R3) | `_li_2_q_util.py` and `qou-mtwr` read it only as Li₂^q |
| Type-B Hecke | **partial**: folding, blob H₃^B, reflection equation, Geck–Lambropoulou traces | `owner-rulings.md` l.105/106/155; `nuclear-interactions/type-b-folding-cpt`; bean `qou-v56q` |
| Affine type C, two-boundary TL, Koornwinder, DAHA | **absent** | — |
| Gap value, N-independence, Koma–Nachtergaele | **absent** (qualitative "massive phase, Δ > 1" only) | `braids-and-knots/substrate-massive-regime.md` |
| Gärtner Cole–Hopf, ASEP duality | **absent** (`qou-la5e` is continuum Cole–Hopf) | — |

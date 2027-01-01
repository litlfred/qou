# ν_q = ℏ_q/2: literature, the missing quantum-pressure explanation, and derivation options (bean `qou-0nqs`)

2026-11-30. Research child of coordinator `session_01EucfRmMzrEARLFNgZfhwsQ`.
Owner, verbatim: *"dispatch sperate agent on ν_q = ℏ_q/2... check lit, come up w/ options."*
and, during the session: *"explain... that is what is missing. 'quantum-pressure coefficient.'
we have no formula/explanation for this.... maybe we do w/ q-PV=nRT?"*

Status of `qou-0nqs`: **open** (owner, 2026-11-30, "Keep open"). This memo
changes no paper content. Exact checks: `computations/qns_nu_q_options_probe.py`
(sympy, symbolic, no float; C1–C7 all PASS).

Builds on, does not redo: `docs/audits/2026-11-25-qns-literature-formalisation.md`
(eight-path grep, `nelson_consistency`), `ViscosityRegularityRoutes.lean`
(positivity leaves ν free; explicit-step stability forces ν = 0; Habiro
integrality excludes ½).

## 0. Headline

1. **The quantum-pressure coefficient has no derivation in the corpus, and
   the corpus's own q-Schrödinger equation contradicts it.** This is what the owner
   pointed at, and it is the crux. `nelson_consistency` ties ν_q = ℏ_q/2 to the coefficient ½ℏ_q² of
   `Q_q`. That coefficient is the Madelung form at mass **m = 1**
   (`rem:madelung-fluid`, `rem:hamilton-jacobi-phase`). But the q-Schrödinger
   equation those blocks claim to split, `rem:schrodinger-jet-coaction`, is
   `Jℏ_q ι_ξ D_A ψ = (−½ℏ_qΔ_q + V_q)ψ`. Its kinetic coefficient is **½ℏ_q, not
   ½ℏ_q²**. Madelung-splitting it exactly (probe C7) gives:

   | source | kinetic coeff. a/2 | mass m = ℏ²/a | Bohm coeff. of Q | Nelson D = ℏ/(2m) |
   |---|---|---|---|---|
   | `rem:schrodinger-jet-coaction` | ℏ_q/2 | **ℏ_q** | ℏ_q/2 | **½** |
   | `rem:madelung-fluid` (Q_q as written) | ℏ_q²/2 | **1** | ℏ_q²/2 | **ℏ_q/2** |

   So "ν_q = Nelson D" gives ℏ_q/2 only under the m = 1 normalisation. Under the
   corpus's own Hamiltonian it gives ½, a **different value** (in that chart).
   `def:q-energy` supports m ∝ ℏ_q: its translational term `p²ℏ_q/(2[n]_q)` is
   `P²/(2m)` with `P = ℏ_q p`, `m = ℏ_q[n]_q`, which is m = ℏ_q for one strand.
   With `P = p` instead, m = [n]_q/ℏ_q. The corpus does not fix which. **Every
   Nelson-based route to ν_q waits on this normalisation.** Scope (a): the
   searched blocks fix no m. No claim is made that m cannot be fixed.

2. **q-PV = NT (`prop:quantum-ideal-gas-law`, T_q = ℏ_q) explains the ℏ_q but not
   the ½ or the m.** Kinetic theory and lattice Boltzmann give
   `ν = (P/ρ)(τ − ½δt) = (T_q/m)(τ − ½δt)`. With T_q = ℏ_q, a structural link
   holds: Nelson's `ℏ_q/(2m)` and the kinetic `T_q δt/(2m)` at τ = δt agree
   **because** T_q = ℏ_q per tick (`def:quantum-temperature`, "temperature is
   the Reeb tick rate"). This is Option B below. It still needs m and the τ = δt choice.

3. **A derivation-shaped identity exists (Option C), and it changes the
   equation.** In the Euclidean sign, the Madelung system with Bohm coefficient
   −2μ² becomes, under Nelson's change of velocity `w = u − μ∂ log ρ`, exactly the viscous
   Burgers equation with ν = μ (probe C1, 1-D, exact). In the real-time sign no
   such shift exists (C2). With the corpus coefficient ½ℏ_q² this forces
   μ = ℏ_q/2 (C3). So ν_q is **not an independent term**: it is the quantum pressure
   re-expressed. The q-NS equation as written carries **both** −dQ_q and
   ν_qΔ_qv, which would double-count the same term.

## 0a. Status after the parallel routes (2026-11-30 ~12:45Z)

| route | where | result | value | m = 1? |
|---|---|---|---|---|
| A: Jackson truncation | PR #10497, `JacksonTruncation.lean` | ν_A = ½ℏ_q·w(1−C). The corpus forward Jackson gives −½(q−1)w (anti-diffusive); the corpus q-connection gives 0. | state-dependent; ℏ_q/2 needs two non-corpus choices | no |
| B*: crossing as collision | PR #10499, `HeckeStochasticTick.lean`, memo `2026-11-30-qns-nu-q-route-b-star.md` | Scoped negative (a). The corpus's own stochastic crossing (`prop:hecke-markov-transition`, coin p₋ = 1/(q²+1)) is **not** a braid rep. σ/q is a braid rep but is non-embeddable (det = −q⁻² < 0, so an intrinsically discrete tick). Transport number g: R1 Poisson q⁻¹/[2]_q, brickwork 1/(2q²), BGK q²/2. R2 Poisson [2]_q/(2q), brickwork 0, BGK tanh(ln q)/2. | **½ = the fair coin at q = 1** (every R1 value has g(1) = ½); no clock gives ½ identically. τ = δt is not forced. | no. Chart (1,1) gives m = ℏ_q; chart (1, t_P) gives m = 1/ℏ_q, ν ~ ℏ_q·g. Neither is forced. |
| C: Euclidean Cole–Hopf | this PR, `EuclideanColeHopf.lean` | Exact: Bohm −2μ² ⇔ Burgers ν = μ (lattice form: Gärtner microscopic Cole–Hopf, ASEP session A5). Matches cond-mat/9802013 eqs. (13)–(14). | ν = √(Bohm coeff./2): ℏ_q/2 at the written Q_q | inherits m from Q_q, which is the m = 1 Madelung form: **conditional, not derived** |
| M: mass | owner: "Let B* decide" | B* bears on M but does not settle it (item 4 of B*). | — | open |

**(q−1)² hunt (owner "do all"; PR #10499 memo §7–§8, candidates pre-registered before evaluation):**
- Chart factors: none of the six transport numbers g hits its layer's target in any of the four corpus charts.
- Half-step vs tick: no free factor.
- q-PV = NT boundary anomaly: would need ⟨𝔖_q⟩ = −coth(ln q), which is the wrong order, or ⟨𝔖_q⟩ = (q²+1)/2. The corpus gives no ⟨𝔖_q⟩, so this is only a testable requirement.
- All of these are scope (a).

**Mass from B* (owner: "Let B* decide"; PR #10499 memo §9, probe K15):**
- Route B* has two mass definitions:
  - m_PV = T_qδt²/δx², from q-PV = NT;
  - m_N = ℏ_qδt/(2δx²g), from matching ν to Nelson's D.
- Equating them forces δt = 1/(2g) and m = ℏ_q/(4g²δx²).
- At δx = 1 the R1 clocks give ℏ_q(q²+1)²/4, ℏ_q q⁴ and ℏ_q/q⁴. **All three tend to ℏ_q; none equals it exactly.**
- So B* implies **m = ℏ_q at leading order** (`rem:schrodinger-jet-coaction`; = ℏ_q[n]_q at n = 1), **not m = 1**. Then Nelson's D = ℏ_q/(2m) → ½: the ν_phys-sized value (`nuPhys` = 1/(2q) → ½), not ℏ_q/2.
- **⚠ m = 1 check:**
  - m = 1 appears only from Nelson matching alone in chart (1, t_P). There m_PV = 1/ℏ_q, so that branch is inconsistent and B* rejects it.
  - The one unforced input is the lattice spacing δx (m ∝ 1/δx²). δx = ℏ_q^{1/2}/(2g) would give m = 1; it was not chosen, and δx = 1 was used.
- **Consequence (judgement):** if B* stands, the paper's Q_q coefficient ½ℏ_q² (m = 1) is the inconsistent normalisation, and the q-Schrödinger normalisation is the consistent one. That is evidence against ν_q = ℏ_q/2 *via Nelson*. It is not a proof: δx and the clock remain open.

**⚠ Lead, not a derivation (ASEP session, PR #10498, Lean `gap_limit_eq_hbar_sq`):**
- With the forced rates (1, q⁻²) of C8, the ASEP spectral gap is the same in every particle sector: (1+q⁻²) − 2q⁻¹cos(π/L).
- Its infinite-volume limit is (√p − √r)² = (1 − q⁻¹)² = **ℏ_q²** (exact).
- Hence ℏ_q/2 = √gap/2 as closed forms. **Flagged under the owner's warn rule:** the rates and the gap are forced, but "take the square root and halve it" is not. No reason is known why a viscosity should be ½√gap, so this is a coincidence until a mechanism is found (anti-fit).
- What *is* intrinsic: ℏ_q = √p − √r, the asymmetry of the square-root rates (the symmetric/XXZ gauge).

**O1–O3 corpus fixes** (route B* child, draft PR #10500, owner-gated, 4 blocks):
- K_i is not a B_n representation.
- The Mallows parameter is Q = q² (O2 is a convention-C squaring mismatch).
- The table's eigenvalues become channel probabilities.
- O3: β_q = 1/ℏ_q and β = ln q are two different quantities; a notation-collision entry is added, with no rename.

**Carriers for a vector velocity (item (iv); owner rulings "B* vector velocity", "2 3", "Test punctured plane", "Un-park (Rec.)"; closed by "Close as negative (Rec.)")**:

| carrier | PR | result |
|---|---|---|
| multi-species U_q(gl_N) lift | #10501 | N−1 exact copies of the 1-D model; the "vector" is in species space; D acts on the osmotic part of w |
| d-dim lattice of crossings (electrical) | #10499 §10 | the corpus sign is e_i = q − σ_i, δ = +[2]_q, crossing a = −q⁻¹ (only σ is stochastic). On ℤ^d: isotropic g·I_d. **With the velocity as the stirred label, ∂_t⟨j⟩ = p₋Δ⟨j⟩ exactly: ν = D acts on j = ρu** (no streaming, so no advection or pressure term) |
| surface braids | #10501 | closed surface ⇒ q = 1 forced (ℏ_q = 0); annulus = 1-D ring; DAHA works only at fixed n |
| punctured plane | #10499 §11 | one puncture = a free reservoir parameter; ≥ 2 punctures ⇒ q = 1; interior punctures are not stochastic for q > 1 |
| KMO 3-D R / TAZRP | #10501 §12 (sources: library/arxiv-1506.04490v3 … -1604.08304v4) | the 3-D R is stochastic in **no gauge** for q ≠ 0 (Lean `rblock11_no_stochastic_gauge`); every KMO process is 1-D; the 3-D R builds the steady state, not the dynamics |

Net: in every carrier the value is g(q) with g(1) = ½ (the fair coin). There is no exact ℏ_q/2. The implied mass → ℏ_q; **m = 1 is never implied**. Item (iv) is closed as a recorded negative.

**Synthesis (judgement).** Across A, B* and C, the **½ has a structural source**:
- the Taylor ½ (A);
- the fair coin / symmetric half of the crossing (B*);
- the √ of the Bohm coefficient (C).

The **ℏ_q, the mass and the chart** are not forced by any route. No route derives ν_q = ℏ_q/2 exactly. C reproduces it only *given* the paper's Q_q, which itself assumes m = 1 (§0.1). By the owner's rule (*"it m=1 is result---- warn me"*) this is flagged: **C's ℏ_q/2 rests on m = 1, which is the paper's assumption, not a result.** `qou-0nqs` stays open.

## 6. ⟨𝔖_q⟩: computing the thermal action (owner, 2026-11-30: *"fix -  corpus never computes ⟨𝔖_q⟩,"*)

**Correction to the earlier statement.** The corpus *does* evaluate it for the simplest ensemble.
`hydrogen-partition-function` puts ⟨𝔖_q⟩ = 𝔖_q(K_H) for a gas of one knot species: the action is
fixed per particle, so its thermal average is that value. What the corpus does not do is
compute it for any ensemble with more than one configuration.

**Pre-registration (written and committed before any evaluation):**
- Definitions: `def:quantum-pressure`, Z_q = Σ_{K∈Conf(U)} e^{−β_q𝔖_q(K)}, β_q = 1/ℏ_q,
  𝔖_q(K) = tr_M(ρ(β)), corpus Jones–Markov trace (σ−q)(σ+q⁻¹) = 0, z = q³/(q²+1), tr(1) = 1.
- Ensembles:
  - **E1**: single species, ⟨𝔖⟩ = 𝔖_q(K).
  - **E2**: Conf = the positive permutation braids T_w, w ∈ S_n, n = 2, 3, 4, Boltzmann-weighted at β_q = 1/ℏ_q.
  - **E3**: the same set at infinite temperature (uniform average).
- Targets from route B*'s hunt, to be compared *after*:
  - (A) −coth(ln q);
  - (B) (q²+1)/2.
- Test: exact identity in q, and agreement of leading orders as q → 1.
- A match at leading order only is reported as such. No ensemble, n or normalisation is
  added after the targets are seen. Any extra one is labelled post hoc.

**Results** (`computations/thermal_action_probe.py`, exact; the self-checks T1 and T2 pass, and T2 confirms
that the q-antisymmetriser trace vanishes at z = q³/(q²+1), as the corpus states):

| ensemble | ⟨𝔖_q⟩ | q → 1 | vs A = −coth(ln q) | vs B = (q²+1)/2 |
|---|---|---|---|---|
| E1 single species K | 𝔖_q(K) = tr_M(ρ(β_K)) (the knot's own trace) | species-dependent | — | — |
| E2 Boltzmann over T_w, w ∈ S_n, β_q = 1/ℏ_q | → z^{n−1} = (q³/(q²+1))^{n−1}, up to corrections e^{−Δ/ℏ_q}: β_q → ∞ freezes onto the longest word w₀ (least action) | 2^{1−n}: ½, ¼, ⅛ | no | no |
| E3 uniform over S_n | n=2: (q³+q²+1)/(2(q²+1)); n=3, 4: closed forms in the probe | ¾, ½, 5/16 | no | no |

- **Target A is excluded for every ensemble of positive braids** (judgement plus check). Every tr(T_w)
  is a ratio of polynomials with positive coefficients in q − 1 (checked for n ≤ 4; in general by induction,
  since h = q − q⁻¹ > 0 and z > 0). So ⟨𝔖_q⟩ > 0 > −coth(ln q). Scope (b) within positive braids.
  Negative crossings (inverse words) are not covered.
- **Target B needs ⟨𝔖⟩ → 1**, i.e. an ensemble dominated by the trivial braid (tr(1) = 1).
  The corpus weight e^{−𝔖/ℏ_q} favours the *opposite*: maximal crossing and least trace.
  None of E1–E3 gives B. Scope (a).
- **Normalisation conflict (flag, owner-gated).** `hydrogen-partition-function` says an unknot gas has *zero*
  correction, i.e. 𝔖(unknot) = 0 (`rem:q-energy-terms-and-limits`: 𝔖 = tr(ℒ_q), ℒ₁ = 0). But
  tr_M(1) = 1 under the Jones–Markov normalisation. The corpus uses two zero points for 𝔖_q.
- **After the owner's ruling "Excess over vacuum"**, the correction uses ⟨𝔖^ex_q⟩ = ⟨tr_M⟩ − 1
  (drafted on this PR in 4 blocks, for block-by-block sign-off). The E2 and E3 values shift by −1
  (E2 → 2^{1−n} − 1, E3 → −¼, −½, −11/16 at q = 1).
  - **Target A is still excluded:** tr > 0 gives ⟨𝔖^ex⟩ > −1 > −coth(ln q) for every q > 1.
  - **Target B would need ⟨tr⟩ = (q²+3)/2 → 2.** Positive permutation braids give tr ≤ 1 near q = 1, so it is not attained (scope (a)).
  - A constant shift does not change Boltzmann averages, so Z_q and the ensemble weights are unchanged.
- **What the subtracted 1 means** (owner asked: *"are we saying always background information in A, (unless A=\empty set or so?)"*). 𝔖 = tr(Φ), and the unknot/unlink is Φ = id. So 1 = tr_M(id), the normalised dimension of the state space: the background information carried by doing nothing.
  - 𝔖^ex = tr(Φ − id), the deviation from the identity.
  - The background vanishes only for the zero object, or for negligible objects (quantum dimension 0, at roots of unity: the radical quotiented in `jones-markov-trace`). At real q > 1, dim_q V = [2]_q > 0.
  - Normalised tr_M makes the background 1 for every n. The unnormalised categorical trace gives [2]_q^n, which is extensive, with log-content n·ln[2]_q: an analogy to topological entanglement entropy ln 𝒟 (Kitaev–Preskill; Levin–Wen), not verified against the corpus.
  - The 1/[2]_q already in the correction may be one dimension factor divided out (judgement).
  - Subtracting the background means the vacuum information exerts no pressure. Counting it gives every gas, unknots included, a correction.
- **What stays open:** the corpus never says what Conf(U) is for the brane fluid. E2 is the literal
  reading of Σ_{K∈Conf(U)}. E1 is the reading the hydrogen block uses.

## 7. Remote influence and the causal cone (owner, 2026-11-30)

Owner, verbatim:
- *"i think we may have extensive... like a very remote thing can have impact (pilto wave qou style). just maybe not in observable or very neglible. rapid decay"*
- *"remote and uncomnnected but they share >= 1 strand in their respoecive affine light cones"*
- *"causal-light cone"*
- *"so one of the photons used in their \g\g generaation for each are in entangled /result of prior interaction state"*

Exact results (`computations/remote_influence_probe.py`, R1–R5 PASS; corpus Hecke algebra, tr_M at
z = q³/(q²+1); causal cone as in `rem:speed-of-light-regimes-lieb-robinson`):

| case | operator level | trace (observable) level |
|---|---|---|
| R1 remote, unlinked | — | normalised: no effect. Unnormalised: a factor [2]_q per strand (additive ln[2]_q in ln Z): **extensive, but cancels in every ratio ⟨O⟩** |
| R3 cones share **exactly one** strand | [T_{j−1}, T_j] ≠ 0: the influence exists | **exactly 0** connected correlation: tr(xy) = tr(x)tr(y) for all 90 tested words and every interleaving (x on strands 1..j, y on j..n) |
| R5(i) two γγ-generations, one photon each from a prior entangling crossing, photon supports sharing one strand | non-commuting | **exactly 0** |
| R4/R5(ii) supports share **two** strands | non-commuting | nonzero. Photons: G = −(q⁴+q²+1)(q(q²+1)φ₀+φ₀₁)(q³φ₀₁+(q²+1)φ₁)/(q(q²+1)⁴), a product of an A-factor and a B-factor |
| R5(iii) the corpus Borromean photons (`prop:borromean-photon-factorisations`: φ₀ = φ₁ = 0, φ₀₁ ∈ {qh, −h/q}) | — | G = −(q⁴+q²+1)q²φ₀₁²/(q²+1)⁴ → **−¾(q−1)²**: quadratically suppressed |

**Reading (judgement):**
- The owner's picture holds in a sharp form. A remote thing sharing one strand of causal cone *does*
  act (the operators do not commute, which is what the corpus Lieb–Robinson commutator measures). But the Markov trace, the corpus observable, is
  **exactly blind** to it.
- Visible correlation needs an overlap of at least two strands (a shared crossing). Even then it is
  O(h²) ~ O((q−1)²) for the γγ photons.
- So "rapid decay" here is not exponential in distance. It is a **cut-off**: zero beyond a one-strand overlap, and
  second order at a two-strand overlap.
- Conjecture (the evidence is exact but finite): the one-strand factorisation holds for all n (a
  commuting-square / conditional-expectation property of the Ocneanu trace); it is Lean-able.
- **Not done:** a layered vacuum background (brickwork) that makes the cones grow, and with it the
  distance dependence at a two-strand overlap. The two-layer chain values (R4) oscillate rather than decay at q = 111/100.

## 1. Corpus-grep (paths 0–7) for this memo's new surfaces

| path | searched | found |
|---|---|---|
| 0 `corpus-search.ts --search-text --provenance authored` | Reeb, Fokker-Planck, Lindblad, fluctuation-dissipation, Einstein relation, stochastic mechanics, Brownian, osmotic, categorical Hamiltonian, Crank-Nicolson, midpoint, Jackson derivative | No Fokker–Planck, Lindblad, FDT, Einstein-relation or osmotic block. Stochastic-mechanics chapter: no diffusion constant. `def:q-heat-equation`: ∂_t u = −Δ_q u with t in Planck steps. `def:q-energy`: translational ½. `rem:wigner-2-coefficient-interpretation`: an unrelated "h/2" (isospin midpoint). |
| 2 `folio/` grep | `diffusion (constant\|coefficient)`, `\hbar_q/2`, `quantum-pressure`, `Madelung`, `PV`, `ideal gas` | The blocks in §0. The q-Schrödinger normalisation is ½ℏ_q. **Name collision:** `{#quantum-pressure}` is the *thermodynamic boundary* pressure of `def:quantum-pressure` (information-theory), but the fluid chapter's Bohm `Q_q` refterms the same id. |
| 1, 3, 4, 6, 7 | as in the 2026-11-25 table | unchanged: nothing derives ν_q or the Q_q coefficient. |
| 5 `library/` (INDEX, sections, ocr) | nelson, yasue, guerra, zambrini, lattice boltzmann, fluctuation-dissipation, parisi, kovtun, jackson derivative, q-brownian, minimal length | No source held for any of these. Hits are bibliography lines only. |

Scope (a) throughout: these surfaces carry no derivation. That is not a claim that none exists.

## 2. Literature: where a viscosity or diffusion constant is *derived*

Read this table by **what fixes the number**. Sources were checked as bibliographic records and
abstracts through web search; arxiv.org is outside this session's network, so
**no PDF was ingested** (bean `qou-0nqs.ingest` below).

| # | line of work | what fixes ν or D | QOU reading |
|---|---|---|---|
| L1 | Nelson stochastic mechanics (Nelson 1966, *Phys. Rev.* 150, 1079; book 1967) | D = ℏ/(2m) is a **postulate** (noise variance ℏ/m); time-symmetric acceleration gives the conservative Schrödinger/Madelung equation. | Gives ℏ_q/2 only at m = 1 (§0.1). In Nelson's theory D is osmotic, not dissipative (2026-11-25). |
| L2 | **Stochastic variational derivations of NS**: Inoue–Funaki, *CMP* 65 (1979) 83, doi 10.1007/BF01940961; Nakagomi–Yasue–Zambrini, *LMP* 5 (1981) 545, doi 10.1007/BF00408137; Yasue, *J. Funct. Anal.* 51 (1983) 133; later Cipriano–Cruzeiro (*CMP* 275, 2007), Constantin–Iyer (*CPAM* 61, 2008), Eyink (*Physica D* 239, 2010) | Viscosity **equals** the noise diffusion coefficient. The derivation uses the *forward* (not time-symmetric) stochastic derivative. This is the dissipative reading of Nelson that the brief asked for. | ν = D exactly, so ν_q = ℏ_q/(2m). Needs (i) m, (ii) a corpus reason for the forward-only derivative (time asymmetry). Option D. |
| L3 | Burgers ↔ Euclidean QM / Bernstein processes: Garbaczewski–Kondrat–Olkiewicz, *PRE* 55 (1997) 1401, arXiv cond-mat/9802013, **ingested** as `library/arxiv-cond-mat-9802013v1/`; Zambrini's Euclidean QM (survey: Lescot arXiv 0911.2229) | Hopf–Cole: the Burgers viscosity ν *is* the diffusion constant (noise √(2ν)dW). §1 eq. (13): the backward drift b* = b − 2ν∇ln ρ obeys ∂_t b* + (b*·∇)b* − νΔb* = F. Eq. (14): ρ_t = −νΔρ − ∇·(b*ρ). | Probe C1 and Lean `burgers_of_euclidean_madelung` / `density_of_shift` are the 1-D jet form of eqs. (13)–(14) (b* = current velocity − osmotic velocity). Option C. |
| L4 | Quantum Navier–Stokes, Jüngel, *SIAM J. Math. Anal.* 42 (2010) 1025 | Effective velocity `w = u + ν∇log n` trades viscosity against the Bohm coefficient. Existence holds for viscosity < scaled Planck constant (abstract; exact hypothesis unchecked). | Same mechanism as C1 in compressible form. Supports "ν and Q_q are linked, not independent". |
| L5 | Lattice Boltzmann BGK: Chapman–Enskog gives `ν = c_s²(τ − ½)δt`. The −½ is a **discretisation** term, the second-order truncation of the discrete streaming step (Dellar, *OperatorLB*; arXiv 0810.2344, 1512.02599). | ½ is **structural** (a lattice effect). c_s² = P/ρ = T/m. | With T_q = ℏ_q, m = 1, τ = δt = 1 tick: ν = ℏ_q/2. Option B. |
| L6 | Kinetic theory / random walk (Einstein–Smoluchowski) | D = ℓ²/(2dδt), ν ~ ⅓ λ v̄; ½ is the **1-D** factor, 1/(2d) in d dimensions. | Step ℏ_q at speed c_q: D = ℏ_q c_q/2 = 1/(2q) = ν_q c_q = `nuPhys` (probe C5). In d = 3 the same walk gives ℏ_q c_q/6, a different value. Option B′. |
| L7 | Fluctuation–dissipation / Einstein relation D = k_BT/(mγ) | T and the friction γ. | T_q = ℏ_q gives D = ℏ_q/(mγ); ½ needs γ = 2/δt, which is not forced. Subsumed in B. |
| L8 | KSS: η/s ≥ ℏ/4πk_B (Kovtun–Son–Starinets, hep-th/0405231); kinetic heuristic η/s ~ Eτ ≳ ℏ | Horizon regularity (exact); uncertainty (order of magnitude). | Scope (a): no entropy density for the brane fluid (2026-11-25). Order of magnitude only: ν ~ ℏ_q/m. |
| L9 | Fluid/gravity: BHMR 0712.2456, BKLS 1101.2451 (in library/) | Horizon or cutoff regularity. | Done 2026-11-25; scope (a). |
| L10 | q-calculus: Jackson derivative; q-Brownian motion (Bożejko–Kümmerer–Speicher, funct-an/9604010; hep-th/9303141) | q-Gaussian noise is a *non-commutative* deformation; no diffusion constant fixed by q found. | Jackson truncation (probe C4): `D⁻ = ∂ − ½ℏ_q x ∂² + O(ℏ_q²)`. A one-sided q-step carries a ½ℏ_q **numerical viscosity** (modified-equation analysis). Option A. |
| L11 | Parisi–Wu stochastic quantisation; Lindblad from q-deformation; GUP/minimal-length fluids | Fictitious-time noise normalisation (Parisi–Wu: the "2" in ⟨ηη⟩ = 2δ is a convention); no fixed ν found in the others. | Not pursued: nothing fixes a number. Scope (a). |

## 3. Derivation options for ν_q

The six-part frame is used for each option: what it means, cost, risk, what it commits to, default, blast radius.
**No option was chosen because it gives ℏ_q/2** (anti-fit). Options A, B′ and C
can give a **different** value, and each one says so.

### Option M (prerequisite): fix the brane-fluid mass normalisation
- **Means:** reconcile `rem:schrodinger-jet-coaction` (−½ℏ_qΔ, m = ℏ_q) with
  `rem:madelung-fluid` (Q = −½ℏ_q²…, m = 1) and `def:q-energy` (m = ℏ_q[n]_q or
  [n]_q/ℏ_q). Corpus-derived; no new physics.
- **Cost:** small (3 blocks, one Lean lemma generalising `nelson_consistency`
  to D = ℏ_q/(2m)). **Risk:** low.
- **Commits to:** one Schrödinger normalisation across the fluid chapter.
- **Outcome:** m = 1 ⇒ Nelson D = ℏ_q/2; m = ℏ_q ⇒ D = ½ in that chart.
- **Default:** the corpus has no ruling on this. Ask the owner before editing (`ask-owner-before-changing`).
- **Blast radius:** `Q_q` in q-NS, Madelung, Hamilton–Jacobi, q-ns-properties,
  `nelson_consistency`, and every route below.
- **Recommendation (judgement): do this first.** Every Nelson route depends on it.

### Option A: q-step truncation (modified equation)
- **Means:** ν_q is the leading truncation error of the backward Jackson
  q-difference in the advection term: `v·D⁻v = v∂v − ½ℏ_q x v∂²v + …` (C4). The
  ½ is the Taylor ½, the ℏ_q is the relative q-step. This is the same mechanism as the
  LBM −½ (L5).
- **Cost:** medium. **Risk:** high. The coefficient is `½ℏ_q·(x v)`, which is
  state-dependent, so ν = ℏ_q/2 needs `x v = 1` in some chart. A symmetric
  q-difference gives `½(q−1)ℏ_q`, second order, a different value.
- **Commits to:** a one-sided (upwind, time-oriented) q-difference as the physical
  derivative.
- **Default:** none. **Blast radius:** `def:q-navier-stokes`, `def:categorical-q-connection`.
- **Judgement:** worth one bean. A positive result is a modelling statement
  (numerical viscosity), not dissipation physics.

**Result (route A session, PR #10497, Lean `JacksonTruncation.lean`, sorry-free):**
- Backward Jackson differencing plus a forward-Euler time step gives ν_A = ½ℏ_q·w·(1 − C), where w = v/x is the log-chart speed and C = wδt/ℏ_q.
- `def:categorical-q-connection` is not a difference quotient: it has zero truncation and induces no viscosity.
- The corpus Jackson derivative is the forward one. It gives −½(q−1)w, which is anti-diffusive.
- The spectral ladder and C = 1 both give ν = 0.
- No corpus chart sets w(1−C) = 1 (scope a).
- **Net:** route A explains the ½·ℏ_q *shape* (Taylor ½ × relative q-step) but not the value ℏ_q/2. Closed for now.

### Option B: thermal / q-ideal-gas route (owner's q-PV = NT)
- **Means:** apply Chapman–Enskog to a BGK kinetic model on the q-tick lattice:
  `ν = (T_q/m)(τ − ½δt)`. T_q = ℏ_q comes from `def:quantum-temperature` and
  `prop:quantum-ideal-gas-law` (P/ρ = T_q/m).
- **Cost:** medium to high: a q-BGK model and its Chapman–Enskog expansion.
- **Risk:** medium. τ = δt (relax in one tick) is a choice unless the corpus's "temperature is
  the Reeb tick rate" forces it. The value depends on m (Option M) and on which chart δt = 1 holds in.
  δt = t_P = 1/ℏ_q gives ν = 1/(2m).
- **Commits to:** a kinetic (Boltzmann-type) layer under the brane fluid.
- **Structural plus:** explains *why* Nelson's D and the kinetic ν coincide,
  ℏ_q/(2m) = T_q δt/(2m) ⇔ T_q δt = ℏ_q. That is the corpus definition.
- **Default:** none. **Blast radius:** new blocks in information-theory and fluid-dynamics.
- **Judgement:** the most *explanatory* route, and the one the owner pointed at. Pursue after M.

### Option B*: intrinsic kinetic route, the crossing as the collision (owner: "need something more intrinsic")

Owner, verbatim, 2026-11-30: *"q-PV = NT kinetic route -- lets figure that out. need something more inntrisic"*.

Option B picks a BGK relaxation time τ. B* replaces that choice with the corpus Hecke
generator. Exact facts (probe C8):

1. **The Hecke algebra is the algebra of the asymmetric simple exclusion process.** The two-site ASEP generator U (right rate p, left
   rate r) satisfies U² = (p+r)U, and σ′ = Q − (Q+1)U/(p+r) satisfies the braid relation
   iff **Q = p/r**. This is the Alcaraz–Rittenberg realisation (*Phys. Lett. B* 314, 1993, "Reaction-diffusion
   processes as physical realizations of Hecke algebras"; record only, not read).
2. **Corpus convention.** σ² = (q − q⁻¹)σ + 1 has eigenvalues q and −q⁻¹, so σ = σ′/q with
   **Q = q²**. The hop asymmetry is q², not q.
3. **The stochastic normalisation is forced.** Every column of σ sums to q, so T = σ/q is the
   only probability-conserving scaling. It is entrywise ≥ 0 exactly at p/r = q². T is:
   right hop with probability 1, left hop with probability q⁻², stay with probability 1 − q⁻². No
   parameter is chosen.
4. **The ½ is intrinsic.** The exact lattice current is
   `j = s(η_x − η_{x+1}) + a(η_x + η_{x+1} − 2η_xη_{x+1})`, with s = (p+r)/2 and a = (p−r)/2.
   The symmetric half s is exactly linear and gives the Laplacian. The antisymmetric half gives the Burgers flux.
   So in lattice units (δx = 1, time = one crossing rate):

   **ν = (1 + q⁻²)/2 = [2]_q/(2q),  drift c = 1 − q⁻² = h/q,  ν/c = [2]_q/(2h).**

   This is a **different value** from ℏ_q/2. In the (q, −1) Hecke convention the same
   computation gives ν = 1 − ℏ_q/2. That is reported as a fact, not a fit.
5. **Hydrodynamic limit.** For weak asymmetry (q → 1, the corpus classical limit) the
   rescaled ASEP converges to viscous Burgers with this ν: Gärtner (*Stoch. Proc. Appl.*
   27, 1988) and De Masi–Presutti–Scacciatelli (*Ann. IHP* 25, 1989); records only, not read.
   At fixed q in 1-D the true transport is KPZ-superdiffusive, so ν is the *bare* viscosity there.

**Cross-links (ASEP session, PR #10498, `computations/asep_hecke_probe.py`, epic `qou-asep`):**
- On the ASEP state space, the Markov property forces fugacity t = q² = p/r and z = z_D (A2).
- tr_D is the Bernoulli(ρ_D = q²/(1+q²)) average (A10).
- In the symmetric gauge the generator is XXZ with Δ = [2]_q/2, so **bare ν = Δ/q** (A8).
- Schütz/BCS self-duality at k = 1 is Gärtner's microscopic Cole–Hopf (A5): the lattice form of Option C. So B* and C are one structure, the lattice and continuum faces of the same Hecke/ASEP duality.

**What B* commits to:** the crossing σ_i acts as a stochastic two-site update (the
exclusion representation of H_n), alongside the Markov-trace representation the
corpus uses for masses.

**Open, and the job of `qou-jvlg`:**
- (i) Convert lattice units to the paper's chart (`def:qns-unit-layers`: what is δx, and what is one crossing per tick).
- (ii) Work out the discrete-time update scheme: a discrete tick adds a −(drift)²/2-type correction, the analogue of the lattice-Boltzmann −½.
- (iii) Connect to q-PV = NT through local detailed balance, p/r = q² = e^{E/T}: what fixes E/T = 2 ln q, and is it T_q = ℏ_q?
- (iv) Go from the 1-D density/Burgers field to a vector velocity (multi-species exclusion, or higher n).

**Judgement:** this is the most intrinsic route found. It fixes the ½ and the
normalisation without a choice. The cost is items (i)–(iv).

### Option B′: random walk on the grain (Einstein–Smoluchowski)
- **Means:** step ℏ_q at speed c_q ⇒ D = ℏ_q c_q/(2d) (C5).
- **Gives:** d = 1: `1/(2q)` = `nuPhys` exactly. d = 3: one third of that, a **different
  value**. **Risk:** the ½ is the 1-D factor, so the answer depends on which dimension the
  Reeb direction counts as. **Judgement:** fold into B as its d-dependence check.
  No separate bean.

### Option C: Euclidean Nelson / Cole–Hopf (quantum pressure ⇔ viscosity)
- **Means:** in the Euclidean sign (q > 1 real taken as Euclidean, cf.
  `conj:os-reflection-positivity-from-reeb`), the Madelung system with Bohm
  coefficient −2μ² is **exactly** viscous Burgers with ν = μ after
  `w = u − μ∂ log ρ` (C1). The density then obeys a backward diffusion
  (Bernstein two-time structure, L3). With the ½ℏ_q² coefficient, μ = ℏ_q/2 (C3).
- **Lean (done, sorry-free):** `QOU/FluidDynamics/EuclideanColeHopf.lean` — `burgers_of_euclidean_madelung` (needs `2 ≠ 0`, `ρ ≠ 0`) and `density_of_shift`, at jet level (chain-rule step not formalised). Matches eqs. (13)–(14) of the ingested cond-mat/9802013.
- **Cost (remaining):** medium: the n-D / DEC version. **Risk:** medium.
  (i) Real-time sign: fails (C2). (ii) The result says the q-NS equation should
  carry `Q_q` **or** `ν_qΔv`, not both. That is a statement change, owner-gated.
  (iii) It inherits Option M.
- **Commits to:** a Euclidean reading of the q > 1 Reeb direction.
- **Default:** none. **Blast radius:** large if adopted: the q-NS equation and every
  probe that uses both terms.
- **Judgement:** strongest **derivation-shaped** result: an exact identity, not
  an analogy. Pursue in parallel with B.

### Option C: is it only a question of where a term goes? (owner, 2026-11-30: *"is this just a question of where to put a term and doesnt matter too much? (e.g. route C). explain implicaitons"*)

It depends on the sign, and in neither case may the paper keep both terms.

1. **Euclidean sign: yes, it is bookkeeping.** `(ρ, u)` with Bohm coefficient −2μ² and
   `(ρ, w = u − μ∂log ρ)` with viscosity μ are the **same solutions** in two velocity
   variables (C1, Lean). Nothing physical changes; you describe the system with either the
   quantum pressure or the viscosity, not both.
2. **Real-time sign (Madelung, Schrödinger with J): no, it is not bookkeeping.** The identity
   fails (C2). The quantum pressure is **dispersive and conservative**: real-time Madelung conserves
   E = ∫ ½ρ|u|² + ½ℏ_q²|∇√ρ|². Viscosity is **dissipative**: it makes E decrease. They cannot be
   traded. The corpus q-Schrödinger has J, which suggests real time. `conj:os-reflection-positivity-from-reeb`
   suggests a Euclidean reading somewhere. The corpus does not decide the sign
   (and see §4.1, the Δ_q sign).
3. **The paper keeps both on one velocity v.** In the Euclidean reading that counts one effect
   twice: an equation with both terms is a *different* equation from either form. In the real-time
   reading, both may legitimately appear, but then ν_q is an independent coefficient. In that case
   C supplies no reason for ν_q = ℏ_q/2, beyond the numerical coincidence
   ν_q² = ½·(Bohm coefficient)/2 (`nelson_consistency`).

**Implications if the Euclidean reading were adopted (all owner-gated, none made):**
- the q-NS equation keeps one of {−dQ_q, ν_qΔ_qv};
- the energy inequality and global-regularity statements are about that one form;
- `conj:regularity-breakdown` Part A (substrate layer, ν_q → 0) becomes the
  vanishing-quantum-pressure limit, i.e. the classical limit;
- which field is "the" velocity matters: circulation quantisation 2πℏ_q n
  (`rem:hamilton-jacobi-phase`) is defined on u = ∇S, not on w;
- `planck-reynolds` (Re_q = c_qℏ_q/ν_q) and the qns_* probes that use both terms would change.

### Option D: stochastic variational principle (Inoue–Funaki / Yasue)
- **Means:** the stochastic least-action principle with the forward derivative gives NS with
  ν = D. Then ν_q = ℏ_q/(2m).
- **Cost:** medium (port the 1-D variational statement). **Risk:** the forward-only
  derivative needs a corpus source of time asymmetry. Candidates: the d_q² ≠ 0 anomaly or the Reeb
  orientation. None of these is established.
- **Judgement:** a literature-backed fallback to C. Low priority until M is settled.

### Options table

| opt | value it gives | depends on | cost | risk | recommend (judgement) |
|---|---|---|---|---|---|
| M | fixes m: ℏ_q/2 (m=1) or ½ (m=ℏ_q) for every Nelson route | corpus only | S | low | **first** |
| C | ν = √(Bohm/2) = ℏ_q/2 at the written Q_q; changes the equation (Q **or** ν) | M, Euclidean sign | M | med | **yes, parallel** |
| B | (T_q/m)(τ−½)δt: ℏ_q/2 at m=1, τ=δt=1 tick | M, τ, chart | M–L | med | **yes, after M** |
| A | ½ℏ_q·(xv), one-sided q-step | chart with xv=1 | M | high | one probe |
| D | ℏ_q/(2m) | M, time asymmetry | M | med | later |
| B′ | 1/(2qd) physical layer | dimension d | S | — | inside B |

## 3b. Reversibility no-go (2027-01-01; owner card "a b c", step 1)

**Corpus grep first.** Paths 0–7 found no time-reversal statement for the q-NS or Madelung system. The corpus's "time reversal" surfaces are all braid-level: word reversal 𝖳 in `rem:braiding-induced-ordering-interpretation`, `lem:full-turn-reversal`, and the bar involution as damping sign in `braid-mechanics-reading`. None of them concerns a flow equation.

**Statement** (Lean `QOU.FluidDynamics.ReversibleViscosityNoGo.viscous_term_vanishes`; axioms `propext` only; no ring, no module, no analysis). Take additive groups M (states) and G (times), an involution θ : M →+ M, and a time derivative D on trajectories G → M such that D of the reversed trajectory t ↦ θ(x(−t)) at t is −θ(D x(−t)). Consider an equation D x = F(x) + N(L(x)) with F odd under θ and L, N commuting with θ. If M has no 2-torsion, and both a trajectory and its reversal solve the equation, then N(L(x(t))) = 0 at every time. The contrapositive (`reversal_not_solution`): wherever the viscous term of a solution is nonzero, its reversal is not a solution.

**Why it is not a restatement of "reversible".** The hypotheses fix the parity of each part separately: F odd, L even. The conclusion is that one specific term vanishes. It is falsifiable: any equation set with an even term N L that is nonzero on some solution, and whose solution set is still closed under θ, would contradict it. `madelung_reversal_odd` and `laplacian_reversal_even` check the parities for the Madelung shape. There θ(ρ, v) = (ρ, −v); continuity is additive in v, advection biadditive in v, and the pressure/potential term depends on ρ only, so the inviscid field is odd. The viscous term (0, Δv) is even.

**Consequence for N75.** A closed real-time Madelung system cannot produce ν_q Δ_q v by itself. The term has to come from an input that breaks reversal: an open system, a bath, coarse-graining, or an averaged equation. The theorem does not exclude any of these, because there the reversed trajectory need not solve the same equation (hypothesis `hxr`). This fixes the question for step 2: in each quantum Navier–Stokes paper, identify which irreversible input is assumed.
## 3c. Quantum Navier–Stokes literature and the effective-velocity check (2027-01-01; owner card "a b c", step 2)

**Literature status.** arxiv.org is blocked in this container (ENOTFOUND); export.arxiv.org works.

| Source | Verified here | Irreversible input | Ratio ν : ħ/(2m) |
|---|---|---|---|
| Antonelli–Spirito, *Global existence of finite energy weak solutions of quantum Navier–Stokes equations*, arXiv:1605.03510, DOI 10.1007/s00205-017-1124-1 | yes: id, DOI and abstract, via the export API | viscosity given as a parameter; no derivation | free. The abstract says only that the construction is "consistent with the effective velocity transformation". |
| Antonelli–Spirito, *On the compactness of finite energy weak solutions to the quantum Navier–Stokes equations*, arXiv:1512.07496 | yes: id and abstract | viscosity given | free. The effective velocity is used to remove the third-order terms. |
| Chen–Zhao, arXiv:2204.06196 | yes: abstract | viscosity given | free. The abstract treats the case "ν ≠ ε" and calls ν = ε the earlier case, which is therefore a special point and not forced. |
| Jüngel, SIAM J. Math. Anal. 42 (2010) 1025 (memo row L4) | **no**: no arXiv id found via the export API | viscosity added as a model term | unverified. The memo's L4 summary came from the abstract only. |
| Brull–Méhats, ZAMM 90 (2010) 219 | **no**: 0 hits via the export API | a Chapman–Enskog expansion of a quantum BGK (relaxation) model, with relaxation time τ. This is the irreversible input, **from memory, unverified**. | unverified |

The citations are not yet in the bibliography: ingestion needs arxiv.org or another source, and the qou library process. No PDFs were fetched.

**Exact check** (pre-registered; `computations/probes/qns_effective_velocity/`).
- *Main probe, 1D, target in velocity form:* **Q1–Q3 FAIL, Q4–Q5 PASS.** The predictions came from the L4 summary: a = ν, κ′ = κ − ν²/2 for the viscous term (ν/n)∂ₓ(n uₓ). They are wrong. With a = ν the ν² terms cancel, and the Bohm coefficient does not move: w_t + w wₓ + hₓ = κB + ν φₓ wₓ. The Laplacian form ν u_xx of `def:q-navier-stokes` closes for no a ≠ 0 (Q4).
- *Exploratory scan, pre-registered after that failure; both sides conservative; viscous forms ∂ₓ(n fₓ), ∂ₓₓ(n f), n f_xx:* exactly **one** pair closes. The original ν∂ₓ(n uₓ) maps to a target with density diffusion (ν/2) n_xx and viscous term (ν/2)∂ₓₓ(n w), under w = u + (ν/2)∂ₓ log n, with **κ′ = κ − ν²/2**. S1 PASS. S2 FAIL: the predicted shifts were ±ν and ±2ν; the actual shift is ν/2.

**What the check says about N75.**
- At the Madelung value κ = 2D², D = ħ/(2m), the Bohm term cancels (κ′ = 0) exactly at ν = 2D = ħ/m.
- At that point the new density diffusion and the new viscosity are both ν/2 = D = ħ/(2m), which is the N75 value.
- So the effective-velocity map is one exact mechanism by which "viscosity = Nelson's D" appears: it is the special point where the map removes the dispersive third-order term and turns the Madelung system into a viscous Euler system with diffusive continuity.
- It does **not** derive N75. In every verified source κ and ν are independent parameters, and κ′ = 0 is a point chosen in that plane, not forced. The irreversibility also enters by hypothesis: the viscous term is given, or comes from a relaxation model in the unverified Brull–Méhats source. This agrees with §3b.

**m = 1 warning (owner's standing rule).** The special point lands on D = ħ/(2m), which is ν_q = ħ_q/2 in the owner chart. Anti-fit audit: the point is located by κ′ = 0, a condition imposed on the parameter pair, and which coefficient equals D depends on which term is read as "the viscosity" (2D in the original, D after the map). Nothing here forces the ratio. This is the same identity as the Euclidean Cole–Hopf route (§0a, `prop:euclidean-cole-hopf-viscosity`), now in the compressible, real-time-viscous setting.
## 3d. The curvature term on the state bundle (2027-01-01; owner card "a b c", step 3)

**Normalisation.** `categorical-reeb-derivation-su2` identifies SU(2) with the **unit** three-sphere in ℂ². Its left-invariant orthonormal frame has [eᵢ, eⱼ] = 2 εᵢⱼₖ eₖ, so Ric = 2g. (Ric = ½g belongs to radius 2, where [eᵢ, eⱼ] = εᵢⱼₖ eₖ; that was a slip in an earlier message, corrected by swarm manager #2.) Δ_q in `def:q-navier-stokes` is d_qδ_q + δ_q d_q with the owner sign, that is, the vector Laplacian grad div − curl curl, which is minus the Hodge Laplacian.

**Exact check** (pre-registered; `computations/probes/qns_curvature_term/`). It uses generic component functions in a left-invariant frame on ℝ⁴, with general structure constant c.
- **v1 FAIL.** Its quaternionic fields had the opposite orientation, [Xᵢ, Xⱼ] = −2εᵢⱼₖXₖ. The frame self-check C0 failed, and C1–C3 failed as a consequence.
- **v2 PASS C0–C4.** It changes only the frame sign, with the predictions unchanged.
- C1 (Weitzenböck): Δ_q v = Δ_rough v − Ric(v), with Ric = (c²/2) g.
- C2: ∇·(∇v + ∇vᵀ − ⅔(div v) g) = Δ_rough v + Ric(v) + ⅓ grad div v = Δ_q v + 2 Ric(v) + ⅓ grad div v.
- C3, unit sphere and div v = 0: ρ⁻¹∇·σ_q at constant ρ equals **ν_q(Δ_q v + 2Ric(v)) = ν_q Δ_q v + 4ν_q v** against the Hodge (owner-sign) Laplacian, and ν_q Δ_rough v + 2ν_q v against the rough Laplacian.
- C4: if "SU(2) covariant derivative" is read as the flat left-trivialised connection, the extra term has first order: a torsion term c·εᵢⱼₖ eₖvᵢ, not a curvature term. Then the sentence "differs by curvature terms" would misname it.

**Which connection ∇_A is (checked 2027-01-01, at swarm manager #2's request).** In the corpus ∇_A is the covariant derivative of an SU(2) gauge connection A: `brane-fluid` says "The SU(2) connection A defines the velocity field v = ∇_A S", and the mass-endomorphism blocks give ∇_A curvature F_A (`topological-mass-holonomy`, `mi-sw-abelianisation-cartan`). It is not the flat left-trivialisation, so the torsion reading (C4) does not apply, and "curvature terms" is the right name. Commuting ∇_{A,i} past ∇_{A,j} in the stress divergence gives the base Ricci term plus gauge-curvature terms in F_A acting on v. The exact 2ν_q Ric(v) = 4ν_q v above is the special case in which A is the Levi-Civita connection of the unit S³. For a general A the extra terms also contain F_A.

**Open for the owner (no page text without a card).** The remark's sentence is correct for the Levi-Civita reading, and the difference is exactly 2ν_q Ric(v) = 4ν_q v. Possible follow-ups, each needing a card: name the term; state which connection ∇_A is; or leave the sentence as it is.

## 4. Side observations (no edits made; owner-gated)

1. **Sign of the viscous term.** `def:q-navier-stokes` writes `+½(1−q⁻¹)Δ_q v`
   with `Δ_q = dδ + δd` (non-negative Hodge Laplacian). `prop` global regularity
   uses decay `e^{−ν_q[k]_q² t}`, which needs `−ν_qΔ_q v`. The same sign question
   applies to `Q_q = −½ℏ_q²Δ_q√ρ/√ρ`, whose sign flips relative to Madelung when Δ_q ≥ 0.
   The sign matters for Option C: the Euclidean and real-time readings differ exactly by this sign.
2. **Two viscous terms.** The equation has `½ℏ_qΔ_q v` **and**
   `ρ⁻¹δ_qσ_q` with `σ_q = ℏ_q ρ(d_qv + (d_qv)† − ⅔δ_qv)`. For constant ρ the
   second is itself a viscous term with coefficient ℏ_q. If both stand, the
   effective viscosity is not ℏ_q/2.
3. **q-heat equation.** `∂_t u = −Δ_q u` with t in Planck steps t_P = 1/ℏ_q gives
   D = ℏ_q = 2ν_q in the Reeb parameter (C6), if "in units of t_P" means t = τ/t_P.
4. **`#quantum-pressure` collision.** The thermodynamic boundary pressure and
   the Bohm Q_q share one term id.

## 5. Beans

Siblings of `qou-0nqs` under epic `qou-qrrb`:

| bean | option |
|---|---|
| `qou-s7gn` | M: mass normalisation (blocks C, B) |
| `qou-la5e` | C: Euclidean Cole–Hopf in Lean + DEC |
| `qou-jvlg` | B/B′: q-BGK Chapman–Enskog from q-PV = NT |
| `qou-u8n4` | A: Jackson modified-equation probe |
| `qou-a9s4` | ingest L2–L5 sources (blocked: arxiv.org outside the session network) |
| `qou-ep3y` | §4 observations, for the owner's decision |

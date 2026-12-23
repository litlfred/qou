---
name: calibration-and-fitting
description: "QOU's instance of the fitting discipline: the model-by-default ruling, no fitting except CAL-1/2/3, the canonical derivation chain cheat sheet, and the ≈ convention with its surreal-equality form."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Calibration and fitting in QOU

> **The general rule is [`fitting-discipline`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/fitting-discipline.md) in folio-assistant-sci.** This file is qou's instance of it: qou's paths, counts, rulings and worked cases. Where the two differ, the general skill wins unless an owner ruling below says otherwise.

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## The paper is a MATHEMATICAL MODEL by default (owner ruling, 2026-08-07)

**Every object in this paper is a mathematical object unless it is being compared
to measurement.** This is the default reading for readers and agents alike, and it
governs how claims should be stated, criticised, and defended.

- **Named terms are model terms.** `electron`, `proton`, `neutron`, `mass`,
  `binding energy`, `decay width` are *names of constructions inside the model* —
  `m_e` is a defined quantity in the framework, not an assertion about the physical
  electron. Naming a construction after a particle is expository convention, exactly
  as a topologist calls a knot "the trefoil".
- **Physics enters only at the comparison boundary.** The empirical content of the
  framework is located precisely where a model quantity is set against an
  experimental one — AME2020, CODATA, PDG. Those comparisons are the physical
  claims. Everything upstream of them is mathematics.
- **Therefore an incomplete physical derivation is not a reason to abandon the
  physics.** A mathematical model with an honest empirical-comparison section is a
  legitimate object, and the work must stand up in a **physics** venue as well as a
  mathematics one. Do **not** propose "split the math off and drop the physics" as a
  resolution to a derivation gap — the owner has ruled against that framing.

### What this does NOT license

The ruling narrows where the physical claims live; it does not weaken them.

- **The comparison points carry the full burden.** Because physics enters *only*
  at comparison, the honesty of the comparison is the whole empirical case. A
  systematic that moves a compared quantity is therefore *more* consequential under
  this framing, not less — it is attacking the one place the physics lives.
- **"It's just a model term" is not a defence of a wrong number.** If `m_p` in the
  model is compared to CODATA `m_p`, the comparison is a physical claim and is
  judged as one.
- **The anti-fit discipline is untouched.** A fitted quantity is still a fit whether
  its name is mathematical or physical.

Practical consequence for agents: when writing or reviewing, keep the register
straight — state model results as mathematics, and mark the comparison points
explicitly as where the empirical claim is being made. When criticising, aim at the
comparisons and at the systematics on them, not at the naming.

## 🟥 NO FITTING, EXCEPT CAL-1/2/3 (owner directive, 2026-09-05) — STRICT

**This is a mathematics paper, not a physics paper.** The deliverable is a
*process* and a *derivation*. The owner is building a model in order to iterate
it toward physics, and **that iteration is impossible if anything is fitted**: a
fitted model cannot be wrong in a way you can learn from, because it has already
absorbed the discrepancy that would have taught you something.

**The only admissible calibration is CAL-1/2/3** (the decay-width triple, table
below). Everything else must be *derived*. There is no fourth constant, no
"one small tuned factor", no "we only picked the cutoff".

### What counts as fitting — including the kinds agents keep missing

Continuous parameters are the obvious case and are rarely the problem. These
are the ones that recur:

- **Selection against the target.** Choosing an *object* — a knot from a census,
  a partition, a truncation order, a branch — because the choice reproduces the
  measured value. No continuous parameter is tuned and it is still a fit. The
  giveaway is a gap where no object matched: see the 2026-09-05 retirement of
  the census route, where `A ∈ {5,6,7}` had no prediction precisely because "no
  census knot/link with `Vol ≈ B_AME/m_e` yet found".
- **Sweeping a discrete parameter for accuracy.** "Empirical sweep shows `K = 6`
  is the OPTIMAL cutoff" is a fitted parameter. Optimal against what? The data.
- **Per-case dispatch.** A formula that branches on `A` (or on species, or on
  regime) with a different expression per branch has one free choice per branch.
- **Importing an empirical term.** Citing a phenomenological formula from the
  literature (an empirical Wigner energy, an SEMF coefficient) imports somebody
  else's fit.
- **A tolerance sized to its own miss.** Already flagged in
  `unified-iterative-correction-proof`: "A bound sized to its own miss is a fit."

### What does NOT count as fitting — Canonical / Appropriate Mathematical Objects (owner directive, 2026-12-01)

> Owner, verbatim (2026-12-01): *"Skill update. It doesn't necessarily count as fitting if a constant is determined from an appropriate mathematical object that 'is natural' Or 'beautiful' which includes some notion of canonicity and fitting for the description of the problem, not contrived"*

Determining a constant, operator, state, or invariant from an **appropriate mathematical object** that is *natural*, *beautiful*, *canonical*, and *suited ("fitting") to the description of the problem — not contrived* does **not** count as empirical fitting:

1. **Domain-intrinsic canonicity:** The object or functional is singled out by a universal property, a classification or uniqueness theorem (e.g. `tracial_eq_smul_trace` singling out the standard module trace $\mathrm{tr}_R$ up to scale on post-$\tau$ matrix algebras, Haar / Molien invariance, Kennelly star–triangle / Dirichlet energy), or maximal geometric/algebraic symmetry (e.g. Bring's $S_5$ genus-4 curve, the Palatini connection–frame functional).
2. **Layer-appropriate mathematical type:** The construction lives on the mathematical carrier native to that layer of the problem (e.g. closed diagram evaluation $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \to R$ on pre-$\tau$ single-particle links versus canonical module trace $\mathrm{tr}_R$ on post-$\tau$ multi-particle / generation operators).
3. **Zero contrivance:** Zero tuned continuous parameters, zero per-case dispatches, and zero ad-hoc combinations engineered backward from a target residual. When adopting or reviewing such an object, state its canonical / uniqueness characterization explicitly rather than misclassifying it as an empirical fit.

### The ranking rule agents get backwards

**Accuracy is not evidence of correctness here, and a more accurate fitted route
is worth LESS than a less accurate derived one.** A 5.87 % miss obtained by
selecting a knot whose volume matches is weaker than a 69 % miss obtained by
computing, because only the second one can be iterated. When comparing routes,
rank by *derivational cleanliness first*, and treat accuracy as a diagnostic —
never as a tie-breaker that promotes a fitted route.

Corollary: **do not recommend consolidating onto the most accurate route.** Ask
first what each route derives and what it selects.

### What to do instead

- If a derivation is specified but not implemented, **implement the
  specification**, and report what it gives even when that is worse. A
  documented honest miss is a result; the corpus's negatives are its most
  reusable output.
- If you cannot derive a quantity, say so and leave the gap visible. A gap is
  information. A filled gap with a chosen constant is not.
- If you catch yourself reaching for a route because its numbers are better,
  that is the moment to stop and say so in the report.


## Canonical derivation chain — cheat sheet (READ THIS FIRST for math work)

**Authoritative cross-link**: [`docs/canonical-derivation-cheat-sheet.md`](../../docs/canonical-derivation-cheat-sheet.md).

The QOU framework derives every observable (m_p, m_n, m_He, Q_β, B_AME, lifetimes) from **3 calibration inputs** — the canonical *mathematical* triple, **three weak-sector observables** (a leptonic mass scale and two decay widths; their numerical proxies are masses):

| CAL | Canonical observable | What it fixes | Numerical proxy | DOF of H¹(Bring) = 2W |
|-----|----------------|---------------|-----------------|------------------------|
| CAL-1 | m_e (leptonic mass scale, h⁰) | the dimensional unit (scale) | m_e (CODATA) | W-plane scale |
| CAL-2 | 𝔇_β (neutron β-decay width, h²) | q₀ (via m_μ/m_e = Vol(4₁)/ℏ_q²) | Q_β = ℏ/𝔇_β; modulus pinned most precisely by m_μ/m_e | W-plane modulus |
| CAL-3 | 𝔇_π (pion decay width, h³) | the orthogonal meson scale | m_π (PDG) | orthogonal class |

> **🟧 Owner ruling (2026-06-26): the ideal *mathematical* canonical is the decay-width triple (m_e, 𝔇_β, 𝔇_π), NOT three masses.** Masses (m_e, m_μ/m_e, m_π) and Q_β are the *numerical proxies*; **Q_β is the proxy for CAL-2 (𝔇_β), not "derived, not a calibration".** This supersedes the prior "three measured masses / Q_β derived" wording. (PR #2866, Stage 1 + Stage 2: the two Propositions + their `.ts`/`.lean` siblings, `epistemic-status-of-calibrations`, and the §"q₀ anchor convention" STRICT section below are relabeled. The Lean witness `calibrations_eq_cohomology` is a count/alignment claim — 3 calibrations = 3 H¹ DOF — unchanged by the relabel.) **Read-first anti-flip-flop record (history + ideal-vs-experimental m_μ + the fitted-proton-q₀-solver caveat): [`docs/audits/2026-06-28-calibration-canon-decay-width-ruling.md`](../../docs/audits/2026-06-28-calibration-canon-decay-width-ruling.md).**

All three are the **three real DOF of the single H¹(Bring) = 2W** (rank-2 W-plane scale + modulus + one orthogonal class; 2+1=3) — **not** three distinct degrees H⁰/H¹/H² (per `calibration-cohomology-alignment`, Lean `QOU.Mass.calibrations_eq_cohomology` — a count/alignment claim, unchanged). The canonical inputs are **weak-sector observables** (m_e, 𝔇_β, 𝔇_π); their proxies are the masses (m_e, m_π) plus the Q-value Q_β. m_e sets the unit; since q₀ is dimensionless it is pinned by m_μ *in that unit* — the ratio m_μ/m_e, the most precise CAL-2 anchor. The exact maps:

- **q₀** ← CAL-2 (𝔇_β), pinned numerically via CAL-1 + the lepton ratio:  `m_μ/m_e = Vol(4₁)/ℏ_q²`, `ℏ_q = 1 − q₀⁻¹`, `Vol(4₁) = 2·Cl₂(π/3) = 6Λ(π/3) ≈ 2.0299`  ⇒ invert for `q₀ ≈ 1.10998`.
  (**Λ vs Cl₂ — do not swap the coefficient.** `Λ(θ) = Cl₂(2θ)/2`, so one regular ideal tetrahedron is `Cl₂(π/3) = 3Λ(π/3) ≈ 1.01494` and the two-tetrahedron figure-eight complement is `2·Cl₂(π/3) = 6Λ(π/3)`. The forms `2Λ(π/3) ≈ 0.6766` and `3·Cl₂(π/3) ≈ 3.0448` are **both wrong** — they arise from keeping one function's coefficient while writing the other function's name.

  **Both are still live, and this line previously said they were not.** It read "both were live in the corpus until 2026-08-10", i.e. an all-clear. The 2026-08-10 drain (#4886 → #4901 → #4917, reported as "14 sites across 12 files, corpus-wide") swept `content/` only. Measured 2026-08-15 with fixed-string grep: **54 sites across 35 files** remain — 5 in `content/`, 28 in `computations/`, 21 in `docs/` (25 `.py`, 17 `.md`, 12 `.json`; **0** in `.lean`/`.ts`, which the drain did clear). Do not read this guard as "already fixed"; assume the file you are editing still carries it, and check. Tracked as `qou-zdz5`.

  Most survivors compute the RIGHT value under the WRONG name — e.g. `VOL41 = 2*mp.clsin(2, mp.pi/3)` is `2·Cl₂(π/3) = 2.0299` ✓ annotated `# Vol(4₁) = 2Λ(π/3)` ✗. So a grep for the bad *name* does not imply a bad *number*; check the arithmetic beside it before "fixing" a value.)
- **Q_β** (the CAL-2 proxy):  `Q_β = ℏ/𝔇_β = m_e·|q₀²−2q₀−1|(q₀+1)/(2q₀³) ≈ 0.784 MeV` (0.17% vs CODATA). 𝔇_β **is** CAL-2; because the modulus is overdetermined and pinned most precisely by m_μ/m_e, Q_β reproduced from q₀ is a 0.17% **cross-check**, not a fourth input.

  > **🛑 EXCISED 2026-11-15 (owner, D-W2): "Q_β is the bar-odd `sinh` partner of the
  > bar-even `cosh` meson scale m_π".** That description stood here until this date. It is
  > removed because **no Q_β functional on record has a definite bar parity** under
  > q ↦ q⁻¹: not Form A above, not the retired z = 1 trace, and not the ruled z_D trace. The
  > two traces carry only an overall factor h = q − q⁻¹ = 2 sinh λ. Measured exactly in
  > [`docs/audits/2026-11-15-one-sided-weak-vertex.md` §4](../../docs/audits/2026-11-15-one-sided-weak-vertex.md).
  > Nothing numeric, Lean or compute depended on the label. Do **not** reinstate it on the
  > strength of the letter-level fact that σ − σ⁻¹ = h is bar-odd; that is true of the letter
  > and was never shown of Q_β. Open question: bean `qou-hlx8`. Out of scope and untouched:
  > `prop:bar-parity-split` and `conj:binding-qbeta-complex-volume` (Q_β ↔ binding).
  >
  > **🛑 SCOPING NOTE (2026-09-05) — the route that produces this number is
  > under review; the number is unchanged and nothing here is enacted.**
  > Solving the published closed form against the ansatz shape
  > `|tr_M^z(Δ_S)|·E₀` gives **`z = 1`**, which is **not** an admissible Markov
  > parameter under convention D — the admissible roots are `z = q` and
  > `z_D = q³/(q²+1)`, and `z = 1` leaves the `χ_(1³)` coefficient
  > `c(1) = q²(q−1)(q³−q²−1)/… ≠ 0`, so it does not annihilate the block the
  > GNS/TL quotient kills (`ConventionDAdmissibleRoots.lean`, sorry-free; PRs
  > #6722 / #6763, both routes independent).
  >
  > **§NO FITTING, EXCEPT CAL-1/2/3 above counts this as selection against the
  > target** — it names *a branch* chosen because it reproduces the measured
  > value, and states that accuracy is not evidence of correctness. So the
  > 0.17 % is not a point in this route's favour under the directive.
  >
  > **The two derived alternatives, neither adopted:** `z = q` (the
  > augmentation) gives `0.8798906` MeV, **+12.470 %**; `z_D` gives
  > `0.4447004` MeV, **−43.157 %**, against CODATA `0.7823334` MeV. Choosing
  > between *them* by residual is the same defect one level down and is equally
  > forbidden — the choice turns on what `ε` **means** in `Q_β = |ε(Δ)|·E₀`,
  > which is bean `qou-99qc` and is an owner call.
  >
  > **🟧 OWNER RULING 2026-09-08 (final, same day) — ε is the MARKOV TRACE AT
  > `z_D = q³/(q²+1)`, i.e. option C; convention D governs the decay channel
  > (D7).** Sequence, for the record: the owner first selected the augmentation
  > on an option that carried the agent's recommendation; the same hour
  > `13bb8243d8` (`qbeta_augmentation_is_a_markov_trace_probe.py`, on `main`)
  > showed the augmentation IS the Markov trace at `z = q`, so the choice is
  > *which Markov parameter*, and under D7 (convention D = the two-row
  > truncation, scoped to the decay channel) the consistent point is `z_D` —
  > the augmentation is the strictly finer one-row truncation (`y_(2,1) = 0`)
  > and is **not** convention D. Put back to the owner with both options
  > framed; **the owner chose `z_D`.** Base value `0.4447004` MeV,
  > **−43.157 %** against CODATA. The published 0.17 % form is retired as the
  > base (it is the `z = 1` cell) and stays citable only as the historical
  > C-frame cross-check; the augmentation cell (+12.470 %) is the other
  > admissible point and is proportional to `z_D`'s
  > (`α = (q⁴+1)/(q²+1)²`). The c_k ladder is to be re-derived on the `z_D`
  > base (`qou-cds1`) — 🛑 **but NOT because of the phase; see the scoping note
  > at the end of this section**; the dashboard rows
  > Q_β / m_n / Δ_pn are NOT yet re-scored on it. Same day, the owner also
  > ruled that every canonical **braid word** is to be selected via γγ
  > (pair-production) construction + the confinement SDP at q₀, never by
  > census (bean `qou-ales`). Record:
  > [`docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md`](../../docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md) §8.
  >
  > **Until it is made, cite this number with its scope**: it is a recorded
  > cross-check whose functional is inadmissible under the canonical
  > convention, not a derived prediction. Do **not** quote the 0.17 % as
  > evidence for the framework, and do **not** replace it on your own
  > initiative — that picks the option. Full enumeration:
  > [`docs/audits/2026-09-05-qbeta-functional-decision-options.md`](../../docs/audits/2026-09-05-qbeta-functional-decision-options.md)
  > §6.
  >
  > **🛑 SCOPING NOTE (2026-09-14) — `qou-cds1` is NOT blocked on the phase
  > `qou-pdix`, and this document said it was in two places.** Both sites now
  > point here. The old reading is correct only for the **retired `z = 1`
  > cell**; it did not survive the 2026-09-08 ruling that made `z_D` the base,
  > and nothing re-checked it at the time.
  >
  > The ladder's N=2 factor is `F_N2(α) = cos(α − u/2)·(1 − u²)`, so
  > `cos ≤ 1` caps it at `1 − u² = 0.99992745` **for every real α** — the
  > supremum sits at `α = u/2` and is still below 1. What the ladder must
  > supply is `F_required = Q_codata / Q_base`, and on the two bases the ruling
  > actually selects that number is **above 1**:
  >
  > | base | `Q_base` (MeV) | `F_required` | vs the cap |
  > |---|---|---|---|
  > | `z = 1` (Form A) — **RETIRED** | 0.783645827375 | 0.998325241673 | reachable |
  > | `z_D`, order-zero `E₀` — **RULED** | 0.444700408522 | **1.75923699418** | **excluded** |
  > | `z = q` (augmentation) | 0.87989056126 | 0.889125812282 | reachable |
  > | dashboard scored cell — **RULED** | 0.65185631006 | **1.20016236389** | **excluded** |
  >
  > **The two cells a cosine can reach are exactly the two the ruling does not
  > select.** So no value of α unblocks `qou-cds1` on the ruled base, and an
  > agent sent to derive α as *the* `Q_β` L2 blocker is working off the
  > critical path. The live question is **what object supplies a factor above 1
  > at all** — about the base or the assembly, not the phase.
  >
  > **`qou-pdix` is NOT retired and stays open** (§13a): α is still the
  > ladder's N=1 phase and is still underived. Only its *priority* changes.
  >
  > Established twice, independently and sorry-free — PR #7355
  > (`LadderFactorBound.lean`, 4 lemmas, 7/7 probe) and PR #7262
  > (`EigenphaseQuantization.lean`, 19/19, base-independent table) — and
  > verified rather than taken on trust in
  > [`docs/audits/2026-09-13-formb-probe-adjudication-and-cds1-state.md` §5.1](../../docs/audits/2026-09-13-formb-probe-adjudication-and-cds1-state.md)
  > (merged as #7276), which recomputed all four `F_required` at 70 dps and
  > inspected the Lean for `sorry`. **That merged audit is the corpus artifact
  > this note is derived from**; the two PRs are still open, so cite the audit,
  > not them, when checking it.
  >
  > **The two beans do not carry this yet** — `qou-cds1`'s last entry is
  > 2026-09-08 and `qou-pdix`'s 2026-09-12, both predating the result. Appended
  > alongside this note.

m_π (139.57 MeV) is genuinely independent of (m_e, q₀) (SDP-validated, Vol(Hopf)=0).

> **Two-layer convention (owner-clarified 2026-06-16).** The table above is the canonical *mathematical* calibration. In the **Physical-Observations** layer one may anchor q₀ on a *derived* quantity with smaller experimental error: live compute (`tools/qou-substrate/python/qou_substrate/constants.py::q_at`) pins q₀ on the **proton** ratio m_p/m_e (0.017 ppb vs the muon ratio's 22 ppb; re-pin 2026-05-28 — the figure read "0.06 ppb" until 2026-08-21; the live CODATA table, `qou_substrate.constants.MASS_RATIO_P_E_ERR = float(_P_E.uncertainty)`, carries the tighter value), making m_μ/m_e a 9.5σ cross-check prediction (the μ–p substrate tension). This precision substitution is **not** a change to the canonical CAL-2 and **not** a fourth calibration / second-q₀-pin.

The derivation chain:

```
substrate q_0 → 𝐂 categorical action → Yekutieli non-abelian Stokes → 𝐇_n(q) Hecke
             → Wedderburn decomposition (partitions λ ⊢ n)
             → Frobenius pairing tr_M = Σ_λ y_λ χ_λ
             → confinement SDP → canonical T_w → Archimedean functor at q_0
             → MeV observables
```

Read the cheat sheet for: per-step math + paper references + canonical compute scripts; Φ_q (Faddeev) vs Li_2^q (Rogers) context-sorting; current Phase 5 findings (Phase 5l: ρ_Z^constit = tr_M^3(𝓑_p) structural identity); pipeline-discipline migration backlog.

When working on math-affecting code or content, **trace the change to a step in the chain** and verify the canonical compute script is in the consumer set.

> **🟧 Mass-and-Binding-Algorithms appendix sync (STRICT).** Any PR that touches mass / binding derivations or compute infra (Steps 9a, 9b, 10, 11 of the canonical chain, or any sidecar algorithm — Δ_λ closure, c_k truncation ladder, LP/SDP dual emission, witness-JSON pipeline) **must** update the matching `alg:`-block under [`folio/quantum-observable-universe/appendix-mass-binding-algorithms/`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/) in the same PR. The appendix is a maintenance contract bridging propositions ↔ Python API; its `uses[]`, `computation.script`, `computation.witness`, and `.md` *Algorithm / Correctness / Python API* sections must stay in sync with the actual compute. Enforced by `local/coordinate.md §2-bis`, `local/compute-author.md §8 pre-work checklist`, `local/compute-audit.md §verification checklist`, and `local/proof-editor.md §coordination rules`. Reviewers diff the appendix against the compute / proof change.

> **🛑 ABSOLUTE MASS EXCISED (owner ruling 2026-08-11, bean `qou-exam`).** The framework no longer claims, targets, or scores an **absolute** nucleon or atomic mass in MeV (m_p, m_n, m_⁴He) as a prediction. Absolute mass is `m_e · (dimensionless ratio)`, and m_e (CAL-1) sets the MeV scale *by fiat* — so the MeV number double-counts the calibration and carries no content beyond the ratio. **The mass-formula shape and the `canonical_mass` facade in the two banners below remain valid — but as `m_e`-scaled *realizations* of the dimensionless ratio / binding, NOT as absolute-mass predictions.** Report ratios (`m_p/m_e`, `m_μ/m_e`, `m_K/m_π`), binding `B(K)`, decay Q-values (`Q_β`), and splittings (`Δ_pn`); do **not** present `m_p ≈ 938.27 MeV` as a framework *prediction* (it remains derivable as `m_e × ratio`, but that is a rendering, not a claim). Broader than the 2026-08-02 q₀-derivation forever-gate — that closed one route; this closes the absolute-mass *target*. Full ruling: [`docs/audits/2026-08-11-excise-absolute-mass-notion.md`](../../docs/audits/2026-08-11-excise-absolute-mass-notion.md).

> **⚠ Critical framing — `Vol(K)·ρ(K)` is for scale-cancelling binding/mirror ratios ONLY (never write `m(K) = m_e · Vol(K) · ρ(K) / ℏ_q²` for particle/nucleon mass, and never reintroduce `λ_scale` OR `Geom_full`).** Three standing guardrails (`2026-05-23`, `2026-06-06`, `2026-06-24`, reaffirmed `2026-12-01` A4): (1) the factor once called `λ_scale` was **absorbed** 2026-05-23 (commit `ffdd84409`) — not a separate constant to derive; (2) the opaque `Geom_full(K)` wrapper was **PURGED 2026-06-06** (owner directive, repeated — it obscured) in favour of the explicit **volume–density product** `Vol(K)·ρ(K)`; (3) **do NOT divide `Vol(K)·ρ(K)` by `ℏ_q²` to state a particle or nucleon mass formula `m(K)/m_e = Vol(K)·ρ(K)/ℏ_q²`** — on hyperbolic complements the topological mass carrier is `Vol(K)/ℏ_q²` anchored on `Vol(4₁)/ℏ_q²` and dressed on the Borromean nucleon by dimensionless `F_Bor(q)` (`m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12`; see `2026-06-24` correction immediately below), whereas `Vol(K)·ρ(K)` (`vol_density_per_block` in `_li_2_q_util.py`, `mass_vol_density.py`) enters **scale-cancelling relative binding and mirror ratios only**. The Yekutieli per-cell variant was tried then PURGED 2026-05-24 (`71d674da1`). **Do not write `Geom_full` or `m(K)/m_e = Vol(K)·ρ(K)/ℏ_q²` in paper prose, audit doc, or compute.**

> **🛑 CORRECTION (owner ruling 2026-06-24) — `m_e·Vol(𝓑₃)·ρ/ℏ_q²` is NOT the canonical ABSOLUTE nucleon mass. Use the muon-anchored Hecke energy via the `canonical_mass` facade.** The banner above describes the *general* volume–density shape, but read with `K = 𝓑₃` (Borromean) and `ρ ∈ {λ_A, tr_M}` it is the **wrong absolute-mass form** — it applies `1/ℏ_q² (= c_q²)` to the Borromean volume and yields **m_p ≈ 966 (+2.96%, λ_A is a CODATA-implied FIT)** or **≈ 406 (−57%, naive tr_M)**. The canonical absolute nucleon mass is the **muon-anchored** Hecke energy:
> `m_p = 2·(m_μ·F_Bor − 6·m_e)`, `m_μ = m_e·Vol(4₁)/ℏ_q²`, `F_Bor = |tr_M(β_Bor)|·[3]_q!/q³` → **m_p ≈ 938.27, m_n ≈ 939.56 (CODATA)**. The `c_q²` belongs in the **muon** anchor `Vol(4₁)`, then dressed by the *dimensionless* `F_Bor` — not on `Vol(𝓑₃)`.
> **Route every absolute nucleon/atom mass through the single facade [`computations/canonical_mass.py`](../../computations/canonical_mass.py)** (`proton_mass_mev` / `neutron_mass_mev` / `nucleon_mass_mev`). `mass_vol_density` / `vol_density_borromean` / `linking_weight_family_a` (=λ_A) are **deprecated for absolute mass** (emit `DeprecationWarning`); `vol_density_per_block` stays valid for **binding ratios only** (scale cancels). Read first: [`docs/canonical-mass-formula-guardrail.md`](../../docs/canonical-mass-formula-guardrail.md). Why it recurred: this very banner read with `K=𝓑₃` *is* the wrong form — that's the trap the facade closes.

> **⚠ Critical framing — Q_β `c_k` is a TRUNCATION ORDER, not a wire/un-wire gate.** The Q_β precision ladder `Q_β = Q_base·Π(1 + c_k·u^k)` with `u = b·ℏ_q² ≈ 0.00852` is a **convergent series**; `N` is the truncation order chosen by target precision (`N ≥ log₁₀(1/ε)/2.07 − 1`). `c_2 = -1` is **structural** — no fit, no CODATA, no q₀ (see the correction immediately below, which restates two halves of this sentence's earlier wording); `c_k ≥ 3` are q₀-dependent NEAR-MATCHES (e.g. `c_3 = -2 = J_Hopf(q=1)` is 3.47 % from the extracted `c_3` at m_p-pin q₀ — **or 3.35 %, the same gap normalised by the extracted value rather than by `-2`; see below**), with the N=4 → N=5 non-monotonicity as the experimental signature — **but not for the reason long given here: see the correction below.**
>
> **🛑 CORRECTION (2026-09-04) — the non-monotonicity is real; its stated
> REASON is not, and its figures are convention-C.** The clause above cited
> "the N=4 → N=5 non-monotonicity" on the strength of
> [`2026-05-31-qbeta-ck-truncation-order-canonical-framing.md`](../../docs/audits/2026-05-31-qbeta-ck-truncation-order-canonical-framing.md),
> which argued that *"a convergent series with exact `c_k` would be
> monotone."* **That is not a correct general statement.** Partial sums of a
> convergent series need not have monotonically decreasing residuals unless
> the terms are sign-definite and decreasing, which is nowhere established
> for this ladder — so as written the argument does not support its
> conclusion, even though the conclusion is right.
>
> **🛑 AND THE REPLACEMENT ARGUMENT WAS ALSO WRONG — corrected 2026-09-05, and
> it was mine.** This block replaced "monotone" with a SIZE MISMATCH: *"the N=4
> residual should sit near `|c_5·u^5| = 0.577` ppb; convention C measured it at
> 0.055 ppb, ~10× smaller — an anomalously good landing, which is the fit
> signature."* **That figure is computed on the SUPERSEDED `c_5`.**
>
> The slot is settled in
> [`qbeta_ladder_c5_slot_provenance_probe.py`](../../computations/qbeta/qbeta_ladder_c5_slot_provenance_probe.py)
> (bean `qou-54g5`): `c_5 = −(b²+½) = −1.2527` is **current** — six carriers,
> 2.4 % from the SDP extraction `−1.2229`; `c_5 = 3c_3²+b = +12.8676` is
> **superseded**, wrong sign, ~10× off. And `qbeta_ck_truncation_order_analysis.py`
> still carries the superseded family at **line 57**, which is the script the
> 0.577 was read from.
>
> With the **live** `c_5`, `|c_5·u^5| = 0.0561` ppb against the measured
> **0.055** ppb — **2 % apart, exactly what an exact series predicts.** The
> anomalously-good landing does not exist, and the argument points the other way.
>
> **What supports the conclusion is the residual MAGNITUDE.** Recomputed at the
> proton pin under the live family, `|residual|` runs **6.1698 → 6.2260 ppb**
> across N=4 → N=5 — it increases, so the signature holds. Under the superseded
> family it runs 6.1698 → 5.5551 and does not. So the non-monotonicity is real
> **under the correct coefficient**, while both arguments previously offered for
> it — "monotone" and the size mismatch — are unsound. Use the magnitude
> crossing, and note it is the *magnitude*: the signed column goes
> −6.1698 → −6.2260, which is *decreasing*, and reading it that way is how PR
> #6424 reached the opposite conclusion.
>
> **Caveat, load-bearing:** the crossing is only **0.91 %**, computed with `c_3`
> hardcoded at the recorded proton extraction and at the proton pin only. It is
> **not** robust to a large `c_3` move; a full settlement re-extracts `c_3` at
> both pins. Probe:
> [`qbeta_ck_c5_slot_and_size_mismatch_probe.py`](../../computations/qbeta/qbeta_ck_c5_slot_and_size_mismatch_probe.py)
> (4/4).
>
> **The figures `+0.055 → +0.63` ppb are CONVENTION-C.**
> `qbeta_ck_truncation_order_analysis.py` computes in whatever frame the
> substrate is on; under **D** the same table prints
> `+600999.7384 → +601000.3155`, and its hardcoded prose disagreed with its
> own computed table by six orders of magnitude until fixed (2026-09-04).
> **What survives the convention change is the STEP, not the baseline:**
> `+0.575` ppb in C against `+0.577` ppb in D — so the reversal is
> frame-robust and only the offset moves.
>
> **Do not read this ladder as a live N-selection.** Per defect 2 below,
> `qbeta_ck_cache.py` extracts ONE rung by inverting the target — verified
> 2026-09-04, it prints `c_4: residual below compute precision (0.00e+00) —
> ladder converged` and stops, because `Q_next = Q_prev·(1 + (Q_codata/Q_prev
> − 1)) = Q_codata` identically. `c_4 … c_7` are never computed there. That
> producer also **refuses to run** under convention D; the analysis script
> does not, which is how the stale prose survived.

> **🛑 CORRECTION (2026-08-16, owner-authorised; beans `qou-f09n` + `qou-cwin`).** Three claims above needed fixing, one of my own proposed fixes was itself wrong, and the two facts are worth separating.
>
> 1. **"`c_2 = -1` is PROVED Taylor-exact" — ONE half is wrong, and it is NOT the half the bean originally named.**
>    - **"Taylor" is UNDER-SPECIFIED, not false.** Bean `qou-f09n` (my own text) asserted that *"under the natural reading of 'Taylor' the `u²` coefficient is `−9/8`"*. That is **a** reading offered as **the** reading, and it is **retracted**. Measured symbolically: the `u²` coefficient of the **explicit-factor product** `Π_{k≥2}(1 + c_k u^k)` is exactly `c₂` — trivially, since there is no `k = 1` factor — so `c₂ = −1` **is** a Taylor coefficient of *that* series. It is `c̃₂ = c₂ − 1/8 = −9/8` only for the **full normalised model** `Φ(u)/Φ(0)`, i.e. with the cosine factor inside the series (`QOU.QBeta.normalisedQuadCoeff_eq`, sorry-free, and independent of the phase `α`). **So the fix is to say WHICH SERIES, never to delete the word.** Registry [§9i](../../docs/coordination/ck-dk-canonical-registry.md); the three live meanings (`c₂` / `c̃₂` / `c₂^even ≈ −7.4588`) are separated in §2 and in the notation register. **That third figure read `−8.006` until 2026-08-29 and was stale, not a different normalisation.** The producer's own upstream source of the exact rungs, `qbeta-c4even-exact-sseries.witness.json`, carries `−7.45876032789888019236780697835`, and a fresh run of `qbeta_c4even_ladder_reconstruction_probe` reproduces it byte-for-byte at BOTH pins — the `c_k^even` are exact s-series coefficients and are **anchor-independent** (only the `abs_ck_uk` products move, by ~4e-7). The downstream ladder witness had simply never been regenerated since it was first written: `−8.006` survived the convention C→D excision (`70d1ade383`) and a sweep whose own message claims it re-ran 154 producers (`119885a4c6`). Fixed in PR #6054, which regenerates that witness and pins the producer to proton.
>    - **"PROVED" IS wrong.** The Lean is `1 − b²ℏ⁴ = 1 − (bℏ²)²`, a one-line `ring` identity: it proves only that *re-reading* the N=2 factor in the ansatz form yields `−1`. Corpus-grepped: `N2_factor` is a bare `def` with **no** theorem deriving it — every use in `QBetaCategoricalPrecisionLadder.lean` merely `unfold`s it, and its provenance ("Kashiwara `f̃_1†f̃_1`") lives in a docstring. **"Structural" is the defensible word** (no fit, no CODATA, no q₀) and is what the source block itself claims; the compression to "PROVED" happened here, not there.
> 2. **"`N` is the truncation order chosen by target precision" does not describe the canonical producer.** `qbeta_ck_cache.py` extracts **one** rung by inverting the target; the residual at the next rung is then **exactly zero**, not merely below tolerance, so its guard fires and `c_4 … c_7` are **never computed** (`QOU.QBeta.greedy_rung_exact` / `greedy_later_rungs_vanish`, sorry-free). Whether some abstract ladder converges is a separate question this does not settle; the point is that no `N` is being *chosen* by an `ε` anywhere in the producer.
> 3. **The "3.47 %" is NOT stale — I checked, expecting it to be.** It is `|−2 − c₃|/2 = 3.4671 %`; the ladder witness's own `err_pct` field reports `3.3509 %`, which is the **same gap** normalised by the extracted `c₃ = −2.06934258` instead. Do **not** "fix" either number into the other. That this trap sits in the same banner as defect 1 is the point: **a quantity differing only by normalisation, mistaken for a discrepancy, is the exact error class this correction is about.** The cross-anchor swing quoted as "≈ 3 %" measures **2.3912 %** (proton-normalised; 2.4741 % normalised by the candidate `-2`) — **corrected 2026-08-31 from 2.3748 % / 2.4571 %, which were themselves on the superseded CODATA-2018 muon pin** (`qou-cds1`; `fca08de7d2` moved the pin to CODATA 2022 on 2026-08-22, and `1/u³ ≈ 1.6e6` turns a 1.451 ppb step on `m_μ/m_e` into 1.7e-4 on `c₃`). That "≈ 3 %" traces to a **superseded** muon `c_3 = -2.0097` (pre-#1422; today's is `-2.01986031` at the CODATA-2022 pin, `-2.02020024` at the CODATA-2018 one), and the corpus's `2.98 %` / `2.88 %` are that one stale gap under the two normalisations — resolved in [`qbeta_c3_crossanchor_swing_provenance_probe.py`](../../computations/qbeta/qbeta_c3_crossanchor_swing_provenance_probe.py) (3/3). Verdict unaffected. Report TIERED (`proved` / `near-match` / `fitted`), never binary wired/dropped — the four-session wire/un-wire flip-flop (#1452 ↔ #1479) came from conflating "N=3 beats 100× experimental" (true) with "c_3 = -2 is Taylor-exact" (false). **Canonical reference (read before any `c_k` wire/un-wire decision): [`docs/audits/2026-05-31-qbeta-ck-truncation-order-canonical-framing.md`](../../docs/audits/2026-05-31-qbeta-ck-truncation-order-canonical-framing.md).** Permanent fix is the Q_β Habiro element (parallel α_EM `[2]_q·(1−h²α)` in PR #1511). **2026-05-31 c_3 SETTLED** (PR #1580 verdict audit + flip-flop history table now at 6 entries in [`docs/coordination/1ppq-qbeta.md`](../../docs/coordination/1ppq-qbeta.md)); Li_2^q × spectral combiner refuted as mech #7 (PR #1609); Δtr_M bar-decomposition recorded as structural observation (PR #1615) — none of these wire to production.
>
> **🛑 CONVENTION LABEL (2026-08-15 ruling) — every number in this banner is
> CONVENTION-C-frame.** `c_2 = -1`, `c_3 = -2 = J_Hopf(q=1)`, the 3.47 % swing,
> and the whole `c_k` ladder were derived with the Markov parameter
> `z = √q/(q+1)` (convention C). The owner ruling of 2026-08-15 makes
> **convention D (`z = q³/(q²+1)`) canonical**. The values above are **correct
> for C** and are kept as recorded — they need *scoping*, not correction; do
> **not** "fix" them. **The ladder must be RE-DERIVED under D, and that is not
> a z-swap** — `QOU.QBeta.decayLadder_zC_threeRow_ne_zero`
> ([`MarkovZFullBarCondition.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/MarkovZFullBarCondition.lean),
> sorry-free) makes the C-frame ladder and the mass channel's three-row forcing
> mutually exclusive, so substituting `z_D` into the existing ladder is not a
> valid move. Until the re-derivation lands, treat every `c_k` conclusion —
> including the downstream `c₃^even = −Vol(4₁)`, `[3]_q/25`, `J − ℏ²`, `S_leak`
> and `q*_S` facts — as **C-conditional**. Tranche S1, bean `qou-cds1`;
> §S1 of [`docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md`](../../docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md).

> **⚠ Critical framing — Im(q) at fibre vs observable level (2026-06-01).** A recurrent source of confusion in the c_k flip-flop saga and the (1+q)/2 Option-E v9 near-match: distinguish two levels of "Im(q)":
>
> | Level | Im(q) status | Where |
> |---|---|---|
> | **Observable / archimedean** (post-τ functor) | **Im(q_0) = 0** (verified — `lusztig_q_0_imaginary_part_zero` assertion in `four_unwired_theorems_regression.py`) | the MeV evaluation at substrate q_0 requires real q for real masses |
> | **Fibre / categorical** (pre-τ, formal q) | **Im(q) unconstrained** | formal variable in 𝐇_n(q); Hecke reps over ℂ; complex residues in `term6_full_pole_sum.py`; KZ/Habiro q-difference equations |
>
> **The c_k Taylor coefficients live in the FIBRE** (formal q-deformation, potentially complex). Each q_0 anchor is a different archimedean evaluation of the SAME fibre object. The "cross-anchor swing" caught as "near-match" is the **fibre object having structure beyond a real constant** — exactly what you'd expect if c_k(q) is a complex-analytic function evaluated at real q_0.
>
> **Implication for any Habiro element / Δ_λ closure attack**:
> - ❌ Looking for a REAL formula `c_3 = f(q_0_real)` that matches multiple anchors — was already known to fail
> - ✓ Looking for a **fibre-level** Habiro element `F(q) ∈ Habiro ring` whose archimedean evaluation at any q_0 reproduces the c_3 at THAT anchor — different question
>
> This is consistent with α_EM PR #1511: `[2]_q · (1 - h²α)` is a fibre-level element; its real Taylor coefficients are what get evaluated.
>
> The `lusztig_q_0_imaginary_part_zero` assertion is an **archimedean constraint** on the evaluation at the substrate anchor — NOT a categorical/fibre claim. Agents searching for c_k or Δ_λ closures must NOT conflate the two levels.

> **🟧 OWNER RULING (2026-09-03, recorded from chat, verbatim):** *"The QOU should be
> on the full tower in the derivations to the standard model — should make use of the
> full tower even though what is observable is only order zero."* **Reading (agent's,
> not the owner's — see the open question below):** a derivation of an SM parameter
> must be carried on the fibre-level categorical object in full — the Hecke tower
> `H_n(q)` with the complete Frobenius pairing over all partitions, and all orders of
> the fibre-level `q`-expansion (the Habiro-element object of the fibre-vs-observable
> banner) — and the observable parameter is only its **order-zero archimedean
> rendering** at `q₀`. Consequences: (i) an attack that works only on the leading
> term, a single crossing, or a first-order ansatz is **structurally incomplete**
> under this ruling, whatever its residual; (ii) every per-term bean carries a
> *tower status* line (FULL-TOWER / ORDER-ZERO-ONLY / MIXED); (iii) the L2
> residual of an order-zero-only construction is not evidence about the tower.
> **Settled (owner, same day):** "full tower" means **both** — all `n` of the Hecke
> tower *and* all orders in `q`. Recorded in
> `docs/audits/2026-09-03-sm-26-term-status.md` §10.

### 7ab. Observed / derived values — approximation convention (STRICT)

When stating a numerical value derived from the substrate parameter
`$q_0$` or compared to experimental data, **always** use `$\approx$`
(or `$\simeq$`), **never** `$=$`.

```latex
% WRONG — implies exact equality
$\mathfrak{m}_{\mathfrak{p}}(q_0) = 938.272\;\text{MeV}$

% RIGHT — derived approximation
$\mathfrak{m}_{\mathfrak{p}}(q_0) \approx 938.272\;\text{MeV}$
```

**Exception:** You may write `$=$` when an explicit error term is
present:

```latex
% OK — error term makes precision explicit
$\mathfrak{m}_{\mathfrak{p}}(q_0) = 938.272 + O(10^{-3})\;\text{MeV}$
```

This applies to all physical predictions, CODATA comparisons, and
numerical evaluations at `$q_0$`. Exact algebraic identities
(e.g. `$c_q = 1/(q-1)$`) use `$=$` since they hold for all `$q$`.

**Optional surreal-equality form (language-level, 2026-07-13).** A
derived-value statement may additionally be recorded as the surreal
equality `$X = Y + \delta$` with the remainder's leading order
`$\mathrm{ord}_\omega(\delta)$` noted, per the blow-up calculus
(`def:surreal-blowup-calculus`) and the surreal-limit-transfer block
(`conj:surreal-limit-transfer`). This is bookkeeping, not new
mathematics (all surreal narrowings are Language-tier per the
2026-06-08 transcendental-surreal narrowing ledger); it never replaces
the mandatory `$\approx$` in archimedean prose, and it must not be
used to imply extra precision. Use it when a block wants to track
*where* an approximation's error lives (infinitesimal vs finite vs
growing grade) rather than merely its magnitude.

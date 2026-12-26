---
name: qou-notation
description: "QOU's naming convention (LaTeX label to QOU.* declaration), glossary blocks and defterm/refterm, category-theory notation, the notation register and collision rules, and the Hecke-skein σᵢ convention."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU notation and naming

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

### 2. Naming convention: LaTeX label → Lean declaration

| LaTeX label | Lean declaration | Rule |
|---|---|---|
| `thm:lifting-exists` | `QOU.Torsion.lifting_exists` | Hyphens → underscores |
| `def:quantum-connection` | `QOU.QuantumObservableUniverse.quantum_connection` | Namespace = chapter module |
| `def:categorical-instanton` | `CategoricalInstanton` | Type-level structures use CamelCase |
| `prop:categorical-dq-squared` | `categorical_dq_squared` | Theorems/lemmas use snake_case |

All declarations live under the `QOU` root namespace.

### 4b. Glossary block policy (Chapter 8)

Chapter 8 ("Glossary of Rigid Monoidal Terms") contains **glossary
blocks** — `remark` blocks with tag `"glossary"` — that map paper
terminology to canonical Mathlib declarations. These are light
terminological wrappers: **no semantic novelty**, just naming
conventions.

| Criterion | Glossary block | Definition block |
|-----------|---------------|-----------------|
| Semantic novelty | None (Mathlib synonym) | New mathematics |
| Block kind | `remark` | `definition` |
| Label pattern | `rem:glossary-<term>` | `def:<term>` |
| Lean file | Not required | **Required** |
| Chapter | Ch 8 | Relevant content chapter |

**Decision rule**: If the paper uses a term that is a synonym for (or
lightweight wrapper around) a Mathlib type, add a glossary block. If
the paper introduces genuinely new axioms/structure, add a definition.

### 4c. Glossary terms — `\defterm` / `\refterm` (every occurrence wrapped)

Every term registered in any block's `defines: [...]` field **must** be
wrapped at every occurrence — `\defterm` once at the canonical site,
`\refterm` everywhere else. Plain text and `\emph{}` are no longer
permitted for defined terms. See
`.github/copilot-instructions.md §11.0` for the full contract.

- **Markdown** (`.md`): use the `remark-directive` syntax
  `:defterm[Visible]{#slug}` / `:refterm[Visible]{#slug}` — short
  forms `:defterm[term]` / `:refterm[term]` use the bracket text as
  both label and slug.
- **LaTeX**: use `\defterm{slug}[{Visible}]` / `\refterm{slug}[{Visible}]`.
- **Validation**: `bun run scripts/run-validate.ts content/<paper>` enforces five rules
  (`defterm-declared`, `defterm-marked`, `refterm-resolves`,
  `defterm-unique`, plus opt-in `term-mention-coverage` via `--strict`).
  Run with `--strict` once the chapter has been backfilled.
- **Codemod**: `bun run pipeline/codemod-refterm.ts <chapter-dir>`
  (dry-run by default) wraps bare-text mentions of known glossary
  slugs in `:refterm[…]{#slug}`. Mdast-based, idempotent. Pass
  `--write` to apply.
- **Glossary build**: `bun run pipeline/build-glossary.ts <paper>`
  emits `glossary.json` (committed) + `chapters/glossary.tex`
  (gitignored). `--check` mode is the CI gate.

### 7. Category theory conventions

- **Category notation**: Use bold `$\mathbf{C}$` for categories
  (Herrlich–Strecker style), never calligraphic `$\mathcal{C}$`.
  Named categories are also bold (`$\mathbf{Mod}_R$`, `$\mathbf{Vec}$`), except the
  representation-category constructor, which is roman like `\mathrm{End}` and
  `\mathrm{Hom}`: `$\mathrm{Rep}(\mathrm{SU}_q(2))$` (owner card 2026-12-22).
  Calligraphic letters are reserved for sheaves, sites, algebras,
  bundles, and curves (`$\mathcal{S}$` = state bundle,
  `$\mathcal{E}_q$` = elliptic curve, `$\mathcal{O}$`, `$\mathcal{A}$`).
- **Fibre functor**: Always `$\tau$` (not `$\omega$` or `$U$`). Its name in prose is the
  **transcription functor** (owner ruling 2026-11-27): it transcribes each object of
  `$\mathbf{C}$` into an `$R$`-module. "Fibre functor" remains acceptable as the
  standard Tannakian synonym.
  Minimise its appearance — write `$(\mathbf{C}, A)$` when the functor
  is not needed; write `$(\mathbf{C}, A, \tau)$` only when `$\tau$` is
  explicitly used.
- **QOU archimedean tuple**: `$(\mathbf{C}, \varTheta, G, \mathcal{S})$`.
  The old 5-tuple $(M, \varTheta, G, P, E)$ is **deprecated**.
  - $M$ (base manifold) is subordinate to $\varTheta$ (its domain).
  - $P$ (principal bundle) is subordinate to $\mathcal{S}$ (frame bundle
    of the state bundle under $G$). Mention $P$ only when discussing
    gauge structure directly.
  - $\mathcal{S} = P \times_G \mathbb{CP}^1(\mathbb{C}) \to M$ is the
    associated state bundle; replaces $E$.
- Functors are bundled: `F.obj X`, `F.map f` — never treat `F` as a function.
- Open `CategoryTheory.MonoidalCategory` for notation: `X ⊗ Y`, `𝟙_ C`,
  `α_`, `λ_`, `ρ_`, `X ◁ f`, `f ▷ X`.
- Diagram commutativity: try `aesop_cat` first, then `slice_lhs`/`slice_rhs`.
- Use `Subsingleton (X ⟶ Y)` for vanishing hom-spaces (avoids `Preadditive`).

### 7aa. Notation register (STRICT) — see content notation block

The authoritative source for every mathematical symbol used in the
paper is the front-matter **Notation** chapter, rendered into the
PDF immediately after the table of contents:

- **Per-chapter symbol tables**:
  [`folio/quantum-observable-universe/notation/notation-register.md`](../../folio/quantum-observable-universe/notation/notation-register.md)
- **Collision avoidances + conventions**:
  [`folio/quantum-observable-universe/notation/notation-collisions.md`](../../folio/quantum-observable-universe/notation/notation-collisions.md)

Agents **must** treat those `.md` files as authoritative when picking
a font/symbol for a concept. When adding a new symbol convention,
edit the content block — not this section.

**Do not mirror the per-chapter tables here.** The previous mirror
drifted three sites in Phase 5n and is removed. Open the content
block above when you need a symbol or a font.

#### Stable font-family conventions (rarely change)

These five rules cover ~95% of authoring decisions. If your usage
doesn't fit one, open `notation-register.md` before inventing a new
convention.

| Family | Use for | Examples |
|--------|---------|----------|
| **bold** `\mathbf{...}` | Categories (but `$\mathrm{Rep}$` is roman) | `$\mathbf{C}, \mathbf{Mod}_R$` |
| **calligraphic** `\mathcal{...}` | Sheaves, bundles, algebras, curves, braid words | `$\mathcal{S}, \mathcal{O}, \mathcal{A}, \mathcal{H}_q, \mathcal{E}_q, \mathcal{B}_K$` |
| **fraktur** `\mathfrak{...}` | Physical observables: mass, energy, bandwidth, particles | `$\mathfrak{m}, \mathfrak{E}, \mathfrak{B}, \mathfrak{p}, \mathfrak{n}, \mathfrak{H}$` |
| **Greek lowercase** | Morphisms, measures, exponents | `$\varrho, \mu, \chi, \tau, \sigma$` |
| **plain italic** | Scalars, weights, indices | `$q, z, y_\lambda, w_\lambda, c$` |

#### Top-of-mind collision rules (do not violate)

For the full list with rationale, see `notation-collisions.md`. Quick
rules of thumb:

- `$c$` = color (never charm; charm is `$\mathfrak{c}$`)
- `$p$` = brane point (never proton; proton is `$\mathfrak{p}$`, proton count is `$Z$`)
- `$\gamma$` = photon (never vortex; vortex is `$\varrho$`)
- `$Y$` = **weak hypercharge, normalised by `$Q = T_3 + Y$`** (PDG; `$Y_H = \tfrac12$`, `$Y(Q_L) = \tfrac16$`, `$Y(u_R) = \tfrac23$`, `$Y(d_R) = -\tfrac13$`, `$Y(L) = -\tfrac12$`, `$Y(e_R) = -1$`), in prose and in Lean; never `$Q = T_3 + Y/2$`. The cleared integer is called `$6Y$`. The GUT coupling `$g_1 = \sqrt{5/3}\,g'$` stays where it is labelled as such; the plain hypercharge coupling is `$g'$`. The flavour (strong) hypercharge `$Y_s = B + S$` of the eightfold way keeps Gell-Mann–Nishijima `$Q = I_3 + Y_s/2$` and is always written `$Y_s$`, never bare `$Y$` (owner card 2026-12-25, `docs/coordination/owner-rulings.md`).
- `$H_q$` alone = **forbidden** (collision); use `$\mathcal{H}_q$` (shuffle) / `$\hat{H}_q$` (Hamiltonian) / `$H_n(q)$` (Hecke) / `$H_q(\lambda)$` (hook-length)
- `$E$` alone = **not used**; use `$\mathcal{S}_p$` (fibre), `$\mathfrak{E}$` (energy), `$\mathcal{E}_q$` (elliptic curve), or `$E_{\mathfrak{H}}$` (crossing energy with hadron subscript)
- Three partition-weight families — Markov `$y_\lambda$`, q-deformed Wedderburn `$w_\lambda(q)$`, classical Plancherel `$w_\lambda(1)$` — are **distinct** at `$q \neq 1$` and coincide at `$q = 1$`; never conflate. (**`$\tilde w_\lambda$` is RETIRED** by owner ruling 2026-08-16: bare `$w_\lambda$` now means `$w_\lambda(q)$`, and the classical measure is its specialisation `$w_\lambda(1)$`, not a separate symbol. This line said `$\tilde w_\lambda$` until 2026-09-05.) **Never write a normalisation claim on bare `$w_\lambda$`**: `$\sum_\lambda w_\lambda(1) = 1$` is exact, and `$\sum_\lambda w_\lambda(q)$` is **not** — measured 0.987 / 0.982 / 0.982 / 0.991 / 1.111 / **1.517** at `$n = 3/4/5/6/9/12$` at the proton `$q_0$`. That defect is **structural, not a q-integer-convention artifact** (the deformation breaks Burnside `$\sum_\lambda (f^\lambda)^2 = n!$`; the asymmetric convention is *worse* at five of those six `$n$`), so it does not cancel across different `$n$` and distorts any **cross-atom** metric — `$n = 3A$`. Cross-atom consumers need a **self-normalised** family and must **declare which one they used**. **🛑 For Φ_k that family is NOT `$d_q^2/D^2$`, and the choice is NOT open.** This line read *"Cross-atom consumers use the self-normalised `$d_q^2/D^2$` (Reshetikhin–Turaev/Verlinde). Whether `$\dim_q^2$` is even the right numerator … is **open**, bean `qou-oots`"* until 2026-11-15 (correction written 2026-09-14 on PR #7402, ported to the current layout on this date). **The owner RULED on it 2026-09-05** — verbatim *'molien. do the two arm reporting'* — and **re-affirmed it 2026-09-08**: the canonical **Φ_k** weight is **Molien** `$f^\lambda q^{-\kappa}\dim_q(\lambda)/[n]_q!$`, and `$d_q^2/D^2$` is kept as a **labelled comparison arm** — not a fallback, and not what an undecided consumer should reach for. **The arms disagree materially:** under Molien the Frobenius-reciprocity mechanism gains **+21.4 %** over its own baseline with best knot `$5_2$`, where `$d_q^2/D^2$` gives **+1.7 %** with best knot `$6_1$` (bean `qou-oots`). **Scope — do not widen it:** the ruling is about **Φ_k**; outside it the family is a **declared choice**, never an implicit `$d_q^2/D^2$`. **The `$\dim_q$` convention is dragged along:** the Molien identity holds under the **fake-degree** convention and **fails** under the symmetric one (measured `$n = 2..5$`, [`confinement_filtration_vs_gbdepth_probe.py`](../../computations/audits/confinement_filtration_vs_gbdepth_probe.py) §0), so `$\dim_q$` alone is ambiguous. Ruling record: bean `qou-oots`; [`2026-09-08-l2-1ppq-research-program-gaps.md`](../../docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md) row D2, which records that listing the choice as open *"was written as open by mistake"*. **What is still open in `qou-oots` is the α_EM-axis triage, not the choice.** The identity's own status: 🛑 **That identity is NOT `$\sum_\lambda f^\lambda \dim_q(\lambda)$` — this clause said so until 2026-10-11. It IS now proved for every `$n$`** (`QOU.MathlibExt.NormalizedSumUnconditional.molienSum_eq_qFactorial`, general `$n$`, `$1 < q$`, no `sorryAx`; via `MolienFakeDegreeGeneralN`). The scope paragraph below describes the earlier explicit-`$n$` file and is kept as history. The Lean is [`QOU/MathlibExt/MolienFakeDegree.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/MolienFakeDegree.lean) (sorry-free; the only `sorry` in it is the word inside a docstring), and it states `$\sum_{\lambda \vdash n} f^\lambda \, q^{-\kappa_\lambda} \dim_q(\lambda) = [n]_q!$` — **with a per-partition `$q^{-\kappa_\lambda}$` factor** that the old wording dropped. At `$n=3$` the theorem writes those weights out as `$q^{-3}, 1, q^{3}$` on `$[3], [2,1], [1^3]$`. Verified symbolically against `computations/substrate/young_qdim.py`: **with** the factor `LHS − RHS` simplifies to **0**; **without** it, as the old clause stated, the ratio is **8/15 at `$q=2$`**. And the scope is `$n = 2, 3, 4$` — three separate explicit theorems (`molien_qanalogue_n2/_n3/_n4`), not a `Finset.sum`; the general-`$n$` case was then **open** (closed since by `molienSum_eq_qFactorial`), needing *"the graded decomposition of the coinvariant algebra (Chevalley/Steinberg) plus an induction over `Finset`-many partitions"*, tracked as bean `qou-3quc`. The same file also **proves the contrast** — `sum_qDim_sq_ne_qFactorial_n3_at_two`: `$\sum_\lambda \dim_q(\lambda)^2 \neq [n]_q!$`, which is the `$\sum_\lambda w_\lambda(q) \neq 1$` defect above, proved rather than merely measured (`$22/35$` at `$n=3, q=2$`; bean `qou-zmw4`). Register: [`notation-collisions.md`](../../folio/quantum-observable-universe/notation/notation-collisions.md); measurement: [`2026-09-04-plancherel-convention-gap.md`](../../docs/audits/2026-09-04-plancherel-convention-gap.md) **Mechanical check (2026-09-13):** [`computations/audits/y_lambda_conflation_audit.py`](../../computations/audits/y_lambda_conflation_audit.py), wired blocking into `scripts/precision-gates.sh`. It flags the name `y_lambda` attached to the quantum Plancherel measure `$d_q(\lambda)^2/[n]_q!$` — in prose, in an AST assignment, in a producer's own name, and (as a draining ratchet) in a witness column that declares no `weight_family`. It exists because this rule lived only in prose and was broken in four probes at once, and there it was **not cosmetic**: re-weighting the Magnus $\Omega_2$ probes' own committed traces with the real Wenzl bridge FLIPS the sign of $P_\text{total}$ at $A=3$ and $A=4$ (Plancherel $-,+,+$ over $A=2,3,4$; Wenzl $-,-,-$), so the programme's target $A$-dependent sign change is present under one name and absent under the other — bean `qou-za3q`, decision 1 still OPEN.
- `$q = 1.1097$` (or any specific numerical value) **must not appear** outside the introduction and Chapter 7

### 7a. Hecke-Skein convention (STRICT)

The Hecke algebra generator is **$\sigma_i$** (never $T$, never $t$ or
$A$ for the Jones polynomial variable). The Iwahori–Hecke algebra
$H_n(q)$ is presented as a quotient of the braid group algebra of
$B_n$, so the same symbol $\sigma_i$ is used for the braid group
generator and its image in $H_n(q)$ — context disambiguates.

- **Hecke relation**: $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, equivalently
  $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$.
- **Skein relation**: Multiply the Hecke relation by $\sigma_i^{-1}$ to
  get $\sigma_i - \sigma_i^{-1} = q - q^{-1}$, which is the Skein
  relation $L_+ - L_- = (q - q^{-1})\,L_0$.
- **Translation dictionary**:
  - $\sigma_i$ = positive crossing $L_+$
  - $\sigma_i^{-1}$ = negative crossing $L_-$
  - $1$ = smoothed crossing $L_0$
  - $q$ and $-q^{-1}$ are the eigenvalues of $\sigma_i$ (symmetric and
    antisymmetric channels respectively)
- **Jones polynomial**: Always $J_K(q)$, never $V_K(t)$ or bracket
  with variable $A$.  The Jones polynomial is the Markov trace
  $J_L(q) = \mathrm{tr}_M(\rho(\beta_L))$ in $H_n(q)$.
- **Braid vs Hecke**: $\sigma_i$ denotes both the braid-group generator
  in $B_n$ and its image in $H_n(q)$; the latter satisfies the Hecke
  relation above while the former satisfies only the braid relations.
  This shared notation follows the standard knot-theory convention
  (Kassel, Jones).

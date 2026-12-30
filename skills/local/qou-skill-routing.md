---
name: qou-skill-routing
description: "Which qou skill handles which request, the three skill tiers, role assignments, and coding conventions."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU skill routing

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Skills

Skills are organized under `.claude/skills/`:

- **`local/`** — repo-specific skills (latex-validation, scientific-accuracy,
  readability-editing)
- **`<package-name>/`** — skills synced nightly from external packages defined
  in `skills-config.json` (mode `"sync"`)
- **Reference packages** — registered in `skills-config.json` with mode
  `"reference"`, fetched on demand via the `skill_fetch` MCP tool (not
  synced locally)

### Skill routing (quick reference)

When a user request arrives, route to the right skill(s):

| User request pattern | Primary skill(s) | Min role |
|---------------------|------------------|----------|
| "swarm / swarm manager / merge manager / merge steward / cold pickup / stall takeover / handover / 20 minute status / idle sweep / spawn workers" | `local/swarm-sibling-launch` + `local/epic-continuity-and-stall-handover` + `local/qou-merge-workflow` (Turn-0: check remote write scope, single-branch clone, `scripts/swarm-vm-bootstrap.sh`, pre-warm `strangler-ratchet-base`, arm 10/20-min heartbeat timer) | collaborator |
| "figure / illustration / visualizer / simulator snapshot / mock-up" | core `visual-development` (`Process_VisualDevelopment`: need and `spec` with `mustShow` accepted first, two or more candidates, blind reviewer panel with a cold reader, findings routed back, two review rounds by default, then the owner chooses among the mock-ups on a decision card; a third round with a standing finding stalls to the owner); figure beans cite it + sci `mathematical-illustration`. No qou-local figure process (owner, 2026-12-07) | collaborator |
| "retire / deprecate / delete / remove / clean up / excise / get rid of content" | `local/fsh-guts-recycle-bin` (move to the Recycle Bin; never delete without the owner's consent) | collaborator |
| "fill in / prove / remove sorry" | `local/formalizer` + `local/category-theory` | collaborator |
| "define / formalize / add structure" | `local/formalizer` + `local/lean-generation` | collaborator |
| "diagram / naturality / monoidal" | `local/category-theory` | collaborator |
| "extract / stub / from LaTeX" | `local/lean-generation` | collaborator |
| "review / check / audit Lean" | `local/lean-proof-review` | collaborator |
| "status / tracking / manifest" | `local/proof-status-tracking` | reader |
| "what next / priority / triage" | `local/proof-triage` | collaborator |
| "proof gap / missing step / unproved assertion / bridging lemma" | `local/proof-gap-audit` | reader |
| "audit proofs / review proofs / proof editor / coordinate proof review" | `local/proof-editor` | collaborator |
| "simplify exposition / revisit old proof / integrate new content" | `local/proof-exposition-review` | collaborator |
| "lean vs narrative / do they prove the same thing / equivalence audit" | `local/proof-narrative-lean-equivalence` | collaborator |
| "concise proof / tighten proof / cut verbose narrative / shorten human proof" | `local/proof-conciseness` | collaborator |
| "write / edit chapter text" | `local/scientific-accuracy` + `local/readability-editing` | reader (review) / collaborator (edit) |
| "fix lean build / lake build fails" | `local/lean-build-fix` | collaborator |
| "audit lean / completeness / coverage" | `local/lean-completeness-audit` | collaborator |
| "meat / typed sub-claims / holds:Prop placeholder / bulk-split / docstring enrichment" | `local/lean-substantive-pass` | collaborator |
| "simplify / streamline proofs" | `local/proof-simplifier` | collaborator |
| "could this proof be pulled back / more general / simpler / audit proofs for generality" | `local/proof-pullback-audit` | collaborator |
| "does Mathlib already have this / could this use a Mathlib lemma / should this be upstreamed to mathlib4 or a Reservoir lib" | `local/lean-mathlib-qa-audit` | collaborator |
| "validate LaTeX" | `local/latex-validation` (qou overlay of sci `latex-validation`) | reader |
| "validate content objects" | `local/content-validation` | reader |
| "build content → LaTeX" | `local/content-validation` | reader |
| "add / edit content block" | `local/content-validation` + relevant skill | collaborator |
| "review / audit blocks" | `local/content-block-review` | collaborator |
| "glossary / terminology / naming" | `local/ontologist` + `local/content-validation` | collaborator |
| "decision card / ask the author / ask the editor / request_decision / present options / blast radius / default if unanswered / recommend an option / multi-select / backups" | `local/author-decision-card` (schema `schemas/decision-card/`, checker `scripts/check-decision-card.py`) | reader |
| "glossary coverage / is this term in the glossary / Lean link for a term / Mathlib link / commutative ring, category, ... undefined" | `local/glossary-coverage` + `local/glossary-build` | reader |
| "witnessed value / drift / numerical literal / :val / hardcoded number / pin to witness" | `local/witnessed-values` + `local/content-validation` | collaborator |
| "audit compute / compute audit / what can be sped up / find slow scripts / where is sympy.simplify / LaurentQ wiring / BlockCache wiring" | `local/compute-audit` | collaborator |
| "production vs exploratory / empirical fit vs canonical / numerology vs derivation / CAL-4 / 13-driver menu / Rule 14 / which file is production / can I empirically fit this / what counts as canonical / shape-probing / where does this h^k come from" | `local/production-vs-exploratory-discipline` | reader |
| "audit ffi / ffi roundtrip / rust-python ping-pong / back-and-forth / 20% wall opportunity / find boundary-crossings in a loop / consolidate compute to rust" | `local/ffi-roundtrip-audit` | collaborator |
| "write new compute / port to Rust / before optimization / precision / 1 ppb / 1ppb / precision discipline / error / python / rust / py / optimize / optimise / memory / storage / speed / fast / symbolic / float / float64 / f64 / mpf / mpmath / mpfr / witness / BigRational vs sympy.Rational / what type to use / Python-Rust boundary / pyo3 / maturin / cargo / BigInt / orbit-sum identity / algebraic preflight / cross-check / tolerance / read before coding compute" | `local/compute-author` | collaborator |
| "audit math compute integration / is X wired in / where is prop:foo consumed / props not in compute / validate mass-table sweep" | `local/compute-integration-watcher` | collaborator |
| "coordinate / coordinate with PR / sibling PR / cherry-pick / cross-PR request" | `local/coordinate` | collaborator |
| "missing proof (narrative)" | `local/editor` §Proof workflow | collaborator |
| "missing proof (Lean)" | `local/formalizer` + `local/proof-triage` | collaborator |
| "test / unit test / coverage" | `local/test-engineer` | collaborator |
| "deploy / auth / OAuth / roles" | `local/deployment-auth` | owner |
| "import / arxiv / upload paper" | `local/paper-importer` | collaborator |
| "import + formalize" | `local/paper-importer` + `local/formalizer` | collaborator |
| "upload / scan / intake / process document" | `local/document-intake` | collaborator |
| "WHO / guideline / L1 / L2 / normative" | `local/document-intake` | collaborator |
| "library/ status / what's pending" | `local/document-intake` | collaborator |
| "is this paper relevant / triage the uploads / what can we use from X / which uploads aren't cited / source ledger" | `local/paper-relevance-triage` | collaborator |
| "critical path / trace dependencies" | `local/critical-path-analysis` | collaborator |
| "archimedean vs categorical / context audit" | `local/critical-path-analysis` | reader |
| "what assumptions does X need" | `local/critical-path-analysis` | reader |
| "separate categorical / split statement" | `local/critical-path-analysis` + `local/content-validation` | collaborator |
| "simulator / simulation / interactive viz" | `local/simulator` + `local/content-validation` | collaborator |
| "set up lean / install lean / lean not working" | `local/lean-environment-setup` | collaborator |
| "egress / 403 / blocked host / firewalled / can't download / data server unreachable / clone mirror" | `local/sandbox-egress` (route table: github clone, wheel-bundled data, env overrides) | reader |
| "generate docs / build docs / schema docs" | `local/docs-generation` | reader |
| "build paper / compile PDF / render HTML" | `local/docs-generation` | reader |
| "latex build cache / slow latex build / faster pdf / install tex / get a TeX engine / quick feature build / changed-chapter preview / why isn't the preamble or diagram cached" | `local/latex-build-cache` (qou overlay of sci `latex-build-cache`: caches that failed + what works — install-tex, feature-build) | collaborator |
| "TypeDoc / type docs / dependency graph" | `local/docs-generation` | reader |
| "diff / changes / what changed / undo" | `local/diff` | reader |
| "watch / watch main / watch upstream / watch this PR / watch branch X / what's landing" | `local/watch` | reader |
| "watch proofs / proof watcher / proof integration / chase sorries / proof QA on incoming" | `local/proof-integration-watcher` | reader |
| "watch canonical / canonical watcher / chase numerology / canonical-derivation discipline" | `local/canonical-watcher` | reader |
| "watch wiring / compute integration watcher / is X wired in / mass-table sweep validation" | `local/compute-integration-watcher` | collaborator |
| "/integration-watch proof / canonical" | `local/integration-watch` (dispatcher) | reader |
| "/integration-watch compute / all (compute-wiring requires write access to scripts)" | `local/integration-watch` (dispatcher → compute-integration-watcher child) | collaborator |
| "/integration-audit xxx / invalidate sidecar entries / re-audit after checker fix / mark stale / repopulate" | `local/integration-audit` (sidecar maintenance — script-only) | collaborator |
| "watch shared mechanics / parent watcher / inherit-from" | `local/integration-watcher` (abstract parent of the 3 watcher children) | reader |
| "chapter complexity / reorder sections / backward edges / graph energy" | `local/chapter-complexity-review` | reader |
| "verify substrate / observations trace to U / substrate connectivity" | `local/verify-local-substrate` | reader |
| "dangling remarks / audit remarks / remark backing" | `local/remark-audit` | reader |
| "promote remark / add interprets / fix dangling" | `local/remark-audit` + `local/content-validation` | collaborator |
| "review / audit chapter or paper" | Tier 0 → Tier 1 (`peer-review`) → Tier 2 (`academic-paper-reviewer`) | reader (review) / collaborator (act) |
| "full review / devil's advocate" | `skill_fetch("academic-paper-reviewer")` (Tier 2) | collaborator |
| "publication readiness / final check" | All tiers: local + `peer-review` + `skill_fetch("academic-pipeline/integrity-verification")` | collaborator |
| "check claim / evidence quality" | `local/scientific-accuracy` → `sci-critical-thinking` → `skill_fetch("deep-research")` | reader |
| "fact-check / source verification" | `skill_fetch("deep-research")` (fact-check mode) | reader |
| "audit rendering / check rendering / rendering issues" | `local/rendering-auditor` (qou overlay of sci `rendering-auditor`) | reader |
| "rendering QC / visual check / overfull hbox" | `local/rendering-auditor` | reader |
| "notation check / symbol audit / register compliance" | `local/rendering-auditor` (pass 2) + `local/ontologist` | reader |
| "fix rendering / rendering fix / quick fix" | `local/rendering-fixes` (qou overlay of sci `rendering-fixes`) | reader |
| "check markdown render / GitHub view / proof markdown" | `local/markdown-render-check` | reader |
| "section intro / chapter overview / thread of results / review intros" | `local/section-overview` | collaborator |
| "one voice / status leak / TODO in prose / strip emoji / scholarly voice" | `local/one-voice-audit` (sweep) + `local/one-voice-style-guide` (author voice profile) | collaborator |
| "watch one-voice / voice + AI slop + fit + framework + wall / QA reports per block / staleness map" | `local/one-voice-integration-watcher` | collaborator |
| "/integration-watch one-voice / voice" | `local/integration-watch` (dispatcher → one-voice-integration-watcher child) | collaborator |
| "similar propositions / consolidate props / corollary vs theorem / mergeable lemmas / exposition redundancy / special-case forest" | `local/proposition-consolidation-audit` | reader |
| "/integration-watch consolidation / dedupe" | `local/integration-watch` (dispatcher → proposition-consolidation-audit child) | reader |
| "q usage / q regime / fixed q_0 leak / Real.sqrt q without 0 < q / archimedean leak / |q| > 1 vs q > 1 / root of unity undeclared / chapter regime mismatch / q symbolic vs numerical / per-block q audit" | `local/q-usage-watcher` (per-block q-regime detector + chapter-mismatch flagger; emits sidecar entries under `q-usage-*` criteria) | reader |
| "/integration-watch q-usage / q" | `local/integration-watch` (dispatcher → q-usage-watcher child) | reader |
| "devils advocate / why is this wrong / what will reviewers argue / adversarial review / red team / referee objection / counterexample / break this proof / poke holes" | `local/devils-advocate-watcher` (per-block + Lean adversarial review; 4 lenses + adjudicator; emits `da-*` sidecars) | reader |
| "/integration-watch devils-advocate / da / adversarial" | `local/integration-watch` (dispatcher → devils-advocate-watcher child) | reader |
| "bold defined terms / tighten definition / no rambling / no preamble in defn / one definition per block / each thing its own definition / tight theorem/prop/lemma statement / no interpretation in a theorem-prop-lemma-conjecture / statement should be pure / interpretation should be a follow-on remark / graduate-level formal math book style / informal register / contractions / hype / rhetorical header / why-question header / consequence header / academic header register / no Why…? or Consequence. section headers / definition in the wrong block / misplaced definition / definition clarity / setup clarity audit" | `local/definition-clarity-audit` (defn+statement clarity scanner; 8 criteria — `clarity-defterm-bold` / `clarity-defn-single` / `clarity-defn-tight` / `clarity-stmt-tight` / `clarity-stmt-pure` (a theorem/prop/lemma/conjecture must carry only its claim; interpretation moves to a follow-on `remark`) / `clarity-grad-style` (graduate-level formal-math register) / `clarity-rhetorical-header` (section headers must be noun-phrase academic, not "Why…?"/"Consequence." rhetorical/colloquial) + inverse `clarity-defn-misplaced` (a non-`definition` block secretly carrying a definition); emits `clarity-*` sidecars) | reader |
| "QA report / .qa.json / multi-reviewer / hash staleness / per-block audit sidecar" | `cat-harness-tools/pipeline/qa-sweep.ts` + `qa-staleness.ts` (CLI), `cat-harness-tools/schemas/sdlc/block-qa.ts` (schema) | collaborator |
| "result complete / narrative statement + narrative proof + Lean proof / consistent / missing proof / untracked conjecture / provedIn / result-completeness red" | `local/result-completeness` (`scripts/result-completeness-ratchet.py`; strict row in `lean-qa.py`) | collaborator |
| "strangler / ratchet regrew / transcendental boundary / base ring / MathlibExt namespace red / keep it strangled / baseline grew" | `local/strangler-guard` (diff-scoped ratchets: `scripts/strangler-ratchet-diff.py`) | collaborator |
| "session todos / work plan / what's left / track progress / beans" | `local/todo-manager` (session work-plan via the `beans` CLI) + `local/bean-coordination` | reader |
| "process feedback / review todos / triage open feedback" | `local/todo-review` (content-feedback triage) | reader |
| "update the KG / regenerate jsonld / KG check / stale nodes / preview label" | `local/kg-update` (standing swarm step with a contract: regenerate + commit block `.jsonld`, `scripts/kg-update-check.sh --check`, preview decision) | collaborator |
| "prepare merge auto / auto merge / resolve and merge / ship it" | `local/prepare-merge-auto` (full autonomous merge pipeline: coordinate siblings → prepare-merge → resolve comments → merge) | collaborator |
| "socratic steering / steer vs gap / known-answer question / intuition seed / tenuous identification / coactive / α-informative / interaction registers" | `local/symbiotic-interaction` (three-register author-input protocol + arc-metrics spec) | reader |

### External skill packages

Skills come from three sources, forming a tiered escalation model:

| Tier | Source | Location | Mechanism |
|------|--------|----------|-----------|
| **0 — Local** | `.claude/skills/local/` | On disk (repo) | Always available, run on every content change |
| **1 — K-Dense** | `K-Dense-AI/claude-scientific-skills` | On disk (synced nightly) | Read `SKILL.md` from `.claude/skills/claude-scientific-skills/<skill>/` |
| **2 — Academic** | `Imbad0202/academic-research-skills` | Fetched on demand | Call `skill_fetch` MCP tool; cached for 30 min |

**Tier 1 skills** (synced, for general scientific QC): `peer-review`,
`scientific-writing`, `scientific-critical-thinking`, `citation-management`,
`literature-review`, `hypothesis-generation`, `scientific-brainstorming`,
`arxiv-database`.

**Tier 2 skills** (fetched, for deep academic review):
`academic-paper-reviewer` (7-agent multi-perspective review),
`deep-research` (13-agent evidence grading / fact-check),
`academic-pipeline` (integrity verification protocol).

See `editor.md §External Academic Review` for the full escalation protocol,
delegation flows, and review-mode mapping.

### Skill role assignments

Every skill has a `roles:` field in its YAML frontmatter listing which
user roles may invoke it. The three roles form a hierarchy:
`reader < collaborator < owner`. Each role inherits all lower-role skills.

| Role | Skills |
|------|--------|
| `reader` | editor, content-validation, latex-validation, scientific-accuracy, readability-editing, proof-status-tracking, proof-gap-audit, todo-review, docs-generation, diff, watch, chapter-complexity-review, verify-local-substrate, remark-audit, rendering-auditor, rendering-fixes, markdown-render-check, witnessed-values, proof-integration-watcher, canonical-watcher, detangler-integration-watcher, production-vs-exploratory-discipline, proposition-consolidation-audit, q-usage-watcher, symbiotic-interaction, devils-advocate-watcher, definition-clarity-audit |
| `collaborator` | All reader skills + formalizer, category-theory, lean-generation, lean-proof-review, lean-build-fix, lean-completeness-audit, lean-substantive-pass, proof-triage, proof-simplifier, proof-editor, proof-exposition-review, proof-narrative-lean-equivalence, proof-conciseness, chapter-analysis, content-block-review, ontologist, paper-importer, document-intake, paper-relevance-triage, test-engineer, lean-environment-setup, simulator, one-voice-audit, compute-audit, compute-author, coordinate, compute-integration-watcher, ffi-roundtrip-audit |
| `owner` | All collaborator skills + deployment-auth |

When a user connects via **Folio Assist** (chat), they default to `reader`
unless authenticated via GitHub OAuth (which grants `collaborator` or `owner`).
Agents coordinating sub-skills **must** check the user's role against each
skill's `roles:` list before routing.

**Decision tree**: (1) Check the user's role — only route to skills they
can access. (2) Does it touch content objects (`.ts` + `.md`)? →
`local/content-validation` + relevant content skill. (3) Does it touch `.tex`?
→ LaTeX skills. (4) Does it touch `.lean`? → Lean skills above. (5) Both
content + Lean? → also `local/lean-generation` for cross-refs. (6) Ambiguous?
→ read the skill `.md` files, then ask the user.

See **§12 Using Skills for Content Changes** in
`.github/copilot-instructions.md` for the full authoritative mapping,
including the detailed decision tree and Lean-specific routing table.

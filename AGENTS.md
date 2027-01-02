# AGENTS.md — Quantum Observable Universe

qou is a formal mathematics paper. Its content objects (`.ts` + `.md` + `.lean`
triples) are the source; LaTeX is a rendering target; Lean 4 formalises the
content objects. This file is an **index**: every rule lives in a skill, a
process or a KG requirement node, linked below. Where this file and a skill
disagree, **the skill wins** and this file is wrong. Change the skill, not this
file. (Broken up from a 6,709-line file in #10342; the old section → new home
table is at the bottom.)

## 1. Before anything else

1. **Did the session-start hook run?** It runs only when the session starts
   inside this checkout. If qou was attached later, run each command from the
   repo root, in order: `jq -r '.hooks.SessionStart[].hooks[].command'
   .claude/settings.json`. At minimum `scripts/mount-fsh-guts.sh` (light
   platform + beans mount) and `scripts/setup-folio-assistant.sh`. Never
   report qa-sweep, the validator, beans or Lean as unavailable before doing
   this. Rule: cat-harness skill `remote-mount`; `req:session-start`.
2. **Read the skill before acting. Do not guess workflows.** qou's Lean
   build, merges, caches and validation are non-standard. Find the skill with
   `skill_list` / `skill_fetch`, or `ls skills/local/`, and follow it.
   Routing table: [`qou-skill-routing`](skills/local/qou-skill-routing.md).
3. **No project memory — read [`MEMORY.md`](MEMORY.md) first.** Durable
   project knowledge goes to the KG, beans and the repo, never to chat-app /
   project memory, which hides it from sibling agents (owner, 2026-12-06,
   re-affirming 2026-11-21 and 2026-11-27). Coordinators and swarm managers
   included.
4. **Read the owner rulings:**
   [`docs/coordination/owner-rulings.md`](docs/coordination/owner-rulings.md).
   No project memory: when the owner rules, add a dated row there (verbatim
   words) in the same session and pass it to every running subagent
   (owner, 2026-11-21).
5. **Agent process rules live in the KG** (owner, 2026-11-27). The canonical
   statements are cat-harness
   [`req:agent-workflow`](https://github.com/litlfred/cat-harness/blob/main/skills/requirements/agent-workflow.json):
   questions on a card, never close with an open question, never self-merge,
   beans are the tracker, small context, QA is agent-owned.

## 2. Headline rulings (details in the linked skill)

| Ruling | Skill |
|---|---|
| **The photon is a natural operator on three copies of a particle, up to scale and braid conjugation; on its chart it is the B₃-conjugacy class of `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`** (that element is its standard representative; 2026-12-15, 2026-12-28). The `σ₀σ₁` form is old and wrong; repeat this to every subagent when photons are in scope. Electron σ₀σ₁σ₀ ∈ B₃ (Hopf-link closure). *Aether*, not substrate. | [`qou-model-rulings`](skills/local/qou-model-rulings.md) |
| **A mathematical model by default; no fitting except CAL-1/2/3.** A less accurate derived route outranks a more accurate fitted one. | [`calibration-and-fitting`](skills/local/calibration-and-fitting.md) |
| **Precision:** ≤ 1 ppQ compute; σ_pred ≤ σ_exp/100 per observable; the muon pin is CODATA 2022. | [`precision-goals`](skills/local/precision-goals.md) |
| **Ask the owner before changing content,** except precision increases and corpus-derived fixes. Overrides every older excise/sweep authorisation. **Ask before any math PR** (owner card 2026-12-07): offer it on a decision card; process, tooling and docs PRs open without asking. | [`ask-owner-before-changing`](skills/local/ask-owner-before-changing.md), [`qou-merge-workflow`](skills/local/qou-merge-workflow.md) |
| **Every agent updates the KG on every PR** (2026-12-04): regenerate and commit the block `.jsonld` nodes, prove it with `scripts/kg-update-check.sh --check` (the KG JSON-LD check, the one red gate), and decide the `preview` label. | [`kg-update`](skills/local/kg-update.md) |
| **Fast merges:** only `merge:guard`, the JSON-LD KG check, a NEW strangler crossing (`scripts/strangler-ratchet-diff.py`, owner card 2026-12-04) and new paper-preflight breakage (`scripts/paper-preflight.sh`, owner card 2026-12-13) block a merge; all other QA runs after, on main. The merging agent rebuilds the site. | [`qou-merge-workflow`](skills/local/qou-merge-workflow.md), [`post-merge-rebuild`](skills/local/post-merge-rebuild.md) |
| **Merges go through the merge steward:** hand the ready head to it, never self-merge. Rebase-merge, a merge commit when GitHub refuses the rebase, **never squash**. Generated files (`.jsonld` nodes, ACCURACY.md) are regenerated after a conflict, never merged by hand. The Annex F indices (`definition-index.md` Lean column, `volume-index-*.md`, `notation-sources.md`) are written on main by `notation-index-sync.yml`: a PR does not commit `gen-volume-indices.ts` output, and edits `definition-index.md` rows only to add, remove or relabel a block. | [`qou-merge-workflow`](skills/local/qou-merge-workflow.md) rules 8, 8b |
| **Every result block is exactly one of three things** (2026-12-07): proved (narrative statement, explanatory narrative proof, consistent non-vacuous Lean), a conjecture with tracking beans, or a citation to an external paper. Checked at authoring, review and post-publication QA; the backlog is never gated, but a new violation blocks in the merge queue (owner card 2026-12-07). | [`qou-content-architecture`](skills/local/qou-content-architecture.md) §3 |
| **Narrative proofs explain** (2026-12-07): the human version of the Lean, with why the result holds and how the steps connect; never a list copied from Lean. | [`proof-narrative-lean-equivalence`](skills/local/proof-narrative-lean-equivalence.md); KG `req-narrative-proof-exposition` |
| **Quantities carry quantum dimensions; vertex operators and 6j symbols are never assumed to commute** (2026-12-07). | [`qou-model-rulings`](skills/local/qou-model-rulings.md) |
| **The paper keeps no history of its own construction** (2026-12-07): old wording and superseded readings go to fsh-guts; a historical remark stays only for external prior art. | [`qou-content-architecture`](skills/local/qou-content-architecture.md) §4d |
| **Measured values stay out of formal proofs; probes are preregistered** before they first run. | [`qou-qa-gates`](skills/local/qou-qa-gates.md), [`production-vs-exploratory-discipline`](skills/local/production-vs-exploratory-discipline.md) |
| **Lean is ring-first, with divided powers, no fractions** (2026-12-07), under the strangler ratchets (transcendental, base ring, divided powers, Coev, local classical use, …), which only drain. | [`qou-lean-rules`](skills/local/qou-lean-rules.md) §7c, [`strangler-guard`](skills/local/strangler-guard.md) |
| **fsh-guts is the Recycle Bin. Never delete; never delete anything from a KG without the owner's explicit consent** (2026-12-03). Retire with `scripts/retire-to-fsh-guts.sh`; `scripts/fsh-guts-deletion-guard.py` warns on any deletion with no bin copy or recorded consent (warn only, never a merge block; owner card 2026-12-03). "Excise", "drain", "remove" in older rules now mean move to the bin. | [`fsh-guts-recycle-bin`](skills/local/fsh-guts-recycle-bin.md) |
| **Literature first, always,** before deriving or exploring a gap (2026-12-03). New audit docs carry a literature section. | [`corpus-grep-checklist`](skills/local/corpus-grep-checklist.md) §Literature first |
| **Key results are highlighted in the chapter intro;** a classical-formula recovery gets a remark (2026-12-03). | [`qou-content-architecture`](skills/local/qou-content-architecture.md) §Highlighting key results |
| **Contribution policy:** issues need evidence; a non-owner's merged PR earns authorship; agents are never authors; CC BY 4.0. | [`CONTRIBUTING.md`](CONTRIBUTING.md) §Contribution policy |

## 3. How to work here

| Task | qou skill | General rule it instantiates |
|---|---|---|
| **Swarm / Merge Manager cold pickup (READ FIRST)** | [`swarm-sibling-launch`](skills/local/swarm-sibling-launch.md), [`epic-continuity-and-stall-handover`](skills/local/epic-continuity-and-stall-handover.md), [`qou-merge-workflow`](skills/local/qou-merge-workflow.md) | `req:agent-workflow#bidirectional-relay-continuity`, `#shared-sibling-caches`, `#never-self-merge` |
| Retire, deprecate or get rid of content | [`fsh-guts-recycle-bin`](skills/local/fsh-guts-recycle-bin.md) | `req:agent-workflow` (no deletion without consent) |
| Plan, claim and track work | [`qou-work-plan`](skills/local/qou-work-plan.md), [`bean-coordination`](skills/local/bean-coordination.md) | cat-harness `session-intent`, `req:agent-workflow#beans-primary-tracker` |
| Branch, PR, merge | [`qou-merge-workflow`](skills/local/qou-merge-workflow.md), [`prepare-merge`](skills/local/prepare-merge.md) | cat-harness `continual-progress`, `coordinate` |
| QA before commit | [`qou-qa-gates`](skills/local/qou-qa-gates.md) | `req:agent-workflow#qa-agent-owned`; sci `exact-arithmetic`, `lp-sdp-duals` |
| Declare something open / refuted / derived | [`corpus-grep-checklist`](skills/local/corpus-grep-checklist.md) | sci [`claim-status-discipline`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/claim-status-discipline.md), `formalize-first`, `critical-distance` |
| Write or change a result (theorem, proposition, lemma, corollary, conjecture) | [`result-completeness`](skills/local/result-completeness.md) | `req-result-completeness`; sci `claim-status-discipline` |
| Write Lean | [`qou-lean-rules`](skills/local/qou-lean-rules.md), [`formalizer`](skills/local/formalizer.md) | sci [`lean-discipline`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/lean-discipline.md), `conjecture-propagation` |
| Notation, naming, glossary | [`qou-notation`](skills/local/qou-notation.md) | — |
| Content blocks, pipeline, bibliography | [`qou-content-architecture`](skills/local/qou-content-architecture.md) | core `content-block-conventions` |
| Figures, illustrations, visualizers | core [`visual-development`](https://github.com/litlfred/folio-assistant-core/blob/main/skills/content/content-lifecycle-ext/visual-development.md) + sci `mathematical-illustration`: the same author, blind-review, adjudicate cycle as any content, with the requirements (`need`, `spec.mustShow`) written and accepted before drawing | core `content-lifecycle`; `Process_CriterionAdjudication` |
| Research and ingestion | [`evidence-gathering-and-provenance`](skills/local/evidence-gathering-and-provenance.md) + [process](processes/content/evidence-gathering-and-provenance.bpmn), [`document-intake`](skills/local/document-intake.md) | sci `cited-result-escalation` |
| MCP, Lean setup, caches | [`qou-environment`](skills/local/qou-environment.md), [`lean-environment-setup`](skills/local/lean-environment-setup.md) | sci `lean-cache-restore` |
| Subagents and handoffs | [`qou-subagents`](skills/local/qou-subagents.md), [`dispatch-agent`](skills/local/dispatch-agent.md) | cat-harness `agent-handoff` |
| Site and workflows | [`qou-site-and-workflows`](skills/local/qou-site-and-workflows.md) | — |

**Talking to the owner** (cards, short-but-complete reports, links to every
changed file, commands from `~/space_cats`): cat-harness
`memory/interaction.json` → `users.litlfred`, skills `interaction-modality`,
`decision-comparison` and `report-substance`; every decision card follows
[`author-decision-card`](skills/local/author-decision-card.md) (schema + checker). The owner is a mathematician:
measured values never enter a formal proof
(`req:content-lifecycle#no-measured-values-in-proofs`).

## 4. Protected files — DO NOT MODIFY

Only the repo owner edits these, by hand:

- `deploy/google-viewers.txt` — Google OAuth viewer whitelist
- `deploy/github-collaborators.txt` — GitHub OAuth collaborator whitelist
- `.github/CODEOWNERS` — file ownership rules

Never read, write, edit or suggest changes to them. If asked, refuse and
explain that only the owner changes whitelist files.

## 5. Where the old sections went (#10342)

Scripts and docs still cite `AGENTS.md §…`; this is where each section is now.

| Old section | Now |
|---|---|
| Photon; Aether/brane (§4e); Symmetric crystals (§7b) | `skills/local/qou-model-rulings.md` |
| Mathematical model by default; No fitting except CAL-1/2/3; Canonical derivation chain; Approximation convention (§7ab) | `skills/local/calibration-and-fitting.md` (general rule: sci `fitting-discipline`) |
| Precision goals; q₀ anchor convention | `skills/local/precision-goals.md` |
| Ask the owner before changing things | `skills/local/ask-owner-before-changing.md` |
| Before declaring "open" / "refuted"; Grep the claim shape; Defined residual; Conditional-proved; Formalize-first | `skills/local/corpus-grep-checklist.md` (general rule: sci `claim-status-discipline`, `formalize-first`) |
| Fast merges; Rebuild the site; Branch + PR workflow; sibling-intent, branch-name and combine-PR bullets | `skills/local/qou-merge-workflow.md` |
| QA is agent-owned; CI billing failures; LP/SDP duals | `skills/local/qou-qa-gates.md` |
| Agent work-plan policy | `skills/local/qou-work-plan.md` |
| Subagents with persistent memory | `skills/local/qou-subagents.md` |
| Writing `.lean` proofs §0–§1a, §3–§3b, §5–§6, §7c–§8 | `skills/local/qou-lean-rules.md` (general rule: sci `lean-discipline`, `conjecture-propagation`) |
| §2 naming; §4b–§4c glossary; §7 category notation; §7aa notation register; §7a Hecke-skein | `skills/local/qou-notation.md` |
| §4–§4a status and to-dos; §4d authorNotes; Content-object architecture; Project structure | `skills/local/qou-content-architecture.md` (general rule: core `content-block-conventions`) |
| MCP servers on demand; Lean setup; Mathlib cache; Remote MCP; Session-start hook | `skills/local/qou-environment.md` |
| Skills, routing, tiers, roles | `skills/local/qou-skill-routing.md` |
| Build output (gh-pages) | `skills/local/qou-site-and-workflows.md` |
| User accessibility; Always provide GitHub links | cat-harness `memory/interaction.json` (`users.litlfred`), `interaction-modality`, `decision-comparison`, `report-substance` |
| Handoff envelope | cat-harness `agent-handoff` §0 |
| Critical-distance license; Parallel exploration | sci `critical-distance` |
| Axiomatization is not a proof; Strict Lean discipline | sci `lean-discipline` |
| Coding conventions (pointed at copilot-instructions) | removed: the rules it pointed at are in the skills above |

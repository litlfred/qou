---
# qou-urho
$schema: bean/1.0.0
title: Formalise in Lean the cited result prop:universal-braid-branching (provedIn wenzl1988)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T18:35:31Z
parent: qou-pcit
---

Block `prop:universal-braid-branching` (folio/quantum-observable-universe/mass-endomorphism/universal-braid-branching.ts) is provedIn `wenzl1988` (§2, Cor. 2.3 (iterated single-step Young-lattice branching V_λ↓_{H_m(q)} = ⊕_{μ⊢m} f^{λ/μ} V_μ for semisimple Iwahori–Hecke algebras, after hoefsmit1974, §2.3)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-urho"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.universal_braid_branching`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed. Iterated branching is now proved with no branching hypothesis, for any element of H_{j+1} and any commutative ring with generic q (`QOU.SchurWeyl.SeminormalRestriction.trace_restrict`, local, compiles). The table of base characters is next.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved: `QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character` (standard axioms only), local branch lane2-braid-characters, patch in /mnt/project-files/braid-characters-2026-12-22/; needs an owner card before a PR.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:universal-braid-branching is `QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.

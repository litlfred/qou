---
# qou-feso
$schema: bean/1.0.0
title: 'S7 (home: folio-assistant-sci) Move PDF generation tooling and reusable styling to sci'
status: in-progress
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:17Z
updated_at: 2026-12-23T16:04:28Z
parent: qou-n4r9
---

Size S. Geometry, section formats, theorem styles, table style, Lean status marks move to folio-assistant-sci. qou's notation macros (frakr, ordw, bigbowtie, pp, yng, ...) stay with qou content.

Owner hard rule: no math or physics content is changed. Every story ends with a parity check: block, chapter and .lean counts unchanged, statements byte-identical by hash, witnesses unchanged.


## Scope widened 2026-10-04 (owner): the tooling, not only the styling
Owner, verbatim: "pdf generation tooling needs to be migrated over to f-a-sci. there is already some stuff there in beans/tools."
- Platform: the TeX/PDF render group (16 files, folio-assistant-jh2j = TOOL 7/13 under d308) still lives in cat-harness; its declared target is folio-assistant-sci.
- qou: main.tex (styling; notation macros stay qou-side, verbatim), qou-all-tables.tex, standalone-index-of-definitions.tex, .github/docker plus paper-builder-image.yml, build.yml (calls the platform publish.yml), split-pdf-by-chapter.py, make-all-tables, check-reference-pdfs, fix-python-pdf-deps.sh, and the build-pdf command and skills.
- Inventory and plan: docs/audits/2026-10-04-workplan-and-migration/PDF_{inventory.tsv,report.md} (in progress).
- Claimed by session_01NdDGeP1SyShmoUssLuRZ91. Duplicate qou-eidn scrapped in its favour.


## 2026-10-04: inventory and plan landed
docs/audits/2026-10-04-workplan-and-migration/PDF_{inventory.tsv,report.md}. Headline: no source preamble exists anywhere. The platform deleted cat-harness/latex/preamble.tex (34a70659c7, bean 0uu2) and the only live copy is lines 1-828 of qou main.tex, a generated file, so the qou PDF cannot be regenerated today. Moving the renderer first would create 4 core→sci import edges. Plan: platform P1 (recover the preamble into sci) … P5 (repair publish.yml); qou Q1 (verbatim notation fragment) … Q4 (retire legacy outputs). Owner decisions D1-D7; D1 (does sci own a print template, against the Task_Render text 'preamble belongs to the folio') gates P1.


## Owner decision D1, 2026-10-04: YES, split
folio-assistant-sci owns a generic paper print template: class and packages, geometry, titlesec formats, theorem styles, LeanBlueprint macros, Lean status marks and margin annotations, unicode safety maps, \defterm/\refterm, \proofstatuslegend. qou keeps a verbatim notation fragment: \bigbowtie, \varTheta, \pp, \yng, \unicode, and the 8 manifest macros. The sci Task_Render sentence "preamble belongs to the folio" is amended accordingly in P1. Parity: the sci template plus the qou fragment reproduce main.tex lines 1-828 as a line set. Next: P1 (platform), then Q1 (qou). D2-D7 still open.


## D2 measured 2026-10-04: which unicode maps are notation
qou main.tex has 133 \newunicodechar plus 163 \DeclareUnicodeCharacter maps (the 163 are accent maps U+00C0-017F, all typography). Classifying the 133 by what they emit: 92 symbol/operator, 31 Greek, 5 blackboard (ℝℂℕℚℤ), 1 calligraphic (𝓑 → \mathcal{B}, the Borromean braid word 𝓑₃), 1 fraktur (𝔙 → \mathfrak{V}). Only the last two encode a font choice. Default unless the owner overrides: 𝓑 and 𝔙 go verbatim into the qou notation fragment; everything else goes to the sci template.


## Q1 done 2026-10-04 (session_01NdDGeP1SyShmoUssLuRZ91)
folio/quantum-observable-universe/latex/notation-preamble.tex: the 32 notation lines, verbatim (each a line of main.tex's preamble, checked by line multiset), under an 8-line comment header. paper-feature-build reads it by default. Platform side: folio-assistant#2118 carries P1 (sci template), the fixed feature-build Tool and the skill loop. On qou the render completes, and the regenerated preamble equals qou's committed main.tex preamble as a line multiset. run-validate is unchanged (5 issues). Remaining: P2 and P5 (wiring), Q2 (build.yml), Q3 (skill forks), Q4 (legacy outputs; owner D4).

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-07 — re-measured (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
Only P1 and Q1 done. Open: P2 (RENDER_TARGETS.paper, registerLatexRenderTools outside sci), P5 (no PDF workflow at platform 3c4d9a7 or in sci), Q2 (waits on P5), Q3 (qou skill forks still present; sci has its own copies), Q4 (legacy outputs; owner D4 unanswered). Smallest next step: Q3 dedupe. Details: /mnt/project-files/cat-harness-migration-2026-12-07/stories-remeasure.md (project files).

## 2026-12-07 — Q3 PRs open (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, owner card 2026-12-07 "Yes, all of them")
litlfred/folio-assistant-sci#293 takes the generic hunks of qou's build-pdf and latex-build-cache forks; qou#13049 turns the six forks into short qou overlays (originals in fsh-guts/deprecated/skill-forks-feso-q3/) and regenerates .claude/commands/build-pdf.md. Merge sci first and re-pin. Open: P2, P5, Q2, Q4.

## 2026-12-14
- folio-assistant-sci#293 merged. Q3 closes when qou re-pins sci past 93bfcc8 and #13049 merges.

## 2026-12-14 Q3 done
- Q3 (qou PDF/rendering skill forks become overlays) is done: sci#293 and #301 merged, re-pin #14288 merged, qou#13049 merged. P2, P5, Q2 and Q4 remain.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 — left with the cross-repository items
P2 and P5 change folio-assistant-sci and the platform; Q2 waits on P5; Q4 needs the owner (D4). Nothing here can be done from qou alone.

P2, first piece (R5-N4): registerLatexRenderTools moves from folio-assistant-core to folio-assistant-sci adapters/paper/tools/render.ts, byte-identical. folio-assistant-sci #352 (issue #351) open; the core PR that drops the old copy is written and follows it. Owner merge card open. Left in P2: RENDER_TARGETS.paper, the TeX tool entries in audit.ts/qa.ts, build.ts reached by path, a tools/ declaration in sci.

P2 first piece done: folio-assistant-sci #352 and folio-assistant-core #1007 merged (owner card 2026-12-23 13:52Z "Merge both in order").

P2, audit and QA tools: folio-assistant-core #1009, folio-assistant-sci #354, folio-assistant-core #1011 merged (owner card 2026-12-23 14:22Z "Merge all three in order"): the 12 paper-only tools live in folio-assistant-sci, and addPipelineDir lets them find the 10 scripts that had moved there. Follow-up open: cat-harness-tools #2732, folio-assistant-core #1013, folio-assistant-sci #356 (merge in that order; owner card open). Left in P2: RENDER_TARGETS.paper, content_build in core validate.ts, build.ts reached by path, a tools/ declaration in sci; then P5, Q2, Q4 (owner D4).

Next P2 piece ready locally (patches lane-R5-N4-pending/{sci,core}-build-tool.patch; push after core #1013 and sci #356 merge; needs an owner card to merge). content_build moves from core to the sci paper adapter; it pointed at folio/pipeline/build.ts, which no longer exists, so it failed on every paper. Also: resolveLeanFile re-read the whole Lean tree for each block; now it indexes the tree once. Main paper LaTeX generation 3 min 4 s to 58 s; same file found for all 2,059 distinct Lean names qou refers to.

Merged on the owner tap of 15:56Z: tools #2732 (de94e8dc), core #1013 (b5ac7202), sci #356 (3edc5d1b). Next piece open: sci #360 then core #1017 (content_build, one-pass Lean lookup, general skills for qou-ah50). Main paper LaTeX: 58 s complete; the old lookup had taken 3 min 4 s when it stopped before the last chapters.

2026-12-23 16:03Z: sci #360 (87a0d322) and core #1017 (25929ec5) merged.

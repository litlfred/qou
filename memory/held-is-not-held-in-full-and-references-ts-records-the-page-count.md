---
$schema: folio-memory/v1
id: held-is-not-held-in-full-and-references-ts-records-the-page-count
label: trap
summary: "\"held\" is not \"held in full\", and `references.ts` records the page count"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
2026-09-04. `[thurston1978]` is registered with `library: { docId: "thurston",
pages: 33, sections: 22 }`. **That is Chapters 1-2 of a ~370-page book.** Measured
inside the held copy: `gluing equation` **0**, `hyperbolization` **0**,
`figure-eight` **0**. Against **113 citers**, several with explicit Ch. 4 locators
(`shared-denominator-cusp-holonomy.lean:91` "§4.5 (gluing equations)";
`ManifoldVolumeBridge.lean:112` "Ch. 4"). The attribution is right; the holding is
partial, so **path 5 for the cited topic never lands in the cited directory** —
the exact failure path 5 exists to prevent, wearing a green light.

**Check `library.pages` against the locator before treating a hit as coverage**,
and grep the held copy for the cited phrase rather than for the author.

Three cheap discriminators (held-vs-registered; held-but-UNregistered;
a `-- Ref:` key resolving to nothing) — `library-and-staleness-traps.md`.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/MEMORY.md` (owner card "Traps and stable facts only")._

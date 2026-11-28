import { prose } from "../../schema/builders";

/**
 * Coverage of the Lean formalisation. Moved out of the author's note
 * (introduction/authors-note.md) on owner instruction 2026-11-20 (W14b,
 * qou-d4kh): the front matter keeps a plain pointer, this appendix keeps
 * the figures. The counts were re-measured on 2026-11-21 (see the
 * authorNote below); they move with the corpus.
 */
export default prose({
  label: "prose:formalisation-coverage",
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Updated for `qou-lanx` (Annex E Stage 4): exact four-tier Lake DAG (`5,416` modules: `295` `MathlibExt` + `1,465` Tier-B across 6 Reservoir libraries + `2,349` `QOU` algebraic/ordered-ring + `402` `QOU/Transcendental/` with boundary ratchet <= 377 + `905` `QOUBlocks` siblings + `47` `ugb` + `4` `fred2005`) and refreshed live coverage counts (`769/775` = `99.2%`, `104` primary conjectures, `74` = `71.2%` class-axiomatised).",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "Counts re-measured 2026-11-21 with `bun scripts/refresh-authors-note.ts` (PR #8888): 706/720 provable blocks sorry-free (98.1 %), 97 primary conjectures, 72 (74.2 %) class-axiomatised. They move with the corpus; re-run that script before quoting them.",
    },
  ],
});

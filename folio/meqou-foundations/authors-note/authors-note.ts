import { chapter, section } from "../../schema/builders";

/**
 * Author's Note — front-matter chapter between the Introduction and Part I.
 *
 * Sets the terms on which the monograph is published: work in progress,
 * open to contributions, verified end-to-end in Lean 4, authored in
 * folio-assistant-sci from a single source of truth, and backed by an
 * algebraic-geometry / Hecke-algebra compute stack.
 *
 * Voice-fenced in `folio/pipeline/voice-leak-audit.ts`: the prohibition on
 * implementation commentary applies to the mathematical body, not to the
 * chapter whose job is to state how the monograph was built and verified.
 */
export default chapter({
  title: "Author's Note",
  label: "chap:authors-note",
  sections: [
    section({
      title: "Status, machine verification, compute stack, and contributions",
      label: "sec:authors-note-status",
      renamedFrom: [
        "sec:authors-note-verification",
        "sec:authors-note-authoring",
        "sec:authors-note-compute",
        "sec:authors-note-contributions",
      ],
      blocks: [
        "authors-note-status",
        "authors-note-verification",
        "authors-note-authoring",
        "authors-note-compute",
        "authors-note-contributions",
      ],
    }),
    section({
      title: "Open source, open access, and closed-access references",
      label: "sec:authors-note-open-access",
      blocks: [
        "authors-note-open-access",
      ],
    }),
  ],
});

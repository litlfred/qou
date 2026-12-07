import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration ConfinementLevel.nonempty proves that a least valid level exists for an abstract validity predicate that is assumed to hold at some level; that the filtration $J^\\ell(q)$ eventually contains $T_w$ (so that some level is valid) is not formalised." },
  ],
  title: "Existence of the confinement level, given that the filtration reaches $T_w$",
  lean: { ref: "qou:QOU.BraidKnot.ConfinementLevel.nonempty",
    validation: "not_checked",
  },
  uses: ["def:hecke-normal-form"],
  tags: ["existence", "confinement", "filtration"],
});

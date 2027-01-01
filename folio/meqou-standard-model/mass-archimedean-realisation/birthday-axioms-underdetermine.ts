import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:birthday-axioms-underdetermine",
  title:
    "The six birthday-field axioms do not characterise Conway's birthday: a " +
    "two-valued function satisfies all six",
  tags: [
    "surreal",
    "hyperreal",
    "axiomatisation",
    "defect-report",
    "limit-transfer",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.BirthdayAxiomsUnderdetermine.birthday_axioms_underdetermine",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:birthday-field-axioms-underdetermination", "meqou-geometry-and-mass:prop:ideal-tetrahedron-relabelling-invariance", "meqou-annexes:thm:conway-gonshor-sign-expansion"],
  proofs: ["prf:birthday-axioms-underdetermine"],
  cites: ["conway1976", "robinson1966"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The corpus's `SurrealField` class asks for more than an ordered field.\n\nThe practical consequence is recorded in the formalisation: the resulting `SurrealField` structure on $\\mathbb{R}^*$ is a plain definition and deliberately **never** a global instance. Registering it globally would silently apply every `SurrealField`-generic theorem to the hyperreals under a birthday that is not Conway's — turning a documented defect into a silent one." },
    { kind: "note", date: "2026-12-26", body: "Restated (fix7 h2, owner card \"Fix all 7 (standing rule)\"): the claim is now about the six `BirthdayField` axioms (QOU/Observations/Basic.lean `class BirthdayField`); `SurrealField` extends it with `birthday_natCast` and `simplicity`, and beta fails `birthday_natCast` (beta 2 = 1). The earlier note above predates that split. The superseded wording, including the carrier-repair sentence (the repair is done: `SurrealBase`), is in fsh-guts at retired-blocks/mass-archimedean-realisation/2026-12-26-fix7-h2/birthday-axioms-underdetermine.md." },
  ],
});

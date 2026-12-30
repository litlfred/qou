import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descended-counted-once",
  title: "The descended mass contribution is counted once, at level 0",
  lean: { ref: "qou:QOU.Descent.Telescope.trace_telescope", validation: "validated" },
  tags: ["descent", "jet-tower", "level-counting"],
  uses: ["meqou-foundations:def:descent-involution", "meqou-foundations:lem:descent", "meqou-geometry-and-mass:def:mass-identity"],
  authorNotes: [
    { kind: "note", date: "2026-12-05", body: "qou-m2tr: the descent hypothesis holds for the braid integrand without commutativity, by naturality of the braiding (Lean QOU.Descent.Naturality.descends_of_intertwines, descends_mul). lean-direct exit 0, no sorry." },
    { kind: "status", date: "2026-12-04", body: "PROVED over any commutative ring. Carl's card answer \"Telescoping + named conj\" (2026-12-04 23:31Z, thread \"Derive premise P and the Verma radial form\"): the counted-once reading of conj:descended-level-zero becomes this proposition, and the literal display stays as that conjecture, restated as tracelessness of the transients. Lean QOU/LiftingDescent/DescendedLevelZeroTelescope.lean (descended_trace, trace_telescope, literal_iff_transients_traceless, trace_ascent_end), lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Conditional on lem:descent step 2 (connection restriction), proved for commutative A only. Audit docs/audits/2026-12-04-mtower-m2-premise-p-descent.md." },
  ],
  cites: ["leitner2026"],
});

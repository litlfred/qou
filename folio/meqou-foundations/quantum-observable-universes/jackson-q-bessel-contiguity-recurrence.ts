import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jackson-q-bessel-contiguity-recurrence",
  title:
    "First-order contiguity recurrence for the Jackson first- and second-kind $q$-Bessel coefficients (fibre-level)",
  lean: {
    ref: "qou:QBesselContiguityRecurrence.jackson_every_item",
    validation: "validated",
  },
  uses: [],
  proofs: ["prf:jackson-q-bessel-contiguity"],
  cites: ["jackson1905"],
  tags: ["q-bessel", "su-q-1-1", "contiguity-recurrence", "fibre-level"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QBesselContiguityRecurrence.jackson_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21247." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qbessel_first_kind_coeff_closed_form proves the first-kind uniqueness clause; the forward recurrences and the second-kind clause are proved separately as jacksonFirstCoeff_recurrence, jacksonSecondCoeff_recurrence and qbessel_second_kind_coeff_closed_form in the same file." },
    {
      kind: "note",
      date: "2026-06-30",
      body:
        "Statement extracted from rem:brings-q-hyperbolic-geometry per the q-Bessel deep-restructure plan (docs/workplans/2026-06-30-qbessel-deep-restructure-plan.md, bean c370). Conservative scope (first + second kind contiguity, fibre-level). Statement scope / SU_q(1,1)-weight phrasing flagged for the Q_beta/Habiro keystone (bean kehn) to confirm; lean ref resolves to the sorry-free QBesselContiguityRecurrence.lean.",
    },
  ],
});

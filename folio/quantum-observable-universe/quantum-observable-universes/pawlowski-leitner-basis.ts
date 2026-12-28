import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PawLeiBasis.ballot_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    { kind: "caveat", body: "The proved statement is the two-row tableau count (`pawLei_dim`, a statement about natural numbers). The identification of that count with $\\dim\\mathrm{Hom}_{\\mathrm{SU}(2)}(V_j, V_{1/2}^{\\otimes n})$ and the PawLei basis itself sit in the Remark, resting on the Clebsch--Gordan rule cited from kassel1995." },
  ],
  label: "prop:pawlowski-leitner-basis",
  title: "Pawlowski--Leitner tableau count",
  proofs: ["prf:pawlowski-leitner-basis"],
  lean: { ref: "qou:QOU.PawLeiBasis.ballot_every_item",
    validation: "not_checked",
  },
  uses: [
    "rem:spin-half-representation",
    "unital-groebner-bases:cor:pbw",
  ],
  examples: ["rem:adjoint-trace"],
  tags: ["basis", "intertwiner", "representation", "pawlei"],
  cites: [
    "leitnerpawloski2004",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/pawlowski-leitner-basis-0.svg", blockIndex: 0, hash: "c00108891ca8" },
  ],

});

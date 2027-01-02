import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:gs-normal-form-crystal-readings",
  label: "rem:ontological-agnosticism",
  title:
    "Crystal-limit observables transport flatly to the generic fibre",
  uses: [
    "meqou-geometry-and-mass:prop:gb-spectral-sequence",
    "meqou-geometry-and-mass:def:cemetery-group",
    "meqou-foundations:def:exceptional-divisor",
  ],
  cites: [
    "kashiwara1991",
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "crystal-limit",
    "klr",
    "generic-fibre",
    "transport",
    "computational-shortcut",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Interpreted conj:crystal-graph-realization, now replaced by prop:crystal-reduction-readings (owner card 2026-12-24, \"Prove both readings\"). The claim that the reduction engine runs on the crystal graph rested on the strict reading, which is refuted; the opening sentence and the consequence paragraph are reworded accordingly." },
  ],
});

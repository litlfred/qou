import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:skein-polynomial-sign",
  label: "rem:skein-finiteness-bound-interpretation",
  title: "Positivity does not bound the nuclear chart; embeddability bounds the torus knots",
  uses: [
    "meqou-standard-model:prop:skein-polynomial-sign",
    "meqou-standard-model:prop:beta-stability",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Owner rulings 2026-11-21 (electron sigma_0 sigma_1 sigma_0, Hopf closure) and 2026-11-20 (up quark an unknot strand): the six embeddable torus knots are no longer said to be exactly the quarks, leptons and force carriers." },
  ],
});

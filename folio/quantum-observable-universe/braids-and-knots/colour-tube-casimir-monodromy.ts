import { definition } from "../../schema/builders";

export default definition({
  label: "def:colour-tube-casimir-monodromy",
  defines: ["colour-tube-casimir-monodromy"],
  title: "Branch-point monodromy of the colour tube",
  uses: ["def:color-tube-fibers", "rem:color-tube-cubic"],
  cites: ["toledano-laredo2000"],
  tags: ["colour", "color-tube", "monodromy", "casimir-connection", "quantum-weyl-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Added at the owner's choice of option A, \"Casimir connection definition\", on the card \"Which definition should the colour-tube monodromy conjecture use?\" (tap 17:28:49Z 2026-12-15, thread \"Define and report the T3 braid conjectures\", issue #14939). It supplies the object that conj:colour-tube-monodromy-braided needed." },
  ],
});

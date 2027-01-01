import { definition } from "../../schema/builders";

/** Until 2026-12-27 this block was `def:gluon` (owner ruling 2026-12-01). The owner card tap of
 *  2026-12-27 14:00Z gave the name to the octet of a strand and an antistrand. */
export default definition({
  label: "def:four-strand-octet-operators",
  title: "Four-strand octet operators",
  tags: ["jucys-murphy", "hecke-algebra", "seminormal", "octet"],
  defines: ["four-strand-octet-operators"],
  lean: { ref: "qou:QOU.StandardModel.Particles.IsGluon", validation: "not_checked" },
  uses: ["def:gluon"],
});

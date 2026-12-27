import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-content-sum-shifted-rows",
  title: "The sum of the $q$-contents of a shape is, up to a factor and a constant, a symmetric function of its shifted rows",
  lean: { ref: "qou:QOU.Nuclear.QContentPowerSum.jmContent_powerSum" },
  proofs: ["prf:q-content-sum-shifted-rows"],
  uses: ["prop:uqsu4-casimir-from-full-twist"],
  tags: ["jucys-murphy", "content-sum", "casimir", "q-integer"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `QContentPowerSum.jmContent_powerSum`, with `row_identity` for one row; `jmContent_diff_powerSum` compares two shapes. The content sum is defined in `UqSU4CasimirOfYoungShape.jmContent`." },
  ],
});

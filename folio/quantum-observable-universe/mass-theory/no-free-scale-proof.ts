import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-free-scale",
  title: "Proof of no free scale",
  uses: ["prop:no-free-scale"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"All four items are checked in Lean, item 1 by integer arithmetic and items 2 to 4 by ring identities with no division over a commutative ring, with the no-zero-divisor hypothesis carried explicitly for the sign in item 3; the Reading paragraph is not part of the claim ([`no_free_scale_statement`](#prop:no-free-scale)). $\\square$\"" },
  ],
});

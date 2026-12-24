import { proof } from "../../schema/builders";

export default proof({
  label: "prf:even-twist-action-convexity",
  title: "Proof that the even-twist trace is convex",
  uses: ["prop:even-twist-action-convexity"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: ew_triple_unique_maximiser." },
  ],
});

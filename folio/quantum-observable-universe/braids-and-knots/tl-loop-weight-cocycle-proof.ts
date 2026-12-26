import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tl-loop-weight-cocycle",
  of: "prop:tl-loop-weight-cocycle",
  title: "Proof that the loop-weight cochain is a cocycle",
  uses: ["prop:tl-loop-weight-cocycle"],
  cites: ["lopatkin2026"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopWeightCocycle.phi_cocycle" },
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Item 1 Lean, sorry-free: phi_cocycle (dual numbers, loop weight delta + epsilon, epsilon-part of associativity). Item 2 cited, not formalised." },
  ],
});

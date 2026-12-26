import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sign-trivial-functional-exponent-sum",
  title: "The trivial-minus-sign functional on the three-strand Hecke algebra depends on a braid word only through its exponent sum",
  lean: { ref: "qou:QOU.AlphaEM.TauExp.tau_eq" },
  uses: ["def:mass-identity"],
  tags: ["hecke-algebra", "writhe", "characters", "leptons"],
  proofs: ["prf:sign-trivial-functional-exponent-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers TauExponentSum (namespace QOU.AlphaEM.TauExp). Any commutative ring with q a unit. Sorry-free, no measured value." },
  ],
});

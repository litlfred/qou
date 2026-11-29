import { definition } from "../../schema/builders";

export default definition({
  label: "def:multiplicative-basis",
  title: "Definition 5.1.2 ($p$-factorial; multiplicative basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.pFactorial", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `pFactorial p a` is $\\prod_r a_r!$ over the base-$p$ digits of $a$ (`Nat.digits p a`); the ordered product of 5.1.2.2 is not formalised." },
  ],
  tags: ["p-factorial", "multiplicative-basis"],
  uses: ["rem:multiplicative-basis-setup"],
  cites: ["leitner2005"],
});

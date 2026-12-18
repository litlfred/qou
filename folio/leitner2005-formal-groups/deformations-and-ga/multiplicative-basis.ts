import { definition } from "../../schema/builders";

export default definition({
  label: "def:multiplicative-basis",
  title: "Definition 5.1.2 ($p$-factorial; multiplicative basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.pFactorial", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `pFactorial p a` is $\\prod_r a_r!$ over the base-$p$ digits of $a$ (`Nat.digits p a`); the ordered product of 5.1.2.2 is not formalised." },
    { kind: "note", date: "2026-12-04", body: "*Supersedes the last clause of the previous note.* The ordered product of 5.1.2.2 is now formalised as `Leitner2005.Thesis.DistMultBasis.mulBasis` (factors $\\delta_{x_i^{p^r}}$ in the order of a coordinate list, $i$ outer and $r$ increasing), with leading term $I!_p\\,\\delta_{x^I}$ (`mulBasis_hasLead`, no `sorry`); that it is a basis is [Proposition 5.1.3](#prop:change-of-basis)." },
  ],
  tags: ["p-factorial", "multiplicative-basis"],
  uses: ["rem:multiplicative-basis-setup"],
  cites: ["leitner2005"],
});

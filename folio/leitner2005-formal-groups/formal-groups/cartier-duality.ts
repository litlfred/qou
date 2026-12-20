import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cartier-duality",
  title: "Proposition 4.2.7 (Cartier duality)",
  lean: { ref: "leitner2005:FormalGroup.CartierDuality.cartierDualityEquivalence", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-16", body: "Lean (`qou-7645`): `FormalGroup.CartierDuality.cartierDualityEquivalence` (`Leitner2005/RingTheory/FormalGroup/CartierDuality.lean`, aliased as `Leitner2005.Thesis.prop_4_2_7_cartier_duality`) proves the full categorical equivalence `DVPSHopfCat k ≌ (InfinitesimalCoGroupCat k)ᵒᵖ` over any commutative ring $k$ (adopting settled Erratum E4.12), together with `dvpsCoprod_cocomm` and `isCoComm_iff_isCommMul`. Sorry-free; `#print axioms` shows no `sorryAx`." },
  ],
  tags: ["cartier-duality", "divided-powers"],
  uses: ["def:dvps", "def:co-group-object"],
  provedIn: { cite: "dieudonne1973", locator: "Ch. I, §2, no. 13 (I.2.13)" },
  cites: ["leitner2005", "dieudonne1973"],
});

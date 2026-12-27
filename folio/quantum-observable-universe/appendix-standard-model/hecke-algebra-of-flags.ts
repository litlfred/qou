import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-algebra-of-flags",
  title: "The Hecke algebra is the algebra of operators on complete flags",
  lean: { ref: "qou:QOU.FlagHecke.mem_range_iff_equivariant" },
  proofs: ["prf:hecke-algebra-of-flags"],
  uses: [],
  cites: ["iwahori1964"],
  tags: ["hecke-algebra", "bruhat-decomposition", "flags", "modular-lattice"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-iwfl`. Lean, sorry-free, no axiom beyond Lean's standard three. The position is `MaximalChains.Chain.pos` (`pos_le_iff`, `pos_eq_one_iff`) in `MathlibExt/MaximalChains/RelativePosition.lean`, the change at one place is `exists_pos_gate` in `MathlibExt/MaximalChains/Exchange.lean`. Item 1 is `posOp_mul_flagOp` (`HeckeTemperleyLieb/FlagOperators.lean`), item 2 is `heckeFamily`, `heckeHom_Tw`, `heckeHom_injective_of_pos`, `mem_range_heckeHom`, item 3 is `card_pos`, `card_chain` and `exists_pos_eq` (`HeckeTemperleyLieb/FlagHeckeIso.lean`), item 4 is `hasOrder_of_equiv`, `exists_pos`, `pos_eq_iff`, with `card_end_self` for vector spaces, and item 5 is `heckeHom_injective_flags`, `mem_range_iff_equivariant`, `card_flags`, `card_flags_mul_card_stabilizer` (`HeckeTemperleyLieb/FlagsOfSpace.lean`).",
    },
  ],
});

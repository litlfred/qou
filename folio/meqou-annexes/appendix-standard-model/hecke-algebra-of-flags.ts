import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-algebra-of-flags",
  title: "The Hecke algebra is the algebra of operators on complete flags",
  lean: { ref: "qou:QOU.FlagHecke.hecke_algebra_of_flags" },
  proofs: ["prf:hecke-algebra-of-flags"],
  uses: ["meqou-foundations:prop:hecke-algebra-of-complete-flags"],
  cites: ["iwahori1964"],
  tags: ["hecke-algebra", "bruhat-decomposition", "flags", "modular-lattice"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-pgbd: lean.ref is now `hecke_algebra_of_flags` (`lean/HeckeTemperleyLieb/FlagStatements.lean`), which states all seven items; before, it named one clause of item 5." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Items 6 and 7 (bean `qou-flgf`) replace the scope sentence that the translation into functions on GL(V) is not formalised. Lean, sorry-free, in `HeckeTemperleyLieb/FlagGroupFunctions.lean`: item 6 is `mem_doubleCoset_iff` and `exists_pos_smul`; item 7 is `iwahori_group_functions`, from `groupFn_biInvariant`, `exists_unique_op`, `groupFn_mul` and `conv_section`, which hold for every group acting transitively on a finite set; `exists_section` gives the representatives.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-iwfl`. Lean, sorry-free, no axiom beyond Lean's standard three. The position is `MaximalChains.Chain.pos` (`pos_le_iff`, `pos_eq_one_iff`) in `MathlibExt/MaximalChains/RelativePosition.lean`, the change at one place is `exists_pos_gate` in `MathlibExt/MaximalChains/Exchange.lean`. Item 1 is `posOp_mul_flagOp` (`HeckeTemperleyLieb/FlagOperators.lean`), item 2 is `heckeFamily`, `heckeHom_Tw`, `heckeHom_injective_of_pos`, `mem_range_heckeHom`, item 3 is `card_pos`, `card_chain` and `exists_pos_eq` (`HeckeTemperleyLieb/FlagHeckeIso.lean`), item 4 is `hasOrder_of_equiv`, `exists_pos`, `pos_eq_iff`, with `card_end_self` for vector spaces, and item 5 is `heckeHom_injective_flags`, `mem_range_iff_equivariant`, `card_flags`, `card_flags_mul_card_stabilizer` (`HeckeTemperleyLieb/FlagsOfSpace.lean`).",
    },
  ],
});

import { proposition } from "../../schema/builders";

/**
 * On the tensor square of the rank-two U_q(sl2)-module the braiding is forced to be Jimbo's and
 * the complement of the invariant line is sl2 with the quantum adjoint action.
 */
export default proposition({
  label: "prop:rank-two-fibre-jimbo-braiding",
  title: "The tensor square of the rank-two fibre: Jimbo's braiding and the quantum adjoint",
  uses: ["prop:spin-labels"],
  lean: { ref: "qou:MathlibExt.UqRankTwoFibre.rank_two_fibre", validation: "leanok" },
  cites: ["kassel1995"],
  tags: ["quantum-group", "su2", "braiding", "temperley-lieb", "adjoint-representation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "New block. It proves the statement that prop:suq2-kirchhoff-gyrator-right-hand-rule took from \\cite{kassel1995} as a cited input. Lean `MathlibExt/UqRankTwoFibre.lean`, over any commutative ring: `relations`, `cap_cup`, `opE_cup`, `cap_opE` (item 1), `eq_add_smul`, `eq_braid` (item 2), `isCompl_iff` (item 3), `kerEquiv`, `toArray_E`, `toArray_F`, `toArray_K`, `sl2Coords` (item 4), collected in `rank_two_fibre`. Bean qou-rk2f.",
    },
  ],
});

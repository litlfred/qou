import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bloch-class-of-twist-knots",
  title: "Bloch classes from the state sum of a twist knot",
  lean: { ref: "qou:QOU.Archimedean.TwistKnotNahm.twistClass_mem_blochGroup_isAlgClosed" },
  proofs: ["prf:bloch-class-of-twist-knots"],
  uses: ["thm:coloured-jones-twist-knots", "meqou-foundations:prop:pre-archimedean-five-two-bloch-class", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["masbaum2003"],
  tags: ["twist-knot", "bloch-group", "state-sum", "nahm-sum"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 4). Lean: delta_twistClass and deltaP_twistClass are (a), two_smul_twistClass_mem_blochGroup, twistClass_mem_blochGroup_of_sq and twistClass_mem_blochGroup_isAlgClosed are (b), fiveTwo_saddle_of_cubic and fiveTwo_mem_blochGroup are (c); masbaumTerm_shift_n and masbaumTerm_shift_k are the two quotients before the limit. The relation of the double sum to the coloured Jones polynomial is cited; it was also compared with the formula of the page on twist knots in small cases. The limit q to 1 is read off and is not a statement in Lean. The numbers for the volumes come from a short numerical calculation and are not proved." },
  ],
});

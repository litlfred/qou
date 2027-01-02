import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-quantum-gives-five-tiles",
  title: "One kind of exchanged quantum gives a phase times five tiles",
  lean: { ref: "qou:MathlibExt.TileIntegral.split_of_one_quantum", validation: "leanok" },
  proofs: ["prf:one-quantum-gives-five-tiles"],
  uses: ["thm:crossing-is-a-phase-times-five-tiles"],
  cites: ["kassel1995", "kirillov-reshetikhin1990", "levendorskii-soibelman1990"],
  tags: ["braiding", "quantum-dilogarithm", "r-matrix", "hexagon"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `split_of_one_quantum` in `MathlibExt/TileIntegral/Exchange.lean`, from `coeff_mul_of_hexagon`, `Lowering.iterate` and `split_of_exchange`. The hexagon enters as the formula for the weights; it is not derived from a braiding. In the text after the statement: `exchange_of_two_eigenvalues` (the weight of one quantum), `phase_of_no_exchange`, `flip_not_split`, `composite_count`. By hand only: that the quantum plane with the operators of U_q(sl_2) satisfies the two properties. Cited, not formalised: the factorisation of the crossing for U_q(sl_k). The cited books and papers were not opened for this page." },
  ],
});

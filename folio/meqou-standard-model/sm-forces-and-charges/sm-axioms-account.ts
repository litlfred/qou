import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-axioms-account",
  title: "What follows, and what the axioms leave out",
  tags: ["assumptions", "scope", "axioms"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:strength-of-the-line", "meqou-foundations:def:bound-to-a-line", "meqou-foundations:def:fundamental-object", "meqou-foundations:def:hecke-strand", "meqou-foundations:def:coherent-strands", "meqou-foundations:prop:coherent-strands", "meqou-foundations:prop:fundamental-strand-degree", "meqou-foundations:cor:letters-of-degree-three", "meqou-foundations:prop:strand-dimension-duality", "meqou-foundations:thm:crossing-from-loop-value", "prop:sm-charge", "prop:sm-anomalies", "prop:sm-handedness", "prop:sm-three-generations-complete", "prop:sm-constituents-complete", "meqou-foundations:prop:independent-strands-meet", "meqou-foundations:prop:elementary-strand-force", "meqou-foundations:rem:elementary-strand-scope", "prop:three-generations-even-ladder", "meqou-foundations:def:quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Paragraph \"Why one q\" added with the new clause of S0 (owner tap \"Yes, one q in S0\", 20:56 UTC). Lean: BraidKnotOctonion.SharedQ.quark_one_phase_iff, quark_scale_irrelevant, mirror_excluded and one_phase_domain in BraidKnotOctonion/SharedQ.lean. Audit docs/audits/2027-01-01-one-q-for-v-and-w.md." },
    { kind: "status", date: "2026-12-30", body: "Lean backing for the degree-three rank and exterior-level counts (`1, 3, 3, 1` and `1, 2, 1`) and the three-generation consequences: `MathlibExt.Noether.NoetherAxioms.letters_of_degree_three`, `dualBasis_of_exactPairing`, `NoetherAxioms.exterior_ranks_of_degree_two`, and `NoetherAxioms.exterior_ranks_of_degree_three` in `MathlibExt/NoetherAxioms.lean`; `QOU.StandardModel.Axioms.two_eigenvalues_duality_and_scale` and `Axioms.three_generations_complete` in `QOU/StandardModel/StandardModelComplete.lean`. Bean qou-sm3f." },
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Accounts for every line of the retired table rem:sm-fc-assumptions. Epic qou-x2v3." },
  ],
});

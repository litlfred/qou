import { proposition } from "../../schema/builders";

/** The restricted partitions are the crystal base of the basic module inside the Fock space. */
export default proposition({
  label: "prop:basic-module-crystal-base",
  title: "The restricted partitions are the crystal base of the basic module",
  proofs: ["prf:basic-module-crystal-base"],
  lean: { ref: "qou:MisraMiwa.Rows.basic_module_crystal_base", validation: "leanok" },
  uses: ["prop:restricted-partitions-crystal"],
  cites: ["kashiwara1991", "ariki2007finite", "misra-miwa1990"],
  tags: ["crystal-graph", "partitions", "root-of-unity", "fock-space", "highest-weight"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/MathlibExt/MisraMiwa/BasicStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-23", body: "Issue #18549, bean qou-fock. Lean, MathlibExt/MisraMiwa: part 1 is Rows.fock_isCrystalBase and Rows.fock_fT; part 2 is Rows.basic_integrable, Rows.raise_lower_comm, Rows.basic_serre, Rows.basic_singular and Rows.basic_irreducible; part 3 is Rows.basic_isCrystalBase with Rows.con_iff and SignSystem.exists_lift_or. The general form, for every set with sign strings, is SignSystem.cyc_isCrystalBase. e = infinity is e = 0 in Lean." },
  ],
});

import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-strand-cluster-charges",
  title: "Six-strand cluster Cartan, quark charges, and the normal-ordered Coulomb count",
  lean: { ref: "qou:QOU.StandardModel.derived_quark_charges_unique" },
  uses: ["prop:charge-from-strand-labels"],
  cites: ["jimbo1986"],
  tags: ["appendix", "standard-model", "charge", "hecke-algebra", "coulomb"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers SixStrandClusterChargeGellMannNishijima, parts 1, 3 and 5 only. Commutative ring; the quark-charge part over a domain with 2 and 3 invertible. Isospin splitting and udd neutrality (or the anomaly condition) are hypotheses. The q-deformed nucleon charge comparison and the electrostatic sign statement for m_n - m_p in the same module are not described here. Sorry-free." },
  ],
});

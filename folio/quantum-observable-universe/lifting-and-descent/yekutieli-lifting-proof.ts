import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yekutieli-lifting",
  title: "Proof of categorical lifting condition in the brane tower",
  uses: ["prop:yekutieli-lifting", "prop:jet-prolongation", "def:yekutieli-lifting-condition", "def:quantum-characteristic-classes"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): *What Lean proves.* `QOU.YekutieliLifting.lift_iff` proves the group-level criterion for any tower of central group extensions, from `CentralExtension.obstructionClass_eq_one_iff`, without `sorry`; `perpetual_obstruction` and `no_lift_of_persistent` prove the induction with persistence as an explicit hypothesis. The gerbe form of Theorem 4.17, the gerbe hypothesis of the statement, and the vanishing of $H^2(M, \\mathcal{O}_M^{\\times})$ on a closed surface are not formalised." },
  ],
});

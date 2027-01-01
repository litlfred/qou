import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hadron-unique",
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: QOU.HadronUnique.hadron_unique_hecke in hadron-unique.lean. A hadron in the Hecke model carries its linking braid word; its Hecke class is the image under the quotient map B_{n+1} -> H_n(q)^x (heckeRep, relators checked), so braid-isotopic linkings give the same class (heckeClass_eq_of_braid_eq). For a Hecke normal form nf (any representative map with mk (nf x) = x), hadrons whose Hecke classes have equal normal form have equal Hecke classes, and equal values under every linear functional and every MarkovTraceFamily; hadron_unique_hecke bundles this with the isotopy step. Not concluded: equality of the hadrons as composites (constituents, base point, linking word). Not formalised: well-definedness of a specific normal form (the Gröbner-Shirshov completion of def:hecke-normal-form) and any converse to braid isotopy. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  title: "Uniqueness of hadrons up to Hecke class",
  lean: { ref: "qou:QOU.HadronUnique.hadron_unique_hecke",
    validation: "not_checked",
  },
  uses: [
    "prop:hadron-exists",
    "meqou-foundations:def:hecke-normal-form",
  ],
  proofs: ["prf:hadron-unique"],
  tags: ["uniqueness", "hadron", "isotopy"],
});

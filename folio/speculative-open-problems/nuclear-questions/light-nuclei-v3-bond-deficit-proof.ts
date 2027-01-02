import { proof } from "../../schema/builders";

export default proof({
  label: "prf:light-nuclei-v3-bond-deficit",
  renamedFrom: ["meqou-standard-model:prf:light-nuclei-v3-bond-deficit"],
  of: "prop:light-nuclei-v3-bond-deficit",
  title: "Proof of the closed-form two-core $V^3$ Markov bond deficit and $0.0021\\,E$ ceiling",
  uses: [
    "prop:light-nuclei-v3-bond-deficit",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-standard-model:prop:markov-stabilisation-needs-a-fresh-generator",
    "meqou-standard-model:prop:binding-functional-is-the-log",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.LightNucleiV3BondDeficitClosedForm.lightNuclei_v3_bond_deficit_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Proved item-by-item in QOU/Nuclear/LightNucleiV3BondDeficitClosedForm.lean (0 sorry, standard axioms [propext, Classical.choice, Quot.sound]): Item 1 via ME_eq_P, me_eq_trWord_sum, trV3Core_closed_form, trV3TwoBond_closed_form, trV3Core_sub_trV3TwoBond, and trV3_vanishes_on_hecke_quadratic; Item 2 via convD_hecke_quadratic_defect, v3BondDeficit_convD_commRing, v3_bond_deficit_closed_form_field, and v3_bond_deficit_h4_h6_jet; items 1-2 together via lightNuclei_v3_bond_deficit_package. The evaluation at the input q_0 has no Lean (owner card 2026-12-11).",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/light-nuclei-v3-bond-deficit-proof-0.svg", blockIndex: 0, hash: "61bf40abb4b5" },
  ],

});

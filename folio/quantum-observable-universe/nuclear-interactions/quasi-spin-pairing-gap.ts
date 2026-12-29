import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quasi-spin-pairing-gap",
  proofs: ["prf:quasi-spin-pairing-gap"],
  title: "The odd–even pairing gap on one shell is $G\\Omega/2$ at every filling",
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.quasi_spin_pairing_gap_package",
  },
  uses: ["lem:quasi-spin-seniority-energy"],
  cites: ["racah1943", "kerman1961", "bohr-mottelson-pines1958",
    "bohr-mottelson1969",
  ],
  tags: ["pairing", "seniority", "quasi-spin", "odd-even", "ring-first"],
});

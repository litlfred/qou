import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-plancherel-measure-conjugation-identities",
  renamedFrom: ["prop:q-plancherel-identities"],
  title: "Conjugation symmetry, fake-degree form, and unit total mass of the $q$-Plancherel measure",
  lean: {
    ref: "qou:QOU.QPlancherelSymmetry.qPlancherel_identities",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:q-plancherel-measure-conjugation-identities"],
  cites: ["feray-meliot2012"],
  tags: ["q-plancherel", "hook-length", "fake-degree", "partition"],
});

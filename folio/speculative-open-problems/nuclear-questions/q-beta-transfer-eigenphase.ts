import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-beta-transfer-eigenphase",
  renamedFrom: ["meqou-standard-model:conj:q-beta-transfer-eigenphase"],
  title:
    "The $\\beta$-decay transfer operator has eigenvalues $e^{\\pm i(z-1)h/2}$ on $V_{(2,1)}$",
  tracking: ["qou-pdix"],
  uses: [
    "prop:q-beta-cos-resummation",
    "prop:q-beta-eigenphase-hecke-obstruction",
    "meqou-standard-model:prop:beta-decay-transfer-matrix",
  ],
  tags: ["q-beta", "eigenphase", "transfer-matrix", "open"],
});

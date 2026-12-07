import { proof } from "../../schema/builders";

export default proof({
  label: "prf:deuteron-binding-dressing-proton-net",
  title: "Proof that the deuteron binding dressing is the proton net coefficient",
  uses: [
    "prop:deuteron-binding-dressing-proton-net",
    "conj:borromean-quark",
    "prop:neutron-qvalue-symbolic",
    "def:bar-involution",
  ],
});

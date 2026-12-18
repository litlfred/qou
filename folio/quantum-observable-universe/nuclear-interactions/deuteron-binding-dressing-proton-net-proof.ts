import { proof } from "../../schema/builders";

export default proof({
  label: "prf:deuteron-binding-dressing-proton-net",
  title: "Proof that the neutron–proton trace difference is the proton's trivial channel times $-h/q$",
  uses: [
    "prop:deuteron-binding-dressing-proton-net",
    "def:borromean-quark",
    "prop:neutron-qvalue-symbolic",
    "def:bar-involution",
  ],
});

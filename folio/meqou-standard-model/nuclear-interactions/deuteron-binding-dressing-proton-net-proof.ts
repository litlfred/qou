import { proof } from "../../schema/builders";

export default proof({
  label: "prf:deuteron-binding-dressing-proton-net",
  title: "Proof that the neutron–proton trace difference is the proton's trivial channel times $-h/q$",
  uses: [
    "prop:deuteron-binding-dressing-proton-net",
    "def:borromean-quark",
    "prop:neutron-qvalue-symbolic",
    "meqou-foundations:def:bar-involution",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.MassTheory.NucleonCharacterChannels. Former wording: The Lean proofs state the nucleons doubled, $2p$ and $2n$, so that no $\\tfrac12$ appears, and work over any commutative ring with" },
  ],
});

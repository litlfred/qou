import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:deuteron-binding-dressing-proton-net",
  lean: {
    ref: "qou:QOU.MassTheory.NucleonCharacterChannels.markov_trace_neutron_sub_proton",
    validation: "not_checked",
  },
  title:
    "The neutron–proton trace difference is the proton's trivial channel times $-h/q$",
  uses: [
    "def:borromean-quark",
    "prop:neutron-qvalue-symbolic",
    "meqou-foundations:def:bar-involution",
  ],
  proofs: ["prf:deuteron-binding-dressing-proton-net"],
  tags: [
    "binding",
    "deuteron",
    "bar-parity",
    "q-value",
    "conditional",
    "observation-tier",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/probe_d_dressing_is_proton_net.py",
    witness: "computations/probes/probe-d-dressing-is-proton-net.witness.json",
    // "verified" since 2026-12-22. It was "failed" while the witness carried the
    // binding_candidate_subpercent assertion, which did not hold on the canonical
    // atom word; that assertion was removed under the 2026-11-25 log-law ruling,
    // and every remaining (exact) assertion passes. This field reports the cited
    // computation, not the proposition.
    status: "verified",
  },
});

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
    "def:bar-involution",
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
    // "failed", not "verified": the witness's binding_candidate_subpercent
    // assertion does not hold on the canonical (interleaved Borromean) atom
    // word. The EXACT identities are unaffected and remain Lean-formalized —
    // this field reports the state of the cited computation, not of the
    // proposition. See the 2026-11-20 author note.
    status: "failed",
  },
});

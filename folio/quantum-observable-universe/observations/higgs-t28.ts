import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:higgs-t28",
  title:
    "The Higgs boson as $T(2,8)$: the link spanning three exceptional divisors",
  lean: {
    ref: "qou:QOU.HiggsT28.HiggsAsT28",
    validation: "not_checked",
  },
  uses: [
    "def:confined-particle",
    "prop:fermion-boson-knot-link",
    "conj:borromean-quark",
  ],
  tags: [
    "tier:E",
    "higgs",
    "boson",
    "torus-link",
    "exceptional-divisor",
    "mass-mechanism",
    "scalar",
    "genus-3",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Sharper wording (owner card answer relayed by the M_tower lead ~14:16Z 2026-12-01, verbatim \"Sharper wording (Rec.)\"): [2]_q/2 = cosh ln q is the normalised trace of the pivotal element K on V₁, a single forced state; the remaining choice is the scale 1/dim V₁ of the one trace on End(V₁⊗V₃⊗V₅⊗V₇) that the tree evaluates. Replaces the 2026-12-01 \"pivotal-to-classical ratio\" wording (#10668). Lean QOU/MassTheory/MTower/HalfRatioState.lean: `half_ratio_is_normalised_trace_of_K`, `tracial_normalised_eq_half_trace`, `half_ratio_cosh`, `ew_tree_trace_scale`; audit docs/audits/2026-12-01-mass-states-downstream.md §6. No value change; the number of choices is unchanged." },
    { kind: "status", date: "2026-12-01", body: "[2]_q/2 relabelled as the ratio qdim V₁ / dim V₁ of the pivotal and the classical state on the fundamental, forced by neither; it stays a named choice of the electroweak tree (conj:electroweak-higgs-torus-link-triplet, Scope). Owner card answer relayed by the M_tower lead (~13:58Z 2026-12-01), verbatim \"Relabel + research (Rec.)\"; audit docs/audits/2026-12-01-mass-states-downstream.md (mismatch 2); Lean QOU/MassTheory/MTower/MassStatesDownstream.lean `ew_half_is_state_ratio`, `ew_half_ne_markov`. No value change." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The identity is proved in [`QOU/StandardModel/ElectroweakBringSchwingerBridge.lean`](../lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean). The 1-loop factor comparison: see [`electroweak_bring_schwinger_bridge_probe.py`](../../../computations/probes/electroweak_bring_schwinger_bridge_probe.py)." },
  ],
});

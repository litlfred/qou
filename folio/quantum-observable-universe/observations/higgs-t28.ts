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
    "prop:torus-link-t2n-genus",
    "def:confined-particle",
    "prop:fermion-boson-knot-link",
    "conj:fermion-boson-weight",
    "def:borromean-quark",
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
    { kind: "status", date: "2026-12-19", body: "Owner card answer (Carl, 01:09:55Z 2026-12-19, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNsXFZMGQmAxzBHsMcZV6Q), verbatim \"Label D1 fitted, add D4 derived\": the Higgs dressing H/W = D¹ (H/Z = D⁻¹), D = [2]_q/2, stays and is labelled as matched to measured masses (fitted); beside it the derived H/W = D⁴, H/Z = D² from the one sewing rule D^{−χ} with T(2,8) of Seifert genus 3, and the parity lemma (two-component H gives an even exponent). No computed value changed. Lean: `sewing_exponent_ratios`, `two_component_chi_even` in this block's .lean. Evidence: /mnt/project-files/ew-vev-attack-2026-12-18/N12T/result.md." },
    { kind: "status", date: "2026-12-15", body: "The plain knot facts are proved in prop:torus-link-t2n-genus: T(2,8) is a two-component link with Conway polynomial z⁷ + 6z⁵ + 10z³ + 4z and Seifert genus 3 (χ = 2 − 8, μ = 2), and T(2,2k) has genus k − 1, the Genus column of the table. The Divisors-spanned column, the spin-0 reading and the mass formula stay conjectural; the block is not relabelled. Braid-pullback series, brief I (owner \"work newly tractable\", 2026-12-15)." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; INTENT-MISMATCH (stale assignment).** Lean: three `opaque` Props plus (8−2)/2 = 3. The genus table is correct (g(T(2,2k)) = k−1). The assignment needs reconciling with other rulings: the knot-notation convention table has Higgs = 4₁, and T(2,4) is the muon word under the lepton ladder (tap Nov 28), while this table makes T(2,4) the W. The \"opposite Reeb windings\" of the two components is an orientation choice, not derived. m_H uses a historical scale factor (fit). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "status", date: "2026-12-01", body: "Sharper wording (owner card answer relayed by the M_tower lead ~14:16Z 2026-12-01, verbatim \"Sharper wording (Rec.)\"): [2]_q/2 = cosh ln q is the normalised trace of the pivotal element K on V₁, a single forced state; the remaining choice is the scale 1/dim V₁ of the one trace on End(V₁⊗V₃⊗V₅⊗V₇) that the tree evaluates. Replaces the 2026-12-01 \"pivotal-to-classical ratio\" wording (#10668). Lean QOU/MassTheory/MTower/HalfRatioState.lean: `half_ratio_is_normalised_trace_of_K`, `tracial_normalised_eq_half_trace`, `half_ratio_cosh`, `ew_tree_trace_scale`; audit docs/audits/2026-12-01-mass-states-downstream.md §6. No value change; the number of choices is unchanged." },
    { kind: "status", date: "2026-12-01", body: "[2]_q/2 relabelled as the ratio qdim V₁ / dim V₁ of the pivotal and the classical state on the fundamental, forced by neither; it stays a named choice of the electroweak tree (ident:electroweak-higgs-torus-link-triplet, Scope). Owner card answer relayed by the M_tower lead (~13:58Z 2026-12-01), verbatim \"Relabel + research (Rec.)\"; audit docs/audits/2026-12-01-mass-states-downstream.md (mismatch 2); Lean QOU/MassTheory/MTower/MassStatesDownstream.lean `ew_half_is_state_ratio`, `ew_half_ne_markov`. No value change." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The identity is proved in [`QOU/StandardModel/ElectroweakBringSchwingerBridge.lean`](../lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean). The 1-loop factor comparison: see [`electroweak_bring_schwinger_bridge_probe.py`](../../../computations/probes/electroweak_bring_schwinger_bridge_probe.py)." },
  ],
});

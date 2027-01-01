import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:higgs-t28",
  title:
    "$T(2,8)$ as the mass word of the Higgs, the link spanning three exceptional divisors",
  lean: {
    ref: "qou:QOU.HiggsT28.HiggsAsT28",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:two-strand-torus-conway-genus",
    "meqou-standard-model:def:confined-particle",
    "meqou-standard-model:prop:fermion-boson-knot-link",
    "meqou-standard-model:rem:fermion-boson-weight",
    "meqou-standard-model:def:borromean-quark",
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
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 11:51:44Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg6jfNqDGRkf1jj94TCU5saA), verbatim option \"One strand, σ₀⁸ for the mass\" on \"Choose what carries the Higgs doublet\". It replaces the 2026-12-26 13:12:03Z reading that the word T(2,8) carries the doublet: the doublet is the strand V_L of the bidoublet, h is its part along the vacuum, and σ₀⁸ gives the mass. No number changed. Former title: \"The Higgs doublet on $T(2,8)$, the link spanning three exceptional divisors\". Former statement: *The torus link $T(2,8)$ carries the Higgs doublet, and the Higgs boson $h$ is its bar-even part $A_+$; $T(2,8)$ is the unique genus-$3$ link on the :refterm[Bring's surface]{#brings-surface} whose Seifert surface spans all three exceptional divisors simultaneously.*" },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Mass section restated on the owner tap of 2026-12-26 15:44:45Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM8T4YLkbnTe1rdsWFtKu5Da, option \"Doublet mass, assigned to h\"): the section computes the mass of the T(2,8) doublet word and m_h is read off it as a stated premise. No number moves. Former wording: heading \"Mass of the Higgs.\"; \"The self-crossing energy of $T(2,8)$ determines its mass ($\\sim 125$ GeV) via the Skein polynomial evaluated at $q = q_0$:\"; \"The Higgs mass stems from the genus-$3$ Seifert surface volume\".",
    },
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Wording follow-up in the body: the spin paragraph now says the doublet carried by T(2,8) is scalar and so is its A+ part h; the crossing paragraph names the Higgs doublet link; the uniqueness paragraph names T(2,8) the unique carrier candidate for the doublet. Former wording: \"**Scalar (spin $0$) character of $T(2,8)$.**\"; \"The torus link $T(2,8)$ is therefore a scalar (spin-$0$) boson. It is the only member\"; \"between the particle and the Higgs link:\"; \"Therefore, $T(2,8)$ is the unique Higgs candidate.\" The Mass of the Higgs paragraph is not reworded: it computes the boson mass from the whole word, which the taps do not settle (listed for a card). The 2026-12-26 13:12:03Z note's remark that the statement is not reworded is superseded by the 14:17:20Z note. Wording only: no number, statement, label or Lean changed." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: title \"The Higgs boson as $T(2,8)$: the link spanning three exceptional divisors\"; \"*The Higgs boson is the torus link $T(2,8)$ — the unique genus-$3$ link\"; \"| $T(2,8)$ | 3 | **all 3** ($D_r \\cup D_g \\cup D_b$) | **Higgs** |\"." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Resolves the reconciliation asked by the 2026-11-28 caveat (knot-notation table Higgs = 4_1): T(2,8) carries the doublet H, the boson h is its bar-even A+ part, and 4_1 is the mass mechanism; the knot-notation table now says so. This block's statement (\"The Higgs boson is the torus link T(2,8)\") is not reworded here; under the ruling it reads with h as the A+ part of the carrier." },
    { kind: "status", date: "2026-12-19", body: "Owner card answer (Carl, 01:09:55Z 2026-12-19, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNsXFZMGQmAxzBHsMcZV6Q), verbatim \"Label D1 fitted, add D4 derived\": the Higgs dressing H/W = D¹ (H/Z = D⁻¹), D = [2]_q/2, stays and is labelled as matched to measured masses (fitted); beside it the derived H/W = D⁴, H/Z = D² from the one sewing rule D^{−χ} with T(2,8) of Seifert genus 3, and the parity lemma (two-component H gives an even exponent). No computed value changed. Lean: `sewing_exponent_ratios`, `two_component_chi_even` in this block's .lean. Evidence: /mnt/project-files/ew-vev-attack-2026-12-18/N12T/result.md." },
    { kind: "status", date: "2026-12-18", body: "Recorded negative (owner card 2026-12-18 15:49:59Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMFkdFeDykJdmCo2PLX7YhGb, option \"Promote, record t28 negative\"). Under the sewing rule, one rule for all carriers (conj:wz-carrier-fibre-surface-mass: CarrierMassOnFibreSurface with the raw Euler weight D^{-χ(F_k)} = D^{2k-2}, StepFromHeckeTrace, MassLinear), H/W = (P₄/P₂)·D⁴ and H/Z = (P₄/P₃)·D². With QOU's M_W (proton-pinned q₀) this gives m_H = 106.12 GeV, −15 % from 125.20 GeV. So the anchor dressings D^{+1} (W) and D^{−1} (Z) in the mass paragraph of this block are inconsistent with CarrierMassOnFibreSurface: both cannot hold. Lean QOU/StandardModel/CarrierFibreSurfaceMassRatio.lean: `hw_mass_ratio`, `hz_mass_ratio`, `anchors_ne_fibre_rule` (CommRing, no sorry). The scorecard Higgs row rests on m_H = [3]_{q₀}v/6 (Plancherel) and uses neither, so it is unchanged; no other Higgs block is changed." },
    { kind: "status", date: "2026-12-15", body: "The plain knot facts are proved in prop:torus-link-t2n-genus: T(2,8) is a two-component link with Conway polynomial z⁷ + 6z⁵ + 10z³ + 4z and Seifert genus 3 (χ = 2 − 8, μ = 2), and T(2,2k) has genus k − 1, the Genus column of the table. The Divisors-spanned column, the spin-0 reading and the mass formula stay conjectural; the block is not relabelled. Braid-pullback series, brief I (owner \"work newly tractable\", 2026-12-15)." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; INTENT-MISMATCH (stale assignment).** Lean: three `opaque` Props plus (8−2)/2 = 3. The genus table is correct (g(T(2,2k)) = k−1). The assignment needs reconciling with other rulings: the knot-notation convention table has Higgs = 4₁, and T(2,4) is the muon word under the lepton ladder (tap Nov 28), while this table makes T(2,4) the W. The \"opposite Reeb windings\" of the two components is an orientation choice, not derived. m_H uses a historical scale factor (fit). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "status", date: "2026-12-01", body: "Sharper wording (owner card answer relayed by the M_tower lead ~14:16Z 2026-12-01, verbatim \"Sharper wording (Rec.)\"): [2]_q/2 = cosh ln q is the normalised trace of the pivotal element K on V₁, a single forced state; the remaining choice is the scale 1/dim V₁ of the one trace on End(V₁⊗V₃⊗V₅⊗V₇) that the tree evaluates. Replaces the 2026-12-01 \"pivotal-to-classical ratio\" wording (#10668). Lean QOU/MassTheory/MTower/HalfRatioState.lean: `half_ratio_is_normalised_trace_of_K`, `tracial_normalised_eq_half_trace`, `half_ratio_cosh`, `ew_tree_trace_scale`; audit docs/audits/2026-12-01-mass-states-downstream.md §6. No value change; the number of choices is unchanged." },
    { kind: "status", date: "2026-12-01", body: "[2]_q/2 relabelled as the ratio qdim V₁ / dim V₁ of the pivotal and the classical state on the fundamental, forced by neither; it stays a named choice of the electroweak tree (ident:electroweak-higgs-torus-link-triplet, Scope). Owner card answer relayed by the M_tower lead (~13:58Z 2026-12-01), verbatim \"Relabel + research (Rec.)\"; audit docs/audits/2026-12-01-mass-states-downstream.md (mismatch 2); Lean QOU/MassTheory/MTower/MassStatesDownstream.lean `ew_half_is_state_ratio`, `ew_half_ne_markov`. No value change." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The identity is proved in [`QOU/StandardModel/ElectroweakBringSchwingerBridge.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean). The 1-loop factor comparison: see [`electroweak_bring_schwinger_bridge_probe.py`](../../../computations/probes/electroweak_bring_schwinger_bridge_probe.py)." },
  ],
});

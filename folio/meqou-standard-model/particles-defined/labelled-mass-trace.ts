import { definition } from "../../schema/builders";

export default definition({
  label: "def:labelled-mass-trace",
  defines: ["labelled-mass-trace"],
  lean: { ref: "qou:QOU.MassTheory.LabelledMassTrace.labelledMass", validation: "not_checked" },
  title: "Labelled mass (colour $\\boxtimes$ weak trace)",
  tags: ["mass", "categorical-trace", "colour", "named-choice"],
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:sec:introduction-named-choices",
    "meqou-foundations:prop:transcription-fibre-rank-two",
    "def:nuclear-isospin",
    "def:up-quark",
    "def:down-quark",
    "def:antiparticle",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "First sentence corrected: projector on the colour singlet, framing and vacuum loops. No formula and no number changes. Approved by the owner on a card in the swarm manager's session, 2027-01-01 (relayed), verbatim option \"A Approve all (Recommended)\". Bean qou-flv1." },
    { kind: "status", date: "2026-12-08", body: "N30 folded into N34 (milestone qou-nt00): QOU.StandardModel.ColourSingletUniqueCharacter.colourFactor_unique proves uniqueness of the baryon singlet character from Λ³W ≅ 𝟙, and QOU.StandardModel.MesonSingletTwistForced (meson_factor_forced, meson_unique_ordered, borromean_weight_one; combined in QOU.StandardModel.NamedChoiceReductions.n30_into_n34_colour_singlet_hadron_factors) proves λ³ q⁴ = −1, θ_W = −q⁴ λ, m = λ⁴ with m³ q¹⁶ = 1 on the Hopf meson and unit crossing weight on the balanced Borromean core (σ₀ σ₁⁻¹)³. Backticked Lean identifier QOU.MassTheory.LabelledMassTrace moved from prose into authorNotes." },
    { kind: "status", date: "2026-12-07", body: "Owner card answer 19:46:48Z 2026-12-07, verbatim \"The three high ones\" on \"Apply the four held reductions now that they are firmer (register 19 to 15)?\"; reduction (b), option A: N9 retired into the pure-braid constituent rule N26, and N9's weight clause (a quark strand carries a weight T3 = ±1/2 of V) moves here as the definition of the strand label W ⊠ V. Record: docs/audits/2026-12-07-n-table-held-reductions.md (b). No number or q0 changes." },
    { kind: "status", date: "2026-12-04", body: "Owner card answer (~16:31Z 2026-12-04), verbatim \"Wire as a named conditional\" on \"Should the labelled colour-weak mass trace, with the singlet rule, go in?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFUQ4MnkcrctYE8qYCXJewS, hub thread; bean qou-wp3y). Added beside def:mass-identity, which is unchanged. Lean backing: QOU.MassTheory.LabelledMassTrace. Prototype and the (A)/(B) comparison: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md." },
    { kind: "note", date: "2026-12-04", body: "Boson weak label: V ⊗ V* (= V2 ⊕ V0) is used; reading the adjoint V2 alone (Jones–Wenzl P2 on each cable) also separates W/mu and Z/tau and is recorded as a fallback (weak-slot probe computations/probes/meson_electron/weak_slot_cable_probe.py)." },
  ],
});

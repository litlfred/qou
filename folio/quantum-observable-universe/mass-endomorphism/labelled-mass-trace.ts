import { definition } from "../../schema/builders";

export default definition({
  label: "def:labelled-mass-trace",
  defines: ["labelled-mass-trace"],
  lean: { ref: "qou:QOU.MassTheory.LabelledMassTrace.labelledMass", validation: "not_checked" },
  title: "Labelled mass (colour $\\boxtimes$ weak trace)",
  tags: ["mass", "categorical-trace", "colour", "named-choice", "conditional"],
  uses: [
    "def:mass-identity",
    "sec:introduction-named-choices",
    "prop:transcription-fibre-rank-two",
    "def:up-quark",
    "def:down-quark",
    "def:antiparticle",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card answer 19:46:48Z 2026-12-07, verbatim \"The three high ones\" on \"Apply the four held reductions now that they are firmer (register 19 to 15)?\"; reduction (b), option A: N9 retired into the pure-braid constituent rule N26, and N9's weight clause (a quark strand carries a weight T3 = ±1/2 of V) moves here as the definition of the strand label W ⊠ V. Record: docs/audits/2026-12-07-n-table-held-reductions.md (b). No number or q0 changes." },
    { kind: "status", date: "2026-12-04", body: "Owner card answer (~16:31Z 2026-12-04), verbatim \"Wire as a named conditional\" on \"Should the labelled colour-weak mass trace, with the singlet rule, go in?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFUQ4MnkcrctYE8qYCXJewS, hub thread; bean qou-wp3y). Added beside def:mass-identity, which is unchanged. The colour-singlet channel rule is named choice N30, carried in Lean as the conjecture class ColourSingletChannelRule (no instance). Prototype and the (A)/(B) comparison: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md. The full-channel reading moves the proton (sl3 probe computations/probes/meson_electron/sl3_colour_factor_probe.py), which is why the singlet rule is needed. No scored row uses this definition yet; q0 unchanged." },
    { kind: "note", date: "2026-12-04", body: "Boson weak label: V ⊗ V* (= V2 ⊕ V0) is used; reading the adjoint V2 alone (Jones–Wenzl P2 on each cable) also separates W/mu and Z/tau and is recorded as a fallback (weak-slot probe computations/probes/meson_electron/weak_slot_cable_probe.py)." },
  ],
});

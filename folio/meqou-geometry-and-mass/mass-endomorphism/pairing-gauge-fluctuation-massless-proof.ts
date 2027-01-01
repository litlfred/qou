import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pairing-gauge-fluctuation-massless",
  title: "Proof that pure-gauge fluctuations of a pairing are massless",
  uses: ["prop:pairing-gauge-fluctuation-massless"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean: `QOU.Variational.coevaluation_contractionAction_massless` in " +
        "`TwistedFrobeniusHopf/PairingGaugeFluctuation.lean` (sorry-free). The statement already contains " +
        "a one-line argument; this block spells out the mate identity, the quadratic-form characterisation " +
        "and the braided case.",
    },
  ],
});

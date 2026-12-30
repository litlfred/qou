import { prose } from "../../schema/builders";

export default prose({
  label: "prose:q-deformed-flavor-charges-intro",
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22014 (QOU.StandardModel.GenericQOUGaugeUnificationWeinbergAndStabilityBridge; " +
        "witness generic-qou-weinberg-unification-stability.witness.json): generic-rank Weinberg " +
        "angle sin^2(theta_W^(0))(r_V), 1-loop B_unif generation-independence iff r_V = 3, " +
        "SU(7)_dark Lambda^12 baryon hyper-stability, and Witten SU(2) odd-rank parity lock.",
    },
  ],
});

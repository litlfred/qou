import { prose } from "../../schema/builders";

export default prose({
  label: "sec:vacuum-quantum-plane-intro",
  uses: [
    "def:quantum-plane-covariant-action",
    "prop:quantum-plane-module-algebra",
    "def:covariant-q-laplacian",
    "prop:covariant-q-laplacian-central",
    "prop:q-laplacian-diagonal-by-degree",
    "prop:transfer-commutes-q-laplacian",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 integration of PR #22008 (QOU.StandardModel.BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge; " +
        "witness bell-chsh-tsirelson-and-su2-spinor-double-cover.witness.json): Bell-CHSH " +
        "Landau-Tsirelson SOS B^2 <= 8, SU(2) 4 pi spinor double-cover (+93.89 sigma Rauch-Werner " +
        "neutron interferometry), and gauge-invariant Wilson loops (kept strictly particle-free in Vol 1 prose).",
    },
  ],
});

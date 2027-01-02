import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:fiber-adjoint-involution",
  label: "rem:archimedean-realisations",
  title: "Archimedean realisations of categorical structures",
  tags: ["archimedean", "realisations"],
  uses: [
    "ex:c-quantum-observable-universe",
    "prop:fiber-adjoint-involution",
    "prop:variational-equations",
  ],
  cites: ["dragomir-tomassini2006", "webster1978"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-24",
      body: "Relocated from block prose (paper-commentary-audit drain): the reduction of the categorical Einstein equation to $\\mathrm{Ric}_{g_\\varTheta} = T^{(q)}$ in item 3 is not formalised in Lean.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T4 integration (PR #22133, GeneralTowerMasterSelectionFunnelAndNonSMUniverseAtlasBridge; top-down exhaustion over N^8 and [CommRing R], 130/120/85-dps dual-engine witness, 5.41e-120 parity, fake_retirements = 0): proves PassesGeneralTowerFunnel P iff P = (3,5,4,3,2,3,1,7), certifies 8 relaxed non-SM QOU universes (U_1D, U_2D, U_4D, U_Hyp2, U_SU5, U_2Gen, U_4Gen, U_2HDM) and their exact obstructions, and proves the general-r_V Harvey-Turner sphaleron identity (28/79, 10/43, 52/301).",
    },
  ],
});

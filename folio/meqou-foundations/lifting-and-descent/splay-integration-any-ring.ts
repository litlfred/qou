import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:splay-integration-any-ring",
  title: "Integration of a skewed-Poisson splay over any commutative ring",
  lean: { ref: "qou:FormalGroups.PBW.formalGroup_of_splay",
    validation: "not_checked",
  },
  uses: ["prop:cartier-divided-power-bialgebra", "prop:skew-poisson-integration"],
  proofs: ["prf:splay-integration-any-ring"],
  tags: ["formal-group", "pbw-basis", "poisson", "distributions", "grobner-shirshov"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean modules QOU/LiftingDescent/PBWMultiIndex.lean (wordEquiv), PBWIntegration.lean (qT_ker, integrationBasis), PBWFilteredData.lean (splay_integrationBasis), PBWAssembly.lean (formalGroupLaw_of_pbw), TwistedFrobeniusHopf/SplayBialgebra.lean (quotBialgebra, part 2) and PBWFormalGroup.lean (formalGroup_of_splay). The splay counit hypothesis hε is assumed, not derived, as prop:skew-poisson-integration's 2026-11-21 note says (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});

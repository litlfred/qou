import { prose } from "../../schema/builders";

export default prose({
  label: "prose:electroweak-higgs-torus-link-triplet-intro",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 Track-2 Pillar 5 generic-r_V chiral matter anomaly exhaustion (#22089): added generic-r_V cubic factorization -6 r_V y_Q (y_u + (r_V+1)y_Q)(y_u - (r_V-1)y_Q) = 0, odd-r_V Witten/baryon lock, unique sterile y_nu = 0 and U(1)_{(B-L)_{r_V}}, 4D selection C_3 = 0 < C_5 = 20 r_V^3(r_V^2 - 1), and N_g = 3 generation exhaustion (LEP N_nu and LHC mu_ggF quarantined downstream). Certified by 16 Lean theorems and 128/120/85-dps dual-engine witness chiral-matter-anomaly-exhaustion.witness.json (max_diff 3.22e-118, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former wording: \"Two blocks concern the figure-eight candidate for the Higgs:\"" },
  ],
});

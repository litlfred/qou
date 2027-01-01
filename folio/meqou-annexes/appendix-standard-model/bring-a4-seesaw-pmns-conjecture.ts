import { identification } from "../../schema/builders";

export default identification({
  label: "ident:bring-a4-seesaw-pmns-weinberg-lock",
  title:
    "Hecke-read full-twist Majorana condensate with Type-I seesaw for $\\Lambda^0 K^5$, and Bring-$A_4$ trimaximal ($\\mathrm{TM}_2$) neutrino-side column",
  lean: {
    ref: "qou:QOU.StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass",
  },
  uses: [
    "meqou-standard-model:def:antiparticle",
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "prop:even-strand-generation",
    "meqou-empirics:ident:electroweak-vev-fixed-point",
    "meqou-foundations:prop:hecke-relations-from-braiding",
    "meqou-geometry-and-mass:prop:markov-trace-hecke-functional",
    "conj:majorana-condensate-scale",
  ],
  cites: [
    "minkowski1977",
    "harrison2002",
    "albright-rodejohann2009",
    "lam2008-horizontal-symmetry",
    "esteban-nufit2024",
    "pdg2024",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/seesaw_pmns_weinberg_lock_probe.py",
    witness: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "neutrino",
    "seesaw",
    "pmns-mixing",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 15:03:15Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMD1zs8bGbLQMYJQodbEwCQT), verbatim \"Keep it, state the extra assumption\": clause 1 reads the antineutrino's mirror picture at q itself, which is an assumption beyond def:antiparticle." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w6s6: packages the zero-instance hypothesis class `QOU.StandardModel.BringA4SeesawPMNS.BringA4SeesawPMNSClass` (constructive integer consistency `bringA4SeesawPMNS_consistent` over `ℤ`, `selected = none`) in `QOU/StandardModel/BringA4SeesawPMNS.lean` and 85-dps witness `computations/standard_model/seesaw-pmns-weinberg-lock.witness.json`.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Clause 2 restated as A4 trimaximal TM2 (owner card 2026-12-18, verbatim option 'Restate as A4 trimaximal (TM2)'): A4 forces only the democratic column, not tribimaximal mixing (Lam 2008; probe computations/probes/pmns_bring_residual_symmetry/, Lean QOU/StandardModel/BringA4SeesawPMNSAudit.lean). The TBM and arm-C3 numerical predictions were moved out of the statement into the comparison remark. Old wording in fsh-guts retired-wording/2026-12-18-pmns-tm2-restatement. Follow-up: the class BringA4SeesawPMNSClass still carries the 1-2 charged-lepton parametrisation (t1, t2), which preserves the TM2 column only at t1 = 0; a TM2-only class is to be filed under qou-w6s6. Clause 1 waits on the Delta Lk = 2 derivation-or-no-go (owner card 2026-12-18, 'Try derivation or no-go first'); audit docs/audits/2026-12-18-sm-conditional-pmns.md.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Clause 1 kept as Majorana with lepton number read in the Hecke quotient H2 (owner card 2026-12-18 18:36Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMMbYNrmfBmhmaJjH5jACVkx, verbatim option 'Hecke H2, keep Majorana'). The B-L condensate is identified with the full twist Delta^2 = sigma_1^2; Lean QOU/StandardModel/BringA4SeesawPMNSAudit.lean section 6 (`hecke2_inverse_unique`, `no_framing_projector`, `full_twist_maps_nu_to_nubar`, `majorana_pairing_trace`, `majorana_pairing_trace_pos`). The M_R scale is the named premise conj:majorana-condensate-scale (Lean class `MajoranaCondensateScalePremise`, no instance; bean qou-mrsc); 'without independent scale tuning' is withdrawn and k = 14 stays a fit (owner ruling 2026-12-15). Old wording in fsh-guts retired-wording/2026-12-18-pmns-clause1-hecke-majorana.",
    },
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Clause 2 moved from the PMNS matrix to the neutrino-side matrix U_nu (owner card 2026-12-29 17:11Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMR7vZA3jxWC9KYfwW3b8xSy, verbatim option 'Fix all the page errors'; bean qou-nurv). As a statement about the PMNS matrix it forced sin^2 theta_12 >= 1/3, against JUNO (arXiv:2609.37895) and against both F10 branches. The Lean class already carries the charged-lepton pair (t1, t2) and the relation 3 |u_e2|^2 = 3 D_e^2 - 12 t1 (1 - |z|^2) (`bringA4SeesawPMNS_consequences`), so it is unchanged.",
    },
  ],
});

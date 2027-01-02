import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:stokes-dt-bps-bridge",
  title: "The Stokes matrix of a hyperbolic knot is, up to invertible factors, the matrix of its rotated 3D indices",
  computation: {
    engine: "python",
    script: "computations/probes/aomega_bps_sector_nondegeneracy.py",
    witness: "computations/probes/aomega-bps-sector-nondegeneracy.witness.json",
    status: "verified",
  },
  uses: [
    "meqou-geometry-and-mass:prop:figure-eight-index-stokes-entry",
    "meqou-geometry-and-mass:prop:fivetwo-constants-from-index",
    "meqou-geometry-and-mass:prop:triangulation-states-euler",
  ],
  cites: [
    "garoufalidis-gu-marino2023peacock",
    "dimofte-gaiotto-gukov2014",
    "garoufalidis-hodgson-rubinstein-segerman2015",
    "beem-dimofte-pasquetti2014",
    "fantini-wheeler2024",
    "gukov-pei-putrov-vafa2017",
    "gukov-stosic2012",
    "kucharski-reineke-stosic-sulkowski2017",
    "singh-physrevd108106023",
  ],
  tags: [
    "tier:famous",
    "stokes-constant",
    "3d-index",
    "donaldson-thomas",
    "bps-states",
    "3d-3d-correspondence",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "**Restated.** The page was Conjecture 3(d) of GGM with a GPPV reading; neither side was defined. It is now their Conjecture 4, which names both sides (owner card tap 2027-01-02 16:57:35Z, \"Yes, and keep shells open\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMTELzqGBvJNypVAHimUfHuz; docs/audits/2027-01-02-definitions-for-shells-and-stokes.md). The attached computation concerns only the count of five quiver nodes in the last paragraph, not the conjecture. No Lean: the Stokes matrix of a general knot has no formal definition here. The class StokesDTBPSBridge, the theorem thm:aomega-fourone-dt-count and the old text are in fsh-guts/retired-blocks/stokes-bridge-2027-01-02/. The notes below describe the old statement. No number changed." },
    { kind: "status", date: "2027-01-02", body: "The page now says that the dimension is a graded one (an Euler characteristic) and what is not defined. Lean: QOU.QBeta.StokesBridgeSign (not_dimension, eulerCharacteristic, bridge_of_any: the class StokesDTBPSBridge has an instance for every assignment of integers). (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/open-mass-conjectures-2027-01-02/." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict KNOWN-CONJECTURE. GGM Conjecture 3(d) plus a physics identification; the Lean class has three free integer fields (VACUOUS-LEAN, needs Borel resummation, bean qou-vr3q); the 'theorem for 4_1' note contradicts the md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , and A_ω=3 is made\nconditional on it downstream\n([The figure-eight Stokes integer $A_\\omega(4_1) = 3$ is a BPS/DT count](#thm:aomega-fourone-dt-count)) — conditional for\nevery knot, $4_1$ included, since GGM's Conjecture 3(d) is not proved for $4_1$" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): and the field `dt_eq_bps` below stays an assumption\nrather than a citation.\n\n$S^+(0)_{01} = 3$ is machine-checked\nunconditionally.\n\n### Lean axiomatisation\n\nThe bridge is a Lean typeclass `QOU.QBeta.StokesDTBPSBridge` carrying the two\nidentifications as fields:\n\n```lean\nclass StokesDTBPSBridge (Knot : Type*) where\n  stokesConstant : Knot → ℤ\n  dtInvariant    : Knot → ℤ\n  bpsDim         : Knot → ℤ\n  stokes_eq_dt : ∀ K, stokesConstant K = dtInvariant K   -- GGM Conj 3(d)\n  dt_eq_bps    : ∀ K, dtInvariant K   = bpsDim K          -- GPPV\n```\n\nThe fields are the conjecture's *inputs*; no field asserts a value of $A_\\omega$.\nAny instance is the conjecture holding; none is supplied (the general statement is\nopen for every knot, $4_1$ included). Downstream results take\n`[StokesDTBPSBridge Knot]` as an explicit hypothesis and are then fully verified\nby Lean modulo that class instance, following the same pattern as\n[`conj:kashaev-volume-conjecture`](kashaev-volume-conjecture.md)." },
    {
      kind: "status",
      date: "2026-08-02",
      body:
        "**Adopted conjecture (Vol-conjecture-style), theorem for 4₁.** GGM " +
        "peacock (`garoufalidis-gu-marino2023peacock`, 2012.00062) " +
        "Conjecture 3(d) — *the Stokes constants are integers corresponding " +
        "to the Donaldson–Thomas invariants and the BPS degeneracies* — is a " +
        "**theorem for the figure-eight 4₁**; GPPV " +
        "(`gukov-pei-putrov-vafa2017`) realise that DT/BPS count as the graded " +
        "dimension of the BPS Hilbert space of T[M₃]. Adopting this identifies " +
        "the G3 Stokes integer A_ω=3 as a BPS/DT count (see " +
        "[`thm:aomega-fourone-dt-count`](aomega-fourone-dt-count.md)). NOT " +
        "wired to production (L2 / Q_β untouched); the general conjecture (all " +
        "hyperbolic knots) is open.",
    },
    {
      kind: "caveat",
      date: "2026-08-02",
      body:
        "**This is the CLOSED / state-integral BPS sector, NOT the open-HOMFLY-PT " +
        "Gukov–Stošić bridge.** Non-degeneracy check (this PR, witness " +
        "`aomega-bps-sector-nondegeneracy`): the *open* BPS-states bridge of " +
        "Gukov–Stošić (`gukov-stosic2012`, 1112.0030 — knot homology = open " +
        "BPS states on the conormal Lagrangian) gives, via the knots–quivers " +
        "correspondence (`kucharski-reineke-stosic-sulkowski2017`), a 4₁ count " +
        "of det(4₁)=5 (five HOMFLY-PT generators / five quiver nodes; trefoil " +
        "calibration = 3 = det 3₁). 5 ∉ {3,4}, so the open-HOMFLY-PT bridge does " +
        "NOT reproduce the GGM resurgent-Stokes spectrum {3,4} and does NOT " +
        "license A_ω=3. The two BPS sectors (open HOMFLY-PT vs closed Ẑ / " +
        "state-integral) are distinct. Only the closed-sector bridge above " +
        "reproduces {3,4}/reduced-3.",
    },
  ],
});

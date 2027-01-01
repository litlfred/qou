import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:brane-tower-q-laplacian-decay",
  label: "rem:brane-tower-q-laplacian-decay-interpretation",
  title:
    "Physical reading: local domination of the brane-tower integration",
  tags: [
    "brane-tower",
    "q-laplacian",
    "non-local-integration",
    "interpretation",
  ],
  uses: ["meqou-geometry-and-mass:prop:brane-tower-q-laplacian-decay"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-12 integration of PR #22024 (QOU.Gravity.StrongEquivalenceNordtvedtGdotAndMercuryPerihelionBridge; " +
        "witness sep-nordtvedt-gdot-and-mercury-perihelion.witness.json): LLR Nordtvedt SEP " +
        "|beta - 1| < 1.10e-4, MESSENGER Mercury perihelion 42.9805 arcsec/cy (+0.69 sigma) with " +
        "exact 2x2 J_2 separation, and secular |Gdot/G| q_0-drift bounds; F26 (G_N) remains explicitly open.",
    },
  ],
});

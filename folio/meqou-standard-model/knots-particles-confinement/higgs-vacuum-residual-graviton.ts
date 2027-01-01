import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:higgs-vacuum-residual-idempotent",
  label: "rem:higgs-vacuum-residual-graviton",
  title: "Graviton candidate 3: the symmetric square of the Higgs-vacuum residual",
  uses: [
    "prop:higgs-vacuum-residual-idempotent",
    "meqou-geometry-and-mass:def:mass-identity",
    "conj:g-action-on-aether",
    "def:higgs-bidoublet-vacuum",
  ],
  tags: ["graviton", "categorical-higgs", "residual", "interpretation", "open-problem"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 Track-2 Pillar 2 blind generic-QOU spectral-action heat-kernel expansion a_0..a_6 (#22090): added generic (r_V, N_g, N_H) pullback proving g_col^2 = g_2^2 iff r_V = 3, zero R^2 scalaron, and exhaustive honest ledger of all 4 unwanted terms (a_0 cosmological constant 10^112.19x OPEN, a_2 Higgs hierarchy 10^27.72x OPEN and universal xi = 1/6, a_4 Weyl C^2 Stelle ghost OPEN, and a_6 A_4* e_4 anisotropy). Backed by QOU.StandardModel.QOUSpectralActionHeatKernelExhaustionAndUnwantedTermsBridge and 135/130/85-dps dual-engine witness (max_rel_diff 6.24e-131, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The present Lean development does not use one." },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "Item 4 previously recorded a mismatch: (G-4) assigned the trace $[2]_q$ to $e_H$. Resolved by owner ruling 2026-11-20, which corrected (G-4) to $\\mathrm{tr}_F(e_H) = 1$ (Lean `VacuumPairing.tr_proj_eq_one`). See the matching note on `conj:g-action-on-aether`.",
    },
    { kind: "note", date: "2026-12-14", body: "A text search of the corpus finds no custodial group; none is formalised (moved from prose)." },
  ],
});

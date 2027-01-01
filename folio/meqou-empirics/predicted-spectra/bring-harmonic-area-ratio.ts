import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-harmonic-area-ratio",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.bring_harmonic_area_ratio_from_triangulation",
    validation: "leanok",
  },
  title:
    "Harmonic $1$-forms per unit area on a hyperbolic surface: $b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  proofs: ["prf:bring-harmonic-area-ratio"],
  uses: ["meqou-geometry-and-mass:prop:hyperbolic-surface-harmonic-area-ratio", "meqou-foundations:def:brings-surface"],
  cites: ["martelli2016", "farkas-kra1992"],
  tracking: ["qou-bh2a"],
  provedIn: {
    cite: "martelli2016",
    locator:
      "Prop. 6.1.6 (H_1 of the genus-g surface is Z^{2g}) and Prop. 6.2.13 (Gauss-Bonnet: a closed hyperbolic surface S has Area(S) = -2 pi chi(S)), with chi = 2 - 2g from Prop. 6.1.4. The identification of harmonic 1-forms with real first cohomology is Hodge's theorem; for compact Riemann surfaces see Farkas-Kra, Sec. III.2",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/photon_ir_zero_mode_bring.py",
    witness: ["computations/photon-ir-zero-mode-bring.witness.json"],
  },
  tags: ["bring-surface", "hodge", "gauss-bonnet", "harmonic-forms"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 non-tautological discrete core (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.bring_harmonic_area_ratio_from_triangulation`): proves discrete hyperbolic triangulation Gauss-Bonnet `Area = 4 pi (g - 1)` from `2 E = 3 F` and `V - E + F = 2 - 2 g`, plus cellular Euler-Poincare `b_1 = 2 g`, yielding `4 pi (g - 1) * ratio = 2 g` and Bring's `g = 4` exact identity `12 pi * ratio = 8` (`0` sorry). Continuum smooth Hodge / Riemannian Gauss-Bonnet remains honestly cited via `provedIn` (`martelli2016`)." },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Now a cited result (owner card 2026-12-28 01:04Z, \"Cite a textbook\"). The former Lean reference, QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq, defines b_1 as 2g and the area as 4p(g-1), so it restates its own definitions and proves neither Hodge nor Gauss-Bonnet; two agreement reviews (2026-12-07, 2026-12-28) failed it. Bean qou-bh2a tracks a real Lean proof. The Martelli numbers are counted from the LaTeX source held in library/arxiv-1610.02592v3 (Surfaces.tex); the Farkas-Kra section was checked against the table of contents only.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Split from conj:photon-ir-zero-mode-bring (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This block is the classical ratio. The conjecture keeps the physical identification of this ratio with the photon infrared correction to 1/alpha_EM.",
    },
  ],
});

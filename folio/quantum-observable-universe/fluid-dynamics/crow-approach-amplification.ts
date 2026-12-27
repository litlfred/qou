import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:levi-degeneracy",
  label: "rem:crow-approach-amplification",
  title:
    "Crow amplification during the pair approach is a bounded power law $(d_0^2/V_{1,0})^{s^*/4}$",
  lean: {
    ref: "qou:QOU.FluidDynamics.CrowDispersion.crow_band_and_engage_summary",
    validation: "leanok",
  },
  computation: {
    engine: "mpmath",
    script: "computations/qns_crow_efolds_probe.py",
    witness: "computations/qns-crow-efolds-probe.witness.json",
    status: "verified",
  },
  uses: [
    "rem:townsend-biot-savart-strain",
    "rem:hyperbolic-overlap-saturation",
  ],
  cites: ["crow1970", "saffman1992"],
  tags: [
    "crow-instability",
    "vortex-pair",
    "three-dimensional",
    "fluid-dynamics",
    "navier-stokes",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "Corrected the strain-race exponent from $s^*/3$ to $s^*/4$. $V_1$ is a " +
        "squared core radius, so a strain $\\alpha$ stretches it at the rate " +
        "$2\\alpha$, as in `rem:townsend-biot-savart-strain`. The earlier race used " +
        "$V_1' = \\alpha V_1$, which gave $d^2_{\\mathrm{ov}} = d_0^2 " +
        "(V_{1,0}/d_0^2)^{2/3}$. The viscous cap does not use this rate and is unchanged. " +
        "Notes below dated earlier quote the old exponent.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Provenance & formalisation (`qou-7fi2`): symmetric-mode dispersion " +
        "relation $s(\\beta)^2 = A_{\\mathrm{mut}}(\\beta)\\,B_{\\mathrm{mut}}(\\beta)$ " +
        "taken from Crow (1970, Eqs. 24–29) and Saffman (1992, §11.3) with " +
        "Rankine-matched cutoff $\\delta/a = \\tfrac{1}{2}e^{1/4}$, certified to " +
        "85 digits in `computations/qns_crow_efolds_probe.py` ($\\beta^* = " +
        "0.738198\\ldots$, $s^* = 0.826952\\ldots$, $\\theta^* = 47.666^\\circ$ at " +
        "$a/d = 0.1$). Algebraic dispersion, strain-race exponent " +
        "identity, and core-ratio-independent viscous cap $(r+4\\nu)/(4\\nu)$ " +
        "formalised over generic ordered fields in " +
        "`QOU/FluidDynamics/CrowInstabilityDispersion.lean`.",
    },
    {
      kind: "caveat",
      date: "2026-10-13",
      body:
        "**Re-scoped (owner decision 2026-10-13, Q1: $\\varTheta = f\\,\\xi^\\flat$).** " +
        "The closing paragraph previously drew \"three consequences for the branch " +
        "question of the Levi degeneracy conjecture\", where the branches were " +
        "stated on a Levi condition number that is undefined in dimension 3. The " +
        "three consequences are unchanged in content (reworded without ordinal " +
        "cadence) and now attach to the two-dimensional " +
        "reduction of the collision model, which is what they are about. A new " +
        "paragraph ties the Crow mode to the re-scoped conjecture: the Crow " +
        "instability bends the filaments, and the standard necessary condition for " +
        "blow-up (contrapositive of Beirão da Veiga–Berselli, recorded in " +
        "`conj:levi-degeneracy`) is a loss of ½-Hölder control of the line field. " +
        "The linear stage, with bounded amplification, does not supply it. Scope " +
        "(a): Crow linear theory alone. The quantitative content and its witness " +
        "are unchanged.",
      see: "../../../docs/audits/2026-10-12-ns-v1-geometric-depletion.md",
    },
    {
      kind: "status",
      date: "2026-08-14",
      body:
        "Bean `qou-7fi2` (U3 of the model-to-PDE decomposition). Quantitative " +
        "content verified by `computations/qns_crow_efolds_probe.py` (140-dps " +
        "mpmath witness 3/3: Crow Bessel dispersion optimum, closed form vs " +
        "quadrature to < 1e-100, and power-law exponent $s^*/3$ + viscous cap " +
        "exact). Scope (a): Crow linear theory with constant $s^*$ + the " +
        "phase-1 approach law, alone. The nonlinear regime and seed-amplitude " +
        "question remain the open content of bean `qou-ohaz`.",
    },
  ],
});

import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:deformed-level-pairing-shell",
  title: "Shell and pairing energy on the $\\Delta N \\le 2$ deformed oscillator levels",
  lean: {
    ref: "qou:QOU.Nuclear.DeformedLevelPairing.DeformedLevelPairingShellOnPremises",
  },
  uses: ["conj:lipkin-nogami-shared-core-qbeta-qalpha", "meqou-geometry-and-mass:def:q-angular-momentum"],
  cites: ["nilsson1955", "strutinsky1967", "bohr-mottelson-pines1958"],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/dn2m_stage8_species_d_scored_probe.py",
    witness: "computations/nuclear/dn2m-stage8-species-d-scored-thomas-rescore-fp.witness.json",
    status: "verified",
    requires: ["mpmath", "numpy"],
  },
  tags: ["nuclear-binding", "shell-structure", "pairing", "deformation", "alpha-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-dn2m. Wired as a row beside production (labelled Selected: it inherits production's selected pairing constants; stated as conditional on this conjecture) on Carl's \"wire in compute if lean\" (2026-12-18); production unchanged. Preregistrations computations/nuclear/PREREGISTRATION_dn2m_stage{1,4,8}_*.md.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Restated as Conditional on three named premises (Carl's tap, 2026-12-26 21:11Z, \"Restate on three named premises\"): premise W, the ±10-doublet Lipkin–Nogami window (stages 21–24 found no window limit); premise G, the strength renormalised in that window; premise Δ, the gap 3w_tet/√A. Lean carrier LNPairingPremises and DeformedLevelPairingShellOnPremises (no instance; integer model premisesModel). Bean qou-11j1.",
    },
  ],
});

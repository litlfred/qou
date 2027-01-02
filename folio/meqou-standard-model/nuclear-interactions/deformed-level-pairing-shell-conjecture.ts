import { definition } from "../../schema/builders";

export default definition({
  label: "def:deformed-level-pairing-shell",
  renamedFrom: ["conj:deformed-level-pairing-shell"],
  title: "Shell and pairing energy on the $\\Delta N \\le 2$ deformed oscillator levels",
  lean: {
    ref: "qou:QOU.Nuclear.DeformedLevelPairing.DeformedLevelPairingShellOnPremises",
  },
  uses: ["def:lipkin-nogami-shared-core-qbeta-qalpha", "meqou-geometry-and-mass:def:q-angular-momentum"],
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
    { kind: "status", date: "2027-01-02", body: "Was conj:deformed-level-pairing-shell. It specifies the shell-and-pairing term, and its remaining claim (\"better described\") was a comparison with measurement, so under the one-rule ruling of 2027-01-01 it is a definition (owner card tap 2027-01-02 09:46:20Z, \"Both, one PR\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRKKwknLBhmfVoKaU9E2dmP). Its rows were already Selected. Old text in fsh-guts retired-blocks/one-rule-2027-01-02-nuclear-interactions. No number changed." },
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

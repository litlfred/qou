import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-free-scale",
  title: "No free scale: one residual unit, rigid generator scalings, and thermal time from the Reeb pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.ThermalTimeCausalStep.no_free_scale_causal_statement",
  },
  proofs: ["prf:no-free-scale"],
  uses: [
    "prop:calibration-lengths",
    "meqou-foundations:prop:first-step-causal-glide-and-spiroid-opening",
    "rem:energy-scale-planck",
  ],
  tags: [
    "calibration",
    "units",
    "hecke",
    "braid-relation",
    "quantum-pressure",
    "thermal-time",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"So after the [Planck normalisation](#rem:energy-scale-planck) one multiplicative group $\\mathbb G_m$ of units survives\"" },
    { kind: "note", date: "2026-12-14", body: "Owner 2026-12-14 (thread \"Derive the three CAL fundamental lengths\"): \"is there a relationship between the three Gms so that knowing two forces the third scalar unit? For example, through one of the braid relations or qu axioms\"; \"Are these independent Gms or is there an action?\"; \"Time related to Quantum pressure\"; then \"Lean prove all your assertions add to paper\". The time reading of item 4 ($\\tau_q = 1/T_q$, the KMS thermal time) is a reading of a proved identity, not a derivation of physical time." },
  ],
});

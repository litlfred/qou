import { prose } from "../../schema/builders";

export default prose({
  label: "sec:cp-violation-evidence",
  uses: [
    "meqou-geometry-and-mass:prop:laurent-mirror-conjugation-unit-circle",
    "meqou-standard-model:prop:crossing-energy-decomposition",
    "meqou-standard-model:def:crossing-energy",
    "meqou-standard-model:prop:antiparticle-crossing-reversal",
  ],
  tags: [
    "cp-violation", "kaon", "b-meson", "CKM",
    "matter-antimatter", "experimental",
  ],
  cites: ["christenson1964", "aubert2001"],
  authorNotes: [
    {
      kind: "refined-framing",
      body: "This block previously set θ_res ∼ tanh(ln r)·α_EM ≈ 7.5866e-4 and reported an asymmetry of order 1e-3 matching the kaon ε ≈ 2e-3 (ratio ≈ 0.38). With the phase removed the value is larger by exactly 1/α_EM, and the kaon agreement is lost. The correction was recorded because it is what the identity gives, not because it improves the comparison.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #21998 (QOU.StandardModel.CosmicBirefringenceFaradaySeparationAndParityBridge; " +
        "witness cosmic-birefringence-faraday-and-parity.witness.json): exact 2x2 Faraday separation " +
        "with 15.38x 90/353 GHz lever, explicit 3.6 sigma Planck PR4 + WMAP tension vs dust EB " +
        "systematics, and decisive 10-34 sigma SO/CMB-S4/LiteBIRD falsifier of axion-free beta = 0.",
    },
  ],
});

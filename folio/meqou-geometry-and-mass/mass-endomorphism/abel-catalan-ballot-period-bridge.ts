import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:abel-catalan-ballot-period-bridge",
  renamedFrom: ["thm:huygens-abel-catalan-period-bridge"],
  title: "Division-free Catalan inversion of the Abel half-integral kernel and the $X = 1/16$ period bridge",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.HuygensAbelCatalanPeriodBridge.huygens_abel_catalan_period_bridge",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/probes/huygens_tautochrone_abel_catalan_probe.py",
    witness:
      "computations/probes/huygens-tautochrone-abel-catalan-probe.witness.json",
    status: "verified",
  },
  uses: ["thm:ideal-tetrahedron-law-of-sines", "thm:figure-eight-complement", "thm:q-pochhammer-residue-holomorphic-blocks"],
  proofs: ["prf:abel-catalan-ballot-period-bridge"],
  cites: ["huygens1673", "abel1823", "abel1826-mechanik", "zagier2010", "thurston1978"],
  tags: ["catalan-numbers", "abel-integral", "temperley-lieb", "figure-eight-volume"],
});

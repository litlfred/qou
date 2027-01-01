import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hyperbolic-cs-orientation-sign",
  renamedFrom: ["prop:chern-simons-orientation"],
  title: "Orientation reversal negates the hyperbolic Chern--Simons invariant modulo $\\pi^2$",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.chern_simons_orientation", validation: "leanok" },
  proofs: ["prf:hyperbolic-cs-orientation-sign"],
  uses: ["thm:hyperbolic-complex-volume-rogers", "thm:hyperbolic-chern-simons-exists"],
  cites: ["mostow1968", "prasad1973"],
  tags: ["hyperbolic-volume", "chern-simons", "orientation"],
});

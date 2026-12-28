import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aeon-boundary-inheritance",
  title: "Proof that adjacent aeons share their boundary datum when it is continuous at the horizon",
  of: "prop:aeon-boundary-inheritance",
  uses: ["prop:aeon-boundary-inheritance"],
  lean: { ref: "qou:QOU.AeonInheritance.Sharp.aeon_boundary_inheritance" },
});

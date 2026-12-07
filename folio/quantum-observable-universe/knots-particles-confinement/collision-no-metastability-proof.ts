import { proof } from "../../schema/builders";

export default proof({
  label: "prf:collision-no-metastability",
  title: "Proof that free tunnelling leaves no metastable confined states",
  uses: ["prop:collision-no-metastability", "prop:collision-gap-threshold"],
  lean: { ref: "qou:QOU.Confinement.collision_no_metastability" },
});

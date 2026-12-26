import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uniform-ball-against-separated-charges",
  of: "prop:uniform-ball-against-separated-charges",
  title: "Proof: A uniformly charged ball against separated point charges",
  uses: ["prop:uniform-ball-against-separated-charges"],
  lean: { ref: "qou:QOU.Nuclear.UniformSphereVersusSites.sphere_gt_sites" },
});

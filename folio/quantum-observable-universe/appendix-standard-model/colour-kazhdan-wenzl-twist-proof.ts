import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-kazhdan-wenzl-twist",
  of: "prop:colour-kazhdan-wenzl-twist",
  title: "Proof of the Kazhdan–Wenzl triality cocycle is a nontrivial class on Z/3 but a coboundary on any integer lift",
  lean: { ref: "qou:QOU.StandardModel.ColourA2Twist.ColourKazhdanWenzlTwist.pullback_coboundary" },
  uses: ["prop:colour-kazhdan-wenzl-twist"],
});

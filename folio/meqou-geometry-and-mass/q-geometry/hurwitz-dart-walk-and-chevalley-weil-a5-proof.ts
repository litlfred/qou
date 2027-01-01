import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hurwitz-dart-walk-and-chevalley-weil-a5",
  title:
    "Proof of Hurwitz {5,4} dart-walk embedding energy and cellular Chevalley–Weil $A_5$ decomposition",
  of: "thm:hurwitz-dart-walk-and-chevalley-weil-a5",
  lean: {
    ref: "qou:QOU.BringsSurface.HurwitzDartWalkAndChevalleyWeilA5.hurwitz_dart_walk_and_chevalley_weil_a5_master",
  },
  uses: ["thm:hurwitz-dart-walk-and-chevalley-weil-a5"],
});

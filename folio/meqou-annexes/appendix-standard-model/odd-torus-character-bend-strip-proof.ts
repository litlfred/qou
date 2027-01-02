import { proof } from "../../schema/builders";

export default proof({
  label: "prf:odd-torus-character-bend-strip",
  of: "prop:odd-torus-character-bend-strip",
  title: "Proof: The characters of three odd torus knots bend by less than 25/21",
  uses: ["prop:odd-torus-character-bend-strip"],
  lean: { ref: "qou:QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance.h2_lepton_bend_strip_and_chebyshev_exact" },
});

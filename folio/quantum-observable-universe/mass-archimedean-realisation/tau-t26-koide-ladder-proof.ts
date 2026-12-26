import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tau-t26-koide-ladder",
  of: "prop:tau-t26-koide-ladder",
  title: "Proof of for the ruled tau word the two lepton ladder steps share the factor q to the 6 minus 1, and the doublet part vanishes at q = 1",
  lean: { ref: "qou:QOU.StandardModel.T26.KoideSkein.massWord_tau6" },
  uses: ["prop:tau-t26-koide-ladder"],
});

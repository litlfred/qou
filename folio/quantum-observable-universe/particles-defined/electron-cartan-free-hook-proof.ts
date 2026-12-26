import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electron-cartan-free-hook",
  of: "prop:electron-cartan-free-hook",
  title: "Proof that the electron is Cartan-free on the hook block",
  lean: { ref: "qou:QOU.StandardModel.PhotonElectronDuality.other_words_trace_ne_zero" },
  uses: ["prop:electron-cartan-free-hook"],
});

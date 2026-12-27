import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-self-coupling-trace-number",
  of: "prop:gauge-self-coupling-trace-number",
  title: "Proof of on a three-strand Hecke pair every listed gauge self-coupling word has trace an explicit multiple of one trace number",
  lean: { ref: "qou:QOU.StandardModel.GaugeSelfCouplingBracket.wwz_sandwich_value" },
  uses: ["prop:gauge-self-coupling-trace-number"],
});

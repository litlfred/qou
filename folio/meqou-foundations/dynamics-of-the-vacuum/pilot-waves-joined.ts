import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pilot-waves-joined",
  title: "Joining two pilot waves gives the pairing",
  tags: ["category-theory", "ribbon", "pilot-wave", "pairing"],
  lean: { ref: "qou:MathlibExt.PilotWave.joining_statement", validation: "not_checked" },
  uses: ["def:pilot-wave", "def:categorical-pairing", "prop:categorical-pairing-forms"],
  proofs: ["prf:pilot-waves-joined"],
});

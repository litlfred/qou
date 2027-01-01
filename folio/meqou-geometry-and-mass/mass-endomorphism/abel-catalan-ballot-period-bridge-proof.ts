import { proof } from "../../schema/builders";

export default proof({
  label: "prf:abel-catalan-ballot-period-bridge",
  title: "Proof of thm:abel-catalan-ballot-period-bridge",
  proves: "thm:abel-catalan-ballot-period-bridge",
  uses: ["thm:abel-catalan-ballot-period-bridge"],
  cites: ["huygens1673", "abel1823"],
  tags: ["catalan-numbers", "abel-integral", "temperley-lieb", "figure-eight-volume"],
});

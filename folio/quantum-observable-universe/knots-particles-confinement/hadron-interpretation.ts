import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:hadron",
  label: "rem:hadron-interpretation",
  uses: ["def:coulomb-charge", "def:localized-hadron"],
  title: "Stability condition and abstract character of the hadron",
  tags: ["hadron", "stability", "crossing-energy", "abstract"],
});

import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:observable-mtc",
  label: "rem:observable-mtc-braiding",
  title: "Braiding non-symmetry and the commutative limit of the observable MTC",
  uses: ["def:observable-mtc", "prop:observable-mtc-modular"],
  cites: ["moore-seiberg1989", "kitaev2006"],
});

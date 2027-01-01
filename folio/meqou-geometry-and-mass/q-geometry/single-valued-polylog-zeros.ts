import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:single-valued-polylog-zeros",
  title: "Sign law and zero locus of Zagier's single-valued polylogarithm $D_m$",
  lean: { ref: "qou:Polylog.polylog_sign" },
  uses: [],
  cites: ["zagier1990"],
  tags: ["polylogarithm", "bloch-wigner", "regulator", "roots-of-unity"],
});

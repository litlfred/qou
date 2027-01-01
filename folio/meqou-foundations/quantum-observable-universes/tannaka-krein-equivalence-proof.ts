import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tannaka-krein-equivalence",
  of: "prop:tannaka-krein-equivalence",
  title: "Proof of Tannaka--Krein reconstruction over a commutative ring",
  uses: ["prop:tannaka-krein-equivalence", "prop:two-fibre-functors"],
  lean: { ref: "qou:MathlibExt.FibreCoend.tannaka_krein_equivalence" },
});

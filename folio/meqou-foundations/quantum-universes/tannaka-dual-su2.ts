import { example } from "../../schema/builders";

export default example({
  interprets: "def:tannaka-dual",
  label: "ex:tannaka-dual-su2",
  title: "Tannaka dual of $\\mathrm{Rep}(\\mathrm{SU}(2))$",
  uses: ["def:tannaka-dual", "ex:fundamental-object-su2"],
  tags: ["su2", "tannaka-krein", "gauge-group"],
});

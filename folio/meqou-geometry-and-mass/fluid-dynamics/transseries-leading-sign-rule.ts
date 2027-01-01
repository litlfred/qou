import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transseries-leading-sign-rule",
  title: "Leading-coefficient sign law and tail stability for depth-one transseries",
  lean: { ref: "qou:QOU.Observations.TransseriesDepthOne.transseries_sign_rule" },
  uses: ["prop:transseries-instanton-dominance"],
  cites: ["ecalle1981", "costin2020", "edgar2010"],
  tags: ["resurgence", "transseries", "hahn-series", "sign"],
});

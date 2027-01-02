import { remark } from "../../schema/builders";

export default remark({
  label: "rem:solitons-by-sector",
  title: "Which soliton each sector can carry",
  interprets: "prop:no-static-field-on-closed-base",
  uses: ["prop:no-static-field-on-closed-base", "rem:field-on-exceptional-divisor", "rem:instanton-on-bring-cone"],
  tags: ["soliton", "sectors", "interpretation"],
});

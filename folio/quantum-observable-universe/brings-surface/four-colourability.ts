import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:brings-surface",
  label: "rem:four-colourability",
  title: "Colourings of the Bring map",
  lean: { ref: "qou:QOU.Brings.MapColourings.faces_two_colourable" },
  uses: ["def:brings-surface"],
});

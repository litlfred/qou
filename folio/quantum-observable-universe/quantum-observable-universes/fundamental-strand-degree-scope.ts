import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fundamental-strand-degree-scope",
  title: "Every degree is allowed",
  interprets: "prop:fundamental-strand-degree",
  uses: ["prop:fundamental-strand-degree", "def:fundamental-object"],
  cites: ["phung-ho-hai1997-poincare", "lu-palmieri-wu-zhang2007", "zhang1998", "artin-tate-vandenbergh1991"],
  tags: ["fundamental-strand", "volume-form", "scope"],
});

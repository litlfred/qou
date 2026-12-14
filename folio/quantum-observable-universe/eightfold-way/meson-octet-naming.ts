import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-octet-naming",
  title: "The octet of the trace splitting is the meson octet",
  interprets: "prop:meson-octet-decomposition",
  tags: ["eightfold-way", "meson", "octet"],
  uses: ["prop:meson-octet-decomposition", "def:categorical-meson"],
});

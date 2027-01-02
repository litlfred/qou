import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:categorical-instanton",
  label: "rem:instanton-on-shell",
  title: "The Yang--Mills functional on an instanton background",
  tags: ["instanton", "on-shell", "topological", "bogomolny"],
  uses: [
    "def:categorical-lagrangian",
    "prop:categorical-self-duality",
  ],
});

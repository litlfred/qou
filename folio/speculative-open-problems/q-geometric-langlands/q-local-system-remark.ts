import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:q-local-system",
  label: "rem:q-local-system",
  title: "$q$-Local systems as bundles on $E_q$",
  uses: ["def:q-local-system"],
  cites: ["forster1981", "vanderput-reversat2007", "sauloy2000", "birkhoff1913"],
  tags: ["geometric-langlands", "elliptic-curve", "q-difference"],
});

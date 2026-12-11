import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cyclotomic-orbit-sum-all-depths-dimension",
  interprets: "prop:cyclotomic-orbit-sum-all-depths",
  title: "What the orbit sum says about the dimension count at prime $K$",
  uses: ["prop:cyclotomic-orbit-sum-all-depths", "conj:cyclotomic-dimension-synthesis-all-depths"],
});

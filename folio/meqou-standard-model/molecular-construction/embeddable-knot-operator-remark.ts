import { remark } from "../../schema/builders";

export default remark({
  label: "rem:embeddable-knot-operator-remark",
  title: "Axial and transverse channels in an order-k bond",
  interprets: "meqou-foundations:def:embeddable-knot-operator",
  tags: ["definition-commentary"],
  uses: [
    "meqou-foundations:def:embeddable-knot-operator",
    "meqou-foundations:prop:bond-order-le-three",
  ],
});

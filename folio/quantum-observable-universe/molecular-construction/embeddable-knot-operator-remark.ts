import { remark } from "../../schema/builders";

export default remark({
  label: "rem:embeddable-knot-operator-remark",
  title: "Axial and transverse channels in an order-k bond",
  interprets: "def:embeddable-knot-operator",
  tags: ["definition-commentary"],
  uses: [
    "def:embeddable-knot-operator",
    "prop:bond-order-le-three",
  ],
});

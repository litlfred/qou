import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-mass-element-remark",
  title: "Hecke-valuedness and descent splitting of the Hecke mass element",
  interprets: "def:hecke-mass-element",
  uses: [
    "meqou-foundations:prop:quantum-schur-weyl-duality",
    "def:hecke-mass-element",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
    "meqou-foundations:prop:descent-eigenspaces",
  ],
});

import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-chain-gs-normal-form",
  renamedFrom: ["prop:tm-gs-normal-form"],
  title: "Hecke-only Gröbner--Shirshov reduction of block-ordered linear products in $H_A(q)$",
  lean: { ref: "qou:QOU.GrobnerShirshov.Diamond.tm_gs_normal_form_full", validation: "not_checked" },
  proofs: ["prf:hecke-chain-gs-normal-form"],
  uses: ["meqou-foundations:def:hecke-normal-form"],
  cites: ["jones1987", "bergman1978"],
  tags: ["transfer-matrix", "groebner", "normal-form", "hecke-algebra"],
});

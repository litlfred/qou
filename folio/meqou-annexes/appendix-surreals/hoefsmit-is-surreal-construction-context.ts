import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hoefsmit-is-surreal-construction-context",
  title:
    "Hoefsmit-as-surreal — eigencomponent recursion, tableau counting, and consequences",
  interprets: "prop:hoefsmit-is-surreal-construction",
  uses: [
    "prop:hoefsmit-is-surreal-construction",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "thm:conway-gonshor-sign-expansion",
  ],
  cites: ["gonshor1986"],
  tags: [
    "surreal",
    "hoefsmit",
    "young-jucys-murphy",
    "conway-construction",
    "appendix",
  ],
});

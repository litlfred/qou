import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gen3-meson-phi-hecke-seifert",
  title: "Proof of the third-generation meson mass ratio from Hecke characters and Seifert volumes",
  uses: [
    "prop:gen3-meson-phi-hecke-seifert",
    "prop:meson-kaon-pion-hecke-seifert",
    "prop:hoefsmit-binding-amplitude",
  ],
  cites: ["kassel1995"],
});

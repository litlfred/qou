import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gauge-hecke-braid-three-faithful",
  of: "prop:gauge-hecke-braid-three-faithful",
  title: "Proof that the Hecke representation of $B_3$ is faithful",
  uses: [
    "prop:gauge-hecke-braid-three-faithful",
    "meqou-foundations:prop:hecke-braid-three-faithful",
  ],
  cites: ["kassel2008", "birman1974"],
});

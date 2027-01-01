import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-braid-three-faithful",
  renamedFrom: ["prf:gauge-hecke-braid-three-faithful"],
  of: "prop:hecke-braid-three-faithful",
  title: "Proof that the Hecke representation of B₃ over ℤ[q, q⁻¹] is faithful",
  uses: ["prop:hecke-braid-three-faithful"],
  cites: ["kassel2008", "birman1974"],
});

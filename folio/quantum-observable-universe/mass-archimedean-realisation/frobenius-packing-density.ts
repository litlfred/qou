import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-packing-density",
  title:
    "Frobenius packing interpretation of the $q$-density",
  interprets: "conj:reeb-bundle-complement-equals-volume",
  tags: [
    "frobenius",
    "packing-density",
    "wedderburn",
    "plancherel",
    "cpt-saturation",
    "chirality",
  ],
  uses: ["rem:kashaev-volume-density"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Re-pointed from `conj:mass-volume-factorization`, retired to fsh-guts on the owner's card of 2026-12-07 15:40Z (bean `qou-z4ti`), to `conj:reeb-bundle-complement-equals-volume`, which states the same packing density $\\rho_F(P_i)$.",
    },
  ],
});

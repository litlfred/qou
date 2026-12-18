import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-stopping-depth-upper-bound",
  title: "The staircase upper bound $L(n) \\le \\lfloor n^2/4 \\rfloor$ on the photon stopping depth",
  lean: { ref: "qou:QOU.PhotonStoppingDepth.photonSpace_pow_eq_top" },
  uses: ["prop:photon-filtration-depth-bounds", "def:photon"],
  cites: ["jones1987"],
  tags: ["photon", "hecke-algebra", "filtration", "sliding-photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved in Lean for every n over any commutative ring, on the canonical presentation `QOU.SchurWeyl.Hecke K q qi m` (σ² = (q − qi)σ + q·qi, σ⁻¹ := σ − (q − qi)): `photonSpace_pow_eq_top` in `QOU/StandardModel/PhotonStoppingDepth.lean`. The abstract core `adjoin_le_pow_of_descending_pairs` holds for any Hecke family; it uses the corpus Jones normal form `QOU.IwahoriHecke.JonesNormalForm.adjoin_eq_level`, the flipped generators (`flipGen_heckeFamily`), the pair identity `σ_mul_σ_succ_mem` and `sum_ceil_half`. Replaces the unitriangularity sketch of the retired remark `rem:photon-filtration-depth-upper-bound`: the exact pair identity makes leading-term arguments unnecessary. Owner card 2026-12-15 (photon / Bring / gravity theme, option A). Bean qou-80x0." },
  ],
});

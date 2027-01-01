import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:crossing-is-a-phase-times-five-tiles",
  title: "A crossing is a phase times five tiles",
  lean: { ref: "qou:MathlibExt.TileIntegral.braiding_entry", validation: "leanok" },
  proofs: ["prf:crossing-is-a-phase-times-five-tiles"],
  uses: [],
  tags: ["braiding", "quantum-dilogarithm", "r-matrix"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean, sorry-free, standard axioms: `braiding_entry`, from `raise_entry` and `raise_eq`. That the coefficients `raise` are those of the powers of a raising operator is `raise_pow`. The module is `MathlibExt/TileIntegral/Crossing.lean`." },
  ],
});

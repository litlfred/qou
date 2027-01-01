import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exchange-and-skin-lower-mirror-splitting",
  title: "Exchange and the neutron skin both lower a mirror splitting",
  lean: { ref: "qou:QOU.Nuclear.MirrorSplittingExchangeSkin.exchange_and_skin_lower_mirror_splitting" },
  uses: ["def:surface-skin-exchange-quartet-terms"],
  cites: ["nolen-schiffer1969"],
  proofs: ["prf:exchange-and-skin-lower-mirror-splitting"],
  tags: ["nuclear-physics", "coulomb", "nolen-schiffer"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-fje3. Lean, sorry-free, over a strictly ordered commutative ring, with Z = z^3 so that Z^(4/3) = z^4; radii live in any preorder and the energy factor is any antitone map positive at the common radius. The Lean theorem takes any two charges 1 <= Z < W and is stated here for W = Z + 1. That c_FS < 1 is `slater_strength_lt_one`, from 256 pi^2 c^3 = 1125 and pi^2 > 9. That the skin formula orders the radii as assumed, and that the smeared Coulomb energy decreases with the radius, are narrative steps, not Lean." },
  ],
});

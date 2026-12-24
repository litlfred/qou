import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-network-principles",
  lean: { ref: "qou:MathlibExt.Electrical.VacuumPrinciples.thomson_min" },
  title: "Tellegen, Thomson, Rayleigh and the maximum principle over a commutative ring",
  uses: ["def:electrical-network"],
  cites: ["lyons-peres2016", "doyle-snell1984"],
  proofs: ["prf:vacuum-network-principles"],
  tags: ["electrical-network", "tellegen", "thomson", "rayleigh", "maximum-principle", "semifield"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Braid interactions plan (owner taps 2026-12-18 \"Identity + semifield order\", \"proceed with plan\"; keep the classical names). Lean, sorry-free, CommRing only, positivity as membership in a Subsemiring S: `MathlibExt/Electrical/VacuumPrinciples.lean` — item 1 `tellegen`, `tellegen_closed`; item 2 `thomson_split`, `thomson_min`; item 3 `rayleigh_variation`; item 4 `mean_value`, `maximum_principle`.",
    },
  ],
});

import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:derived-atom",
  label: "rem:antiquark-channel-ledger",
  title: "The antiquark catalogue: the meson channel that step 2 leaves out",
  tags: ["meson", "antiquark", "binding", "channel", "hyperbolic-volume", "confinement"],
  uses: [
    "def:derived-atom",
    "def:categorical-meson",
    "prop:vacuum-volume-scale-not-mass",
    "rem:pion-mass-hyperbolic-threshold",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The selection of channel A rested on the binding formula of `conj:atom-word-mass-derivation`, which is " +
        "retired: its multiplicity is undefined and its trace term multiplies over separate words " +
        "(docs/audits/2026-12-27-atom-word-mass-derivation.md). The remark now says that the exclusion of the " +
        "meson channel is an assumption of step 2, not a result.",
    },
    {
      kind: "note",
      date: "2026-08-24",
      body:
        "Closes a gap rather than only flagging it. `def:derived-atom` step 2 " +
        "disposes of the antiquarks as 'either annihilate or form " +
        "antinucleons', omitting the third available channel — three q-qbar " +
        "pairs binding as three mesons. The omission turns out to be " +
        "justified: on `conj:atom-word-mass-derivation`'s formula the " +
        "meson's Hopf-link binding topology has Vol = 0, so channel B " +
        "carries no binding, while the Borromean rings of channel A carry " +
        "8G. But the text gives no reason, and the reason matters because it " +
        "also says where the argument would fail.",
    },
    {
      kind: "note",
      date: "2026-08-24",
      body:
        "Records a trap found while checking this. The three channels are all " +
        "elements of the same H_3(q) at the same q_0, so their normal-form " +
        "nets look commensurable — net(p) ≈ 0.999, net(bare pair) ≈ 1.418, " +
        "net(M_+) ≈ 1.515. They must not be ranked that way: binding RAISES " +
        "the net, so a minimum-net rule would prefer the unbound pair to the " +
        "bound meson and no meson would ever form. The minimised functional " +
        "is the confinement SDP's optimal dual objective (the nu_SDP of the " +
        "mass invariant), not the net.",
    },
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Meson word rewrite (owner ruling \"Rewrite all\", 2026-12-01): the meson is now the Hopf class " +
        "sigma_0^{±2} (#10764). The earlier note's net(M_+) ≈ 1.515 was for the former word " +
        "(sigma_0 sigma_1)^2 sigma_1 sigma_0; the Hopf pion has net(pi+) = 1 + h ≈ 1.209. " +
        "The conclusion (the net is not the minimised functional) is unchanged.",
    },
  ],
});

import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Statement wording (owner card 2026-12-07, 'Draft all fixes as PRs'): LP/Frobenius stability was asserted without a Gram computation; it is now stated as expected but not established." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalNeutron.exists proves inhabitation by the witness with zero skein data; that 𝔫 = B_3(𝔲, 𝔡, 𝔡) is a well-defined LP-stable element of H_3(q) is not formalised." },
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "**Lean sibling proves a degenerate witness.** " +
        "`QOU.CategoricalNeutron.exists` is `Nonempty CategoricalNeutron`, " +
        "discharged by `skein_ud = skein_dd = 0` — a zero-mass neutron. As " +
        "for the proton, the statement above asserts an LP-stable element of " +
        "$H_3(q)$ while `CategoricalNeutron` carries no properties, so the " +
        "claim is *unstatable* against the type rather than merely unproved. " +
        "Blocked on the Hecke NF reduction infrastructure. Class A + " +
        "narrative audit: " +
        "`docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.",
      see: "docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md",
    },
  ],
  label: "prop:categorical-neutron-exists",
  title: "Existence of the categorical neutron",
  lean: { ref: "qou:QOU.CategoricalNeutron.exists",
    validation: "not_checked",
  },
  uses: ["def:categorical-neutron", "prop:categorical-proton-exists"],
  proofs: ["prf:categorical-neutron-exists"],
  tags: ["existence", "neutron", "baryon"],
});

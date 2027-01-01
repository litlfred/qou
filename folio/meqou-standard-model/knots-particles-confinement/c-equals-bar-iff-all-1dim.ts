import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:c-equals-bar-iff-all-1dim",
  lean: { ref: "qou:QOU.ParticleInteractions.CBar.c_equals_bar" },
  uses: ["meqou-foundations:prop:hoefsmit-seminormal-form"],
  title:
    "Charge conjugation equals the bar involution on the characters of $H_n(q)$",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Now for every n and every partition, proved in Lean (c_equals_bar): in the seminormal form " +
        "the matrix of σ_i⁻¹ at q is the matrix of σ_i at q⁻¹, entry by entry. Tits deformation is no " +
        "longer used. The Lean basis is a rescaling of Hoefsmit's (off-diagonal entries 1 and " +
        "1 + a(d)a(-d)), which does not change characters; the same entrywise identity holds in it. " +
        "The H_3(q) part over any commutative ring is c_equals_bar_H3, unchanged.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-21",
      body:
        "(Superseded 2026-12-23: the general n is now proved in Lean, without Tits deformation.) Restated. The block previously claimed that $C = \\mathrm{bar}$ holds " +
        "if and only if every irreducible representation is one-dimensional, so " +
        "only at $H_2(q)$. That claim was false: the identity also holds on $(2,1)$ of $H_3$ " +
        "(exact check: 5460 words on $(2,1)$, 0 mismatches). The label is kept " +
        "so references resolve. Scoped on 2026-11-21 to what the Lean sibling " +
        "proves: $n = 3$, $\\lambda = (2,1)$, every braid word. The " +
        "one-dimensional characters of $H_3(q)$ are formalised in the same declaration " +
        "c_equals_bar_H3, over any commutative ring with $q \\cdot q_i = 1$. The extension to every " +
        "$n$ and every $\\lambda$ by Tits deformation is written out as a remark " +
        "after the proof and is not formalised. The paragraphs that read $H_2$ as " +
        "a distinguished lepton level are removed, since nothing distinguishes it " +
        "here and the electron is $\\sigma_0\\sigma_1\\sigma_0 \\in B_3$ " +
        "(owner ruling 2026-11-21).",
    },
  ],
  tags: [
    "charge-conjugation",
    "bar-involution",
    "CPT",
    "standard-representation",
    "matter-antimatter",
    "seminormal-form",
  ],
});

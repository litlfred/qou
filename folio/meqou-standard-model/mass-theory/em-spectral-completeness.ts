import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conditions repaired (owner card answer 2027-01-02, relayed by the swarm manager; finding of an independent reader). The former hypothesis gave the braiding the eigenvalues $q^{1/2}$ and $-q^{-1/2}$ next to $\\dim_q A = [2]_q$. Naturality of the braiding against the cap allows that only for $q = 1$, so no braided category satisfied it; the algebra was right. Now a unit multiple $u\\,c_{A,A}$ satisfies $(c - q)(c + q^{-1}) = 0$ and $[2]_q$ is a unit. The conclusions stay, with the eigenvalues $q$ and $-q^{-1}$. Lean: `em_spectral_completeness_hecke` states the page; `em_spectral_completeness_two_strand` is the general algebra behind it. The notes below describe the former version. Former texts: fsh-guts retired-text/two-strand-completeness-half-power-2027-01-02." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `em_spectral_completeness` proves that over a ring with two eigenvalues whose difference is a unit there are two nonzero orthogonal idempotent $2 \\times 2$ matrices summing to the identity; that these are the central idempotents of $\\mathrm{End}_{\\mathbf{C}}(A \\otimes A)$, its freeness of rank $2$, the identification $V_- \\cong \\mathbf{1}$, and the spectral decomposition of $c_{A,A}$ are not formalised." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3): the freeness of $E$ on $\\{\\mathrm{id}, c_{A,A}\\}$ and the Hecke relation are now stated as the hypothesis (they were asserted as conclusions without proof); the identification $V_- \\cong \\mathbf{1}$ and the integer-power normalisation sentence moved to `rem:em-spectral-singlet-unit-object`. `lean.ref` moved from the $2 \\times 2$ diagonal-matrix model (which proved item 1 only, for a diagonal $c$) to `em_spectral_completeness_two_strand` in the sibling `em-spectral-completeness.lean`, which proves items 1-4 from the hypothesis over any integral domain; it supersedes the 2026-11-29 caveat." },
  ],
  label: "thm:em-spectral-completeness",
  title:
    "Two-strand spectral completeness over a commutative ring $R$",
  lean: {
    ref: "qou:QOU.Archimedean.EmSpectral.em_spectral_completeness_hecke",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-wedderburn-trace-normalisation"],
  computation: {
    engine: "python",
    script: "computations/rt_c23_singlet_sign_core.py",
    witness: "computations/rt-c23-singlet-sign-core.witness.json",
    status: "verified",
  },
  tags: [
    "spectral-completeness",
    "wedderburn",
    "central-idempotent",
    "frobenius",
    "commutative-ring",
    "two-strand",
    "gauge-channel",
    "uniqueness",
  ],
});

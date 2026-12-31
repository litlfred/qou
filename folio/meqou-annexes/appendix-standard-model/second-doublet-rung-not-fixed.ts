import { remark } from "../../schema/builders";

/**
 * No-go for the decoupling rung k_H of the second doublet H_2: no structural route fixes it,
 * so k_H is a free named integer with 1 <= k_H <= k_R and k_H = 2 is one display row.
 */
export default remark({
  label: "rem:second-doublet-rung-not-fixed",
  title: "No structural route fixes the decoupling rung of the second doublet",
  interprets: "meqou-empirics:conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture",
  uses: [
    "meqou-empirics:conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture",
    "meqou-standard-model:def:bring-resolvent",
  ],
  tags: ["appendix", "standard-model", "two-higgs-doublet", "hecke-algebra", "no-go", "named-choice"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Added on owner card tap by Carl 2026-12-26 22:48Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe), verbatim option \"Free integer, scan 1 to k_R\" on \"Record k_H as a free named integer instead of selected k_H = 2?\"; consequence on the card: \"The register lists k_H as a free named integer between 1 and k_R, with the no-go noted. The 1.691 TeV rung becomes one display row, not a selection.\" Summarises the preregistered no-go analysis K1-kH of 2026-12-26 (11 routes, sympy over Q(q)): Schur element s_(2,1) = [3]_q, e_(2,1) has denominator q^2[3]_q only; Jucys-Murphy J_2 valuations on the hook 1 (eigenvalue), 2 (Specht trace/det, quantum trace), 4 (isotypic det); bar(s^-k) = (-1)^k q^(2k) s^-k; N70 needs a torus knot; the 2HDM quartic form and tree unitarity eigenvalues are independent of m_22^2. The facts are polynomial identities; no Lean is attached to this remark. No measured value enters.",
    },
  ],
});

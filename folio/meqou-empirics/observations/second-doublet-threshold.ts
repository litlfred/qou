import { definition } from "../../schema/builders";

export default definition({
  label: "def:second-doublet-threshold",
  title: "The decoupling rung of the second Higgs doublet",
  uses: ["meqou-standard-model:thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales", "meqou-foundations:def:aether-parameter"],
  cites: ["chanowitz-ellis-gaillard1977", "buras-ellis-gaillard-nanopoulos1978"],
  tags: ["two-higgs-doublet", "bottom-quark-mass", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no computed number changed. Split from `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture`, item 2. The wording of two earlier owner taps is kept: \"UV hook state, flag its mass\" (2026-12-26 21:09:35Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7) and \"Free integer, scan 1 to k_R\" (2026-12-26 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe). Bean qou-j4nu. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-model-terms/`." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap by Carl 2027-01-01 20:47:25Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMBgLaCzd5o6imXdAMUcYd7v), verbatim option \"k_H free, show the family\" on \"k_H is proved independent; how should its two rows read?\"; consequence on the card: \"The sin²θ_W 3-stage and m̄_b rows say k_H is free (proved independent) and show the k_H = 1..k_R family with none selected. PR with the Lean and audit.\" One clause changed: \"no structural route fixes k_H\" now reads that k_H is proved independent of the premises the rows use (QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence.kH_independent; audit docs/audits/2027-01-01-selected-kH-higgs-midpoint.md)." },
  ],
});

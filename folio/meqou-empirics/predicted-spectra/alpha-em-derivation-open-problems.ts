import { remark } from "../../schema/builders";

export default remark({
  label: "rem:alpha-em-derivation-open-problems",
  title:
    "Open problems: deriving the $1.55 \\times 10^{-3}$ correction to the bare $1/\\alpha_{EM} = q[9]_q[10]_q$",
  interprets: "meqou-standard-model:prop:em-coupling-projection",
  uses: [
    "rem:em-coupling-chern-simons",
    "def:em-coupling-bring-zero-mode",
    "meqou-foundations:def:bound-to-a-line",
    "meqou-foundations:def:strand-force",
    "meqou-standard-model:def:standard-model",
    "meqou-standard-model:prop:strength-of-the-line",
  ],
  tags: [
    "alpha-em",
    "fine-structure",
    "open-problem",
    "derivation-roadmap",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card tap 2027-01-02 15:32:14Z in the session of the swarm manager, verbatim option \"Yes, add text A (Recommended)\". Section \"What the axioms say about the strength of the electric force\". Lean QOU.Electromagnetism.DurationOfMeeting (one_duration, same_duration, every_duration_allowed). Sources: docs/audits/2027-01-02-how-long-a-meeting-takes.md, docs/audits/2027-01-02-two-draft-texts-on-alpha.md (text A), docs/audits/2027-01-02-d4-weight-from-the-two-three-move.md. No number changes." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): See `alpha-em-correction-derivation-attempts.witness.json` for the full attempt log." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Reproduce every entry with\n[`alpha_em_form_comparison_probe.py`](../../../computations/alpha/alpha_em_form_comparison_probe.py)." },
    {
      kind: "status",
      body: "Items 1–2 of the earlier checklist are **resolved** by\n[`rem:photon-ir-zero-mode-bring`](#rem:photon-ir-zero-mode-bring): the\n\"3-manifold\" is the $2$-surface $M_{\\text{Bring}}$, and the photon zero-mode\ncoefficient $b_1/\\operatorname{Area} = 2g/(4\\pi(g-1)) = 2/(3\\pi)$ is proven\n(Lean `photonZeroModeShift_at_g4`, sorry-free). What remains:\n\n1. **Verify UV finiteness.** Reshetikhin–Turaev shadow-world regularisation\n should produce a finite answer (force-carrier complexity $[9]_q[10]_q$\n regularises the categorical sum, replacing the continuum momentum integral).\n2. **Compute the next-order self-energy** $\\alpha/(4\\pi)$ as a 2-loop graph\n (the $n=2$ jet order); the simplest closed forms $1/(4\\pi)$, $1/(2\\pi[2]_q)$\n are near-misses at $\\sim 0.4\\%$.\n\nThe numerical match at $5.7 \\times 10^{-8}$ is no coincidence; the leading\nmechanism is derived, with UV finiteness and the next-order term the open\nremainder.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21971 (qou-afb4; QOU.StandardModel.InfiniteVolumeLocalizationAndLandauWardBridge; " +
        "witness alpha-em-infvol-localization-and-landau-ward-probe.witness.json): first strictly positive " +
        "volume-independent L -> infinity unconditional plateau t_*^uncond(infinity) ~ 0.0035+ (> 82,000x " +
        "vs #21784, zero ln V collapse), Landau Ward-Tropp widening 4^4 crossing 4.9x to 1.273 t_phys " +
        "(34.7% margin) and 8^4 +35%, honestly isolating the remaining ~26x infinite-volume gap to " +
        "I_6(infinity) compression and multiscale block-spin.",
    },
  ],
});

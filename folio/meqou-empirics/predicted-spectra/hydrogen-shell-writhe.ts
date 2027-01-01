import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hydrogen-shell-writhe",
  renamedFrom: ["conj:hydrogen-shell-writhe"],
  proofs: ["prf:hydrogen-shell-writhe"],
  title:
    "Electron shell number from the writhe of the level word",
  tags: ["hydrogen", "shell", "writhe", "braid-word", "markov-stabilisation", "orbital"],
  lean: { ref: "qou:QOU.BringsSurface.hydrogen_shell_writhe_ruled",
    validation: "not_checked",
  },
  uses: ["meqou-standard-model:def:electron-knot"],
  cites: ["kassel2008"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Conjecture to proposition under the owner's relabelling rule of 2027-01-01. The statement is the writhe count, which the cited Lean proves. The Hopf closure rests on Markov's theorem, cited and not formalised. The orbital count is thm:two-component-seifert-orbital-and-spin-stats. The 1/n^2 energies are stated as not derived. The heading conditional on def:borromean-quark is dropped: nothing uses it. Bean qou-cj90.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (part 1 proved).** Part 1 is proved (`hydrogen_shell_writhe_ruled`): σ₀σ₁σ₀ ~ σ₁σ₀² destabilises to σ₀² (Hopf), and appended σ₂…σ_n are stabilisations; checked by hand. Parts 2–3 have no two-component construction. The \"conditional on Borromean quark\" hypothesis is a trivial local class unrelated to the claim. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-borromean-quark-carriers-trivial.lean` (`T9`) inhabits the local `BorromeanQuark` carrier with `bareMass := 1`.",
      see: "docs/audits/2026-09-04-borromean-quark-carriers-trivial.lean",
    },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Rebuilt on the ruled electron $\\sigma_0\\sigma_1\\sigma_0 \\in B_3$ (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822). Excitation is the strand-adding curl of docs/audits/2026-11-21-photon-excitation-gs-reduction.md section 4a, giving $n = w - 2$, proved in `QOU.BraidKnot.ElectronLevelWord`. The orbital count and the $1/n^2$ scaling are stated as not re-derived. The trefoil reading $n = (w-1)/2$ is kept as backup.",
    },
  ],
});

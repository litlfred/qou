import { definition } from "../../schema/builders";

export default definition({
  label: "def:borromean-quark",
  renamedFrom: ["conj:borromean-quark"],
  title:
    "Quarks as Borromean-linked unknots in the exceptional divisor",
  lean: {
    ref: "qou:QOU.Archimedean.BorromeanBaryon",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Restated from `conj:borromean-quark` to a definition (owner card 2026-12-07 17:28Z, \"Definition, mass paragraph to bin\"; bean `qou-z4ti`), following conjecture audit C (NOT-A-CONJECTURE). The block now defines the colour-tube realisation of `def:borromean-baryon` and the up/down quark as a strand weight. The mass paragraph ($m = \\mathrm{Vol}/\\hbar_q^2$, the superseded scalar density) was retired to fsh-guts (`retired-blocks/predicted-spectra/2026-12-07/borromean-quark-mass-paragraph.md`). Downstream blocks that cite it keep their own hypothesis classes; the label changed, their status did not. Open: audit C found that \"No diquark is stable\" conflicts with `conj:color-superconductivity-borromean`.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; NOT-A-CONJECTURE.** `canonical` instance inhabits the class outright (already found, 2026-09-04). m = Vol/ℏ_q² is the superseded substrate density (see skein-mass-relation deprecation). \"No diquark is stable\" conflicts with conj:color-superconductivity-borromean. Milnor link-homotopy fact is correct. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-borromean-quark-carriers-trivial.lean` (`T3`) shows the canonical `BorromeanQuark` class is inhabited outright via `is_baryon_realisation := True`.",
      see: "docs/audits/2026-09-04-borromean-quark-carriers-trivial.lean",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body:
        "**Lean carrier (re-pointed 2026-12-14).** `lean.ref` targets " +
        "`QOU.Archimedean.BorromeanBaryon`, the structure of the sibling file " +
        "that carries what this definition states: three colour-tube " +
        "assignments and a strand orientation per component. The earlier " +
        "carrier `QOU.ParticleInteractions.BorromeanQuark` held the single-wrap " +
        "`net` coefficients and the `|Δnet|·E₀` ansatz; `net` is not a " +
        "character, so that class was retired to fsh-guts " +
        "(`retired-lean/n26-character-channels`, owner card 2026-12-14 " +
        "\"Full rework in characters\"). The neutron–proton difference is now " +
        "stated through characters in `QOU.MassTheory.NucleonCharacterChannels`.",
    },
  ],
  tags: [
    "tier:keystone",
    "borromean",
    "quark",
    "unknot",
    "neutrino",
    "color-confinement",
    "exceptional-divisor",
    "hyperbolic-volume",
  ],
  cites: ["dgkmsv2013"],
  uses: [
    "prop:skein-generation",
    "rem:skein-generation-hadron-reading",
    "def:neutrino-knot",
    "prop:bn-mtc-action",
    "def:borromean-baryon",
  ],
});

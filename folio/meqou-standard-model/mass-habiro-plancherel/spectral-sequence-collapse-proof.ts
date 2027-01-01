import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-sequence-collapse",
  title: "Proof of Limit page of the GB spectral sequence for semisimple $H_n(R, q)$",
  cites: ["weibel1994"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The proof is written out instead of quoting Hochschild's theorem: the contracting homotopy of a separability family (Lean `MathlibExt.HochschildSeparableVanishing`, `FirstPage.valDiff_valHomotopy`), degree 0, and the convergence of `prop:gb-spectral-sequence`. Lean: `hecke_limit_page`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): once `def:hecke-normal-form` fixes" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): $\\sum_\\lambda \\tau(e_\\lambda) = 1$\n> ([`centre_frobenius_pairing_is_diagonal_probe.py`](../../../computations/probes/centre_frobenius_pairing_is_diagonal_probe.py))." },
    {
      kind: "note",
      date: "2026-08-16",
      body:
        "The in-prose **Gap** note (a grading of the centre by partition depth read off a proposition that stratifies by the curvature rank of words) was dated in the prose; the date moved here per the P4:date-ref voice rule. Analysis: `docs/audits/2026-08-16-three-gb-filtrations-one-name.md`.",
    },
    {
      kind: "caveat",
      date: "2026-08-26",
      body:
        "The **Frobenius duality of strata** paragraph is refuted on the centre (bean `qou-xsv8`): distinct central primitive idempotents mutually annihilate, so the pairing on idempotent-spanned strata is diagonal, not anti-diagonal. Measured exactly in ℚ(q) at n = 3 by `computations/probes/centre_frobenius_pairing_is_diagonal_probe.py`. The in-prose note states the mathematics; this records the provenance.",
    },
  ],
  uses: ["meqou-geometry-and-mass:prop:spectral-sequence-collapse", "meqou-geometry-and-mass:prop:gb-spectral-sequence"],
});

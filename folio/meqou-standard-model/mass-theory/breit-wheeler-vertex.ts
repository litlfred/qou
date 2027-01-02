import { remark } from "../../schema/builders";

export default remark({
  label: "rem:breit-wheeler-vertex",
  title: "Breit--Wheeler vertex: photon polarisation states as Hecke generators on the exceptional divisor",
  interprets: "meqou-foundations:def:exceptional-divisor",
  uses: ["meqou-foundations:def:vertex-operator", "def:photon", "prop:photon-polarization", "rem:breit-wheeler-positron-amplitude"],
  cites: [],
  tags: [
    "breit-wheeler", "photon", "polarisation",
    "pair-creation", "exceptional-divisor", "reeb-bundle",
    "hecke-generator", "trefoil",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner, 2026-12-07: \"Fix all issues and keep trying to close gaps.\" The sentence that the Hecke computation " +
        "must supply both the electron word and its mirror now cites the proved identity: the mirror-basis coefficient of " +
        "sigma0^-1 sigma1^-1 sigma0^-1 in gamma(phi)gamma(psi) equals the electron's, phi01 psi0 + phi1 psi01 " +
        "(Kazhdan-Lusztig unitriangularity; Lean `breitWheelerProduct_mirror_ce` in the sibling of def:breit-wheeler-pair-production). " +
        "Audit: docs/audits/2026-12-07-breit-wheeler-positron-amplitude.md. The selection-rule caveat below is unchanged.",
    },
    {
      kind: "caveat",
      date: "2026-11-15",
      body:
        "**Selection rule re-scoped as a model statement (owner F1(a), bean `qou-ccst`, PR #7825).** " +
        "Tree-level QED gives nonzero pair production for parallel linear polarisations: " +
        "`computations/probes/breit_wheeler_qed_linear_polarization_probe.py` (exact spin-summed |M|², " +
        "e = m_e = 1, E = 5/4, rational on-shell momenta) gives 9/2 parallel vs 25/2 perpendicular along the beam axis, " +
        "and nonzero parallel values at every point tested. The horizontal/vertical labels are qualified, not replaced " +
        "(F2 open): `QOU.StandardModel.PolarizationHecke.no_automorphism_to_orthogonal_pair` and " +
        "`computations/probes/polarization_axes_h3_probe.py` (Bloch cos θ = −(q⁴+1)/(q²+1)²).",
    },
  ],
});

import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The Lean carrier states the identity as a hypothesis and does not compute the sum from the braid word." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (was prop:photon-threading-mass) under the owner standing rule of 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", case (1): no real proof. The only Lean declaration, photon_threading_mass, rewrites with the PhotonThreadingMassContext fields crossing_energy_eq and mass_energy_equiv, which together are the claim; the reduction cost is not computed from the braid word and there is no narrative proof. The lean.ref now names that class as the carrier of the conjectured identity. Tracking bean qou-j9b5. Dependents updated: rem:photon-threading-mass-interpretation, the intro of the gravitational Julia-Hausdorff section and the Feynman dictionary now read the identity as conjectural." },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "Scope: the Lean declaration `photon_threading_mass` rewrites with the `PhotonThreadingMassContext` fields `mass_energy_equiv` and `crossing_energy_eq`, so it assumes the identity rather than proving it; the reduction-cost sum is not computed from the braid word. The statement has no narrative proof for the same reason. Owner card 2026-12-07T14:42:24Z.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean sibling's claim is " +
        "`E_H = |q - q⁻¹| * (Finset.range n_steps).sum (fun i => c_w_abs i)` — " +
        "an **absolute value**, which needs an ordering on the base ring, " +
        "together with the `PhotonThreadingContext` fields `m_H` (a hadron " +
        "mass) and `E_H` (a crossing energy). Both the `abs` and the " +
        "physical-observable reading put this on the archimedean side: `|·|` " +
        "has no generic-`CommRing` counterpart, and a mass in MeV is `ℝ` by " +
        "meaning (§7c). The `c_w_abs` coefficients are likewise magnitudes. " +
        "Not a gratuitous specialisation.",
    },
  ],
  label: "conj:photon-threading-mass",
  tracking: ["qou-j9b5"],
  lean: { ref: "qou:QOU.Information.PhotonThreadingMassContext" },
  title: "Mass as photon threading cost",
  tags: [
    "mass",
    "photon",
    "groebner-shirshov",
    "hecke",
    "braid",
    "yekutieli",
    "speed-of-light",
  ],
  uses: ["def:mass-identity", "thm:groebner-shirshov-energy"],
});

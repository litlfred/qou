import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Owner card tap 2026-12-31, relayed by swarm manager #2, verbatim option \"A One term (Recommended)\" (\"The definition keeps only ν_q·Δv and drops the stress term. The three-dimensional version keeps only the stress form, which equals it at constant density. No later number changes.\"): the equation keeps the single viscous term ν_q Δ_q v; the stress σ_q (coefficient ħ_q ρ, declared in Ω²(A)) is dropped. With both terms the effective viscosity was 3ν_q for constant ρ and δ_q v = 0, and σ_q ∈ Ω²(A) was ill-typed (probe computations/probes/qns_viscous_terms, V1–V5). The pre-edit text is in fsh-guts retired-text/q-navier-stokes-viscous-terms-2026-12-31. No number changed (bean qou-ep3y item 2)." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean sibling's content *is* an ordering " +
        "claim: `q_viscosity_pos {q : ℝ} (hq : 1 < q) : 0 < (1 - q⁻¹) / 2`. " +
        "The proof runs `inv_pos`, `nlinarith`, `linarith` — it derives " +
        "`q⁻¹ < 1` from `1 < q` and concludes strict positivity of the " +
        "kinematic viscosity `ν_q`. Strip the ordering and nothing remains: " +
        "\"for `q > 1` the dissipation is genuine, and vanishes at `q = 1` " +
        "(Euler limit)\" is the whole statement. `ν_q` is moreover a physical " +
        "viscosity. Per the §7c table (\"Ordering `0 < q` → `ℝ`\") this is the " +
        "archimedean side of the wall by construction.",
    },
  ],
  label: "def:q-navier-stokes",
  defines: ["q-navier-stokes"],
  title: "$q$-deformed Navier--Stokes equation",
  cites: ["saint-venant1843"],
  lean: {
    ref: "qou:QNavierStokes",
    validation: "not_checked",
  },
  uses: [
    // The quantum Euler equation this definition adds dissipation to; the
    // opening sentence introduces the block as exactly that extension.
    "rem:madelung-fluid",
    // The viscosity sentence: nu_q is Nelson's D of the q-Schroedinger
    // equation, read in the q-connection chart, in units with c_q = 1.
    "meqou-foundations:rem:schrodinger-jet-coaction",
    "meqou-foundations:ex:q-connection",
  ],
  tags: ["navier-stokes", "q-deformation", "dissipation", "fluid-dynamics"],
});

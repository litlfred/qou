import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass",
  renamedFrom: ["conj:topological-mass"],
  proofs: ["prf:topological-mass-splitting"],
  title: "How the mass splits along the brane tower",
  tags: ["mass", "topological-decomposition", "descent-involution"],
  lean: { ref: "qou:MathlibExt.AugmentedMassSplit.topological_mass_every_item",
    validation: "leanok",
  },
  uses: [
    "def:mass-identity",
    "meqou-foundations:def:recursive-brane-tower",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: MathlibExt.AugmentedMassSplit.topological_mass_every_item (MathlibExt/AugmentedMassEveryItem.lean); before, it named mass_split only. New in one theorem: items 1 to 3, the two levels on which the degree condition holds, the dual numbers and the first-order level over R[t, 1/t]. Axioms propext, Classical.choice, Quot.sound at most. Issue #21388." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "**Conjecture replaced by a proposition (bean qou-tmeq).** The conjecture set the mass of every cycle equal to the sum of the norms of a descended trace and of transient traces. By def:mass-identity the mass is a ring element J(uϱ). On a level B over A whose form does not vanish on the new part, for example a nondegenerate form with a unit density, the mass is not a function of these traces: a transient cycle of nonzero mass changes the mass and no trace. So the equality fails. For the trace value the equality holds, on the full tower and for A of any rank (before: one step cut at first order, A of finite rank). Lean: MathlibExt/AugmentedMassSplit.lean, mass_split; the degree hypothesis is proved for the polynomial algebra (mvPolynomial_raises) and for a level cut at first order (raises_of_sq_zero). The link to computations/mass-from-q-symbolic.py is dropped: that script evaluates Vol(K)/ħ_q², not this statement.",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "Demoted from `thm:topological-mass` (owner, 2026-11-20, on PR #8526; bean qou-27ys). The blind round-trip audit (docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md, B08) found that kind, Lean and proof made three different claims. The kind was `theorem`. The `lean.ref` (`QOU.Torsion.mass_decomposition_categorical`) concluded the equality by projecting a field of an assumed context class. Both proof blocks established only the upper bound. That bound is now [prop:topological-mass-upper-bound](#prop:topological-mass-upper-bound). The equality is open: orthogonality of the splitting gives additivity of squared norms, not of norms.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "Equivalent form (owner-approved D1/D2, 2026-11-20; bean qou-27ys). The conjecture is equality in the triangle inequality. `QOU.Torsion.mass_decomposition_eq_iff` (PR #8581, sorry-free) proves it holds if and only if the descended trace value and every transient trace value lie pairwise on a common ray, in any strictly convex real normed space. For real values this means they share a sign; for complex values, that they share a phase. `QOU.Torsion.norm_add_lt_of_inner_eq_zero` proves that two non-zero orthogonal pieces give a strict inequality. So orthogonality of the splitting cannot be the route to equality, and the earlier sentence saying it was has been replaced. The only producer that evaluates the pieces separately (`computations/mass_endomorphism.py::mass_from_tower`) gives all-positive signed pieces for the electron, proton and neutron at the proton pin (`computations/probes/topological_mass_ray_alignment_probe.py`). That is scope (a) and weak: the producer defines mass as a sum of norms.",
    },
  ],

});

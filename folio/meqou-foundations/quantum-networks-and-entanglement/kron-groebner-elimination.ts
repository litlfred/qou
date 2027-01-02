import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kron-groebner-elimination",
  lean: {
    ref: "qou:MathlibExt.Electrical.KronGroebnerElimination.kron_groebner_elimination_full",
  },
  title:
    "Kron reduction as commutative Buchberger elimination, and the Gröbner–Shirshov circuit dictionary",
  uses: [
    "def:electrical-network",
    "prop:kron-reduction",
    "prop:kennelly-stellar-exact",
    "def:hecke-normal-form",
  ],
  cites: [
    "buchberger2006",
    "dorfler-bullo2013",
    "kennelly1899",
    "lam-pylyavskyy2015",
    "shirshov1962",
    "kangleeleeoh2002",
  ],
  proofs: ["prf:kron-groebner-elimination"],
  tags: [
    "electrical-network",
    "kron-reduction",
    "groebner-basis",
    "groebner-shirshov",
    "kennelly",
    "schur-complement",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Epic qou-ijm3 / bean qou-h8wz; owner insight & directive 2026-12-01 (\"solving all those circuit equations is really just a hidden GB calculation ... prove all your assertions on circuits in such and put in paper on networks\"). Lean, sorry-free over `[CommRing R]` and `[Field K]` (`0` `ℝ`/`ℂ` imports, standard axioms propext/Classical.choice/Quot.sound only): `MathlibExt/Electrical/KronGroebnerElimination.lean` (`buchberger_kcl_spoly_mem_ideal`, `cleared_kron_degree_identity`, `buchberger_kcl_spoly_eq_cleared_kron`, `buchberger_kcl_spoly_eliminates_phi0`, `buchberger_kcl_elimination_eq_kron_schur`, `ohm_kcl_series_elimination`, `buchberger_degree2_series_resistance`, `ohm_kcl_quadratic_elimination`, `kennelly_cleared_spoly`, `kennelly_delta_to_star_exact`, `block_kcl_elimination_eq_dirichlet_to_neumann`, `kron_groebner_elimination_package`). 2026-12-07: `kron_groebner_elimination_full` (same file) states all four items in the asserted generality (items 1, 3 cleared and 4 over `[CommRing R]`, items 2 and 3 divided over `[Field K]`) and is now the `lean.ref`; the package keeps its field-only summary. Standard axioms.",
    },
  ],
});

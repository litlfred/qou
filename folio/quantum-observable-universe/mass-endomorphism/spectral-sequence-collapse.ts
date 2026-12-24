import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spectral-sequence-collapse",
  title: "Limit page of the GB spectral sequence for semisimple $H_n(R, q)$",
  uses: ["prop:gb-spectral-sequence"],
  cites: ["weibel1994"],
  lean: {
    ref: "qou:QOU.BraidKnot.FirstPage.PermLength.hecke_limit_page",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "`provedIn` removed: the Lean theorem named in `lean.ref` proves the whole statement and `prf:spectral-sequence-collapse` now proves the vanishing theorem instead of quoting it.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` now points at `hecke_limit_page` (`lean/BraidKnotOctonion/GBSpectralSequenceLimitPage.lean`), which proves the whole statement for the length filtration, over any commutative ring $R$ in which $H_n(R, q)$ has a separability element: every positive-degree cocycle of the filtered Hochschild complex is a coboundary, the late pages are zero in every positive total degree, and in total degree $0$ they are $(Z(A) \\cap F^p)/(Z(A) \\cap F^{p+1})$. `exists_isSeparabilityFamily_hecke` proves separability when $q$ and every $1 - q^m$, $m \\neq 0$, are units and the content power sums of different partitions differ by a unit; over a field of characteristic $0$ with $q \\neq 0$ not a root of unity the last condition is `contentPowSum_separates`. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. The statement is corrected: it had put the whole centre in the single bidegree $(0, 0)$, but total degree $0$ is spread over the bidegrees $(p, -p)$ (at $n = 3$ the three central classes have filtration degrees $0, -2, -3$), and only the associated graded of $Z(A)$ appears. Bean qou-tjpl. This supersedes the scope in the notes below.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "lean.ref now points at MathlibExt.HochschildSeparableVanishing.separable_hochschild, which proves the two cited algebraic inputs exactly as cited, over any commutative ring R: for an R-algebra A with a separability element e = sum_i a_i (x) b_i (sum_i a_i b_i = 1, x e = e x), HH^{k}(A, A) = 0 for every k >= 1 (weibel1994 §9.2), by the contracting homotopy s f (x_1, ..., x_n) = sum_i a_i f(b_i, x_1, ..., x_n) with delta s + s delta = id; and HH^0(A, A) is isomorphic to the centre Z(A) (weibel1994 §9.1, via hh0CohomEquivCenter). The split endomorphism algebras End_R(R^m) satisfy the hypothesis (end_isSeparabilityFamily), so the statement is not vacuous. No new axioms. The bounded-filtration convergence step (weibel1994 §5.5) and the separability of H_n(R, q) itself are not formalised; the block stays cited.",
    },
    {
      kind: "note",
      date: "2026-12-09",
      body: "provedIn (result-completeness case c): for a separable R-algebra A = H_n(R, q) over a field R, Hochschild's theorem gives HH^k(A, A) = 0 for k >= 1 (weibel1994, §9.2) and HH^0(A, A) = Z(A) (weibel1994, §9.1), so any bounded filtration spectral sequence abutting to HH^*(A, A) (weibel1994, §5.5) has E_infty concentrated in total degree 0.",
    },
    {
      kind: "note",
      date: "2026-11-21",
      body: "`lean.ref` removed. It pointed at `QOU.WedderburnMass.centralIdempotent_idem` (`e * e = e`), which does not state this block's claim (sidecar review, PR #8106). The Lean sibling keeps that lemma and its GAP comment; no Lean declaration states the limit-page claim yet.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "`uses` repointed from the curvature-rank stratification (now `conj:curvature-rank-gb-stratification`) to `prop:gb-spectral-sequence` (bean `qou-6qbv`). The statement and its proof use only the spectral sequence of the filtered Hochschild complex and Hochschild's vanishing theorem for separable algebras; the stratification is cited only in the proof's corollary paragraph. With the length filtration the statement is consistent with the exact $n = 3$ computation: $E_\\infty$ is the rank-3 centre in degree $0$ while $d_2$ and $d_4$ are nonzero, so the sequence does not collapse at $E_1$ or $E_2$.",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The statement said the GB spectral sequence collapses at $E_1$, and the proof's practical consequence said all differentials vanish. Vanishing of $\\mathrm{HH}^k$ for $k \\geq 1$ only fixes the limit page ($E_\\infty$ concentrated in total degree 0); it does not force $d_r = 0$. Also: the statement now requires $R$ a field with $H_n(R,q)$ semisimple and separable; the vanishing theorem is Hochschild's for separable algebras, not Whitehead's lemma; and the Lean docstring's `Σ w_λ = 1` was corrected to the classical weights only.",
    },
    {
      kind: "status",
      date: "2026-08-26",
      body:
        "**The Lean does not prove this block's statement.** The `.md` asserts " +
        "the GB spectral sequence collapses at `E_1` with everything in `Z(A)`. " +
        "The Lean sibling proves `e * e = e` — the `SemisimpleAlgebra.e_idem` " +
        "class field — and nothing more. It was named " +
        "`spectral_sequence_collapses_to_centre` until 2026-08-26; it is now " +
        "`centralIdempotent_idem`, so the name no longer overstates it.\n\n" +
        "The underlying mathematics is not in doubt for the finite Hecke " +
        "algebra: `H_n(R,q)` is semisimple at generic `q`, so Whitehead's lemma " +
        "gives `HH^k = 0` for `k >= 1`. What is missing is a Lean *statement*, " +
        "and two things block writing one — Mathlib has no Hochschild-cohomology " +
        "framework, and there is no defined filtration to collapse (all three " +
        "corpus readings of `J^bullet` are excluded).\n\n" +
        "**Open question this block does not settle:** whether it should stay a " +
        "`proposition`. Demoting it to `conjecture` would be honest but would " +
        "propagate under §3b to every consumer. That is an author call, tracked " +
        "in bean `qou-cq5g`.",
      see: "docs/audits/2026-08-25-spectral-sequence-is-a-no-go-not-a-tool.md",
    },
  ],
});

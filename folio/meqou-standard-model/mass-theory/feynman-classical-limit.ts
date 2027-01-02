import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:feynman-classical-limit",
  renamedFrom: ["conj:feynman-classical-limit"],
  lean: { ref: "qou:QOU.SchurWeyl.MarkovTraceAtOne.tr_word", validation: "validated" },
  title: "At $q = 1$ the Markov trace counts the cycles of the permutation",
  tags: ["path-integral", "feynman", "classical-limit", "hecke-degeneration"],
  uses: ["meqou-foundations:rem:hecke-algebra-from-braiding"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): items 1, 2 and the trace part of 5 are proved and form the block; items 3, 4 and the rest of 5 moved to rem:feynman-classical-limit-reading. Lean: toPerm (item 1), tr_word (item 2), two_pow_mul_tr_word (item 3)." },
    { kind: "status", date: "2027-01-01", body: "The block this one is conditional on was split under the owner's card of 2027-01-01 (\"A Yes, one rule (Recommended)\"): the case of rational structure constants is now `prop:classical-limit-stpart` (proved), and the functor statement is the reading `rem:classical-limit-functor-question`. This block stays a conjecture; its condition now points at the reading. Whether items 1, 2, 4 and 5, which are statements about rational structure constants, can be restated as a proposition is not decided here." },
    { kind: "note", date: "2026-12-23", body: "Item (1), T_i^2 = 1 at q = 1, is now the theorem `QOU.SchurWeyl.Hecke.σ_sq_eq_one_at_one` on Hecke K 1 1 n over any commutative ring. The field `symmetric_degeneration` of `ClassicalLimitDegeneration` was removed: its hypothesis q = 1 contradicts the generic parameter's q^1 ≠ 1, so it held vacuously (carrier hygiene, bean qou-szd6)." },
    { kind: "note", date: "2026-12-15", body: "Proved sub-result for item 2 (q = 1 side): with F(w) the number of two-colourings f with f ∘ w = f, so F(w) = 2^{c(w)}, the function w ↦ F(w)/2^n on S_n is a class function (`QOU.MassTheory.ClassicalMarkovTrace.F_conj`) and satisfies the Markov step with z = 1/2: 2·F(w·(a b)) = F(w) when w fixes the new strand b (`F_mul_swap`). By Ocneanu's uniqueness of the Markov trace with given z, it is the trace at z(1) = 1/2 named in item 2. The limit q → 1 itself (and prop:classical-limit-stpart) is not part of this sub-result. Owner card tap 17:32:25Z 2026-12-15, verbatim option \"That, plus bin refuted blocks\" (issue #14945)." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:classical-limit-stpart` (owner: propagation runs both ways). Flip back when `conj:classical-limit-stpart` is proved." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-undecided-carrier-witnesses.lean` inhabits the sibling `ClassicalLimitStpart` carrier via the constant function `fun _ => 1`.",
      see: "docs/audits/2026-08-24-undecided-carrier-witnesses.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "Item 2 previously said z → 0 and that tr_M degenerates to the augmentation ε. Both were wrong: under convention D, z(1) = 1/2 and the limit trace is 2^{-(n-c(w))}; ε is the z = 1 trace and z → 0 gives δ_{w,1}. Item 5 said every closure becomes the unknot; the value depends on the number of components. Still open for the weak-proofs pass: the class `ClassicalLimitStpart` asserted only that a constant function ℕ → ℝ equal to 1 exists, which is trivially true. Fixed 2026-11-16: the class now takes the Jones evaluator as a parameter and requires `jones K 1 = 1` for every knot; `classicalLimitStpart_not_trivial` shows it is not inhabited by every evaluator. The standard-part identification itself is still not encoded.",
    },
  ],
});

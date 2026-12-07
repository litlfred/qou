**Proof.** The horizon is, by definition, the set of degree-$0$ data whose truth
cannot be accessed, so to show that it is nonempty it is enough to exhibit one
such datum. The theorem gives two independent ways to do that, one formal and
one physical, and either alone suffices. The proof checks that each witness
meets the definition and says what each rests on.

*Formal witness.* A Turing-complete aether can encode the arithmetic of the
natural numbers, because a universal machine can run any proof checker. For a
consistent, recursively axiomatised theory that interprets that arithmetic,
Gödel's first incompleteness theorem gives a sentence that the theory neither
proves nor refutes. Its truth value, read off the aether, is a degree-$0$
datum that is not formally provable, so it is inaccessible. In the Lean
statement `QOU.Information.geometry_of_incompleteness` the unprovability is
taken as a hypothesis, $\neg\,\mathrm{formallyProvable}$; it is not derived from
the aether there.

*Physical witness.* For the boundary family, extracting the datum requires
reading the full skein resolution tree, which has $3^{3n}$ leaves. A device of
bandwidth $B$ reads at most a polynomial number of bits per step by
[the bandwidth bound](#prop:p-bandwidth-bound), so its step count is at least
$3^{3n}$ divided by a polynomial, which grows faster than every polynomial. The
datum is therefore physically inaccessible. This leg is proved in Lean
(`qou_physical_intractability_unconditional`, using `superPoly_two_pow`). It
bounds the naive reading of the whole tree, not every possible algorithm.

*Conclusion.* Each witness is an inaccessible degree-$0$ datum, so the horizon
$V(\mathfrak h)$ contains a point and the degree-$0$ sections vanish there,
which is `horizon_nonempty`. The identification of this region with a
black-hole event horizon is interpretation and is not proved. $\square$

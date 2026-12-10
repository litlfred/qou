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
datum that is not formally provable, so it is inaccessible. Unprovability enters explicitly as the formal hypothesis on the sentence rather than being derived internally from the aether.

*Physical witness.* For the boundary family, the direct way to extract the
datum reads the full skein resolution tree, which has $3^{3n}$ leaves. A device
whose [information bandwidth](#def:information-bandwidth) is a fixed $B$ bits
per step, and which reads every leaf, needs at least $3^{3n}/B$ steps, and this
grows faster than every polynomial in $n$. The datum is therefore physically
inaccessible to such a device. Taking both conditions on the device as explicit hypotheses bounds exhaustive reading of the whole tree rather than every conceivable algorithm.

*Conclusion.* Each witness is an inaccessible degree-$0$ datum, so the horizon
$V(\mathfrak h)$ contains a point and the degree-$0$ sections vanish there. The identification of this region with a
black-hole event horizon is interpretation and is not proved. $\square$

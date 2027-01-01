A degree-$0$ datum is inaccessible when it is formally unprovable or
physically intractable. The theorem gives one witness of each kind, and either
alone shows that inaccessible data exist. The proof checks that each witness
meets the definition and says what each rests on.

*Formal witness.* Suppose a consistent, recursively axiomatised theory that
interprets arithmetic is encoded in the aether. Gödel's first incompleteness
theorem gives a sentence that the theory neither proves nor refutes. Its truth value, read off the aether, is a degree-$0$
datum that is not formally provable, so it is inaccessible. Unprovability enters explicitly as the formal hypothesis on the sentence rather than being derived internally from the aether.

*Physical witness.* For the boundary family, the direct way to extract the
datum reads the full skein resolution tree, which has $3^{3n}$ leaves. A device
whose [information bandwidth](#meqou-geometry-and-mass:def:information-bandwidth) is a fixed $B$ bits
per step, and which reads every leaf, needs at least $3^{3n}/B$ steps, and this
grows faster than every polynomial in $n$. The datum is therefore physically
inaccessible to such a device. Taking both conditions on the device as explicit hypotheses bounds exhaustive reading of the whole tree rather than every conceivable algorithm.

*Conclusion.* Each witness is an inaccessible degree-$0$ datum, and the physical
witness uses no hypothesis on provability, so inaccessible degree-$0$ data exist
under the reading hypothesis alone. $\square$

Six things are put in, and the rest of the general theory is read off them. Three belong to every universe: a time operator, a frame, and an integral. The other three belong to a strand: an antistrand, a crossing with two eigenvalues, and a volume form. This page says what comes from where. Unless it says otherwise, a statement holds over every commutative ring, and its page lists the exact hypotheses.

**Time.** A [quantum universe](#def:quantum-universe) has a time operator $T$. This is an axiom. Two strands turn together as each one alone and then once around each other, so the double crossing comes from $T$. For many strands nothing new appears: [the time of the whole is made from the times of singles and pairs](#thm:lantern-relation).

**The aether.** The second axiom is the frame. It is one object $A$ on which every strand can be looked at. The [strands then determine the aether](#prop:strands-determine-aether) together with its product and its coproduct $\Delta$, so these are not further choices.

**Antistrand, cap and cup.** In an [observable universe](#def:quantum-observable-universe) every strand has an antistrand, and the pair can appear from the vacuum and close back to it. This is assumed. After transcription the antipode of the aether [is a consequence](#prop:tannaka-krein-equivalence): it is the passage from a strand to its antistrand, read on $A$.

**The integral.** Its existence is part of the last axiom. It is then [unique once its value on the unit is fixed](#prop:haar-integral-facts), if that value is invertible, and the antipode does not change it.

**The parameter $q$ and exclusion.** Let the crossing of a strand with itself have two eigenvalues, $rq$ and $-rq^{-1}$. This is the assumption that makes it a [Hecke strand](#def:hecke-strand). The [exterior states](#prop:two-eigenvalue-strand) come from the second eigenvalue: on them every crossing of neighbours is $-rq^{-1}$. At $q = r = 1$ this is the exclusion principle.

**The Dirac operator of a strand.** The two eigenvalues also give two maps, $d$ and $\partial$, that move one strand between the symmetric and the exterior side. Their sum is an odd Dirac operator, and [its square counts the strands](#prop:koszul-dirac). No volume form is needed for this.

**The volume form.** A [fundamental strand](#def:fundamental-object) of degree $k$ has a volume form: $k$ copies of it close to the vacuum. This is the last input, and much follows from it.

- *The size.* The closed strand has [the value $r^{-1}q^{-k}[k]$](#prop:strand-dimension-duality).
- *The antistrand.* It is [made of $k - 1$ strands](#prop:strand-dimension-duality).
- *The scale of the crossing.* It is not free: $r^{-1}$ is [a $k$-th root of $q$](#thm:volume-form-root-of-q).
- *The number of states.* It is [at most $k$](#prop:fundamental-strand-degree), and exactly $k$ for $k = 2$ and $k = 3$. Whether it is exactly $k$ for every larger degree is open.
- *The laws of motion.* They are [the places where the volume form is stationary](#thm:volume-form-stationary).

**Phase and force.** A strand acts on any other by going around it. When the vacuum splits off from strand and antistrand, this action is [a phase plus a force](#prop:phase-or-force). A line has only a phase, and this phase is what is called a charge. For two independent strands the [exterior states multiply](#prop:exterior-states-of-a-sum).

**Traces and mass.** Closing every strand of a braid gives a number, its [quantum trace](#thm:braid-closure-quantum-trace). The [mass of a closed braid](#meqou-geometry-and-mass:thm:mass-of-a-closed-braid) is this trace. That the number is an inertial mass is an identification, not a theorem.

**Hyperbolic volume.** It is not one of the six inputs, and it does not follow from the volume form. It is the rate at which traces with many colours grow at roots of unity. This is [proved for the figure-eight knot and the Borromean rings](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture) and open for a general link. For the figure-eight knot the same traces lead to [a class in the Bloch group](#prop:pre-archimedean-figure-eight-bloch-class).

Two groups of words are easy to confuse. The *volume form* is a map, the *quantum size* $[k]$ is an element of the ring, and the *hyperbolic volume* is a limit. The *dual* exchanges a strand and its antistrand, the *antipode* is the same step on the aether, and the [*bar involution*](#def:bar-involution) is the mirror image, $q \mapsto q^{-1}$.

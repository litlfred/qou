[The vertex conjecture](#conj:vertex-is-exceptional-divisor) has three clauses: localisation, confinement and completeness. The following gives a small model of two of their features, fixing the base and obeying the Skein relation on the fibre, and shows what the third clause cannot mean.

*A model of localisation.* Let $R$ be a commutative ring with $q$ invertible. On triples $(b, u, v) \in R^3$ put

$$
  T(b, u, v) = (b,\; qu,\; qu - q^{-1}v), \qquad T^{-1}(b, u, v) = (b,\; q^{-1}u,\; qu - qv).
$$

These maps are inverse to each other. They fix $b$, so they preserve the locus $b = 0$, and on the coordinates $u, v$ they satisfy $T - T^{-1} = q - q^{-1}$ (`fibreHecke_satisfies_localisation_invertibility_and_skein`). Reading $b$ as the base coordinate and $b = 0$ as the exceptional divisor, one crossing acts on the fibre alone and obeys the Skein relation there. A map that shifts $b$ would violate localisation. The model stops there. $T$ acts by the same map on every fibre, so it is not supported on $b = 0$ as the first clause asks, and no trace is modelled, which the second clause needs.

*A limit on completeness by braids.* A composite of injective maps is injective. Crossings are invertible, so no braid word acts as a map that sends two different states to one. A statement that braid words alone produce every map between states is therefore false as soon as there are two states. The conjecture avoids this by restricting to $U_q(\mathfrak{sl}_2)$-module maps and by admitting cups, caps and linear combinations.

*The divisor.* The self-intersection $E^2 = -1$ of the exceptional divisor of a blown-up point on a surface and its orthogonality to the pullback of a divisor are standard \cite{hartshorne-1977}. The Lean statement records them as arithmetic in the lattice spanned by $E$ and the pullback of a line. It does not connect them with the operators above.

*What stays open.* The Lean class `ExceptionalDivisorQuantumNumberCompletenessPremise` takes a list of maps that preserve a chosen subset and a chosen projection, and asks that every map called admissible be a composite of them. The word admissible is a parameter of the class. No instance is given.

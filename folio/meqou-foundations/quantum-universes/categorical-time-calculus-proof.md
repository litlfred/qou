Everything follows from two facts. The time operator $T$ is natural, and the balancing axiom writes one turn of a pair as one meeting together with one turn of each part. The meeting time is natural too, so all these factors commute.

*Items 1 and 2.* An automorphism of the identity functor is by definition natural, and $T^{n}$ is one, which is item 1. The unit is where balancing has no room to act: $T_{\emptystrand} = \mathrm{id}$, so all its powers are the identity, and braiding past $\emptystrand$ is a composite of unit isomorphisms, so going around it and coming back is the identity.

*Item 3.* For $n = 1$ this is the balancing axiom $T_{X \otimes Y} = M_{X,Y} \circ (T_X \otimes T_Y)$. The braiding is natural in both variables, so $M_{X,Y}$ commutes with $f \otimes g$ for all endomorphisms $f$ and $g$, in particular with $T_X \otimes T_Y$. The two factors commute, hence the $n$-th power of the product is the product of the $n$-th powers, for negative $n$ as well.

*Item 4.* Apply balancing twice to $T_{(X \otimes Y) \otimes Z}$ and twice to $T_{X \otimes (Y \otimes Z)}$. Each side becomes its two meetings together with the same product $T_X \otimes T_Y \otimes T_Z$. Naturality of $T$ along the associator says the two sides agree, and the invertible product of single turns cancels. The meeting time is therefore associative because the turn of a triple does not see the bracketing.

*Item 5.* The equation $\beta_{Y,X} \circ \beta_{X,Y} = \mathrm{id}$ says exactly that $\beta_{X,Y}$ is the inverse of $\beta_{Y,X}$.

*Item 6.* In $T_{X \otimes Y}^{-1} \circ T'_{X \otimes Y}$ both factors contain the same meeting time $M_{X,Y}$, which commutes with everything of the form $f \otimes g$ and cancels. What remains is $T_X^{-1}T'_X \otimes T_Y^{-1}T'_Y$.

*Item 7.* Inverting the balancing axiom gives $T_{X \otimes Y}^{-1} = M_{X,Y}^{-1} \circ (T_X^{-1} \otimes T_Y^{-1})$, using again that the factors commute. The inverse of $M_{X,Y}$ is $\beta_{X,Y}^{-1} \circ \beta_{Y,X}^{-1}$, the double braiding of $\bar\beta$, so this is the balancing axiom for $\bar\beta$ and $T^{-1}$.

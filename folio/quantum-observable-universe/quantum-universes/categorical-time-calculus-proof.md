*Items 1 and 2.* An automorphism of the identity functor is by definition natural, and $\theta^{n}$ is one, which is item 1. The unit is where balancing has no room to act: $\theta_{\mathbf{1}} = \mathrm{id}$, so all its powers are the identity, and braiding past $\mathbf{1}$ is a composite of unit isomorphisms, so going around it and coming back is the identity.

*Item 3.* For $n = 1$ this is the balancing axiom $\theta_{X \otimes Y} = T_{X,Y} \circ (\theta_X \otimes \theta_Y)$. The braiding is natural in both variables, so $T_{X,Y}$ commutes with $f \otimes g$ for all endomorphisms $f$ and $g$, in particular with $\theta_X \otimes \theta_Y$. The two factors commute, hence the $n$-th power of the product is the product of the $n$-th powers, for negative $n$ as well.

*Item 4.* Apply balancing twice to $\theta_{(X \otimes Y) \otimes Z}$ and twice to $\theta_{X \otimes (Y \otimes Z)}$. Each side becomes its two meetings together with the same product $\theta_X \otimes \theta_Y \otimes \theta_Z$. Naturality of $\theta$ along the associator says the two sides agree, and the invertible product of single turns cancels. The meeting time is therefore associative because the turn of a triple does not see the bracketing.

*Item 5.* The equation $\beta_{Y,X} \circ \beta_{X,Y} = \mathrm{id}$ says exactly that $\beta_{X,Y}$ is the inverse of $\beta_{Y,X}$.

*Item 6.* In $\theta_{X \otimes Y}^{-1} \circ \theta'_{X \otimes Y}$ both factors contain the same meeting time $T_{X,Y}$, which commutes with everything of the form $f \otimes g$ and cancels. What remains is $\theta_X^{-1}\theta'_X \otimes \theta_Y^{-1}\theta'_Y$.

*Item 7.* Inverting the balancing axiom gives $\theta_{X \otimes Y}^{-1} = T_{X,Y}^{-1} \circ (\theta_X^{-1} \otimes \theta_Y^{-1})$, using again that the factors commute. The inverse of $T_{X,Y}$ is $\beta_{X,Y}^{-1} \circ \beta_{Y,X}^{-1}$, the double braiding of $\bar\beta$, so this is the balancing axiom for $\bar\beta$ and $\theta^{-1}$.

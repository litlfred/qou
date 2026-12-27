**The two curls.** Write each crossing as a combination of the two ways to join its four ends. The term $1$ leaves two parallel strands, and these close to two parallel copies of the circle, with value $z^2$. The term $e$ turns the strands back on themselves, and it closes to one small circle that bounds a disc wherever the braid is closed, with value $\delta$. Closing is linear, so $\sigma = q - e$ closes to $q z^2 - \delta$ and $\sigma^{-1} = q^{-1} - e$ closes to $q^{-1} z^2 - \delta$. The relation $e^2 = \delta e$ is what makes the two crossings inverse to each other: $(q - e)(q^{-1} - e) = 1 - \delta e + e^2 = 1$.

**What removability asks.** Removing a curl leaves one strand, which closes to $z$. Reading the closure up to framing allows a factor $q^{2}$ for one sign of the curl and $q^{-2}$ for the other. The two requirements are
$$
  q z^2 - \delta = q^2 z, \qquad q^{-1} z^2 - \delta = q^{-2} z .
$$
One of them alone is a quadratic equation with a second root: the first factors as $(z - \delta)(q z + 1) = 0$ and the second as $(z - \delta)(q^{-1} z + 1) = 0$. The extra roots $-q^{-1}$ and $-q$ differ, so asking for both signs should leave only $z = \delta$. To see this without dividing, remove the quadratic term. Multiply the second equation by $q$, the first by $q^{-1}$, and subtract. The terms in $z^2$ cancel, and what remains is
$$
  -(q - q^{-1})\,\delta = -(q - q^{-1})\, z ,
$$
which is $(q - q^{-1})(z - \delta) = 0$.

**The converse.** Put $z = \delta$ in the factored forms. Both vanish, so both curls can be removed. This is the usual case of a closure drawn in a disc.

**A loop round a hole.** Let $\gamma$ be a simple loop on Bring's surface that does not separate it. Then some closed curve $\eta$ meets $\gamma$ exactly once. For a link diagram on the surface, count the crossings with $\eta$ modulo $2$. The rules that define the skein value of a link never change this parity. Resolving a crossing keeps the same edges and only joins them differently. A small circle can be taken away from $\eta$. The second and third Reidemeister moves happen in a disc, and moving $\eta$ across a crossing or an arc changes the count by an even number. So the skein value of a link splits into an even part and an odd part, and the rules hold in each part separately.

One strand along $\gamma$ is odd. A curl along $\gamma$ is made of two strands, so it is even. A nonzero even value is never a multiple of an odd one, so it remains to see that the curl does not vanish. For this, forget the surface and take Kauffman's bracket of the diagram. It obeys all the rules, with the value $1$ for one circle, and it gives the curl a power of the crossing variable up to sign, which is a unit. Hence no factor at all, and in particular neither $q^2$ nor $q^{-2}$, makes a curl along $\gamma$ equal to the plain strand. The reason is geometric: closing along a circle that shrinks, an extra strand costs nothing, but along $\gamma$ every extra strand goes round the hole once more. In Lean this step is `curl_not_removable`, for diagrams with edges labelled by their parity.

A loop that separates the surface without bounding a disc is even, and the parity does not see it. There one can use the stronger theorem that the links on the surface without contractible components, together with the empty link, form a basis of the skein module \cite{przytycki1999} (Theorem 3.1). Then $\gamma$ and the empty link are independent, so $(q - q^{-1})([\gamma] - \delta) \neq 0$ when $q^2 \neq 1$.

**What is not decided.** The value of a circle that bounds a disc is $\delta$ for every such circle. The argument therefore cannot prefer the centre of a tile to any other point. $\square$

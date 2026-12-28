A word is read as a braid by multiplying its crossings, and the mirror replaces each crossing by its inverse. On two strands there is only one generator, so nothing has to be reordered and the count of crossings decides everything.

*Items 1 and 2.* The four words are $\sigma_0^{2k}$ with $k = 1, 2, 3, 4$, which is $(\sigma_0^2)^k$. Their mirrors are $\sigma_0^{-2k} = ((\sigma_0^2)^k)^{-1}$. The neutrino word is a single crossing, half a turn, so two of them make one.

*Item 3.* The :refterm[muon]{#muon} is $\sigma_0^4\sigma_1^{-1}$ and the tau is $\sigma_0^6\sigma_1^{-1}$. The even power of $\sigma_0$ is two or three turns, and the last crossing is left over. The mirror keeps the letters in order, so the inverse turns still come first and $\sigma_1$ last.

*Item 4.* Here the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ is needed. Use it on the second of two electron words:
$$
  (\sigma_0\sigma_1\sigma_0)(\sigma_0\sigma_1\sigma_0) = (\sigma_0\sigma_1\sigma_0)(\sigma_1\sigma_0\sigma_1) = (\sigma_0\sigma_1)^3 = \Delta^2 .
$$
The electron word is thus half a full twist. The electron word is a palindrome, so its mirror $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ is also its inverse, and the square of the positron word is $\Delta^{-2}$.

*Item 5.* An eigenvector of $g$ stays one under every power of $g$: from $g t = q\,t$ it follows by induction that $g^m t = q^m t$. With $m = 2k$ this gives $q^{2k}$ on $t$, and on $s$ it gives $(-q^{-1})^{2k} = q^{-2k}$, because the sign is raised to an even power. Applying $g^{-1}$ to $g t = q\,t$ and dividing by $q$ gives $g^{-1} t = q^{-1} t$, and in the same way $g^{-1} s = -q\,s$. The same induction for $g^{-1}$ gives the inverse scalars. $\square$

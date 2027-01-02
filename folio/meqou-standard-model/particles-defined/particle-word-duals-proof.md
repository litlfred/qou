The half turn of a word can be followed letter by letter, and in $B_3$ it can be undone by conjugation with the half twist.

*Item 1.* The writhe is the sum of the signs of the letters. The half turn keeps every sign and changes only the order and the numbering of the generators, so the sum is the same.

*Item 2.* In $B_2$ there is one generator. Counting the strands from the other side sends $\sigma_0$ to $\sigma_0$, and a list of equal letters reads the same backwards.

*Item 3.* In $B_3$ counting from the other side exchanges $\sigma_0$ and $\sigma_1$. The electron word $\sigma_0\sigma_1\sigma_0$ is a palindrome, so its dual word is $\sigma_1\sigma_0\sigma_1$, and the braid relation says that the two are equal.

*Item 4.* Reading $\sigma_0^n\sigma_1^{-1}$ backwards and exchanging the generators gives $\sigma_0^{-1}\sigma_1^n$. The half twist $\Delta = \sigma_0\sigma_1\sigma_0$ also exchanges them, by conjugation: $\Delta\sigma_0\Delta^{-1} = \sigma_1$ and $\Delta\sigma_1\Delta^{-1} = \sigma_0$. So $\Delta\,\sigma_0^n\sigma_1^{-1}\,\Delta^{-1} = \sigma_1^n\sigma_0^{-1}$. This has the right letters but the wrong order, and conjugating by $\sigma_0^{-1}$ moves the last letter to the front:
$$
  \sigma_0^{-1}\,(\sigma_1^n\sigma_0^{-1})\,\sigma_0 = \sigma_0^{-1}\sigma_1^n .
$$
The cases $n = 4$ and $n = 6$ are the :refterm[muon]{#muon} and the tau.

*Item 5.* Reading $V^n = (\sigma_0\sigma_1^{-1})^n$ backwards gives $(\sigma_1^{-1}\sigma_0)^n$, and exchanging the generators gives $(\sigma_0^{-1}\sigma_1)^n$, which is also the word with every crossing reversed. For $n = 1$ item 4's computation shows that $\sigma_0^{-1}\Delta$ conjugates $V$ to $\sigma_0^{-1}\sigma_1$, so it conjugates $V^n$ to the $n$-th power of that braid, for $n = 2$ and $n = 3$. $\square$

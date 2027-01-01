The idea is that a normal word can use its largest letter in only one way. Products of permutations are read from left to right.

*Normal words are products of runs.* Look at the first place where the letter $m$ occurs in a normal word. After it, each letter must be one less than the letter before. Indeed, suppose the run has reached $\ell$ and the next letter is $c$. If $c = \ell$, a letter is repeated. If $c < \ell - 1$, there is a drop by two or more. If $c > \ell$, then $c$ already occurred in the run, and $c\,(c-1) \cdots \ell\,c$ is of the third kind. So the word is a normal word in the letters $1, \dots, m-1$, followed by a run $m\,(m-1) \cdots j$, which may be empty.

Conversely, every such product is normal. A descending run contains none of the three patterns, and neither does the first part. A pattern that meets both parts would contain $m$ and begin with a smaller letter, but each pattern begins with its largest letter.

*Counting.* There are $m + 1$ choices for the last run, its length being $0, 1, \dots, m$. By induction there are $(m+1)!$ normal words.

*Bijection.* The run $m\,(m-1) \cdots j$ multiplies out to the cycle that moves $m + 1$ to $j$ and raises each of $j, \dots, m$ by one. The empty run is the identity. These $m + 1$ permutations send $m + 1$ to different places, so they represent the $m + 1$ cosets of $S_m$ in $S_{m+1}$, each once. By induction every permutation is the product of exactly one normal word.

*Basis.* The word is reduced. A permutation of $1, \dots, m$ followed by a run of length $k$ has $k$ more inversions, so the length of a normal word equals the number of inversions of its permutation. Hence, for $K \neq 0$, the products of the $\sigma_i$ along the normal words are the elements of [the standard basis](#prop:hecke-standard-basis), each once. (There products of permutations are read from right to left, so the word of $w$ gives $T_{w^{-1}}$.) For $K = 0$ there is nothing to show. $\square$

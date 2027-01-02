The idea is to split a morphism that involves both strands. Splitting the identity of a shared object shows that it is made of $\varnothing$. Splitting the double braiding leaves only a phase.

*Item 1.* Let $X$ lie in both sectors. By [the splitting theorem](#prop:strands-split) the identity of $X$ is a sum of composites $g_k \circ f_k$ with $f_k \colon X \to \varnothing$ and $g_k \colon \varnothing \to X$. So $X$ is a direct summand of a finite sum of copies of $\varnothing$.

*Item 2.* The double braiding $M_{V,X}$ is an endomorphism of $V \otimes X$. By the splitting theorem it is a sum of morphisms $f_k \otimes g_k$ with $f_k \colon V \to V$ and $g_k \colon X \to X$. Each $f_k$ is a multiple $r_k \cdot \mathrm{id}_V$, so $M_{V,X} = \mathrm{id}_V \otimes \chi$ with $\chi = \sum_k r_k g_k$. This is a meeting by a phase, and [a phase leaves no force](#prop:phase-or-force).

*Item 3.* For $X = W$ the morphism $\chi$ is itself a multiple of the identity, so $M_{V,W} = r \cdot \mathrm{id}$. The two morphisms onto $\varnothing$ then force $M_{V,W} = \mathrm{id}$, by item 3 of [the proposition on independence](#prop:sector-independence), and by item 1 of the same proposition all objects of the two sectors are transparent to each other. With item 1 here, these are the two conditions for independent sectors. $\square$

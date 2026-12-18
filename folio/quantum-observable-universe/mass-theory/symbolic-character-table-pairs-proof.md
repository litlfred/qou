Throughout, $H_n$ is the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, $q$ generic, and $h = q - q^{-1}$; the seminormal form is as in [the single-generator proof](#prf:symbolic-character-table).

Each of the three elements lies in a parabolic subalgebra, and on such an element the character is read off from the restriction of $S^{[3,1,1]}$ to that subalgebra. By Tits deformation, at generic $q$ the restriction of $S^\lambda$ to a parabolic subalgebra $H_\nu$ decomposes with the same multiplicities as the restriction of the Specht module of $S_n$ to $S_\nu$ \cite[Ch.~9]{geckpfeiffer2000}. Write $V=S^{[3,1,1]}$; at $q=1$ it is $\Lambda^2$ of the four-dimensional standard representation of $S_5$.

*(i) $\sigma_i\sigma_j$ with $|i-j|\ge2$.* Take $\sigma_1,\sigma_3$. They commute and generate $H_2\otimes H_2$, whose irreducibles are the four characters $\sigma_1\mapsto\epsilon_1$, $\sigma_3\mapsto\epsilon_3$ with $\epsilon\in\{q,-q^{-1}\}$. At $q=1$ the character of $V$ is $6$ at the identity, $0$ at $s_1$ and $s_3$ (for $\Lambda^2$, $\chi(g)=\tfrac12(\chi_{\mathrm{std}}(g)^2-\chi_{\mathrm{std}}(g^2))=\tfrac12(4-4)$), and $-2$ at $s_1s_3$ ($\tfrac12(0-4)$). Solving for the multiplicities $m_{\epsilon_1\epsilon_3}$ of the four sign characters of $S_2\times S_2$ gives $m_{++}=m_{--}=1$ and $m_{+-}=m_{-+}=2$. Hence
$$
\chi_{[3,1,1]}(\sigma_1\sigma_3)=q^2+q^{-2}-4=h^2-2 .
$$

*(ii) $\sigma_i\sigma_{i+1}$.* Take $\sigma_1\sigma_2\in H_3$. Two applications of the branching rule give $V\!\downarrow_{H_3}=[3]\oplus2[2,1]\oplus[1^3]$. On these, $\sigma_1\sigma_2$ has trace $q^2$, $-1$ and $q^{-2}$. (On $[2,1]$, Step 1 gives the matrices of $\sigma_1,\sigma_2$, and the trace of their product is $-1$; it is $-1$ at $q=1$ too, the character of a $3$-cycle.) So
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2)=q^2-2+q^{-2}=h^2 .
$$

*(iii) $\sigma_i\sigma_{i+1}\sigma_{i+2}$.* Take the Coxeter element $c=\sigma_1\sigma_2\sigma_3\in H_4$, so that $V\!\downarrow_{H_4}=[3,1]\oplus[2,1,1]$. With the standard generators $T_i=q\sigma_i$, which satisfy $T_i^2=(q^2-1)T_i+q^2$, a Coxeter element of $H_4$ has character $0$ on non-hook irreducibles and $(-1)^kq^{2(3-k)}$ on the hook $(4-k,1^k)$ \cite[Ch.~8]{geckpfeiffer2000}. Dividing by $q^3$ gives $\chi_{(4-k,1^k)}(c)=(-1)^kq^{3-2k}$, so
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2\sigma_3)=-q+q^{-1}=-h .
$$

*Independence of $i$.* Each element is a product of simple reflections of minimal length in its conjugacy class, and Hecke characters are constant on such elements \cite[Ch.~8]{geckpfeiffer2000}. So the values hold for every admissible $i$ and $j$.

*Cross-check.* An exact symbolic computation builds the six $6\times6$ seminormal matrices of $\sigma_1,\dots,\sigma_4$ on $S^{[3,1,1]}$. It verifies the quadratic, braid and far-commutation relations, and it gives the same three values for every $i$ and $j$, together with $\chi(\sigma_i)=3h$.

**Status.** The narrative argument above is complete. The statement stays a conjecture only because no Lean proves these values yet: the needed Lean is the restriction of $S^{[3,1,1]}$ to the parabolic subalgebras (or the explicit $6\times6$ seminormal matrices of `SeminormalRep.genMat`) and the hook Coxeter character formula.

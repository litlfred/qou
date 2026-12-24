We begin by defining an element $\Lambda$ of $\wedge^4\mathfrak{sp}_2$ in terms of the following basis for $\mathfrak{sp}_2$:

$$
E=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad S_x=\begin{pmatrix}0&x\\x&0\end{pmatrix},\quad H_x=\begin{pmatrix}x&0\\0&-x\end{pmatrix},\quad M_x=\begin{pmatrix}x&0\\0&x\end{pmatrix},
$$

where $x$ is one of $\{i,j,k\}$. For convenience we denote $S_{-x}:=-S_x$, $H_{-x}:=-H_x$, and $M_{-x}:=-M_x$. We now can note the following commutator relations:

$$
[M_x,E]=0,\qquad [H_x,E]=2\,S_x,\qquad [S_x,E]=2\,H_x,
$$

$$
[M_x,M_y]=[H_x,H_y]=[S_x,S_y]=\begin{cases}2\,M_{x\cdot y}&x\ne y\\0&x=y\end{cases},\qquad
[S_x,H_y]=\begin{cases}0&x\ne y\\-2\,E&x=y\end{cases},
$$

$$
[S_x,M_y]=\begin{cases}0&x=y\\2\,S_{x\cdot y}&x\ne y\end{cases},\qquad
[H_x,M_y]=\begin{cases}0&x=y\\2\,H_{x\cdot y}&x\ne y\end{cases}.
$$

> **Erratum E4.1.** With $[A,B]=AB-BA$, two entries have the wrong sign: $[S_x,E]=-2\,H_x$ (printed $2\,H_x$) and $[S_x,H_x]=2\,E$ (printed $-2\,E$). No single bracket convention repairs both, since $[A,B]=BA-AB$ would also flip $[H_x,E]=2\,S_x$, which holds as printed. Proposition 4.1 needs $\mathrm{ad}_X\Lambda=0$ only for $X$ in the Lie algebra of $\mathrm{Sp}(1)\times\mathrm{Sp}(1)$, spanned by the $M_x$ and $H_x$. Of the brackets this uses, only $[H_x,S_x]=-[S_x,H_x]$ has a corrected sign, and its term $E\wedge\cdots\wedge[H_x,S_x]\wedge\cdots$ in $\mathrm{ad}_{H_x}\Lambda$ vanishes whatever the sign, since $[H_x,S_x]$ is a multiple of $E$. So Proposition 4.1 is unaffected (editor's check; not yet in Lean). (Lean: `FothLeitner2003.Sp2.comm_S_E`, `comm_S_H_qi`, and the refutations `paper_comm_S_E_false`, `paper_comm_S_H_false`.)

**Corrected relations (this edition, erratum E4.1).**

$$
[S_x,E]=-2\,H_x,\qquad [S_x,H_y]=\begin{cases}0&x\ne y\\2\,E&x=y\end{cases}.
$$

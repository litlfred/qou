For natural numbers $a$ and $b$, let $\mathrm{ballot}(a, b)$ be the number of sequences of $a$ up-steps and $b$ down-steps whose running height never goes below $0$, counted by their last step:

$$
  \mathrm{ballot}(a, 0) = 1, \qquad
  \mathrm{ballot}(0, b + 1) = 0, \qquad
  \mathrm{ballot}(a + 1, b + 1) =
  \begin{cases}
    \mathrm{ballot}(a, b + 1) + \mathrm{ballot}(a + 1, b) & b \leq a,\\
    0 & b > a.
  \end{cases}
$$

For $b \leq a$ these numbers satisfy the hook-length formula

$$
  \mathrm{ballot}(a, b)\,(a + 1)!\; b! = (a - b + 1)\,(a + b)! .
$$

With $n = a + b$ strands and spin $j$ given by $2j = a - b$, this reads

$$
  \mathrm{ballot}\bigl(\tfrac n2 + j, \tfrac n2 - j\bigr)
  =
  \frac{(2j+1)\, n!}{(\tfrac{n}{2}+j+1)!\,(\tfrac{n}{2}-j)!} .
$$

**Remark.** The following is not part of the proved statement. Read as a spin path, an up-step adds $\tfrac12$ and a down-step subtracts $\tfrac12$, and recording the up-steps in the first row and the down-steps in the second turns each such sequence into a standard Young tableau of two-row shape $(a, b)$. Let $V_{1/2} \cong \mathbb{C}^2$ be the fundamental representation of $G = \mathrm{SU}(2)$. By the Clebsch--Gordan rule $V_s \otimes V_{1/2} \cong V_{s+1/2} \oplus V_{s-1/2}$ \cite{kassel1995}, the copies of $V_j$ in $V_{1/2}^{\otimes n}$ correspond to these spin paths, so for $n \equiv 2j \pmod 2$ the number displayed is $\dim\mathrm{Hom}_{\mathrm{SU}(2)}\bigl(V_j, V_{1/2}^{\otimes n}\bigr)$, and the space is zero otherwise. The same tableaux index a basis of this space, the PawLei basis, which is constructed here as follows:

```tex
\begin{equation}\label{eq:pawlei-basis-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \varnothing \ar[r, "\epsilon^{\vee}"]
  & \Lambda^2 V_{1/2} \ar[r, hook]
  & V_{1/2}^{\otimes n} \ar[r, "\pi_j"]
  & V_j
\end{tikzcd}
\end{equation}
```

The volume form $\epsilon \colon \Lambda^2 V_{1/2} \to \emptystrand$ and its dual $\epsilon^{\vee}$ act as contraction operators. Each PawLei basis element is formed by applying a tableau-specified sequence of contractions to the highest-weight vector $e_+^{\otimes (j+m)} \otimes e_-^{\otimes (j-m)}$, followed by row symmetrization.

A categorical connection equips the observable algebra $A$ with a covariant-derivative structure. The abstract triple carries the same differential geometry as a bundle with connection. Here $\Omega^1(A)$ plays the role of one-forms, and $\nabla$ sends an observable to its differential. The statement below is the case of a commutative observable algebra, where $\Omega^1(A)$ is the module of Kähler differentials and $A \otimes_A \Omega^1(A) = \Omega^1(A)$.

*Let $A$ be a commutative algebra over a commutative ring $R$, let $\Omega^1(A) = \Omega^1_{A/R}$ be its module of Kähler differentials, and let $d \colon A \to \Omega^1(A)$ be the de Rham differential. Then:*

1. *$d$ satisfies the Leibniz rule $d(ab) = a\,db + b\,da$ for all $a, b \in A$; that is, $\nabla_0 = d$ is the module-model form of a [categorical connection](#def:categorical-connection), with $A \otimes_A \Omega^1(A) = \Omega^1(A)$ in place of $A \otimes \Omega^1(A)$;*
2. *$d$ is universal: for every $A$-module $M$ that is compatibly an $R$-module and every $R$-linear derivation $\delta \colon A \to M$ there is exactly one $A$-linear map $\varphi \colon \Omega^1(A) \to M$ with $\delta = \varphi \circ d$;*
3. *$\Omega^1(A)$ is spanned over $A$ by $d(A)$.*

The zero map also satisfies the Leibniz rule, so the content of the statement is items 2 and 3, which single out $d$ as the connection through which every derivation factors. Uniqueness of connections up to gauge is the next proposition.

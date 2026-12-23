A bracket that satisfies (2) is determined by its values on functions and vectors, because these generate $\bigwedge_A L$. The proof defines $[P,\cdot\,]$ by its values on generators, checks that they fit together, and then proves each identity by comparing two operators on generators. Write $B=\bigwedge_A L$, let $\sigma$ be the grade involution, $\sigma(w)=(-1)^p w$ for $w\in\bigwedge^p L$, and let $d\lrcorner$ be contraction by an $A$-linear map $d\colon L\to A$. For $f\in A$ let $df$ be the map $x\mapsto\rho(x)(f)$. For a homogeneous $v$ of degree $p$ and any $w$, graded commutativity says $v\wedge w=\sigma^p(w)\wedge v$.

*Twisted derivations.* Call an additive map $D\colon B\to B$ a $\sigma^m$-derivation if $D(v\wedge w)=\sigma^m(v)\wedge D(w)+D(v)\wedge w$. Two such maps that agree on $A$ and on $L$ are equal, by induction on the number of factors. Conversely, let $\delta\colon A\to B$ and $D_0\colon L\to B$ be additive with
$$
\delta(fg)=f\,\delta(g)+g\,\delta(f),\qquad D_0(f\,x)=f\,D_0(x)+\delta(f)\wedge x,
$$
$$
\sigma^m(x)\wedge\delta(f)=\delta(f)\wedge x,\qquad \sigma^m(x)\wedge D_0(x)+D_0(x)\wedge x=0 .
$$
Then there is a $\sigma^m$-derivation $D$ with $D=\delta$ on $A$ and $D=D_0$ on $L$. To see this, let $f\in A$ act on $B\times B$ by $f\cdot(u,v)=(f\,u+\delta(f)\wedge v,\ f\,v)$. The first condition makes $B\times B$ an $A$-module. Let $x\in L$ act by
$$
(u,v)\mapsto(\sigma^m(x)\wedge u+D_0(x)\wedge v,\ x\wedge v).
$$
By the third condition this operator is $A$-linear, by the second it depends $A$-linearly on $x$, and by the fourth its square is zero. The universal property of the exterior algebra then gives an action of $B$ on $B\times B$, and $D(w)$ is defined as the first component of $w\cdot(0,1)$. By induction on the number of factors, $w\cdot(u,v)=(\sigma^m(w)\wedge u+D(w)\wedge v,\ w\wedge v)$. Applied to $v\cdot(w\cdot(0,1))=(v\wedge w)\cdot(0,1)$, this says that $D$ is a $\sigma^m$-derivation.

*The Lie derivative.* For $x\in L$ the values $f\mapsto\rho(x)(f)$ and $y\mapsto[x,y]$ satisfy the four conditions with $m=0$. The second one is the rule for $[x,f\,y]$, and the fourth is $y\wedge[x,y]+[x,y]\wedge y=0$. This gives a derivation $L_x$ of $B$, which preserves degrees. It is additive in $x$, and
$$
L_{f\,y}P=f\,L_yP-y\wedge(df\lrcorner P).
$$
On a function $P$ this says $\rho(f\,y)=f\rho(y)$, on a vector it says $[f\,y,z]=f\,[y,z]-\rho(z)(f)\,y$, and the step from $S$ to $z\wedge S$ uses $z\wedge y=-y\wedge z$.

*Construction of the bracket.* Let $P$ have degree $p$. Define $[P,\cdot\,]$ as the $\sigma^{p+1}$-derivation with
$$
[P,f]=df\lrcorner P,\qquad [P,y]=(-1)^pL_yP .
$$
The first condition is the product rule $d(fg)=f\,dg+g\,df$. The second is the formula for $L_{f\,y}P$, because $(-1)^{p+1}y\wedge(df\lrcorner P)=(df\lrcorner P)\wedge y$. The last two are graded commutativity, as $df\lrcorner P$ has degree $p-1$ and $L_yP$ has degree $p$. The bracket is additive in $P$, and it is extended to all $P$ by taking homogeneous components.

*Degree and Leibniz rule.* The rule (2) is the definition of a $\sigma^{p+1}$-derivation. The degree is $-1$ for $Q\in A$, and (2) passes this from $S$ to $u\wedge S$ for $u\in L$.

*Values on generators.* For a function, $[f,\cdot\,]=df\lrcorner$, and for a vector, $[x,\cdot\,]=L_x$. In both cases the two sides are twisted derivations with the same twist and the same values on generators. In particular $[x,y]$ is the Lie bracket and $[x,f]=[f,x]=\rho(x)(f)$.

*Anti-symmetry.* First, for $y\in L$ and $S$ of degree $s$,
$$
[y\wedge S,P]=S\wedge[y,P]-y\wedge[S,P].
$$
Both sides are $\sigma^{s}$-derivations in $P$. They agree on functions, where the formula says that $df\lrcorner$ is an antiderivation, and on vectors, where it says that $L_z$ is a derivation. Now fix $P$ of degree $p$ and prove $[P,Q]=(-1)^{pq}[Q,P]$ by induction on the degree $q$ of $Q$. For $Q=f$ both sides are $df\lrcorner P$. If the claim holds for $S$ of degree $q$, then
$$
[P,y\wedge S]=(-1)^pL_yP\wedge S+(-1)^{p+1}y\wedge[P,S]
=(-1)^{p(q+1)}\bigl(S\wedge L_yP-y\wedge[S,P]\bigr)=(-1)^{p(q+1)}[y\wedge S,P].
$$

*Bilinearity over $K$.* An element $k\in K$ has $dk=0$, so (2) gives $[P,k\,Q]=k\,[P,Q]$. Anti-symmetry gives the same in the first argument.

*Jacobi identity.* By anti-symmetry, (3) is equivalent to
$$
[P,[Q,R]]=(-1)^{p+1}[[P,Q],R]+(-1)^{(p+1)(q+1)}[Q,[P,R]] .\tag{J}
$$
Fix $P$ and $Q$. The map $[P,\cdot\,]$ changes the parity by $p+1$ and is a $\sigma^{p+1}$-derivation, and likewise for $Q$. So the mixed terms cancel in the graded commutator
$$
R\mapsto[P,[Q,R]]-(-1)^{(p+1)(q+1)}[Q,[P,R]],
$$
and it is a $\sigma^{p+q}$-derivation. The map $[[P,Q],\cdot\,]$ is one too, because $[P,Q]$ has degree $p+q-1$. Hence (J) holds for all $R$ if it holds when $R$ is a generator, that is, a function or a vector. Anti-symmetry permutes the three arguments of (J), and this reduces it to generators in three rounds:

1. If $P$, $Q$ and $R$ are generators, (J) is the Jacobi identity of $L$ for three vectors. For two vectors and a function it is $\rho([x,y])=\rho(x)\rho(y)-\rho(y)\rho(x)$. With at least two functions every term is zero. So (J) holds for generators $P$, $Q$ and all $R$.
2. Let $P$ be a generator and $Q$ arbitrary. For a generator $R$, exchange $Q$ and $R$ and use the first round. So (J) holds for all $R$.
3. Let $P$ and $Q$ be arbitrary. For a generator $R$, move $R$ to the front and use the second round. So (J) holds for all $R$.

*Uniqueness.* Let $[\cdot,\cdot]'$ be another bracket with the same properties. For $P$ of degree $p$ both $[P,\cdot\,]$ and $[P,\cdot\,]'$ satisfy (2), so they agree if they agree on generators. For $P=x\in L$ the values on $f$ and $y$ are prescribed. For $P=f$ the value on $g$ is zero by the degree, and the value on $x$ is $\rho(x)(f)$ by (1). For any $P$ the values on $f$ and $y$ are determined by $[f,P]$ and $[y,P]$, again by (1), and these are already known to agree.

*The value $[x,f]$.* Suppose that a bracket extends the Lie bracket, has degree $-1$ and satisfies (2). Then $c=[x,f]$ is a function, and for every $y\in L$
$$
f\,[x,y]+\rho(x)(f)\,y=[x,f\,y]=c\,y+f\,[x,y].
$$
So $c-\rho(x)(f)$ acts as zero on $L$. If only $0$ does, $[x,f]=\rho(x)(f)$. $\square$

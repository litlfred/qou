Tensoring with $L_1$ acts on the simple $A$-modules, and this action is a graph. The graph cannot contain an affine Dynkin diagram, because dimensions along it would then never return to zero, while the fusion rules force them back to zero after $k + 1$ steps. The integrality of the weights selects the few graphs that remain.

*Semisimple categories have generalised inverses.* Write $f = i\,p$ with $p$ an epimorphism and $i$ a monomorphism. In a semisimple category $i$ has a left inverse $r$ and $p$ has a right inverse $s$. Then $g = s\,r$ satisfies $f g f = i\,(p s)(r i)\,p = f$.

*Step 1: modules split into simple ones.* Let $\sum e_1 \otimes e_2$ be the image of the unit of $A$ under the section. For a morphism $h : M \to N$ in $\mathcal{C}$ between $A$-modules put $\bar h(m) = \sum e_1\, h(e_2 m)$. Since the section is a morphism of bimodules, $\bar h$ is a morphism of modules. Averaging commutes with composition by module morphisms on either side, and $\overline{\mathrm{id}} = \mathrm{id}$ because the section splits the multiplication. Now let $f$ be a morphism of modules and $g$ a generalised inverse of $f$ in $\mathcal{C}$. Then $f \bar g f = \overline{f g f} = \bar f = f$. So every morphism of modules has a generalised inverse that is again a morphism of modules.

Hence a nonzero morphism $f$ between modules without nontrivial idempotents is an isomorphism, since $\bar g f$ and $f \bar g$ are nonzero idempotents. The endomorphisms of such a module form a finite-dimensional division algebra over $K$, which is $K$. Splitting idempotents until none are left writes every module as a finite sum of such *simple* modules. In particular $\dim \operatorname{Hom}(M, N) = \dim \operatorname{Hom}(N, M)$ for all modules.

*Step 2: the graph.* Let $F_j = A \otimes L_j$ be the free modules, and let $M_1, \dots, M_n$ be the simple modules that occur in $F_0, \dots, F_k$, up to isomorphism. Let $X$ be the matrix with entries $X_{ab} = \dim \operatorname{Hom}(M_a, M_b \otimes L_1)$. It has entries in $\mathbb{N}$. It is symmetric, because $L_1$ is self-dual, so that $\operatorname{Hom}(M_a, M_b \otimes L_1) \cong \operatorname{Hom}(M_a \otimes L_1, M_b)$. Let $v_j \in \mathbb{N}^n$ be the vector of multiplicities of the $M_a$ in $F_j$. The fusion rules give
$$X v_j = v_{j+1} + v_{j-1}, \qquad v_{-1} = 0, \qquad v_{k+1} = 0.$$
Since $\dim \operatorname{End}_A(A) = \dim \operatorname{Hom}(\mathbf{1}, A) = 1$, the module $F_0 = A$ is simple, and $v_0$ is its basis vector $e_o$. The entry of $v_j$ at $o$ is $\dim \operatorname{Hom}_A(A, A \otimes L_j) = \dim \operatorname{Hom}(\mathbf{1}, A \otimes L_j) = m_j$. None of $v_0, \dots, v_k$ is zero: if $v_j = 0$ with $1 \leq j \leq k$, then $v_{j+1} = -v_{j-1}$ and both have entries in $\mathbb{N}$, so $v_{j-1} = 0$, and so on down to $v_0 = 0$. The symmetry of $X$ and the recursion, continued to all $j$, also give
$$
\langle v_i, v_{i+e} \rangle = m_e + m_{e+2} + \dots + m_{e+2i}, \tag{1}
$$
where $m_j$ is the entry of $v_j$ at $o$.

*Step 3: no affine diagram.* Let $w \geq v_j$ for some $j \leq k$. The claim is that $Xw \geq 2w$ is impossible. Put $c_i = \langle w, v_i \rangle$. For $i \leq k$ one has $c_{i+1} + c_{i-1} = \langle Xw, v_i \rangle \geq 2c_i$, so the differences $c_{i+1} - c_i$ do not decrease. The first one is $c_0 - c_{-1} = c_0 \geq 0$. So $c_0 \leq c_1 \leq \dots \leq c_{k+1}$. But $c_j \geq \langle v_j, v_j \rangle > 0$ and $c_{k+1} = 0$.

*Step 4: the branch point.* If $m_j = 0$ for $1 \leq j \leq k$, one has type $A$. Otherwise let $m$ be the least $j \geq 1$ with $m_j \neq 0$. By hypothesis $4(k+2)$ divides $m(m+2)$, so $m = 2D$ is even and
$$
(k + 2) \mid D(D+1). \tag{2}
$$
Since $k + 2 \geq 3$, one has $D \geq 2$. By (1), $\langle v_j, v_j \rangle = 1$ for $j < D$, so $v_0, \dots, v_{D-1}$ are basis vectors: they form an arm of the graph that starts at $o$. Write $b = v_{D-1}$ for its last vertex and $p = v_{D-2}$ for the vertex before it. By (1), $\langle v_D, v_D \rangle = 1 + m_{2D}$ and $\langle v_{D+1}, b \rangle = m_{2D}$. If $m_{2D} \geq 2$, then $w = 2b + p + v_D$ satisfies $Xw \geq 2w$, since $Xb = v_D + p$, $Xp \geq b$ and $Xv_D = v_{D+1} + b \geq 3b$. This is excluded by step 3, so $m_{2D} = 1$ and $v_D = x + y$ for two different vertices $x, y$. The vertex $b$ has the three neighbours $p, x, y$.

*Step 5: type $D$.* If $2D = k$, then $m_0 = m_k = 1$ and all other $m_j$ vanish. By (2), $2D + 2$ divides $D(D+1)$, so $D$ is even and $4 \mid k$. Suppose from now on that $2D < k$. For $D = 2$ relation (2) gives $k + 2 \leq 6$, which is impossible, so $D \geq 3$. If $x$ and $y$ had no neighbour except $b$, then $v_{D+1} = b = v_{D-1}$. The recursion would then run backwards, $v_{D+i} = v_{D-i}$, and give $v_{2D+1} = 0$ with $2D + 1 \leq k$, which is impossible by step 2.

*Step 6: the shape of the graph.* So one of $x, y$, say $x$, has a further neighbour $s$. Each of the following situations gives a vector $w$ with $Xw \geq 2w$, the null vector of an affine diagram, and is excluded by step 3.

- $y$ also has a further neighbour ($\tilde E_6$).
- $x$ has two further neighbours, or a double edge to $s$ ($\tilde D$).
- $s$ has a neighbour besides $x$, and $D \geq 4$ ($\tilde E_7$).
- $D \geq 6$ ($\tilde E_8$).

The inequality $Xw \geq 2w$ only uses the listed edges, so it also covers the cases in which some of the vertices coincide.

*Step 7: the three remaining values of $D$.* One has $k + 2 > 2D + 2$.

- $D = 3$: $k + 2$ divides $12$ and exceeds $8$, so $k = 10$. The labels $j \leq 10$ with integer weight are $0$ and $6$, and $m_6 = 1$. This is type $E_6$.
- $D = 4$: $k + 2$ divides $20$ and exceeds $10$, so $k = 18$. By step 6 the graph is $E_7$, with $o$ at the end of its longest arm. The recursion gives $v_{17} = 0$, which is impossible for $k = 18$.
- $D = 5$: $k + 2$ divides $30$ and exceeds $12$, so $k = 13$ or $k = 28$. By step 6 the graph is $E_8$, with $o$ at the end of its longest arm. The recursion gives $v_{14} = 2b$ and $v_{13} = v_{15}$. The first excludes $k = 13$, where $v_{14} = 0$. The second gives $v_{14+i} = v_{14-i}$, so $m_{18} = m_{10} = 1$ and $m_{28} = m_0 = 1$. The labels $j \leq 28$ with integer weight are $0, 10, 18, 28$. This is type $E_8$.

*The twist.* Let $f : L_j \to A$ be nonzero. Since $\theta$ is natural and $\theta_A = \mathrm{id}_A$, one gets $f = f \theta_{L_j} = \zeta^{j(j+2)} f$, so $\zeta^{j(j+2)} = 1$ and $4(k+2)$ divides $j(j+2)$. $\blacksquare$

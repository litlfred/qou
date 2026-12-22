The whole proof rests on the central element $z = -1$ of $\mathrm{SU}(2)$, which lies in the kernel of the covering map to $\mathrm{SO}(3)$.

**Step 1: $z$ acts trivially on the sheet space.** $\mathrm{SU}(2)$ acts on $K^3$, read as trace-zero $2 \times 2$ matrices, by conjugation $X \mapsto g X g^{-1}$. For $g = -1$ this is $(-1)X(-1) = X$ in any ring (Lean `neg_one_conj`), so $z$ acts as the identity on $K^3$.

**Step 2: $z$ acts trivially on every tensor power.** On $(K^3)^{\otimes k}$ the group acts factorwise, so $z$ acts by the tensor product of $k$ identities, which is the identity.

**Step 3: $z$ acts as $-1$ on spin one half.** The spin-one-half representation is $K^2$ with $\mathrm{SU}(2)$ acting by matrix multiplication, so $z$ acts there as $-1$.

**Step 4: an equivariant map is zero.** Let $\varphi \colon K^2 \to (K^3)^{\otimes k}$ be equivariant, and let $v \in K^2$. Then $\varphi(zv) = z\varphi(v)$. The left side is $\varphi(-v) = -\varphi(v)$ by Step 3, and the right side is $\varphi(v)$ by Step 2. So $\varphi(v) + \varphi(v) = 0$. Since $K$ has characteristic $0$, $2$ is invertible, and this forces $\varphi(v) = 0$. This step is the Lean theorem `equivariant_zero_of_central_sign`, stated for modules over any commutative ring with the $2$-torsion hypothesis explicit.

Nothing in the argument uses $A_5$ or Bring's surface. The obstruction is the centre of $\mathrm{SU}(2)$, which every representation that factors through $\mathrm{SO}(3)$ kills.

**What the Lean covers.** Steps 1 and 4 are formalised. Steps 2 and 3 are the standard description of the two actions, stated here in prose. In the Lean lemma they enter as hypotheses: $z$ acts as the identity on the target, and as $-1$ on the source.

An equivalence is an equivalence modulo $t$. For the converse, solve each problem modulo $t$, correct the error, which is a multiple of $t$, and repeat. Completeness makes the corrections converge.

**Surjective on morphisms.** Let $g \colon F(A) \to F(B)$. Modulo $t$ it comes from a morphism of $\mathcal{C}$, so $g = F(f_0) + t\,g_1$. The same holds for $g_1$, and so on. After $n$ steps
$$
  g = F(f_0 + t f_1 + \dots + t^{n-1} f_{n-1}) + t^n g_n .
$$
The partial sums converge to a morphism $f$, because $\mathrm{Hom}(A, B)$ is complete. For every $n$ the difference $g - F(f)$ is divisible by $t^n$. Since $\mathrm{Hom}(F(A), F(B))$ is separated, $g = F(f)$.

**Injective on morphisms.** Let $F(f) = 0$. Then $f$ is zero modulo $t$, so $f = t f_1$. Now $t F(f_1) = 0$, and there is no $t$-torsion, so $F(f_1) = 0$. Repeating this shows that $f$ is divisible by every power of $t$, and $f = 0$ because $\mathrm{Hom}(A, B)$ is separated.

**Invertible morphisms.** An endomorphism $e = 1 + t\,b$ of an object of $\mathcal{D}$ is invertible. Every endomorphism $n$ satisfies $n = e\,n - t\,b\,n$, so multiplication by $e$ from the left is surjective modulo $t$. By the first step, applied to this linear map, it is surjective. So $e$ has a right inverse, in the same way a left inverse, and the two agree.

**Every object is reached.** Let $D$ be an object of $\mathcal{D}$. There are an object $C$ and morphisms $u \colon F(C) \to D$ and $v \colon D \to F(C)$ whose two composites are $1$ modulo $t$. By the previous step both composites are invertible, so $u$ is an isomorphism. $\square$

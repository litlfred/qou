Parity reflects a diagram in a mirror, which turns every positive crossing into a negative one. The Skein relation weights the two kinds of crossing differently, by $q$ and $q^{-1}$, so the mirror image of the relation is the relation at $q^{-1}$. The relation is therefore parity invariant exactly when $q$ and $q^{-1}$ coincide, which for $q > 0$ means $q = 1$. We take $q > 0$ throughout, the aether ray.

**The mirror in the algebra.** In the :refterm[braid group]{#braid-group} $B_n$ the mirror is the involution $\sigma_i \mapsto \sigma_i^{-1}$. The Hecke generator satisfies $(\sigma - q)(\sigma + q^{-1}) = 0$, so it has eigenvalues $q$ and $-q^{-1}$. Its inverse has eigenvalues $q^{-1}$ and $-q$, which are the eigenvalues of a Hecke generator at parameter $q^{-1}$. So the mirror carries the relations of $H_n(q)$ to those of $H_n(q^{-1})$. The two eigenvalue pairs $\{q, -q^{-1}\}$ and $\{q^{-1}, -q\}$ agree exactly when $q = q^{-1}$.

**The Skein relation.** At a single crossing the relation reads

$$
  q\,[L_+] - q^{-1}\,[L_-] = (q^{1/2} - q^{-1/2})\,[L_0].
$$

The mirror exchanges $L_+$ and $L_-$ and leaves the smoothing $L_0$, which has no crossing at that site, in the same local form. The mirrored relation is

$$
  -q^{-1}\,[L_+] + q\,[L_-] = (q^{1/2} - q^{-1/2})\,[L_0].
$$

The relation is parity invariant when the mirrored relation is a consequence of the original, that is, when the two are proportional. Matching the coefficients of $[L_+]$ and $[L_-]$ with a common factor $c$ gives $-q^{-1} = cq$ and $q = -cq^{-1}$, so $c = -q^{-2}$ and $c = -q^{2}$. These agree only if $q^4 = 1$, and for $q > 0$ that means $q = 1$. Conversely, at $q = 1$ the right-hand side vanishes and both relations reduce to $[L_+] = [L_-]$, so they are the same. Hence the Skein relation is parity invariant if and only if $q = 1$.

**The weak interaction.** Beta decay is a crossing change ([beta decay](#def:beta-decay-skein)), and its amplitudes are computed with this Skein relation. For $q \neq 1$ the relation distinguishes a crossing from its mirror image, so the amplitudes it produces do too. This is the sense of the proposition's second sentence: the algebraic asymmetry just proved is read as parity violation of the weak interaction. $\square$

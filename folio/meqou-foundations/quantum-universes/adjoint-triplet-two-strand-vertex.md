*Let $R$ be a commutative ring with unit $q$ and inverse $q^{-1}$ ($q\,q^{-1} = 1$), put $[2]_q = q + q^{-1}$, and let $V = R^2$ have basis $(e_0, e_1)$ with raising $E(e_1) = e_0$, $E(e_0) = 0$, lowering $F(e_0) = e_1$, $F(e_1) = 0$, Cartan action $K(e_0) = q\,e_0$, $K(e_1) = q^{-1} e_1$ (extended to $V^{\otimes 2}$ and $V^{\otimes 3}$ via $\Delta E = E \otimes 1 + K^{-1} \otimes E$, $\Delta F = F \otimes K + 1 \otimes F$, $\Delta K = K \otimes K$), and additive weight $+1$ on $e_0$, $-1$ on $e_1$. On $V \otimes V$, let $\sigma$ be the Hecke crossing ([Hecke relations from braiding](#prop:hecke-relations-from-braiding)) acting by $\sigma(e_0 \otimes e_0) = q\,e_0 \otimes e_0$, $\sigma(e_0 \otimes e_1) = e_1 \otimes e_0$, $\sigma(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1}) e_1 \otimes e_0$, $\sigma(e_1 \otimes e_1) = q\,e_1 \otimes e_1$. Then $\sigma^2 = (q - q^{-1})\sigma + 1$, $\sigma$ commutes with $\Delta E$, $\Delta F$, and $\Delta K$, the **exclusion-channel** singlet $s = q\,e_0 \otimes e_1 - e_1 \otimes e_0$ satisfies $\sigma(s) = -q^{-1} s$, and the **symmetric-channel** **adjoint triplet** $\ker(q - \sigma) = \{f \in V \otimes V : f_{10} = q\,f_{01}\}$ is spanned by $e_0 \otimes e_0$, $e_0 \otimes e_1 + q\,e_1 \otimes e_0$, and $e_1 \otimes e_1$; when $[2]_q$ is a unit in $R$, every $f \in V \otimes V$ admits a unique $c \in R$ such that $f - c\,s \in \ker(q - \sigma)$. Moreover:*

1. ***Existence.*** *There exists an $R$-linear map $\Phi \colon (V \otimes V) \otimes V \to V$ that commutes with raising and lowering ($\Phi \circ \Delta^{(3)} E = E \circ \Phi$, $\Phi \circ \Delta^{(3)} F = F \circ \Phi$), conserves additive weight (annihilating $e_{000}, e_{111}$, mapping weight-$+1$ triples into $R\,e_0$ and weight-$-1$ triples into $R\,e_1$), vanishes on $s \otimes V$ (so $\Phi$ factors through the adjoint triplet), and satisfies*
   $$
     \Phi(e_0 \otimes e_0 \otimes e_1) \;=\; -q(q^2 + 1)\,e_0,
     \qquad
     \Phi(e_1 \otimes e_1 \otimes e_0) \;=\; (q^2 + 1)\,e_1.
   $$
2. ***Uniqueness up to scale.*** *Every $R$-linear weight-conserving map $\varphi \colon (V \otimes V) \otimes V \to V$ commuting with raising and lowering and vanishing on $s \otimes V$ satisfies $\varphi = c\,\Phi$ where $c \in R$ is the $e_0$-component of $\varphi(e_0 \otimes e_1 \otimes e_0)$.*
3. ***No coupling to a trivial target.*** *If $q^2 + 1$ is a regular element (non-zero-divisor) in $R$, every $R$-linear functional $\psi \colon V \otimes V \to R$ vanishing on $e_0 \otimes e_0$, $e_1 \otimes e_1$, $\mathrm{im}(\Delta E)$, and $s$ is identically zero.*
4. ***Common exchange operator across $\sigma$ and $\sigma^{-1}$.*** *In any $R$-algebra $A$ containing $\sigma$ with $\sigma^2 = (q - q^{-1})\sigma + 1$, setting $e = q\cdot 1 - \sigma$ and $X = [2]_q\,e - 1$ gives*
   $$
     [2]_q\,\sigma \;=\; q^2\cdot 1 - X,
     \qquad
     [2]_q\,\bigl(\sigma - (q - q^{-1})\cdot 1\bigr) \;=\; q^{-2}\cdot 1 - X,
   $$
   *and on $V \otimes V$ the operator $X$ acts as $-1$ on the adjoint triplet $\ker(q - \sigma)$ and as $[2]_q^2 - 1$ on the singlet $s$.*
5. ***Neutral fourth-power braid word.*** *In $A$, $\sigma^4$ commutes with every element commuting with $\sigma$ (in particular with $\Delta K$ on $V \otimes V$), satisfies $\sigma^4(\sigma + q^{-1}\cdot 1) = q^4(\sigma + q^{-1}\cdot 1)$ and $\sigma^4(q\cdot 1 - \sigma) = q^{-4}(q\cdot 1 - \sigma)$ (acting as $q^4$ on $\ker(q - \sigma)$ and $q^{-4}$ on $s$), and equals $1$ whenever $q^2 = 1$.*

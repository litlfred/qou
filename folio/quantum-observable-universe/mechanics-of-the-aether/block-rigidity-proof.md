Apply the Leibniz rule to $z = z^2$: $D(z) = D(z)z + zD(z) = 2zD(z)$, using that $z$ commutes with $D(z)$. Multiplying on the left by $z$ gives $zD(z) = 2z^2D(z) = 2zD(z)$, so $zD(z) = 0$, and then $D(z) = 2zD(z) = 0$. For any $a$, $D(za) = D(z)a + zD(a) = zD(a)$.

If $\varphi$ is an automorphism, then $\varphi(z)^2 = \varphi(z^2) = \varphi(z)$, and every element of $A$ is $\varphi(b)$ for some $b$, with $\varphi(z)\varphi(b) = \varphi(zb) = \varphi(bz) = \varphi(b)\varphi(z)$.

If $z$ is central and $u$ is a unit, then $uzu^{-1} = zuu^{-1} = z$. An automorphism of the form $x \mapsto uxu^{-1}$ therefore fixes $z$, so one that moves $z$ is not of that form.

If the centre is spanned by elements $e_l$ and $\varphi$ fixes each $e_l$, then $\varphi$ fixes every linear combination of them, that is, the centre.

For the Hecke algebra, $\varepsilon_+(\theta(\sigma_i)) = -q^{-1} = \varepsilon_-(\sigma_i)$, so $\varepsilon_+ \circ \theta = \varepsilon_-$, and $\varepsilon_- \circ \theta = \varepsilon_+$ because $\theta^2 = 1$. Let $e$ be the unit of the block of $\varepsilon_+$: $xe = \varepsilon_+(x)e$ for all $x$ and $\varepsilon_+(e) = 1$. Applying $\theta$ to $\theta(x)e = \varepsilon_+(\theta(x))e$ gives $x\,\theta(e) = \varepsilon_-(x)\,\theta(e)$, and $\varepsilon_-(\theta(e)) = 1$, so $\theta(e)$ is the unit of the block of $\varepsilon_-$. If $\theta(e) = e$, then $\varepsilon_-(e) = 1$, and applying $\varepsilon_-$ to $\sigma_1 e = q e$ gives $-q^{-1} = q$. An inner automorphism does not change the value of a character, while $\theta$ changes the value of $\varepsilon_+$ at $\sigma_1$ from $q$ to $-q^{-1}$. $\square$

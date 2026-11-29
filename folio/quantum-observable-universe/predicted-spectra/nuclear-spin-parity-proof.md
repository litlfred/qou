Each nucleon—:refterm[proton]{#categorical-proton} $\mathfrak{p} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{u}, \mathfrak{d})$ or :refterm[neutron]{#categorical-neutron} $\mathfrak{n} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{d}, \mathfrak{d})$—is a knot (a single-component link closure of the Borromean braid). Knots carry half-integral spin; links carry integral spin.

The nuclear link $\mathcal{N}(Z, N)$ is a satellite of $A$ Borromean knots joined by Hopf links. In $\mathrm{SU}_q(2)$ representation theory, the tensor product of $A$ spin-$\tfrac{1}{2}$ representations decomposes as:

$$
  \left(\tfrac{1}{2}\right)^{\otimes A}
  = 
  \bigoplus_{J = J_{\min}}^{A/2} V_J^{\oplus m_J}
$$

Here, $J_{\min} = 0$ for even $A$ and $J_{\min} = \tfrac{1}{2}$ for odd $A$. Every summand $V_J$ shares the parity ($J \bmod 1$) of $A/2 \bmod 1$. This standard result holds for all $q > 0$. The $q$-deformation preserves the spin parity of tensor products.

Explicitly, the $q$-Clebsch--Gordan decomposition $V_{1/2} \otimes V_J = V_{J+1/2} \oplus V_{J-1/2}$ (for $J \geq 1/2$) adds $\tfrac{1}{2}$ at each step. After $A$ tensor factors, the spin parity equals $A/2 \bmod 1$.

**The :refterm[braid group]{#braid-group} perspective.**
The braid group $B_A$ acts on $V_{1/2}^{\otimes A}$ by $\mathrm{SU}_q(2)$-module endomorphisms, so it preserves each isotypic summand $V_J^{\oplus m_J}$ and cannot change the parity of $J$. The parity is therefore fixed by the number $A$ of strands, not by the writhe of a braid representative: braids of either writhe parity act on the same module, whose summands all satisfy $J \equiv A/2 \pmod 1$.

**The Jones--Wenzl projector.**
In the Temperley--Lieb algebra $TL_A(\delta)$ with $\delta = -(q^{1/2} + q^{-1/2})$, the Jones--Wenzl projector $p_A$ projects onto the highest-weight irreducible representation $V_{A/2}$. The embedding of the nuclear link in the TL algebra and the action of $p_A$ determine the ground state spin. $\square$

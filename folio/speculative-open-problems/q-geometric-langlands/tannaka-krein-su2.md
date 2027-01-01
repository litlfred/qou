The Tannaka--Krein reconstruction algorithm is executed concretely for $\mathrm{SU}(2)$.

**Step 1: The [monoidal category](#meqou-annexes:rem:glossary-monoidal-category).** Start with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ and the forgetful fibre functor $\tau \colon \mathbf{C} \to \mathrm{Vect}_\mathbb{C}$. The simple objects are $V_0, V_{1/2}, V_1, V_{3/2}, \ldots$ with dimension $\dim V_j = 2j + 1$.

**Step 2: Compute the coend.** The reconstructed Hopf algebra is $H = \mathrm{coend}(\tau^\vee \otimes \tau)$:

$$
  H = \bigoplus_{j \in \frac{1}{2}\mathbb{Z}_{\geq 0}}
      V_j^* \otimes V_j
  \bigg/ \sim.
$$

The relation $\sim$ identifies $(\tau(f)^* \otimes \mathrm{id})$ with $(\mathrm{id} \otimes \tau(f))$ for all morphisms $f$. The matrix coefficients $t^j_{m,m'} \in V_j^* \otimes V_j$ form a basis.

**Step 3: Reconstruct the algebra structure.** Multiplication on $H$ arises from the tensor product in $\mathbf{C}$. For the fundamental representation $V = V_{1/2}$, the four matrix-entry generators $a, b, c, d$ generate $H$, subject to the $R$-matrix relations of $\mathcal{O}_q(\mathrm{SL}(2))$:

$$
  ab = q\,ba, \quad
  ac = q\,ca, \quad
  bd = q\,db, \quad
  cd = q\,dc, \quad
  bc = cb, \quad
  ad - da = (q - q^{-1})\,bc,
$$

together with the quantum determinant $ad - q\,bc = 1$ (and for real $q \neq 0$, the compact real form $\mathcal{O}_q(\mathrm{SU}(2))$ sets $a^* = d$ and $b^* = -q\,c$).

**Step 4: Reconstruct the coalgebra.** The comultiplication follows from the monoidal fibre functor via $\Delta(t^j_{m,m'}) = \sum_{k} t^j_{m,k} \otimes t^j_{k,m'}$. On the generators:

$$
  \Delta\begin{pmatrix} a & b \\ c & d \end{pmatrix}
  = \begin{pmatrix} a & b \\ c & d \end{pmatrix}
    \otimes
    \begin{pmatrix} a & b \\ c & d \end{pmatrix}.
$$

The counit is $\varepsilon(t^j_{m,m'}) = \delta_{mm'}$. The antipode is $S(a) = d$, $S(b) = -q^{-1}b$, $S(c) = -q\,c$, and $S(d) = a$, so $S(u) = u^{-1}$ for $u = \bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr)$.

**Result.** From $(\mathbf{C}, \tau)$, the coend construction recovers the Hopf algebra $H \cong \mathcal{O}_q(\mathrm{SU}(2))$ together with its Peter--Weyl decomposition into matrix-coefficient summands $V_j^* \otimes V_j$; on Bring's [quantum observable universe](#meqou-foundations:def:quantum-observable-universe), specialising $q$ to the value selected by the [Descartes condition](#meqou-geometry-and-mass:def:archimedean-condition) gives $\mathcal{O}_{q_{\mathrm{Bring}}}(\mathrm{SU}(2))$.

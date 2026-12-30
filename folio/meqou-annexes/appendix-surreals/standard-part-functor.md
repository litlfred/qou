**Archimedean specialisation.** The standard-part map realizes the quotient
$\mathbf{No}_{\mathrm{fin}} / \mathbf{No}_{\mathrm{inf}} \cong \mathbb{R}$
and underlies the :refterm[classical limit]{#meqou-foundations:classical-limit-functor} at $q = 1 + \varepsilon$; its
construction begins with the finite and infinitesimal surreals.

An element $x \in \mathbf{No}$ is **finite** if there exists
$n \in \mathbb{N}$ with $|x| \leq n$. Write $\mathbf{No}_{\mathrm{fin}}
\subset \mathbf{No}$ for the subring of finite surreals, and
$\mathbf{No}_{\mathrm{inf}} \subset \mathbf{No}_{\mathrm{fin}}$ for the
ideal of infinitesimals (those $x$ with $|x| < 1/n$ for every $n \in
\mathbb{N}$).

The **:defterm[standard-part map]{#standard-part-functor}**

$$
  \mathrm{st} : \mathbf{No}_{\mathrm{fin}} \to \mathbb{R}
$$

sends each finite surreal $x$ to the unique real $r \in \mathbb{R}$
with $x - r \in \mathbf{No}_{\mathrm{inf}}$. Classically
\cite{robinson1966,alling1987}:

$$
  \mathrm{st}(x) =
  \sup\{q \in \mathbb{Q} : q \leq x\}
  = \inf\{q \in \mathbb{Q} : q \geq x\}.
$$

The map $\mathrm{st}$ is a surjective ring homomorphism with kernel
$\mathbf{No}_{\mathrm{inf}}$, inducing a ring isomorphism

$$
  \mathbf{No}_{\mathrm{fin}} / \mathbf{No}_{\mathrm{inf}}
  \xrightarrow{\sim} \mathbb{R}.
$$

**Functorial extension**

Let $\mathbf{C}$ be a category that is linear over $K = \mathbf{No}$, with
chosen bases of the hom-spaces, as in the definition of the
[birthday grading](#def:birthday-grading), for which the structure constants
of the composition are finite and the identities have finite coefficients.
The morphisms with finite coefficients form a sub-category
$\mathbf{C}^{\mathrm{fin}}$. Let $\mathbf{C}_{\mathbb{R}}$ be the
$\mathbb{R}$-linear category with the same objects and bases, whose structure
constants are the standard parts of those of $\mathbf{C}$. Define the
**standard-part functor**

$$
  \mathrm{St} : \mathbf{C}^{\mathrm{fin}}
   \longrightarrow \mathbf{C}_{\mathbb{R}}
$$

On objects it is the identity, and on morphisms it applies $\mathrm{st}$ to
every coefficient, for example to the entries of the matrix of $f$ in a
Hoefsmit-type basis. It is a functor because $\mathrm{st}$ is a ring
homomorphism. A bound on the birthdays of the coefficients would not give a
sub-category: $1/\omega$ is born on day $\omega$ and $2/\omega$ on day
$\omega + 1$ ([proof](#rem:birthday-grading-remark)).

Concretely, if $f \in \mathrm{Hom}_{\mathbf{C}}(X, Y)$ has matrix
entries $f_{ij} = r_{ij} + \varepsilon \cdot s_{ij} + O(\varepsilon^2)$
with $r_{ij}, s_{ij} \in \mathbb{R}$, then $\mathrm{St}(f)_{ij} =
r_{ij}$.

**Key properties**

1. **$K$-linear**: $\mathrm{St}(af + bg) = \mathrm{st}(a)\mathrm{St}(f) +
   \mathrm{st}(b)\mathrm{St}(g)$ for $a, b \in K_{\mathrm{fin}}$.
2. **Monoidal**: $\mathrm{St}(f \otimes g) = \mathrm{St}(f) \otimes
   \mathrm{St}(g)$ on finite-coefficient morphisms, if $\mathbf{C}$ is monoidal
   and the structure constants of $\otimes$ are finite.
3. **Right inverse to inclusion**: $\mathrm{St} \circ \iota_{\mathbb{R}
   \hookrightarrow K} = \mathrm{id}_{\mathbf{C}_{\mathbb{R}}}$.
4. **Classical limit = $\mathrm{St} \circ$ evaluation at
   $q = 1 + \varepsilon$** (see
   [classical limit as standard-part](#conj:classical-limit-stpart)).

For $G = \mathrm{SU}(2)$, the :refterm[fundamental object]{#fundamental-object} in $\mathrm{Rep}(\mathrm{SU}(2))$ is the defining two-dimensional :refterm[representation]{#meqou-annexes:representation} $V = \mathbb{C}^2$ with :refterm[standard basis]{#su2-basis} $e_+, e_-$. The :refterm[volume form]{#volume-form-of-degree} $\epsilon \colon V \otimes V \to \mathbb{C}$ is the :refterm[determinant]{#meqou-annexes:determinant} pairing

$$
  \epsilon(e_+ \otimes e_-) = 1, \qquad
  \epsilon(e_- \otimes e_+) = -1, \qquad
  \epsilon(e_+ \otimes e_+) = \epsilon(e_- \otimes e_-) = 0,
$$

which is $\mathrm{SU}(2)$-equivariant because $\epsilon(g u \otimes g v) = (\det g)\,\epsilon(u \otimes v) = \epsilon(u \otimes v)$ for every $g \in \mathrm{SU}(2)$; on $\mathrm{U}(2)$ the factor $\det g \in \mathrm{U}(1)$ obstructs equivariance. The adjoint coform $\eta \colon \mathbb{C} \to V \otimes V$ sends $1 \mapsto e_- \otimes e_+ - e_+ \otimes e_-$, and evaluating on $e_+$ and $e_-$ gives $(\epsilon \otimes \mathrm{id}_V)(\mathrm{id}_V \otimes \eta)(e_\pm) = e_\pm$ and $(\mathrm{id}_V \otimes \epsilon)(\eta \otimes \mathrm{id}_V)(e_\pm) = e_\pm$, verifying both [snake identities](#def:snake-identity) directly in $\mathbb{C}^2$.

The [vacuum algebra](#def:fundamental-object) of this fundamental object is the polynomial algebra in two variables. Its single relation is the coform, $e_- \otimes e_+ - e_+ \otimes e_-$, so writing $x$ and $y$ for the images of $e_+$ and $e_-$ it says $yx = xy$: the two generators commute, and $\mathrm{Vac}(V) = \mathbb{C}\langle x, y\rangle/(yx - xy) = \mathbb{C}[x, y]$. Its degree-$k$ piece is spanned by the $k + 1$ monomials $x^a y^{k-a}$, the symmetric power $\mathrm{Sym}^k V$, which is the $(k+1)$-dimensional irreducible representation of $\mathrm{SU}(2)$. The same computation works over any :refterm[commutative ring]{#meqou-annexes:commutative-ring} $R$ with the coform $e_1 \otimes e_0 - e_0 \otimes e_1$ on $R^2$: the vacuum algebra is $R[x, y]$, which is Noetherian whenever $R$ is, by Hilbert's basis theorem (originally proved for polynomial rings by Hilbert \cite{hilbert1890}, and standard over any Noetherian ring).

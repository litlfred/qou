For $G = \mathrm{SU}(2)$, the :refterm[fundamental object]{#fundamental-object} in $\mathrm{Rep}(\mathrm{SU}(2))$ is the defining two-dimensional representation $V = \mathbb{C}^2$ with :refterm[standard basis]{#su2-basis} $e_+, e_-$. The volume form $\epsilon \colon V \otimes V \to \mathbb{C}$ is the determinant pairing

$$
  \epsilon(e_+ \otimes e_-) = 1, \qquad
  \epsilon(e_- \otimes e_+) = -1, \qquad
  \epsilon(e_+ \otimes e_+) = \epsilon(e_- \otimes e_-) = 0,
$$

which is $\mathrm{SU}(2)$-equivariant because $\epsilon(g u \otimes g v) = (\det g)\,\epsilon(u \otimes v) = \epsilon(u \otimes v)$ for every $g \in \mathrm{SU}(2)$; on $\mathrm{U}(2)$ the factor $\det g \in \mathrm{U}(1)$ obstructs equivariance. The adjoint coform $\eta \colon \mathbb{C} \to V \otimes V$ sends $1 \mapsto e_- \otimes e_+ - e_+ \otimes e_-$, and evaluating on $e_+$ and $e_-$ gives $(\epsilon \otimes \mathrm{id}_V)(\mathrm{id}_V \otimes \eta)(e_\pm) = e_\pm$ and $(\mathrm{id}_V \otimes \epsilon)(\eta \otimes \mathrm{id}_V)(e_\pm) = e_\pm$, verifying both snake identities directly in $\mathbb{C}^2$.

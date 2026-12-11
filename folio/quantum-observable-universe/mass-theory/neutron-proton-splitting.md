*The model neutron-proton mass splitting derives from the quark-ordering volumes:*

$$
  \Delta m := \alpha \cdot \lvert \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) -
    \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d}) \rvert
$$

*where $\Phi$ is the traced volume of the respective quark ordering and $\alpha = m_e \times 8G$ sets the binding scale.*

Replacing one positive $\mathfrak{u}\mathfrak{u}$ crossing with a negative $\mathfrak{d}\mathfrak{d}$ crossing causes the splitting, and the volumes can be computed from the two words to see why. Each word has one transfer matrix per Hecke generator: generator $0$ pairs the first strand with each later strand, so for $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ it is the product of a $\mathfrak{u}\mathfrak{u}$ and a $\mathfrak{u}\mathfrak{d}$ crossing matrix, and for $\mathfrak{u}\mathfrak{d}\mathfrak{d}$ the product of two $\mathfrak{u}\mathfrak{d}$ matrices; generator $1$ pairs the last two strands, giving one $\mathfrak{u}\mathfrak{d}$ matrix for the proton and one $\mathfrak{d}\mathfrak{d}$ matrix for the neutron. The traced volume of a generator is $\hat V = z\,M_{10} + M_{11}$ at the canonical Markov parameter $z = q^3/(q^2+1)$, where the crossing matrix is $T = \begin{pmatrix} h + d & 1 \\ 1 & d\end{pmatrix}$ with $h = q - q^{-1}$ and $d = 0$, $-h/2$, $-h$ for a $\mathfrak{u}\mathfrak{u}$, $\mathfrak{u}\mathfrak{d}$, $\mathfrak{d}\mathfrak{d}$ crossing, and the traced volume of a word is $\Phi = \sum_i \log\lvert \hat V_i\rvert$. The matrix products multiply out to closed forms,

$$
  \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d}) = \log\frac{(q^4+q^2+2)(q^4+1)}{4q(q^2+1)^2},
  \qquad
  \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) = \log\frac{q^2+1}{4q^3},
$$

for every $q > 0$. Their difference is the logarithm of $q^2(q^4+q^2+2)(q^4+1)/(q^2+1)^3$, and the numerator minus the denominator factors as $(q^2-1)(q^8+2q^6+4q^4+2q^2+1)$. The second factor is positive, so the ratio is $1$ at $q = 1$, where the two words have the same volume (isospin symmetry), and exceeds $1$ for every $q > 1$. Hence $\Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) \le \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d})$ for $q \ge 1$, with equality only at $q = 1$: the $\mathfrak{d}\mathfrak{d}$ crossing lowers the volume.

The absolute value then opens as $\Delta m = \alpha\,(\Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d}) - \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d})) = \alpha\log\bigl[q^2(q^4+q^2+2)(q^4+1)/(q^2+1)^3\bigr]$. This is non-negative for $\alpha \ge 0$ and strictly positive exactly when $\alpha > 0$ and $q > 1$; this is what makes the model :refterm[neutron]{#categorical-neutron} heavier. No value of $q$ or $\alpha$ is fixed in these statements. The evaluation at the :refterm[proton]{#categorical-proton} value of $q_0$, the model splitting and its comparison with the measured splitting are in the remark comparing the model and measured neutron–proton splittings, in the chapter on physical observations.

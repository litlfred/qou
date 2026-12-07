Write $\langle \cdot, \cdot \rangle$ for the symmetric bilinear form on $E = \bigoplus_{i \in B} \mathbb{R}\,\alpha_i$. Every $f_i$ is an involution that preserves the form. Indeed, $\langle \alpha_i, f_i v \rangle = \langle \alpha_i, v \rangle - 2 \langle \alpha_i, v \rangle = -\langle \alpha_i, v \rangle$, so

$$
f_i(f_i v) = f_i v - 2 \langle \alpha_i, f_i v \rangle \alpha_i = v - 2\langle \alpha_i, v\rangle\alpha_i + 2\langle \alpha_i, v\rangle\alpha_i = v .
$$

A direct expansion gives $\langle f_i v, f_i w \rangle = \langle v, w \rangle$.

*Order $m_{ij} = 2$.* Here $\langle \alpha_i, \alpha_j \rangle = -\cos(\pi/2) = 0$, so $f_i f_j v = v - 2\langle \alpha_j, v\rangle \alpha_j - 2\langle \alpha_i, v\rangle \alpha_i$. This is symmetric in $i$ and $j$, so $f_i f_j = f_j f_i$ and $(f_i f_j)^2 = f_i^2 f_j^2 = 1$.

*Order $3 \le m = m_{ij} < \infty$.* Let $P = \mathbb{R}\alpha_i \oplus \mathbb{R}\alpha_j$. The Gram matrix of the form on $P$ is $\begin{pmatrix} 1 & -c \\ -c & 1 \end{pmatrix}$ with $c = \cos(\pi/m)$. Its determinant $1 - c^2$ is positive, so the form is positive definite on $P$. Then $E = P \oplus P^{\perp}$, where $P^{\perp} = \{ v : \langle \alpha_i, v \rangle = \langle \alpha_j, v \rangle = 0 \}$. To split $v$, subtract the element of $P$ with the same pairings against $\alpha_i$ and $\alpha_j$; it exists because the Gram matrix is invertible. Both $f_i$ and $f_j$ fix $P^{\perp}$ pointwise and preserve $P$. On the Euclidean plane $P$ they are the orthogonal reflections in the lines $\alpha_i^{\perp}$ and $\alpha_j^{\perp}$. The unit vectors $\alpha_i$ and $\alpha_j$ meet at angle $\pi - \pi/m$, so these lines meet at angle $\pi/m$. A product of two reflections in lines at angle $\pi/m$ is a rotation by $2\pi/m$. So $f_i f_j$ has order exactly $m$ on $P$ and is the identity on $P^{\perp}$, which gives $(f_i f_j)^m = 1$. When $m_{ij} = \infty$ there is no relation to check. Together with $f_i^2 = 1$, every relation of $M$ holds. By the presentation of $W$, $s_i \mapsto f_i$ extends to a homomorphism $\sigma \colon W \to \mathrm{GL}(E)$, the geometric representation of James E. Humphreys \cite{humphreys1990}.

*Distinctness.* Let $i \neq j$. Then $f_i(\alpha_i) = -\alpha_i$, while $f_j(\alpha_i) = \alpha_i - 2\langle \alpha_j, \alpha_i \rangle \alpha_j$ has coefficient $+1$ on the basis vector $\alpha_i$. So $f_i \neq f_j$. Since $\sigma(s_i) = f_i \neq f_j = \sigma(s_j)$, we get $s_i \neq s_j$ in $W$. $\square$

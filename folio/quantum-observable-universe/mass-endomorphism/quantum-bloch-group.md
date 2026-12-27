The classical Bloch group $\mathcal{B}(\mathbb{C})$ is
defined by the five-term relation of the dilogarithm
$\mathrm{Li}_2$.  The **:defterm[quantum Bloch group]{#quantum-bloch-group}**
$\mathfrak{B}(q)(R)$ replaces this with the **pentagon
identity** of the quantum dilogarithm $\Phi_q$:

$$
  \Phi_q(v)\,\Phi_q(u)
  \;=\;
  \Phi_q(u)\,\Phi_q(-vu)\,\Phi_q(v)
  \qquad \text{where } uv = qvu ,
$$

for the [quantum dilogarithm product](#def:quantum-dilogarithm-disambiguation) $\Phi_q(z) = \prod_{k \geq 1}(1 - q^{-k}z)^{-1}$, read as a formal series in $q^{-1}$. The middle argument $-vu = -q^{-1}uv$ carries the non-commutative factor $-q^{-1}$; the identity is the Faddeev–Kashaev pentagon in the quantum plane, proved in the mass-theory chapter. In Kirillov's normalisation $e_q(x) = \sum_j x^j/(q;q)_j$ it reads $e_q(a)\,e_q(b) = e_q(b)\,e_q(-ba)\,e_q(a)$ with $ab = qba$: the Faddeev–Kashaev pentagon relation, a quantum analogue of the Rogers five-term relation \cite[§2.5, Thm. I, eq. (2.60)]{kirillov1995}.

The relation of the pentagon to the Yang–Baxter equation, the connection to the QOU framework, and the extended Bloch group of the literature are in [the follow-on remark](#rem:quantum-bloch-group-literature).

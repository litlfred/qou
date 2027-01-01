Let $R$ be a commutative ring in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)) with [aether deformation parameter](#meqou-foundations:def:aether-parameter), [categorical gauge action groupoid](#meqou-foundations:def:gauge-action-groupoid), and [sixteen-state exterior generation module](#prop:even-strand-generation) ([the lepton-word gauge register](#rem:lepton-word-gauge-ledger)):

1. *Zero-strand $\Lambda^0 K^5$ Majorana permission and cleared Type-I seesaw splitting.* The even exterior generation module decomposes as $\dim(\Lambda^0 K^5 \oplus \Lambda^2 K^5 \oplus \Lambda^4 K^5) = \binom{5}{0} + \binom{5}{2} + \binom{5}{4} = 1 + 10 + 5 = 16$, where the zero-strand singlet $\nu_R = \Lambda^0 K^5$ carries zero Standard Model hypercharge and weak isospin ($0 + 0 = 0$) and $(B - L)(\nu_R) = -1$, so $\nu_R \nu_R$ is neutralized identically by a $B - L = +2$ breaking condensate ($-1 + (-1) + 2 = 0$). Whenever $M_R, m_{D,1}, m_{D,3}, m_{\nu_1}, m_{\nu_3} \in R$ satisfy the cleared Type-I seesaw relations $M_R\,m_{\nu_1} = m_{D,1}^2$ and $M_R\,m_{\nu_3} = m_{D,3}^2$ \cite{minkowski1977},
$$
M_R^2\bigl(m_{\nu_3}^2 - m_{\nu_1}^2\bigr) = m_{D,3}^4 - m_{D,1}^4.
$$
2. *Radical-free $6\times$-cleared tribimaximal projectors and $\mu\text{--}\tau$-symmetric magic Majorana diagonalization.* Define over $R$ the three $6\times$-cleared rank-one projectors \cite{harrison2002,ma-rajasekaran2001,altarelli-feruglio2006}
$$
P_{1,6} := \begin{pmatrix} 4 & -2 & -2 \\ -2 & 1 & 1 \\ -2 & 1 & 1 \end{pmatrix}, \qquad P_{2,6} := \begin{pmatrix} 2 & 2 & 2 \\ 2 & 2 & 2 \\ 2 & 2 & 2 \end{pmatrix}, \qquad P_{3,6} := \begin{pmatrix} 0 & 0 & 0 \\ 0 & 3 & -3 \\ 0 & -3 & 3 \end{pmatrix}.
$$
Then $P_{1,6} + P_{2,6} + P_{3,6} = 6 I_3$, $P_{3,6}^2 = 6 P_{3,6}$, $P_{2,6} P_{3,6} = 0$, and every magic $\mu\text{--}\tau$-symmetric Majorana operator $M_\nu(a, b, c) := \bigl(\begin{smallmatrix} a & b & b \\ b & c & a + b - c \\ b & a + b - c & c \end{smallmatrix}\bigr)$ ($a, b, c \in R$) decomposes without square roots as
$$
6\,M_\nu(a, b, c) = (a - b)\,P_{1,6} + (a + 2b)\,P_{2,6} + (2c - a - b)\,P_{3,6}.
$$
Only the democratic projector $P_{2,6}$ is singled out by the residual $\mathbb{Z}_2$ of $A_4$. The $\mu\text{--}\tau$ symmetry that makes $P_{1,6}$ and $P_{3,6}$ eigenprojectors is an element of $S_4$ outside $A_4$, so the full tribimaximal frame is an $S_4$ statement \cite{lam2008-horizontal-symmetry}.
3. *Charged-lepton skew-Cayley reactor transfer and atmospheric split.* In the formal Gaussian extension $R[i] := R \times R$ ($i^2 = -1$), let $z = t_1 + i t_2 \in R[i]$ with $|z|^2 := t_1^2 + t_2^2$ and $D_e(z) := 1 + |z|^2$ parameterize the cleared $1\text{--}2$ charged-lepton skew-Cayley adjoint $N_e(z)^\dagger$ acting on $v_3 = (0, 1, -1)^{\mathsf{T}}$ via $(u_{e3}, u_{\mu 3}, u_{\tau 3}) := (-2 z,\; 1 - |z|^2,\; -(1 + |z|^2))$. Then
$$
|u_{e3}|^2 + |u_{\mu 3}|^2 + |u_{\tau 3}|^2 = 2\,D_e(z)^2, \qquad |u_{e3}|^2 = 4|z|^2, \qquad |u_{\tau 3}|^2 - |u_{\mu 3}|^2 = |u_{e3}|^2,
$$
encoding $2|U_{e3}^{\mathrm{PMNS}}|^2 = \sin^2\theta_{12}^e$ independently of the phase of $z$ (the charged-lepton correction relation of \cite{antusch-king2005-charged-lepton}).
4. *Trimaximal $\mathrm{TM}_2$ solar preservation and cleared leptonic Jarlskog CP invariant.* Acting with $N_e(z)^\dagger$ on $v_2 = (1, 1, 1)^{\mathsf{T}}$ gives $(u_{e2}, u_{\mu 2}, u_{\tau 2}) := (1 - |z|^2 - 2z,\; 1 - |z|^2 + 2\bar{z},\; 1 + |z|^2)$, which at orthogonal Bring period phase $z = i t_2$ ($t_1 = 0$) satisfies $|u_{e2}(0, t_2)|^2 = D_e(0, t_2)^2$ ($|U_{e2}^{\mathrm{PMNS}}|^2 = 1/3$, $3(1 - \sin^2\theta_{13})\sin^2\theta_{12} = 1$) and for general $z \in R[i]$ satisfies
$$
\operatorname{Im}\bigl(u_{e2}\,u_{\mu 3}\,\overline{u_{e3}}\,\overline{u_{\mu 2}}\bigr) = 2\,t_2\bigl(1 - |z|^2\bigr)\,D_e(z)^2.
$$

The idea is that the gate is a parity count. A singlet in $\mathrm{Sym}^2 W$ comes either from one
simple paired with itself through a symmetric form, or from two copies of a simple paired
antisymmetrically; forbidding both leaves only distinct half-integer spins, whose dimensions are
even.

Start with one simple. By Clebsch--Gordan, $V_j \otimes V_j = \bigoplus_{k=0}^{2j} V_k$, and $V_k$ lies
in $\mathrm{Sym}^2 V_j$ exactly when $2j - k$ is even. So the singlet $k = 0$ lies in
$\mathrm{Sym}^2 V_j$ exactly when $2j$ is even, that is, when $\dim V_j$ is odd; this is the
Frobenius--Schur sign of the input. Self-duality alone does not decide the gate: the symplectic
fundamental passes and the orthogonal adjoint fails.

Now a general object $W \cong \bigoplus_j m_j V_j$. Then $\mathrm{Sym}^2 W$ splits into the pieces
$\mathrm{Sym}^2(\mathbb{C}^{m_j} \otimes V_j)$ and the mixed pieces
$\mathbb{C}^{m_i m_j} \otimes V_i \otimes V_j$ for $i \ne j$. A mixed piece has a singlet only if
$V_j \cong V_i^{*} \cong V_i$, which fails for distinct simples; this is where self-duality is used.
In the diagonal piece, $\mathrm{Sym}^2(M \otimes V_j) = \mathrm{Sym}^2 M \otimes \mathrm{Sym}^2 V_j
\oplus \Lambda^2 M \otimes \Lambda^2 V_j$, and the singlet sits in $\mathrm{Sym}^2 V_j$ or in
$\Lambda^2 V_j$ according to the parity of $2j$. So it contributes $\dim \mathrm{Sym}^2 M =
\binom{m_j+1}{2}$ or $\dim \Lambda^2 M = \binom{m_j}{2}$ singlets, which is the displayed count.

The count is a sum of natural numbers, so it is zero exactly when each term is: $m_j = 0$ whenever
$2j$ is even, and $m_j \le 1$ whenever $2j$ is odd. Then $W$ is a sum of distinct $V_j$ with $2j$ odd,
each of even dimension $2j+1$, and $\dim W$ is even, so it is not $3$.

The Clebsch--Gordan rule and the Frobenius--Schur types are the cited input, encoded in the index
model `sym2Indices`; the counting is formalised. The single-simple criterion is
`Sym2GateParity.gate_fails_iff_odd_dim` (with `self_duality_does_not_decide_gate`); the vanishing
criterion is `Sym2GateMultiplicity.sym2SingletCount_eq_zero_iff`, the parity is
`even_dimOfMult_of_gate`, and `dimOfMult_ne_three_of_gate` excludes $3$. The Lean, like this
proof, uses the classical fusion and Frobenius--Schur data, which the quantisation keeps at
generic $q$; it does not treat a root of unity.

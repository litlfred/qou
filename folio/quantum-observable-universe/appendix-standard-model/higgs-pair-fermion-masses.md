[The conjecture on the Higgs pair](#conj:higgs-pair-scale) has no bidoublet. This remark says which mass terms remain, and tests the heaviest one, the top quark's. The mechanism is that of Hall and Harigaya \cite{hall-harigaya2018}, \cite{hall-harigaya2019}.

*Which terms exist.* A left matter doublet and a right one form an invariant only together with one $H_L$ and one $H_R$. For quarks the charge $X = \tfrac12(B - L)$ is $\tfrac16$ on the left doublet $Q$ and $-\tfrac16$ on the right one $Q^c$. It is $\tfrac12$ on both Higgs doublets. So the charges leave two terms:
$$
Q\,Q^c\,H_L\,H_R^* \ \text{(up quarks)}, \qquad Q\,Q^c\,H_L^*\,H_R \ \text{(down quarks)}.
$$
The same two terms with leptons give the neutrinos and the charged leptons. They have dimension five.

*Where they can come from.* Let a heavy fermion have the mass parameter $m$ and couple to $Q H_L$ and to $Q^c H_R$, up to conjugates. By the exchange symmetry both couplings have the same size $x$. Let $v_R$ be the length of $H_R$ in the vacuum, and $v \ll v_R$ that of $H_L$. The masses follow from the matrix
$$
\begin{pmatrix} 0 & x v \\ x v_R & m \end{pmatrix}, \qquad y = \frac{x^2 v_R}{\sqrt{m^2 + x^2 v_R^2}},
$$
where $y v$ is the light mass, to first order in $v$. So $y \le x$, and the heavy mass is $x^2 v_R / y$, which is at least $y\,v_R$. A small mass needs a large $m$ or a small $x$. For up quarks the heavy fermion can belong to the $45$ or the $54$ of $\mathrm{SO}(10)$, and for down quarks and charged leptons to the $10$. The $45$ is the space of roots and diagonal charges, so such a fermion carries the charge of a pair of strand changes. In the $45$ two components contribute to the top mass. With equal $m$ and $x$ they give $y = 2x^2 m v_R/(m^2 + x^2 v_R^2)$, and again $y \le x$.

*The top quark.* The running top coupling at the start of the stage is between ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.top_coupling_at_stage.min | precision: 3 }}$ and ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.top_coupling_at_stage.max | precision: 3 }}$. So $x$ must be at least about one half, which is not large, and there must be a heavy partner of the top quark with a mass of at least about $\tfrac12 v_R$. This passes the test: the conjecture allows the mass of the top quark. It does not predict it.

*The partner needs its multiplet.* If only a part of the $45$ is light, and the rest is as heavy as the energy $M_U$ where the couplings meet, the mixing angle changes. The table uses the running of [the comparison](#rem:higgs-pair-scale-comparison), with $1.01 \le x/y_t \le 2$.

| Light part of the $45$, as (colour, left, right) | $\sin^2\theta_W(M_Z)$ | $\log_{10}(M_U/\mathrm{GeV})$ |
|---|---|---|
| all | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.complete.sin2.min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.complete.sin2.max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.complete.log10_MU.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.complete.log10_MU.max | precision: 3 }}$ |
| $(3, 1, 1)$ only | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.singlet.sin2.min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.singlet.sin2.max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.singlet.log10_MU.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.singlet.log10_MU.max | precision: 3 }}$ |
| $(3, 2, 2)$ only | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.bidoublet.sin2.min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.bidoublet.sin2.max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.bidoublet.log10_MU.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.bidoublet.log10_MU.max | precision: 3 }}$ |
| both of these | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.both.sin2.min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.both.sin2.max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.both.log10_MU.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-matching.data.summary.partial_45.both.log10_MU.max | precision: 3 }}$ |

The measured angle is $0.23122(4)$. The second and third rows miss it. So one light component alone does not work, unless something else compensates for it.

*What stays open.*

- *Neutrinos.* A complete light $45$ contains triplets of the left isospin. They would give the heaviest neutrino a mass of the order $y_t v^2/v_R$, some hundreds of electronvolts. A strong suppression is needed. Hall and Harigaya obtain it from the mixing of the lepton doublet with a heavy one.
- *Down quarks and charged leptons.* One $10$ without further splitting gives both the same coupling in each generation, at $M_U$. The first two generations do not have this. [The colour-free condensate](#prop:colour-free-projector) splits a $10$ only at second order, because the $210$ does not occur in the symmetric square of the $10$.
- *The numbers.* Neither $x$ nor $m$ nor the pattern of the generations is derived from strands.

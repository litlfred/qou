This remark compares with measured masses. Nothing here enters a proof. [The heavy partner of the top quark](#rem:higgs-pair-fermion-masses) can belong to the $45$ or to the $54$ of $\mathrm{SO}(10)$, and [the bottom and tau masses](#rem:higgs-pair-bottom-tau) do not decide between them. Here we ask what the strands say, with the notation of the two remarks.

*Strands alone select the $45$.* The partner couples to one matter state and one Higgs state, and one of the two is conjugated. Suppose that the coupling is direct, which means that it is invariant under $\mathrm{SO}(10)$ without the help of a condensate. Then [the $54$ cannot couple](#prop:symmetric-square-on-strand-sets). What remains is the content of $16 \otimes \overline{16}$, which is $1$, $45$ and $210$. The $1$ has no colour, so it cannot contain the partner. A complete light $210$ makes a gauge coupling diverge at $\log_{10}(\mu/\mathrm{GeV})$ of ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.log10_pole_210.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.log10_pole_210.max | precision: 3 }}$, before the couplings meet. So a single complete light multiplet with a direct coupling is the $45$.

*Its plain form fails.* Let the whole $45$ have one mass and one coupling where the gauge couplings meet. In the $45$ the right-handed tau mixes with a triplet of the right isospin. This mixing has the same mass and the same coupling as that of the quark doublet with its partner. So both are reduced by the same factor, up to a small change by the running, and the two reductions cancel in the ratio $y_b/y_\tau$. We take the partners of the bottom quark and the tau in one $10$, with equal couplings at the same energy and small mass parameters. The table compares the ratio at the start of the left--right stage, at one loop and with gauge couplings only. The ranges are over the two values of $\alpha_s$, over two loops with and without the shift for the third loop, and over two choices of the light multiplets.

| | $y_b/y_\tau$ at $v_R$ |
|---|---|
| plain $45$, for any size of the mixing | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.predicted.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.predicted.max | precision: 3 }}$ |
| measured masses | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.measured.min | precision: 3 }}$ to ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.measured.max | precision: 3 }}$ |

The plain $45$ is too large by more than $50\%$. For $x \le 2y_t$ we estimate the loops left out at a few percent. A large common mass parameter for the partners of the bottom quark and the tau makes the ratio larger still. So this version, with these assumptions and without mixing between the generations, is excluded. Hall and Harigaya already note that the $45$ needs triplets heavier than the partner of the quark doublet \cite{hall-harigaya2019}.

*The condensate does not split the two relevant masses in first order.* [The projector $P$](#meqou-foundations:prop:split-bundle-block-neutral-projector) onto colour-free sets is a constant plus a multiple of a four-form. In the mass term of the $45$ the four-form has these values, up to a common factor:

| Part of the $45$, as (colour, left, right) | role | value |
|---|---|---|
| $(8, 1, 1)$ | | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.four_form_on_45.c8_l1_r1 }}$ |
| $(3, 1, 1)$ and its conjugate | partner of the right-handed top | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.four_form_on_45.c3_l1_r1 }}$ |
| $(1, 1, 1)$ | | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.four_form_on_45.c1_l1_r1 }}$ |
| $(3, 2, 2)$ and its conjugate | partner of the quark doublet | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.four_form_on_45.c3_l2_r2 }}$ |
| $(1, 3, 1)$ and $(1, 1, 3)$ | partners of the leptons | ${{ qou.computations.standard_model.higgs-pair-plain-45.data.four_form_on_45.c1_l3_r1 }}$ |

The last two rows have the same value, so the two reductions still cancel.

*Using the condensate once in a coupling repairs this.* There are two ways.

- *Keep the $45$.* $P$ is $0$ on the matter states with colour and $1$ on the leptons. So a factor $1 + \varepsilon P$ in the coupling to the $10$ separates the bottom quark from the tau. The masses need a bottom coupling of ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.needed_coupling_ratio.min | precision: 2 }}$ to ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.needed_coupling_ratio.max | precision: 2 }}$ times the tau coupling, which is $\varepsilon$ between ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.epsilon.min | precision: 2 }}$ and ${{ qou.computations.standard_model.higgs-pair-plain-45.data.summary.epsilon.max | precision: 2 }}$.
- *Allow the $54$.* The four-form of $P$, together with the $54$, has an invariant coupling to a matter state and a Higgs state. With the vacuum value of $H_R$ it mixes the quark doublet with its partner, and it does not mix the charged leptons. This is the case of the $54$ in [the remark on the bottom and tau masses](#rem:higgs-pair-bottom-tau).

Both terms have a higher dimension, and their size is free. So the strands do not decide between the $45$ and the $54$ either. Other repairs are possible, for example unequal masses inside the $45$ or the $10$, more multiplets, or mixing between the generations. Hall and Harigaya allow such corrections from the breaking of $\mathrm{SO}(10)$ \cite{hall-harigaya2019}. None of them is derived from strands here.

*Interpretation of the :refterm[one-dimensional channel]{#one-dim-qou-channel}.*

Information is encoded in the braid word $\beta$ and read out via the Markov trace $\mathrm{tr}_M(\beta)$. Braid words sharing the same trace are indistinguishable to the receiver. The **capacity** of the channel is the entropy of the reachable trace image. It counts the distinguishable values of $\mathrm{tr}_M(\beta)$ rather than the raw braids.

An elementary crossing provides at most the :refterm[operational entropy]{#operational-entropy} $\eta_q = (2q-1)/q^3$. The capacity of an $n$-strand fibre carrying a length-$\ell$ braid is bounded by $\ell\,\eta_q$ $q$-bits. This bound constitutes a one-dimensional analogue of the Bekenstein and Bremermann limits. 

Because parallel fibres do not interact, their joint Markov trace multiplies and their capacities add. A bundle of $k$ independent fibres carries exactly $k$ times the single-fibre capacity. This mirrors the classical additivity of independent information channels.

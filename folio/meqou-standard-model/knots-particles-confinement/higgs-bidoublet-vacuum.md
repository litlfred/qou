Let $\mathbf{C}$ be a $K$-linear monoidal category, let $A^{(H)}$ be the Higgs object of [the $G$-action conjecture](#conj:g-action-on-aether), and let $A^{(H)*}$ be a two-sided dual, with coevaluation $\eta \colon \emptystrand \to A^{(H)} \otimes A^{(H)*}$ and evaluation $\varepsilon \colon A^{(H)} \otimes A^{(H)*} \to \emptystrand$ such that $\varepsilon \circ \eta = t \cdot \mathrm{id}_{\emptystrand}$ with $t \in K^{\times}$.

The :defterm[Higgs bidoublet vacuum]{#higgs-bidoublet-vacuum} is the point / copoint pair

$$
  X_H \;:=\; A^{(H)} \otimes A^{(H)*}, \qquad
  \varrho_H \;:=\; \eta \colon \emptystrand \to X_H, \qquad
  \varrho_H^{*} \;:=\; \varepsilon \colon X_H \to \emptystrand,
$$

with pairing scalar $t$. When the trace is the pivotal trace, $t = \dim_q A^{(H)} = [2]_q$.

The choice of $X_H$ rather than $A^{(H)}$ is forced by two facts.

1. If $\emptystrand$ and $A^{(H)}$ are simple and $A^{(H)} \not\cong \emptystrand$, every morphism $\emptystrand \to A^{(H)}$ is zero (Schur's lemma). So a nonzero vacuum point that is a morphism of $\mathbf{C}$ cannot live on $A^{(H)}$. Here $\mathbf{C}$ is the custodial category, the representations of the diagonal $\mathrm{SU}(2)_V$ that the vacuum leaves unbroken. Under the gauge group $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ the vacuum point is a vector that is not invariant, and that non-invariance is what gives the $W$ and $Z$ their masses.
2. The coevaluation $\eta$ is nonzero whenever $\mathrm{id}_{A^{(H)}} \neq 0$ (the zig-zag identity). So $X_H$ does carry one.

The pair $(\varrho_H, \varrho_H^{*})$ is an instance of the point / copoint datum of [the vacuum-idempotent proposition](#prop:higgs-vacuum-residual-idempotent). Its vacuum idempotent is $e_H = t^{-1}\,\eta\,\varepsilon$, and its residual is the traceless part of $\mathrm{End}\,A^{(H)}$, of trace $[2]_q^2 - 1 = [3]_q$. As an immediate commutative-ring corollary of the self-dual shift-Laplacian $K_{W,W^*} = [2]_q - 2$ (which obeys $[3]_q = 3 + h^2 = 3 + K_{W,W^*}([2]_q + 2)$), the squared residual excess above its classical value factors identically as

$$
  [3]_q^2 - 9 \;=\; ([3]_q - 3)([3]_q + 3) \;=\; K_{W,W^*}([2]_q + 2)([3]_q + 3),
$$

strictly positive for every $q > 1$.

In the Standard Model this is the custodial reading of the Higgs field: the doublet written as a $2 \times 2$ bidoublet under $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$, whose vacuum is proportional to the identity and leaves the diagonal custodial $\mathrm{SU}(2)$ unbroken \cite{sikivie-susskind-voloshin-zakharov1980}, \cite{logan2014-tasi-higgs}, \cite{plantey-solberg2024-custodial}. The categorical facts used, Schur's lemma for simple objects and $\mathrm{Hom}(\emptystrand, A \otimes A^{*}) \cong \mathrm{End}\,A$ by rigidity, are standard \cite{etingof-gelaki-nikshych-ostrik2015-tensor-categories}.

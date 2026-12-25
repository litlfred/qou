Let $\mathbf{C}$ be a $K$-linear monoidal category, let $A^{(H)}$ be the Higgs object of [the $G$-action conjecture](#conj:g-action-on-aether), and let $A^{(H)*}$ be a two-sided dual, with coevaluation $\eta \colon \mathbf{1} \to A^{(H)} \otimes A^{(H)*}$ and evaluation $\varepsilon \colon A^{(H)} \otimes A^{(H)*} \to \mathbf{1}$ such that $\varepsilon \circ \eta = t \cdot \mathrm{id}_{\mathbf{1}}$ with $t \in K^{\times}$.

The :defterm[Higgs bidoublet vacuum]{#higgs-bidoublet-vacuum} is the point / copoint pair

$$
  X_H \;:=\; A^{(H)} \otimes A^{(H)*}, \qquad
  \varrho_H \;:=\; \eta \colon \mathbf{1} \to X_H, \qquad
  \varrho_H^{*} \;:=\; \varepsilon \colon X_H \to \mathbf{1},
$$

with pairing scalar $t$. When the trace is the pivotal trace, $t = \dim_q A^{(H)} = [2]_q$.

The choice of $X_H$ rather than $A^{(H)}$ is forced by two facts.

1. If $\mathbf{1}$ and $A^{(H)}$ are simple and $A^{(H)} \not\cong \mathbf{1}$, every morphism $\mathbf{1} \to A^{(H)}$ is zero (Schur's lemma). So a nonzero vacuum point that is a morphism of $\mathbf{C}$ cannot live on $A^{(H)}$. Here $\mathbf{C}$ is the custodial category, the representations of the diagonal $\mathrm{SU}(2)_V$ that the vacuum leaves unbroken. Under the gauge group $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ the vacuum point is a vector that is not invariant, and that non-invariance is what gives the $W$ and $Z$ their masses.
2. The coevaluation $\eta$ is nonzero whenever $\mathrm{id}_{A^{(H)}} \neq 0$ (the zig-zag identity). So $X_H$ does carry one.

How the gauge fields act on $X_H$ is not fixed by this definition. That they act as on the realified doublet, the weak letters on the left factor and hypercharge on the right, and not by the tensor action on $A^{(H)} \otimes A^{(H)*}$, is the named choice :refterm[N71]{#named-choice-n71}; nonzero $W$ and $Z$ masses and $\rho = 1$ rest on it.

The pair $(\varrho_H, \varrho_H^{*})$ is an instance of the point / copoint datum of [the vacuum-idempotent proposition](#prop:higgs-vacuum-residual-idempotent). Its vacuum idempotent is $e_H = t^{-1}\,\eta\,\varepsilon$, and its residual is the traceless part of $\mathrm{End}\,A^{(H)}$, of trace $[2]_q^2 - 1 = [3]_q$.

In the Standard Model this is the custodial reading of the Higgs field: the doublet written as a $2 \times 2$ bidoublet under $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$, whose vacuum is proportional to the identity and leaves the diagonal custodial $\mathrm{SU}(2)$ unbroken \cite{sikivie-susskind-voloshin-zakharov1980}, \cite{logan2014-tasi-higgs}, \cite{plantey-solberg2024-custodial}. The categorical facts used, Schur's lemma for simple objects and $\mathrm{Hom}(\mathbf{1}, A \otimes A^{*}) \cong \mathrm{End}\,A$ by rigidity, are standard \cite{etingof-gelaki-nikshych-ostrik2015-tensor-categories}.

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

In the category of axiom S0 of [the Standard Model](#def:standard-model), where $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ acts, $X_H$ is read by :refterm[N12]{#meqou-foundations:named-choice-n12} as the restriction of scalars of the Higgs strand $A^{(H)}$, whose complexification is $A^{(H)} \oplus A^{(H)*}$, the pair $(H, \tilde H)$, and not as the tensor product $A^{(H)} \otimes A^{(H)*}$ of that category. Both readings restrict to the same custodial object, with the same $\eta$ and $\varepsilon$, but on the tensor product the gauge action fixes $\eta$ and every gauge mass vanishes.

The pair $(\varrho_H, \varrho_H^{*})$ is an instance of the point / copoint datum of [the vacuum-idempotent proposition](#prop:higgs-vacuum-residual-idempotent). Its vacuum idempotent is $e_H = t^{-1}\,\eta\,\varepsilon$, and its residual is the traceless part of $\mathrm{End}\,A^{(H)}$, of trace $[2]_q^2 - 1 = [3]_q$. As an immediate commutative-ring corollary of the self-dual shift-Laplacian $K_{W,W^*} = [2]_q - 2$ (which obeys $[3]_q = 3 + h^2 = 3 + K_{W,W^*}([2]_q + 2)$), the squared residual excess above its classical value factors identically as

$$
  [3]_q^2 - 9 \;=\; ([3]_q - 3)([3]_q + 3) \;=\; K_{W,W^*}([2]_q + 2)([3]_q + 3),
$$

strictly positive for every $q > 1$.

In the Standard Model this is the custodial reading of the Higgs field: the doublet written as a $2 \times 2$ bidoublet under $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$, whose vacuum is proportional to the identity and leaves the diagonal custodial $\mathrm{SU}(2)$ unbroken \cite{sikivie-susskind-voloshin-zakharov1980}, \cite{logan2014-tasi-higgs}, \cite{plantey-solberg2024-custodial}. The categorical facts used, Schur's lemma for simple objects and $\mathrm{Hom}(\emptystrand, A \otimes A^{*}) \cong \mathrm{End}\,A$ by rigidity, are standard \cite{etingof-gelaki-nikshych-ostrik2015-tensor-categories}.

**Unique Higgs doublet count, custodial $q_R = q$ lock, and Bring--Weyl four-dimensional selection.** Three independent algebraic locks single out $N_H = 1$ light Higgs doublet: the generation-independent one-loop unification ratio $B_{\mathrm{unif}}(N_H) = (110 + 5 N_H)/(220 - 2 N_H)$ is strictly monotone and equals $115/218$ if and only if $N_H = 1$; the tree-level custodial $\rho_0 = 1$ Diophantine equation $n(n + 2) = 3 y^2$ ($n = 2 I, y = 2 Y$) across $1 \le n \le 5$ has the weak doublet ($I = 1/2, Y = \pm 1/2$) as its unique solution; and single-doublet Yukawa coupling automatically guarantees tree-level flavour conservation ($[v Y_1, Y_1] = 0$), whereas $N_H = 2$ opens a non-vanishing off-diagonal flavour-changing obstruction. Combining Yukawa invariance with chiral gauge and gravitational anomaly cancellation uniquely fixes the neutral-vacuum hypercharge to $Y_H = \pm 1/2$, while the custodial deformation lock $[2]_{q_R} = [2]_q \iff q_R = q$ ($q, q_R > 1$) separates the custodial sector from an undeformed abelian pair by the strictly positive excess $[2]_{q_0}^2 - 2[2]_{q_0} = 0.021912$ ($0.542\%$), leaving the dynamical origin of $q_R = q$ explicitly open. On the geometric side, the Bring--Weyl action $S_5 \cong W(A_4)$ leaves all three Bring power sums $p_1, p_2, p_3$ invariant and admits only two four-dimensional irreducible representations ($\mathrm{std}_4$ and $\mathrm{std}_4 \otimes \mathrm{sgn}$), uniquely selecting $\mathrm{std}_4 \cong H_4(A_4^*)$ via reflection trace ($+2 \neq -2$) and the cubic sign flip $p_3(-s_1 v) = -p_3(v)$ while keeping the physical identification with spacetime external.

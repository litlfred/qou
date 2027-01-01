Let $K$ be a surreal base field extending $\mathbb{R}$, with valuation ring $K_{\mathrm{fin}} = \{x \in K : \exists n \in \mathbb{N},\, |x| \le n\}$ of finite elements and maximal ideal $K_{\mathrm{inf}} = \{x \in K : \forall n \ge 1,\, |x| < 1/n\}$ of infinitesimals.

Robinson's **:defterm[standard-part map]{#standard-part-functor}** $\mathrm{st} \colon K_{\mathrm{fin}} \to \mathbb{R}$ sends each finite element $x \in K_{\mathrm{fin}}$ to the unique real number $r \in \mathbb{R}$ such that $x - r \in K_{\mathrm{inf}}$ \cite{robinson1966,alling1987}:

$$
  \mathrm{st}(x) = \sup\{q \in \mathbb{Q} : q \le x\} = \inf\{q \in \mathbb{Q} : q \ge x\}.
$$

It is a surjective ring homomorphism with kernel $K_{\mathrm{inf}}$, inducing $K_{\mathrm{fin}} / K_{\mathrm{inf}} \xrightarrow{\sim} \mathbb{R}$ and extending coefficientwise to a functor on categories enriched in finite-coefficient $K$-modules.

**Functorial extension.** For a $K$-linear category $\mathbf{C}$ equipped with a [birthday grading](#def:surreal-birthday-grading), the **standard-part functor** $\mathrm{St} \colon \mathbf{C}_{\le \omega+1}^{\mathrm{fin}} \to \mathbf{C}_{\mathbb{R}}$ acts as the identity on objects and applies $\mathrm{st}$ entrywise to finite-coefficient morphism matrices. It is $K_{\mathrm{fin}}$-linear ($\mathrm{St}(af + bg) = \mathrm{st}(a)\mathrm{St}(f) + \mathrm{st}(b)\mathrm{St}(g)$), monoidal ($\mathrm{St}(f \otimes g) = \mathrm{St}(f) \otimes \mathrm{St}(g)$), and a right inverse to the inclusion $\mathbf{C}_{\mathbb{R}} \hookrightarrow \mathbf{C}_{\le \omega+1}^{\mathrm{fin}}$.

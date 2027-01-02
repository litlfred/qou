Let $\mathbf{C}$ be a [rigid monoidal category](#def:rigid-monoidal-category) in which every object $X$ comes with a dual $X^{*}$ placed on its right: morphisms $\mathrm{coev}_X \colon \emptystrand \to X \otimes X^{*}$ and $\mathrm{ev}_X \colon X^{*} \otimes X \to \emptystrand$ satisfying the [snake identities](#def:snake-identity). (In the notation of the [rigid monoidal category](#def:rigid-monoidal-category), $X$ is the dual $(X^{*})^{\vee}$ of $X^{*}$.) Let $a \colon \mathrm{id}_{\mathbf{C}} \Rightarrow (-)^{**}$ be a [pivotal structure](#meqou-annexes:rem:glossary-pivotal-category), a monoidal natural isomorphism $a_X \colon X \xrightarrow{\sim} X^{**}$.

The :defterm[categorical trace]{#categorical-trace} of an endomorphism $f \colon X \to X$ is the closed diagram

$$
  \operatorname{tr}(f) \;=\; \mathrm{ev}_{X^{*}} \circ \bigl((a_X \circ f) \otimes \mathrm{id}_{X^{*}}\bigr) \circ \mathrm{coev}_X \;\in\; \mathrm{End}_{\mathbf{C}}(\emptystrand),
$$

an element of the [vacuum monoid](#prop:vacuum-monoid): open a strand pair from the vacuum, apply $f$ on the left strand, cross to the double dual with the pivotal structure, and close the pair. The :defterm[categorical dimension]{#categorical-dimension} of $X$ is $d_X = \operatorname{tr}(\mathrm{id}_X)$, the value of a single closed loop coloured by $X$.

This is the right trace; the left trace, which closes the loop on the other side, can differ from it unless the pivotal structure is spherical.

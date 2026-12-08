The rigid structure of $\mathbf{C}$ supplies the evaluation and
coevaluation morphisms $\mathrm{ev}_A \colon A^\vee \otimes A \to \mathbf{1}$
and $\mathrm{coev}_A \colon \mathbf{1} \to A \otimes A^\vee$
([rigid :refterm[monoidal category]{#monoidal-category}](#def:rigid-monoidal-category)).  The
tensor $\Phi \otimes \mathrm{id}_{A^\vee}$ is an endomorphism of
$A \otimes A^\vee$ by functoriality of $\otimes$, and the transposition
$\mathrm{swap} \colon A \otimes A^\vee \to A^\vee \otimes A$ brings its
target into the source of $\mathrm{ev}_A$.  The composition

$$
  \mathbf{1}
  \xrightarrow{\mathrm{coev}_A}
  A \otimes A^\vee
  \xrightarrow{\Phi \otimes \mathrm{id}_{A^\vee}}
  A \otimes A^\vee
  \xrightarrow{\mathrm{swap}}
  A^\vee \otimes A
  \xrightarrow{\mathrm{ev}_A}
  \mathbf{1}
$$

is therefore a morphism $\mathbf{1} \to \mathbf{1}$.  It is, by
definition, the categorical trace $\mathrm{tr}(\Phi)$ of $\Phi$ formed
from the rigid structure and the transposition, so
$\mathfrak{S}_\Phi = \mathrm{tr}(\Phi)$.  $\square$

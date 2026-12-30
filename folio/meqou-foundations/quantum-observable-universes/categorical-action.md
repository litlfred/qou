Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} whose Hopf--Haar object $A$ has a dual $A^{\vee}$; this is the case exactly if the fibre of $A$ is a finitely generated projective $R$-module ([objects with duals](#prop:objects-with-duals)). A :defterm[categorical action]{#categorical-action} on $(\mathbf{C}, A, \tau)$ is a morphism $\mathfrak{S} \colon \emptystrand \to \emptystrand$ of the form

$$
  \mathfrak{S}
  = 
  \mathrm{ev}_A
    \circ
    \mathrm{swap}
    \circ
    \bigl(\Phi \otimes \mathrm{id}_{A^\vee}\bigr)
    \circ
    \mathrm{coev}_A,
$$

where $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$ is the Lagrangian endomorphism and $\mathrm{swap} \colon A \otimes A^\vee \to A^\vee \otimes A$ is the symmetry (or braiding) of $\mathbf{C}$. The evaluation $\mathrm{ev}_A \colon A^\vee \otimes A \to \emptystrand$ and coevaluation $\mathrm{coev}_A \colon \emptystrand \to A \otimes A^\vee$ are the structure maps of the rigid duality on $A$. Composing them with an inserted endomorphism produces the categorical trace $\mathfrak{S} = \mathrm{tr}(\Phi)$. If $A$ has infinite rank, the same definition applies to each finite-rank truncation $A_{\le J}$ and its endomorphisms.

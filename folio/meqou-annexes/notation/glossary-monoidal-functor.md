**:defterm[Monoidal functor]{#monoidal-functor}.** A functor $F \colon \mathbf{C} \to \mathbf{D}$ between monoidal categories equipped with a natural transformation $\mu_{X,Y} \colon F(X) \otimes F(Y) \to F(X \otimes Y)$ and a morphism $\epsilon \colon \emptystrand_{\mathbf{D}} \to F(\emptystrand_{\mathbf{C}})$. These are compatible with the associator and unitors.

The functor is *lax* monoidal when $\mu$ and $\epsilon$ are arbitrary morphisms and *strong* monoidal when they are isomorphisms.

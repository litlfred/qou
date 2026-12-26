*Proof.* Within its scope (a fixed base category, with the section changing only the differential) the proposition holds by definition: the two Hom-spaces are literally the same space. It makes no claim about a category that varies with $q$. The point is that a section $q$ touches only the differential layer, while observability is a condition on a morphism space of $\mathbf{C}$ that the differential never enters; so the condition cannot see which section is chosen.

The space $\mathrm{Hom}_{\mathbf{C}}(\mathbf{1}, \mathrm{Ad}(A))$
is computed in the category $\mathbf{C}$.  Over the
[aether line bundle](#def:aether-line-bundle) the triple
$(\mathbf{C}, A, \tau)$ is the base datum, held fixed, and a section
$q \colon M \to \mathbb{G}_m$ determines only the differential $d_q$ on
$\Omega^\bullet(A)$; varying the section does not modify the objects,
morphisms, tensor product or braiding of $\mathbf{C}$.  The adjoint object
$\mathrm{Ad}(A)$ is defined via the conjugation action
$a \mapsto S(a_{(1)})xa_{(2)}$, which involves only the Hopf structure
$(\mu, \Delta, S)$ of the fixed algebra $A$, and is therefore the same object
for every section.  This is a statement about one fixed triple: when $A$ is
itself a $q$-deformation such as $\mathcal{O}_{q'}(\mathrm{SU}(2))$, its
deformation parameter $q'$ is part of the base datum and is not varied with
the section $q$.

The subscript $\mathbf{C}_q$ in the notation
$\mathrm{Hom}_{\mathbf{C}_q}$ refers to the category equipped
with the differential $d_q$.  But
$\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A))$ involves no
differential — it is a morphism space in the underlying
:refterm[monoidal category]{#monoidal-category}, which is the same for all $q$.

The observability axiom of [a QOU](#def:quantum-observable-universe) is the vanishing $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ and nothing else. The two Hom-spaces in the statement are the same space, so if one vanishes so does the other, for any pair of sections, $q = 1$ included.

**Corollary.**  The QOU axioms (observability, measurability,
volume constraint) are properties of the
[aether line bundle](#def:aether-line-bundle) base
$(\mathbf{C}, A, \tau)$, not of any particular fibre
$q \in \mathbb{G}_m$.  They hold uniformly over
$\mathbb{G}_m$, including at the torsion point $q = 1$, for the fixed
base category. When the category itself varies with $q$, as the root-of-unity
truncation does, this argument does not apply.

In Lean, `QOU.ObservabilitySection.observable_section_independent` states this for a fixed preadditive monoidal category $\mathbf{C}$. A section is a square-zero differential on a fixed object, the morphisms of $\mathbf{C}_q$ are those of $\mathbf{C}$, and $\mathrm{Ad}(A)$ is one object of $\mathbf{C}$. Observability over two sections is then the same statement. $\square$

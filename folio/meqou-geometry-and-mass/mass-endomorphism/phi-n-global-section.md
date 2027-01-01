In the homological formulation of shell closure,
the categorical mass endomorphism $\Phi_n \in \mathrm{End}_{\mathbf{C}}(A^{\otimes n})$ is defined as a global section of the categorical mass
functor over the rigid :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} $\mathbf{C}$, fixed
by its compatibility with the Frobenius--Hopf :refterm[aether]{#meqou-annexes:aether} axioms across
every sub-tensor-factor of $A^{\otimes n}$.

**Global neutrality versus local screening**

A local explanation of shell closure, "screening", would have
something local at each vortex trivialise the full-twist action.
That picture carries two flaws:

1. **Anomalous ribbon flux.** A non-trivial ribbon (= framing)
   action on $\Phi_n$ at a non-magic level $n$ would propagate
   unboundedly up the brane tower
   ([recursive-brane-tower](#meqou-foundations:def:recursive-brane-tower)). Each
   brane level $A_{n+1} = A_n \otimes \Omega^1(A_n)$ inherits the
   framing flux. Without a global cancellation mechanism, the
   accumulated flux at the :refterm[descent]{#meqou-foundations:descent} limit diverges.
2. **Finite observable mass.** The categorical mass identity is finite:
   $\mathfrak{m}(\varrho) \in \mathbb{R}$ for every observed colour-neutral state. Finite observable mass is incompatible with
   unbounded framing flux.

Within this model, reconciling finite observable mass with the brane-tower propagation motivates global topological
neutrality at saturation: at $n \in \mathfrak{M}$ with $n \geq 8$, the ribbon
action on $\Phi_n$ is conjectured to vanish globally in the centre of the braid group
([categorical neutrality of saturated shells](#conj:categorical-neutrality-saturated-shells)).

**The categorical-functor view**

In the language of monoidal functors, $\Phi_n$ is

$$
  \Phi_n = (\text{global section of } \mathcal{F}_{\text{mass}})_n,
\qquad
  \mathcal{F}_{\text{mass}}:
    \mathbf{C} \to \mathbf{C},
\qquad
  X \mapsto (\int_A \otimes \mathrm{id}) \circ \Delta \circ (X \otimes -).
$$

The functor $\mathcal{F}_{\text{mass}}$ takes an aether object
$X$ to its mass endomorphism. The global section $\Phi_n$ at level
$n$ provides the assignment of $\mathcal{F}_{\text{mass}}(A^{\otimes n})$
that respects all the aether's monoidal-functor structure
simultaneously, including the central full-twist action on each
$A^{\otimes n}$. Requiring $\Phi_n$ to form a global
section enforces the aether-level constraint that the central action vanishes at
saturated $n$.

**What this asks of the mass endomorphism**

In this view, describing $\Phi_n$ amounts to finding the categorical global
section that satisfies the saturated-shell global-neutrality
constraint.

This remark interprets the
[categorical neutrality of saturated shells](#conj:categorical-neutrality-saturated-shells)
only. It makes no new logical claim. The mathematical content resides in the
saturated-shell
and [shell-condensation](../../meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation.md)
conjectures, which are themselves conditional on this global-section
formulation.

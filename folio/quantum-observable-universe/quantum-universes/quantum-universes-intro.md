A **:refterm[quantum universe]{#quantum-universe}** is the purely categorical :refterm[aether]{#aether} from which
the framework later reads off physics: its axioms are chosen so that,
once observability and a volume constraint are imposed, they *force*
$\mathrm{SU}_2(R)$ as the physical gauge group rather than assuming it.
Before the axioms, it helps to have one instance in hand:
$\mathbf{Rep}(\mathrm{SU}(2))$, the category of representations of
$\mathrm{SU}(2)$, is a rigid :refterm[braided monoidal category]{#braided-monoidal-category}
carrying a Frobenius--Hopf object, and it is the guiding example
throughout this chapter. Its braiding is symmetric, which is the
classical case; the one-parameter deformation that breaks the symmetry
is extracted from the braiding in [Quantum Observable Universes](#chap:qou).

This chapter introduces the **quantum universe** (QU) and its transcribed module models. A quantum universe is a ring-free pair $(\mathbf{C}, A)$ consisting of a balanced :refterm[braided monoidal category]{#braided-monoidal-category} $\mathbf{C}$ and a [Frobenius--Hopf aether](#def:frobenius-hopf-aether) object $A$ equipped with a natural frame coaction $\delta_X \colon X \to A \otimes X$. Equipping $(\mathbf{C}, A)$ with a faithful strong monoidal transcription functor $\tau$ over a commutative counting ring $R$ yields a **model** $(\mathbf{C}, A, \tau)$ in which unit simplicity and universal first-order differentials reside on the transcribed image. Duals for general objects are not part of this definition. They are imposed in [Quantum Observable Universes](#chap:qou), on models of a quantum observable universe, where they carry antiparticles; the constructions later in this chapter that do use duals — the :refterm[involutive structure]{#involutive-structure}, the :refterm[categorical Hodge star]{#categorical-hodge-star}, the internal :refterm[Poisson object]{#poisson-object} — say so in their own hypotheses. The chapter opens with categorical preliminaries ([§ Rigid monoidal categories](#sec:rigid-monoidal)), states the core axioms ([§ The Quantum Universe](#sec:quantum-universe)), and derives their first consequences — the Frobenius relation, involutive structure, :refterm[Tannaka--Krein reconstruction]{#tannaka-dual} (recovering the symmetry group from the transcription functor), and [transcription naturality](#prop:transcription-naturality-tannakian-comparison) ([§ Consequences](#sec:qu-consequences)).

The QU axioms also support differential-geometric structures:
categorical connections, jet objects, and the Hodge star
([§ Structures](#sec:qu-structures)).  The passage from a quantum
universe to a *:refterm[quantum observable universe]{#quantum-observable-universe}* — adding observability,
measurability, and the volume constraint that forces
$\mathrm{SU}_2(R)$ as the gauge group — is the subject of
[Quantum Observable Universes](#chap:qou).

Let $\mathbf{C}$ be [the Standard Model](#def:standard-model), with strands $V$, $W$, $L$ and charges $x$, $y$, and let $\mathcal{G}$ be the matter of one generation, [split into its levels](#rem:standard-model-consequences).

1. The :defterm[right-handed neutrino]{#right-handed-neutrino} $N$, written as a left-handed state, is the summand of $\mathcal{G}$ at levels $(0,0)$,
$$
  N = \Lambda^0 W \otimes \Lambda^0 V \otimes L^{\otimes 0} \cong \emptystrand .
$$
2. The :defterm[lepton doublet]{#lepton-doublet} $\ell$ is the summand at levels $(3,1)$, and the *Higgs doublet* $H$ is one strand of $V$ with its charge,
$$
  \ell = \Lambda^3 W \otimes V \otimes L^{\otimes (3x + y)} \;\cong\; V \otimes L^{\otimes (-y)}, \qquad H = V \otimes L^{\otimes y} .
$$
   Three strands of $W$ close up, and $3x + 2y = 0$ by [the proposition on charge](#prop:sm-charge). So $\ell$ is one strand of $V$ with the opposite charge to $H$.
3. A :defterm[Higgs value]{#higgs-value} is a nonzero morphism $h \colon \emptystrand \to H$ in a braided category $\mathbf{C}'$ that receives $\mathbf{C}$ and in which the charge of $L$ is no longer kept. With the pairing $g \colon \ell \otimes H \to \emptystrand$ given by the volume form of $V$, it defines
$$
  p_h \colon \ell \;\cong\; \ell \otimes \emptystrand \xrightarrow{\ \mathrm{id} \otimes h\ } \ell \otimes H \xrightarrow{\ g\ } \emptystrand .
$$
   The *left-handed electron* is the kernel of $p_h$, when it exists. The :defterm[left-handed neutrino]{#left-handed-neutrino} is the part of $\ell$ that $p_h$ sees, the quotient of $\ell$ by that kernel.

No basis of $V$ is chosen. The two halves of $\ell$ are told apart by $h$ alone.

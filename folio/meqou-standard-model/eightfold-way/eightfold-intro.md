This section uses [*Braids and Knots*](#meqou-foundations:chap:path-integrals-braiding) and [*Particles*](#chap:particles-defined).

The previous chapter established the knot-particle dictionary: each
observable particle corresponds to a specific braid configuration in the
:refterm[Iwahori--Hecke algebra]{#meqou-annexes:hecke-algebra} $H_n(q)$, and the confinement hierarchy organises
these configurations into shells.  The question this chapter takes up is:
*why do these particles fall into the octets and decuplets of the Eightfold Way of Gell-Mann and Ne’eman?*

The candidate answer lies in the representation theory of three-strand
braiding, but the chapter must open with a warning about the shape of
that answer, because the obvious reading of it is wrong.

**The same splitting, for flavour.** The multiplets are easiest to see in the language of [strands and degrees](#meqou-foundations:sec:vacuum-forces). Suppose there is a strand $F$ of degree three whose three states are the up, down and strange quarks.

- A meson is a quark with an antiquark, $F \otimes F^* = \mathbf{1} \oplus \mathbf{8}$. The octet is to flavour what the gluons are to colour: the pair with its vacuum part removed.
- A baryon is three quarks, $F^{\otimes 3} = \mathbf{10} \oplus \mathbf{8} \oplus \mathbf{8} \oplus \mathbf{1}$. The singlet is the determinant $\Lambda^3 F$, and the decuplet is the opposite extreme, symmetric in all three.

There is one difference from the strong force. Flavour is not a force: no carrier is exchanged between flavours, and the three quarks have different masses, so the symmetry is only approximate. The octet is a list of particles, not a list of carriers. Whether the framework supplies such a strand $F$ is the problem of this chapter.

**Two different $A_2$s.**
The :refterm[braid group]{#meqou-foundations:braid-group} $B_3$ and its $q$-deformation $H_3(q)$ have Coxeter type
$A_2$: the Coxeter quotient of $B_3$ is $W(A_2) \cong S_3$, permuting the
three *strands* ([the $A_2$ proposition](#meqou-foundations:prop:a2-from-three-strands)).  This is true, but it is true *by construction*: the
braid group on $n$ strands has Coxeter type $A_{n-1}$ by definition, so
choosing $n = 3$ is what puts $A_2$ there.  It is not a structural theorem
about the :refterm[aether]{#meqou-annexes:aether}, and nothing is derived from it.

The $A_2$ that the eightfold way needs is a *different* one: the Lie
algebra $\mathfrak{sl}_3$ of flavour $\mathrm{SU}(3)_{\mathrm{f}}$, which in quantum
Schur--Weyl duality \cite{jimbo1986}
([the baryon-multiplet section](#sec:baryon-multiplets)) is
the partner acting
on the *fibre* $V$, and which appears only when $\dim V = N = 3$.  The two
$A_2$s coincide in name, and in this chapter's diagrams, solely
because $n = 3$ has been set and $N = 3$ is wanted.  Setting $n = 3$ does
not make $N = 3$.

This distinction is the chapter's central methodological constraint, and the
reason [the open-problems section](#sec:eightfold-open-problems) records the $N = 3$ problem
as the chapter's principal open problem rather than as a solved step: the
single-fibre construction of the
[braiding chapter](#meqou-foundations:chap:path-integrals-braiding) yields a quantum form of
$\mathrm{SU}(2)$, with $\dim V = 2$, and no choice of $q$ raises it.
Every flavour-$\mathrm{SU}(3)_{\mathrm{f}}$ statement below is therefore *conditional
on $N = 3$*, and is marked as such.

The sections follow the order in which the missing three-dimensional object is needed. [The $q$-deformation section](#sec:q-deformed-eightfold) shows that $q$ deforms the Serre coefficient but not the root datum, so multiplets sit on the classical hexagonal lattice, and it derives $I_3$ while leaving $Y_s$ open. [The meson-octet section](#sec:meson-octet) splits $\mathbf{3} \otimes \bar{\mathbf{3}}$ into octet and singlet and shows that the Gell-Mann–Okubo relation tests nothing, leaving nonet mixing as the first real target. [The colour-algebra section](#sec:color-algebra) looks for a three-dimensional object in the octonions and in the $\mathrm{SU}(N)$ framing; its colour data are used by the baryon arguments that follow. [The baryon-multiplet section](#sec:baryon-multiplets) postulates the rank-three object $W$, obtains $\mathbf{10} \oplus \mathbf{8} \oplus \mathbf{8} \oplus \mathbf{1}$ by quantum [Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) with the Borromean baryon ([Definition](#def:borromean-baryon)) as a carrier of the decuplet, and proves that the octet weight map cannot separate $\Lambda$ from $\Sigma^0$. [The magnetic-moment section](#sec:baryon-magnetic-moments-annular-nonet) asks whether one spin–isospin element governs the magnetic and axial channels and treats nonet mixing. [The dictionary and open-problems section](#sec:eightfold-open-problems) adds the flavour layer to the knot–particle dictionary and records the open problems.

**Epistemic tiers.**
Each statement below is marked with one of five tiers, used in the same
sense as in the
[Standard-Model appendix](#meqou-annexes:app:standard-model):
*proved* (with a complete proof);
*derived* (obtained from framework structure without fitted parameters);
*standard* (a theorem of the ambient mathematics that carries no QOU content on
its own: either cited, such as Coxeter theory or $\mathrm{SU}(3)$ representation
theory, or proved in this work, such as
[quantum Schur--Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality));
*conditional* (a rigorous consequence of a named hypothesis, principally
$N = 3$); and *open* (a precisely identified missing object).

**What this chapter does not do.**
It does not derive flavour $\mathrm{SU}(3)_{\mathrm{f}}$.  The eightfold-way
classification is reproduced *conditionally on $N = 3$*, and $N = 3$ is
not available: the framework supplies $\dim V = 2$.  Most of the
representation theory below is tier *standard*: correct, and correctly
applied, but true of any $\mathrm{SU}(3)$ and not evidence for the
framework.  What the chapter contributes is the placement of the braid
dictionary against that classification, one derived entry ($I_3$ on the
nucleon doublet), and a sharpened statement of what is missing.  The
consolidated inventory is
[the open-problems section](#sec:eightfold-open-problems).

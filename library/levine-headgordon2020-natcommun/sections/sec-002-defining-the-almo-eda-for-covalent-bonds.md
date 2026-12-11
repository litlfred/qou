---
doc_id: levine-headgordon2020-natcommun
doc_title: "Clarifying the quantum mechanical origin of the covalent chemical bond"
section_id: sec-002-defining-the-almo-eda-for-covalent-bonds
section_title: "Defining the ALMO-EDA for covalent bonds"
section_number: null
pages: 2-3
source_pdf: levine-headgordon2020-natcommun.pdf
source_sha256: d578d5624c7c2cbd
toc_source: outline
---
tions in ALMO-EDA (after assembling fragments into a singlet
system) are mean-ﬁeld for all electrons except for two orbitals
(e.g., initially one from each fragment) which may engage in
single bond formation. The ﬁnal wavefunction, ΨFinal, is an
unconstrained complete active-space SCF [CAS(2,2)] wavefunc-
tion)
(also
known
as
1-pair
perfect
pairing,
and
two-
conﬁgurational SCF)17. The ALMO-EDA may also be carried
out using a density functional theory (DFT) formalism,19 but
we report wavefunction results because the KE in ab initio
theory is rigorously deﬁned and does not rely on an approximate
exchange-correlation
functional.
DFT
results
(using
the
Kohn–Sham kinetic energy) are qualitatively the same (see Sup-
plementary Table 2 in the Supplementary Information). We
summarize the procedure17–19 brieﬂy below; further details are
provided in the “Methods” section.
The interaction energy is ΔEINT = EFinal −EFrag, where the
energy of isolated fragments is EFrag, and the ﬁnal energy is EFinal.
Using 3 intermediate energies (EPrep, ECov, and ECon) that are
variationally optimized with successively weaker constraints,
ΔEINT is decomposed in stepwise fashion as:
ΔEINT ¼ ΔEPrep þ ΔECov þ ΔECon þ ΔEPCT:
ð1Þ
The ﬁrst term, ΔEPrep = EPrep −EFrag, describes the change in
energy as the isolated fragments are distorted from inﬁnitely
separated geometrically and electronically relaxed fragments
(with EFrag) to the geometry and hybridization of the interacting
molecule, yielding EPrep. For radical fragments with nα > nβ, the
alpha density is ﬁxed but the beta density is optimized in the span
of the alpha density.
The second term, ΔECov = ECov −EPrep, describes the change in
energy
associated
with
constructive
quantum
interference
between the prepared wavefunctions of the two individual
fragments, subject to the constraint of ﬁxed fragment orbitals.
For
2-center,
2-electron
chemical
bonds,
one
forms
a
Heitler–London or valence-bond wavefunction by
singlet spin
coupling the two fragment unpaired electrons in their over-
lapping non-orthogonal fragment orbitals (A and B):
Ψ2e
Cov ¼ c
^
A ½ A "½ B # þ ^
A ½ A #½ B "
n
o
;
ð2Þ
where ^A is the antisymmetrizer. For 1-electron chemical bonds,
the constructive interference on initial bond formation arises
from resonating a single electron between the ﬁxed fragment
orbitals of the two centers:
Ψ1e
Cov ¼ cA ^
A ½ A "½ B  þ cB ^
A ½ A ½ B ":
ð3Þ
Physically, ΔECov allows the wavefunctions of the two prepared
fragments to interact, delocalizing the electron or electrons that
will form a bond from one fragment to both, and spin coupling
them if 2 (or more) are involved. Since the resonance character of
(2) and (3) enables an electron (or two) in ﬁxed fragment orbitals
to delocalize, ΔECov is the energy change where KE lowering is
anticipated, prior to orbital contraction. ΔECov is so named
because it will be signiﬁcant for covalent bonds (and conversely
less or not at all signiﬁcant for more ionic bonds and charge-shift
bonds).
ΔECon = ECon −EPrep in (1) is the energy lowering due to
orbital contraction. In our approach18, one empty contraction
response orbital is obtained per occupied orbital, as the exact
linear response of that orbital to perturbing the nuclear charges.
In other words, we determine how the fragment density would
respond to, for example, an increase in the nuclear charge (by a
contraction toward the nucleus) and based on this response,
determine what virtual orbitals are necessary to describe this
ARTICLE
2
density change via a coupled-perturbed SCF calculation. The
variational energy stabilization obtained by allowing relaxation
between occupied orbitals and these contraction orbitals is
identiﬁed as the orbital contraction energy. This is the step where
KE increases are anticipated for traditional covalent bonds. A
discussion of how our approach compares with other methods to
characterize contraction12,20,21 is provided in Supplementary Note 2
of the Supplementary Information. We note that the conclusions
drawn below about changes in kinetic energy associated with the
covalent bond formation step, ΔECov, are necessarily independent of
the details of the contraction step, which comes afterwards.
However, it is interesting to compare the kinetic energy changes
of both processes because in H2 the kinetic energy changes during
the covalent bond formation necessitate the changes effected by
contraction. We will see how these requirements are starkly
different in other molecules, using our approach.
Finally, ΔEPCT = EFinal −ECon in (1) is the energy lowering due
to bond polarization (P) and charge-transfer (CT). Polarization,
which is important for instance in polar bonds, is deﬁned by the
variational energy lowering obtained when only those virtual
orbitals which describe the response of the fragment to dipolar
and quadrupolar ﬁelds are included22. CT includes the remainder
of stabilization associated with CT (allowing us to reach the ﬁnal
1-PP/TCSCF/CAS(2,2) wavefunction), and is important for
instance in charge-shift bonds20,21,23,24. In prior uses of the
ALMO-EDA method, polarization and CT are considered
separately. For the present analysis, however, we lump them
together as energy changes that occur after the covalent step,
ΔECov, that is of primary interest here. Overall, different types of
bonds exhibit different “ﬁngerprints” associated with the relative
sizes of the terms deﬁned above (e.g., nonpolar covalent bonds
have large values of ΔECov and much more modest values for the
other terms).

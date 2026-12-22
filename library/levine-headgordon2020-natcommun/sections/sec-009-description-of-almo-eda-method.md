---
doc_id: levine-headgordon2020-natcommun
doc_title: "Clarifying the quantum mechanical origin of the covalent chemical bond"
section_id: sec-009-description-of-almo-eda-method
section_title: "Description of ALMO-EDA method"
section_number: null
pages: 6-7
source_pdf: levine-headgordon2020-natcommun.pdf
source_sha256: d578d5624c7c2cbd
toc_source: outline
---
used in this work. The method is based on the ALMO-EDA for bonded
interactions17,19.
Step 1: The two halves of the bond are computed as isolated restricted open-
shell systems at the geometry that they will adopt in the bonded system. The energy
difference (due to geometric distortion) between the inﬁnite separation geometry
fragments and the geometry they adopt in the complex is termed ΔEGEOM. In the
case of 1-electron bonds, one half of the bond is treated as a radical and the other as
a cation (in whichever conﬁguration is lower in energy, all cases studied here are
symmetrical).
There is additional electronic preparation which may also be included here.
Many radicals have a different hybridization than in the corresponding bond. For
example, an F atom has an unpaired electron in a p orbital, while an F atom in a
bond will be sp-hybridized. This preparation may be determined by freezing the α
density of the fragment and allowing the β density to rotate within that span (recall
that the fragments are restricted open-shell) to be optimal in the spin-coupled
complex described below. This gives rise to a strictly nonnegative ΔEHybrid (in 1-
electron bond cases, only the radical fragment has nonzero ΔEHybrid). As we discuss
in detail in ref. 19, even though this is a type of polarization, we include it here
because, in some systems, the geometric distortion accounts for some of the
electronic preparation (e.g., planar CH3 is sp2-hybridized, while pyramidal CH3 is
sp3-hybridized: the electronic preparation cost is tied up in the geometric
preparation cost). In either case, including ΔEHybrid as part of ΔEPrep or ΔEPol, does
not change the conclusions of this work. The result of step 1 is a strictly
nonnegative preparation energy ΔEPrep = ΔEGeom + ΔEHybrid.
Step 2: These fragments are brought together and assembled into a generally non-
orthogonal supersystem in the high-spin triplet conﬁguration by block-diagonally
concatenating the molecular orbitals of the fragments. In this way, the orbitals are
partitioned (“absolutely localized”) to each fragment, giving rise to a “frozen” term
ΔEFRZ which includes electrostatics, Pauli repulsion, and, in DFT, dispersion.
Step 3: A spin-ﬂip is then carried out to form a two-conﬁgurational
wavefunction, forming a spin-coupled state that employs the fragment orbitals.
This energy change ΔESC is negative for covalent bonds. It is this spin-coupled
system that is relaxed via orbital rotations between the doubly-occupied and half-
occupied orbitals to produce the prepared fragments. “Spin-coupling” may be a bit
of a misnomer as, in the case of 1-electron bonds (such as Hþ
2 ), the SC
ΔECov
ΔECon
ΔEPCT
E
A•      B•
KE
H−H
Be−H+
Fig. 4 Interpretation of the chemical bond. After orbital preparation,
strong interaction between radicals that have degenerate (or close) energy
levels gives rise to electron pairing with frozen orbitals (ΔECov, in green).
This may or may not be accompanied by KE lowering as discussed in the
text. Next, further energy lowering occurs by orbital mixing of the initial
covalent state (green) with much higher states (pink). Such mixing has the
effect of lowering the total energy (ΔECon, red) and contracting the electron
density towards the atomic centers, as shown above the mixing diagrams
(exaggerated for visual effect). This effect is signiﬁcant for H–H and A–H
bonds, but much less so for A–B bonds. Mixing with other unoccupied
states (light blue) further lowers the energy via polarization and charge
transfer (ΔEPCT, black), which is signiﬁcant for many A–B bonds19. While all
of these terms are stabilizing in total energy, they may either increase or
decrease the KE depending on the system (bottom pane).
ARTICLE
wavefunction is the charge-symmetrized wavefunction which contains favorable
wavefunction interference but does not actually involve the coupling of two
electrons. In this work, ΔECov = ΔEFRZ + ΔESC.
Step 4: This wavefunction is then optimized with respect to a set of on-fragment
virtual orbitals that describe contraction, ΔECon. These on-fragment virtual orbitals
are those which are necessary to exactly describe the response of the electron
density to a perturbation in the nuclear charge18. One such contraction orbital is
required for each occupied orbital. Depending on how it mixes with its parent
orbital, the response orbital may describe either contraction or expansion. In
practice, only contraction occurs in the bonding regime.
Step 5: Further on-fragment relaxation is permitted that corresponds to
electronic polarization, ΔEPol. ΔEPol is computed by ALMO-constrained
optimization of each fragment with a set of on-fragment virtual orbitals. These
virtuals are fragment electric response functions (FERFs)22 that exactly describe the
response of the occupied orbitals to uniform electric ﬁelds (3 dipolar functions per
occupied orbital) and their gradients (5 quadrupolar functions per occupied
orbital). The ALMO constraint is a Hilbert space constraint which forbids CT
between fragments and the use of the FERF virtual functions provides a well-
deﬁned basis set limit for polarization and also ensures that the asymptotic
behavior of this term matches the theoretical expectation.
Step 6: Finally, the ALMO constraint is dropped and all orbital rotations are
optimized, yielding the CAS(2,2) energy; this ﬁnal CT energy contribution is
termed ΔECT. In this work, since we do not seek to compare the effects of
polarization vs. charge transfer, we aggregate these together as ΔEPCT = ΔEPol +
ΔECT.
For 1-electron bonded systems (all radical cations in this work), the calculation
is done as above (with neutral atoms), except that when the ALMO-constrained
singlet CSF is formed, the resulting beta electron is removed. This ensures orbital
symmetry between the two halves of the 1-electron bonded system.
All intermediates at all steps are valid, spin-pure, properly anti-symmetrized
wavefunctions, allowing us to extract kinetic energy, even though this was not the
initial goal. The kinetic energy was evaluated at various points during this
constrained variational optimization to understand how these different physical
processes affect the kinetic energy of the system. We focus on four kinetic energy
changes during the bond-forming procedure: the change from relaxed fragments to
prepared fragments (ΔTPrep), the change from prepared fragments at inﬁnite
separation (which is typically extremely close to that of the electronically relaxed
fragments) to the spin-coupled wavefunction (ΔTCov), the change due to orbital
contraction (ΔTCon), and the ﬁnal change due to polarization and CT (ΔTPCT).

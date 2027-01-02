---
doc_id: arxiv-nucl-th-0501044v2
doc_title: "NT@UW-04-030 Comparison of Nucleon Form Factors from Lattice QCD Against the Light Front Cloudy Bag Model and Extrapolation to the Physical Mass Regime"
section_id: sec-004-lattice-data-fit-and-extrapolation
section_title: "Lattice Data Fit and Extrapolation"
section_number: null
pages: 7-14
source_pdf: nucl-th-0501044v2.pdf
source_sha256: f4e73e2cbfb26ef7
toc_source: outline
---
The ﬁrst step in our extrapolation of the lattice results to the phys ical quark mass is to
ﬁt the lattice results for each quark mass mq by adjusting the parameters of the LFCBM
calculation. For that purpose two ﬁtting parameters were chosen . The ﬁrst parameter is Mχ
in Eq. (13), which determines the constituent quark mass. This par ameter was varied for
each lattice spacing separately, since some dependence upon lattic e spacing was anticipated.
The second parameter is the internal parameter, γ, in the nucleon wave function Eq. (5),
which is varied separately for each pion (or equivalently nucleon) mas s. For convenience, we
express all magnetic form factors GM in “physical” units of e/2M P hysical
N . Since the LFCBM
uses the mass of the ρ-meson included in the pion electromagnetic form factor, we need th e
extrapolated value for its mass. We use the simple ﬁtting function fr om Ref. [28]:
mρ =c0 +c1m2
π, (14)
with c0 = 0.776 GeV and c1 = 0.427 GeV−1 .
A function representing the χ2 for the deviation between the lattice data and the values
calculated using the LFCBM was constructed and minimized by varying the ﬁtting param-
eters. Changing the value of Mχ causes the the calculated form factors to move up or down
by an amount approximately independent of Q2, thereby causing a relatively small change
inχ2. Therefore a simple grid variation for that parameter was employed , with grid bound-
aries Mχ ∈ [0.15, 0.45] GeV, and step size of δMχ = 0.01 GeV. As for the parameter, γ,
the variation of χ2 was much stronger and the Minuit package of CERN’s Root framewor k
[29] was used for the minimization. At ﬁrst the boundaries for γ were set to keep it in
the physical region, but successful boundless runs were also per formed in order to conﬁrm
the true minimum and error sizes. The pion masses used in the lattice c alculation are very
large, and the resulting pionic eﬀects are very small. Therefore the value of Λ could not be
determined from lattice data and its value was held ﬁxed at Λ = 0 .58 GeV Similarly, varying
β did not change the description of the lattice data, so it was held ﬁxed atβ = 0.607 GeV/c.
The resulting ﬁts are in good agreement with data, as one can see in F igs. 2, 3, 4 and 5.
The best-ﬁt values of the parameters are shown in Table I. The ﬁgu res show results for the
smallest lattice spacing, a = 0.26 GeV−1, but the reproduction of lattice data is equally
successful for larger values of a.
)
2
 (GeV2Q
0.6 0.8 1 1.2 1.4 1.6 1.8 2 2.2
P
EG
0.1
0.2
0.3
0.4
0.5
0.6
FIG. 2: (Color online) LFCBM ﬁt to QCDSF data for GP
E(in units of e ) for a lattice spacing
a = 0.26 GeV −1, MP = 1.80 GeV and mπ = 0.93 GeV
)
2
 (GeV2Q
0.6 0.8 1 1.2 1.4 1.6 1.8 2 2.2
P
MG
0.2
0.3
0.4
0.5
0.6
0.7
0.8
0.9
1
FIG. 3: (Color online) LFCBM ﬁt to QCDSF data for GP
M (in units of e/ (2M P hysical
N )) for a lattice
spacing a = 0.26 GeV −1, MP = 1.80 GeV and mπ = 0.93 GeV
)
2
 (GeV2Q
0.6 0.8 1 1.2 1.4 1.6 1.8 2 2.2
N
EG
-0.06
-0.04
-0.02
0
0.02
0.04
0.06
0.08
0.1
0.12
0.14
FIG. 4: (Color online) LFCBM ﬁt to QCDSF data for GN
E (in units of e ) for a lattice spacing
a = 0.26 GeV −1, MP = 1.80 GeV and mπ = 0.93 GeV
)
2
 (GeV2Q
0.6 0.8 1 1.2 1.4 1.6 1.8 2 2.2
N
MG
-0.6
-0.5
-0.4
-0.3
-0.2
-0.1
FIG. 5: (Color online) LFCBM ﬁt to QCDSF data for GN
M (in units of e/ (2M P hysical
N )) for a lattice
spacing a = 0.26 GeV −1, MP = 1.80 GeV and mπ = 0.93 GeV
TABLE I. Lattice data and LFCBM ﬁtting parameters.(All expresse d in powers of GeV .)
a m π MN Mχ γ
0.47 1 .146 2 .062 0 .390(5) −6.12(7)
0.47 1 .068 1 .981 0 .390(5) −5.67(6)
0.47 0 .873 1 .746 0 .390(5) −4.95(9)
0.47 0 .752 1 .567 0 .390(5) −4.78(12)
0.47 0 .638 1 .503 0 .390(5) −4.67(15)
0.47 0 .135 0 .938 0 .390 (5 ) −4.79 (46 )
0.34 1 .201 2 .141 0 .280(5) −5.03(6)
0.34 1 .035 1 .933 0 .280(5) −4.37(5)
0.34 0 .881 1 .732 0 .280(5) −4.99(5)
0.34 0 .706 1 .522 0 .280(5) −3.51(6)
0.34 0 .135 0 .938 0 .280 (5 ) −2.91 (29 )
0.26 1 .237 2 .202 0 .210(5) −4.78(5)
0.26 1 .092 2 .028 0 .210(5) −4.14(7)
0.26 0 .925 1 .802 0 .210(5) −3.69(5)
0.26 0 .744 1 .600 0 .210(5) −3.09(6)
0.26 0 .580 1 .379 0 .210(5) −3.01(13)
0.26 0 .135 0 .938 0 .210 (5 ) −2.41 (22 )
The next step is to extrapolate the ﬁtting parameters to the phys ical quark mass. This is
done using the assumption that the parameters vary smoothly as f unctions of the quark mass,
and the fact that mq ∼m2
π over the mass range investigated. We limited the extrapolation
function to a low order polynomial in m2
π. The resulting ﬁts for two lattice spacings are
presented in Figs. 6 and 7, from which we see that the ﬁtting functio n provides a very
accurate representation of the values obtained from lattice data . The ﬁtted values of γ and
the extrapolation to the physical value of mπ, with their corresponding errors, are shown in
Figs. 6 and 7.
In our calculations, Mχ has a very weak dependence on the pion mass, but it has a rather
strong dependence upon the lattice spacing. As we see in Table I and Figs. 2-5, very good
ﬁts to the lattice data are obtained even without varying Mχ for each quark mass. By
contrast, Fig. 8 and Table I show rather dramatic variation of Mχ for diﬀerent values of
the lattice spacing, a. This suggests that the larger values of the lattice spacing are rat her
far from the continuum limit and (at best) only the results for the sm allest lattice spacing
should be compared with experimental data. It would clearly be desir able to have new data
at even smaller a, or using an improved action, known to provide a good approximation to
the continuum limit.
Use of the values of γ,M determined by the lattice data in the LFCBM deﬁnes a lattice
version of the LFCBM. We may use this new model to compute the for m factors at arbitrarily
large values of Q2, thereby extending the kinematic range of the lattice calculations. The
results are shown in Figs. 9, 10, 11 and 12. In Figs. 13 and 14 we show the corresponding
plots of µ0GE/GM .
 (GeV)πm
0.2 0.4 0.6 0.8 1 1.2
γ
-6.2
-6
-5.8
-5.6
-5.4
-5.2
-5
-4.8
-4.6
-4.4
-4.2
FIG. 6: (Color online) Polynomial extrapolation of γ vs. mπ for lattice spacing a = 0.47 GeV −1
 (GeV)πm
0.2 0.4 0.6 0.8 1 1.2
γ
-4.5
-4
-3.5
-3
-2.5
FIG. 7: (Color online) Polynomial extrapolation of γ vs. mπ for lattice spacing a = 0.26 GeV −1
)
-1
a (GeV
0 0.1 0.2 0.3 0.4 0.5
 (GeV)χM
0.2
0.25
0.3
0.35
0.4
Lattice (LFCBM)
 (LFCBM)π Physical m
(AccessQM)π Physical m
FIG. 8: (Color online) Variation of Mχwith lattice spacing a.The best-ﬁt values of Mχ for physical
mπ using LFCBM and AcessQM models are presented as well.

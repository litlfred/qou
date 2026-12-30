---
# qou-au3d
$schema: bean/1.0.0
title: 'Drain all 910 dangling .lean -- Ref: [key] citation sites (144 distinct keys -> 0) via verified canonical repoints and missing references/*.json registrations'
status: in-progress
type: task
priority: normal
tags:
    - citations
    - lean-hierarchy
    - qa-drain
    - stabilization
created_at: 2026-12-30T02:02:00Z
updated_at: 2026-12-30T02:45:00Z
parent: qou-5vkl
---

Complete diagnosis and execution-ready `144`-key (`910`-site) mapping for `python3 scripts/check-citation-keys.py --strict`, measured on `origin/main` @ `6e5cfaac6633` (`2026-12-30`).

**Headline breakdown (`910` total dangling sites corpus-wide = `0` `.md`, `0` `.ts`, `910` `.lean` `-- Ref: [key]` comments [`908` in QOU + Speculations, `2` in `folio/unital-groebner-bases/`]):**
- **Category A (`18` distinct keys, `750` sites = `82.4%`):** Exact work **ALREADY exists** in `folio/references/<canonical>.json` under a different key spelling or arXiv/doc-id slug. Pure comment repoint `-- Ref: [<old>]` -> `-- Ref: [<canonical>]` in `.lean` files (`0` math/declaration edits, `0` new `references.ts` entries).
- **Category C (`1` distinct key, `10` sites = `1.1%`):** Internal block label `conj:pentagon-uv-commutation` whose block was promoted to `prop:pentagon-uv-commutation` (repoint `-- Ref: [conj:pentagon-uv-commutation]` -> `-- Ref: [prop:pentagon-uv-commutation]`, which `check-citation-keys.py` resolves natively into `block-label`).
- **Category B (`125` distinct keys, `150` sites = `16.5%`):** Genuinely absent from `folio/references/*.json`. Every site already carries explicit bibliographic metadata in its `.lean` `-- Ref:` tail; register `folio/references/<key>.json` + `{"id": "<key>"}` in `folio/schema/references.ts` `ORDER` (after verifying metadata against DOI/Crossref/zbMATH per `skills/local/bib-qa.md`, paying strict attention to the **13 near-collision warnings** marked in bold below so distinct papers by the same author are never merged!).

---

### Category A — Repoint `.lean` `-- Ref: [old]` to Existing `folio/references/<canonical>.json` (`18` keys, `750` sites)

| Dangling `.lean` key | Sites | Canonical `folio/references/` key | Sample `.lean` file(s) | Verified same-work match |
|---|---:|---|---|---|
| `0406276v1` | 681 | `deturck-gluck2008` | `folio/quantum-observable-universe/lean/QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3/BiotSavart.lean` (+680 files) | DeTurck & Gluck (2008), *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space* (arXiv:math/0406276v1, `library/0406276v1/`) |
| `arxiv-math-0408078v2` | 29 | `hadji-morton-2009` | `folio/quantum-observable-universe/lean/BraidKnotOctonion/AnnulusBend.lean` (+28 files) | Hadji & Morton (2006/2009), *A basis for the full Homfly skein of the annulus* (arXiv:math/0408078v2) |
| `arxiv-math-0102098v1` | 9 | `morton-2001-skein-murphy` | `folio/quantum-observable-universe/lean/BraidKnotOctonion/MortonMurphyPowerSums.lean` (+8 files) | Morton (2001/2002), *Skein theory and the Murphy operators* (arXiv:math/0102098v1) |
| `reyes-carocca-2022` | 9 | `reyescarocca2022` | `folio/quantum-observable-universe/lean/QOU/MathlibExt/RiemannHurwitz/KleinQuartic.lean` (+8 files) | Reyes-Carocca (2022), *Infinitely many Riemann surfaces with a transitive action on the Weierstrass points* |
| `arxiv-math-0305113v3` | 7 | `taylor-woodward2005` | `folio/quantum-observable-universe/lean/QOU/Transcendental/TaylorWoodward/Defs.lean` (+6 files) | Taylor & Woodward (2005), *$6j$ symbols for $U_q(\mathfrak{sl}_2)$ and non-Euclidean tetrahedra* (arXiv:math/0305113v3) |
| `feng-rowell-ming2022` | 2 | `feng-rowell-ming2022-braided-su-n-k` | `folio/quantum-observable-universe/lean/QOU/Nuclear/N44AndN69AlgebraicClosures.lean` (+1 files) | Feng, Rowell & Ming (2022), *Reconstructing braided subcategories of $SU(N)_k$* |
| `sumino2009` | 2 | `sumino2009family` | `folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean` (+1 files) | Sumino (2009), Phys. Lett. B 671, 477 |
| `abbott2018` | 1 | `abbott2018-gw170817` | `folio/quantum-observable-universe/lean/QOU/Nuclear/DirectURCAAndNeutronStarCrustCoreBridge.lean` | Abbott et al. (LIGO/Virgo, 2018), Phys. Rev. Lett. 121, 161101 |
| `aoki2017` | 1 | `aoki2017-proton-decay` | `folio/quantum-observable-universe/lean/QOU/StandardModel/FTableMasterFrontierBridge.lean` | Aoki, Izubuchi, Shintani & Soni (2017), Phys. Rev. D 96, 014506 |
| `ashtekar-baez-corichi-krasnov1998` | 1 | `ashtekar-baez-corichi-krasnov-1998` | `folio/quantum-observable-universe/lean/QOU/Core/HorizonCorpusArea.lean` | Ashtekar, Baez, Corichi & Krasnov (1998), Phys. Rev. Lett. 80, 904–907 |
| `bhowmick-mukhopadhyay2020` | 1 | `bhowmick-mukhopadhyay2019` | `folio/quantum-observable-universe/lean/QOU/StandardModel/N28HSvsBMBimoduleAndBianchiSelection.lean` | Bhowmick & Mukhopadhyay (arXiv:1912.04689) |
| `borho1983partial` | 1 | `borho-macpherson1983` | `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/SpringerCorrespondenceProof.lean` | Borho & MacPherson (1983), Astérisque 101–102, 23–74 |
| `borsanyi-bmw2015` | 1 | `borsanyi-et-al-2015` | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CottinghamChargeSqAndJucysMurphyHyperfine.lean` | Borsanyi et al. (BMW, 2015), Science 347, 1452 |
| `braden-disney-hogg-2024` | 1 | `braden-disney-hogg-2022` | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GaugeHeckeGroupoidRgScaleAndBringTritangents.lean` | Braden & Disney-Hogg (2024), Eur. J. Math. 10, Art. 3 (*Bring's curve: old and new*) |
| `brown2012` | 1 | `brown2012-mtm-over-z` | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/Fig8WeightTwoPrimitive.lean` | F. Brown (2012), *Mixed Tate motives over Z*, Ann. of Math. 175, 949–976 |
| `khriplovich1986` | 1 | `khriplovich1986-induced-theta` | `folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCpBarInvolutionAndAlphaSBridge.lean` | I. B. Khriplovich (1986), Phys. Lett. B 173, 193–196 |
| `moshinsky-szczepaniak1989` | 1 | `moshinsky1989` | `folio/quantum-observable-universe/lean/QOU/Nuclear/ReebBondSpinOrbitD3ProfileN43.lean` | M. Moshinsky & A. Szczepaniak (1989), *The Dirac oscillator*, J. Phys. A 22, L817–L819 |
| `riley2021-nicer` | 1 | `riley2021` | `folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarRMFEosAndCausality.lean` | T. E. Riley et al. (NICER, 2021), Astrophys. J. Lett. 918, L27 (keep Miller et al. L28 in comment or add `miller2021-nicer`) |

---

### Category C — Repoint Promoted Internal Block Label (`1` key, `10` sites)

| Dangling `.lean` key | Sites | Canonical block label | `.lean` file(s) | Note |
|---|---:|---|---|---|
| `conj:pentagon-uv-commutation` | 10 | `prop:pentagon-uv-commutation` | `folio/quantum-observable-universe/lean/QOU/LiftingDescent/JetProlongation.lean` (+1 files) | Block promoted from `conj:` to `prop:`; resolves natively as `block-label` in `check-citation-keys.py` |

---

### Category B — Register Missing `folio/references/<key>.json` + `ORDER` Slot (`125` keys, `150` sites)

*(Bold warnings mark **false-friend near-collisions** against existing `folio/references/` entries for a different paper by the same author — do NOT merge them!)*

| Missing key | Sites | Sample `.lean` file(s) | `-- Ref:` bibliographic metadata & collision guards |
|---|---:|---|---|
| `birmanwenzl1989` | 6 | `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/StrandBMW.lean` (+5 files) | Trans. Amer. Math. Soc. 313 (1989) 249–273 |
| `askey1978` | 3 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MathlibExt/QGamma.lean` (+2 files) | R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2) (1978), 125–141, for the `q`-Gamma function and its real (log-convex) characterisation; |
| `boguta-bodmer1977` | 3 | `folio/quantum-observable-universe/lean/QOU/Nuclear/BogutaBodmerUnifiedRMFCouplings.lean` (+2 files) | J. Boguta, A. R. Bodmer, Nucl. Phys. A 292 (1977) 413–428 |
| `clemens1980` | 3 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BringDegenerationVanishingPeriods.lean` (+2 files) | C. H. Clemens, A Scrapbook of Complex Curve Theory, Plenum 1980, Ch. 2 (period of a holomorphic form over the vanishing cycle of a node is 2πi · residue). |
| `conway-sloane1999` | 3 | `folio/quantum-observable-universe/lean/QOU/StandardModel/BringS5HyperplaneSchurQuadraticIsotropyN64.lean` (+2 files) | J. H. Conway & N. J. A. Sloane, Sphere Packings, Lattices and Groups. **(DO NOT merge onto `conway-sloane1997` (Proc. R. Soc. A 453); this site cites *Sphere Packings, Lattices and Groups*, 3rd ed., Springer (1999))** |
| `baker-norine2007` | 2 | `folio/quantum-observable-universe/lean/QOU/MassTheory/BringMaximalDegeneration.lean` (+1 files) | M. Baker, S. Norine, Adv. Math. 215 (2007) 766–788. |
| `bekavac2007` | 2 | `folio/quantum-observable-universe/lean/QOU/MassTheory/MuonGapBorelPadeAndHVPSchemeBridge.lean` (+1 files) | S. Bekavac, A. Grozin, D. Seidel, M. Steinhauser, JHEP 10 (2007) 006 |
| `blaizot1980` | 2 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` (+1 files) | J. P. Blaizot, Phys. Rep. 64 (1980) 171–248 |
| `bohigas1979` | 2 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` (+1 files) | O. Bohigas, A. M. Lane, J. Martorell, Phys. Rep. 51 (1979) 267–316 |
| `buchdahl1959` | 2 | `folio/quantum-observable-universe/lean/QOU/Nuclear/BuchdahlKeplerSpinAndILoveQBridge.lean` (+1 files) | H. A. Buchdahl, Phys. Rev. 116 (1959) 1027–1034 |
| `dlmf` | 2 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BernoulliInvExpSeries.lean` (+1 files) | NIST DLMF §25.12.12. **(`folio/references/` currently has per-chapter `dlmf-ch10` and `dlmf-ch12` only; these 2 sites cite `§24.2.1, §4.36.3` and `§25.12.12` — register top-level `dlmf.json` (or `dlmf-ch4`/`dlmf-ch24`/`dlmf-ch25`))** |
| `edge-1981` | 2 | `folio/quantum-observable-universe/lean/MathlibExt/BringTritangentPlanes.lean` (+1 files) | Edge, Tritangent planes of Bring's curve, J. London Math. Soc. 23 (1981). |
| `gerritzen-vdput1980` | 2 | `folio/quantum-observable-universe/lean/QOU/MassTheory/BringMaximalDegeneration.lean` (+1 files) | L. Gerritzen, M. van der Put, Schottky Groups and Mumford Curves, LNM 817, Springer 1980. |
| `hellstrom2002` | 2 | `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/Adic/Buchberger.lean` (+1 files) | L. Hellström, The diamond lemma for power series algebras, thesis, 2002. |
| `melnikov2000` | 2 | `folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCPAndHeavyQuarkBridge.lean` (+1 files) | K. Melnikov, T. van Ritbergen, Phys. Lett. B 482 (2000) 99 |
| `ring1996` | 2 | `folio/quantum-observable-universe/lean/QOU/Nuclear/RelativisticMeanFieldMagicNumbers.lean` (+1 files) | P. Ring, Prog. Part. Nucl. Phys. 37 (1996) 193–263 |
| `stallings1978` | 2 | `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/GenBraid/HomogeneousGenus.lean` (+1 files) | J. R. Stallings, Constructions of fibred knots and links, Proc. Sympos. Pure Math. 32 (1978) 55–60. |
| `abdurashitov2009` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | J. N. Abdurashitov et al. (SAGE), "Measurement of the solar neutrino capture rate with gallium metal. III", Phys. Rev. C 80 (2009), 015807. |
| `acfw2006` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/ZPoleAsymmetriesAndSin2ThetaEffBridge.lean` | M. Awramik, M. Czakon, A. Freitas & G. Weiglein, JHEP 11 (2006) 048. |
| `acg2011` | 1 | `folio/quantum-observable-universe/lean/QOU/MassTheory/BringMaximalDegeneration.lean` | E. Arbarello, M. Cornalba, P. Griffiths, Geometry of Algebraic Curves II, Grundlehren 268, Springer 2011, Ch. X (dual graphs, stratification of the boundary). |
| `aczel1966` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N18N26N5TraceExtensivityAndFGOrderingAttack.lean` | J. Aczél, Lectures on Functional Equations and Their Applications (1966). |
| `adams1962` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ThreeGenerationBringGenusAndAdamsCablingPrimitivity.lean` | J. F. Adams, Ann. of Math. (2) 75 (1962), 603–632 (ψ^k operations on K-theory/representation rings) |
| `adams1985` | 1 | `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/N26BorromeanMilnorTrialityBridge.lean` | C. C. Adams, Thrice-punctured spheres in hyperbolic 3-manifolds, Trans. AMS 287 (1985) 645–656. **(DO NOT merge onto `adams1985hyperbolic` (Proc. AMS 100, 601); this site cites Trans. AMS 287 (1985) 645–656 (*Thrice-punctured spheres*))** |
| `ahn2013` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/DoubleLambdaXiHypernucleiAndOctetNS.lean` | J. K. Ahn et al. (KEK E373), Phys. Rev. C 88 (2013) 014003 |
| `ajimura2001` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean` | S. Ajimura et al., Phys. Rev. Lett. 86 (2001) 4255–4258 |
| `alexander1928` | 1 | `folio/quantum-observable-universe/lean/BraidKnotOctonion/Topology/PL/LinkDiagram/Colouring.lean` | J. W. Alexander, Topological invariants of knots and links, Trans. Amer. Math. Soc. 30 (1928) 275–306. |
| `antony-pape-britz1997` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/IsobaricAnalogIMMEBridge.lean` | M. S. Antony, A. Pape, and J. Britz, "Coulomb Displacement Energies Between Analog Levels for 3 ≤ A ≤ 239", At. Data Nucl. Data Tables 66 (1997), 1–63. |
| `artin1947` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean` | E. Artin, Ann. of Math. 48 (1947), 101–126 |
| `aumann1999` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/HaloBorromeanNucleiAndSoftE1Bridge.lean` | T. Aumann et al., Phys. Rev. C 59 (1999) 1252–1262 |
| `babu-mohapatra1989` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/TwistChargeAnomalyReduction.lean` | K. S. Babu, R. N. Mohapatra, Phys. Rev. Lett. 63 (1989) 938. |
| `bahcall1997` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | J. N. Bahcall, "Gallium solar neutrino experiments: Absorption cross sections, neutrino spectra, and predicted event rates", Phys. Rev. C 56 (1997), 3391–3409. |
| `bahcall2005` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | J. N. Bahcall, A. M. Serenelli, and S. Basu, "New Solar Opacities, Abundances, Helioseismology, and Neutrino Fluxes", Astrophys. J. 621 (2005), L85–L88. |
| `baikov2017` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N5KoideQEDRunningScaleBridge.lean` | P. A. Baikov, K. G. Chetyrkin, J. H. Kühn, JHEP 04 (2017) 119 |
| `bali2001` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringKleinDegenerationYJunctionAndL6a4Sym2.lean` | G. S. Bali, Phys. Rept. 343 (2001), 1–136 |
| `bardeen1973` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N28StrongFieldShadowQnmAndEchoBridge.lean` | J. M. Bardeen, in Black Holes (Les Houches 1972), Gordon & Breach (1973), p. 215 |
| `barrett-westbury1993` | 1 | `folio/quantum-observable-universe/lean/BraidKnotOctonion/BarrettWestburyBorel.lean` | Example 3.5, §3, pp. 12–13 (arXiv hep-th/9310164v2). **(DO NOT merge onto `barrett1993` (*Spherical categories*, Adv. Math. 143); this site cites hep-th/9310164v2 (*Invariants of piecewise-linear 3-manifolds*))** |
| `bck2006` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsBranchingRatiosAndLoopInterferenceBridge.lean` | P. A. Baikov, K. G. Chetyrkin & J. H. Kühn, Phys. Rev. Lett. 96 (2006) 012003. |
| `bell-skyrme1956` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/ReebBondSpinOrbitD3ProfileN43.lean` | J. S. Bell and T. H. R. Skyrme, Phil. Mag. 1 (1956) 1055-1068 |
| `belyaev1959` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearRotationalBandsAndBCSCrankingBridge.lean` | S. T. Belyaev, "Effect of Pairing Correlations on Nuclear Properties", Mat. Fys. Medd. Dan. Vid. Selsk. 31 (1959), no. 11 (BCS quasiparticle reduction of the cranking moment of inertia). |
| `bender1999` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyMagicAndChargeRadii.lean` | M. Bender, K. Rutz, P.-G. Reinhard, J. A. Maruhn, W. Greiner, Phys. Rev. C 60 (1999) 034304 |
| `berline-getzler-vergne1992` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/HeatKernelLeadingCoeffGaussian.lean` | N. Berline, E. Getzler, M. Vergne, Heat Kernels and Dirac Operators, Springer (1992), Ch. 2. |
| `berman1975` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` | B. L. Berman, S. C. Fultz, Rev. Mod. Phys. 47 (1975) 713–761 |
| `berndtevanswilliams1998` | 1 | `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/TLGaussSumModulus.lean` | Berndt, Evans & Williams, *Gauss and Jacobi Sums*, Wiley (1998), ch. 1. |
| `berry-howls1990` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/KashaevEpsJetCut.lean` | M. V. Berry, C. J. Howls, Hyperasymptotics, Proc. R. Soc. Lond. A 430 (1990) 653-668. **(DO NOT merge onto `berry1990` (Proc. R. Soc. A 429, 61); this site cites Berry & Howls, Proc. R. Soc. A 430 (1990) 653–668 (*Hyperasymptotics*))** |
| `birkhan2017` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` | J. Birkhan et al., Phys. Rev. Lett. 118 (2017) 252501 |
| `blr1990` | 1 | `folio/quantum-observable-universe/lean/QOU/MassTheory/BringTwoAdicReduction.lean` | S. Bosch, W. Lütkebohmert, M. Raynaud, Néron Models, Ergeb. Math. 21, Springer 1990, §1.2, §7.3, §9.2 Ex. 8, §9.5 Thm 4. |
| `blunden-iqbal1987` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/IsobaricAnalogIMMEBridge.lean` | P. G. Blunden and M. J. Iqbal, "Contribution of charge symmetry breaking forces to energy differences in mirror nuclei", Phys. Lett. B 198 (1987), 14–18 (Class-III `ρ⁰–ω` meson-mixing resolution of the Nolen–Schiffer Anomaly). |
| `bohle1984` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean` | D. Bohle, A. Richter, W. Steffen, A. E. L. Dieperink, N. Lo Iudice, F. Palumbo, O. Scholten, Phys. Lett. B 137 (1984) 27–31 |
| `bohr-mottelson1975` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearRotationalBandsAndBCSCrankingBridge.lean` | A. Bohr and B. R. Mottelson, "Nuclear Structure, Vol. II: Nuclear Deformations", W. A. Benjamin (1975), Ch. 4 (axial-rotor spectrum `R₄/₂ = 10/3`, `R₆/₂ = 7`, `R₈/₂ = 12`, rigid vs irrotational inertia, Coriolis coupling). |
| `bott1954` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.lean` | R. Bott, On torsion in Lie groups, Proc. Natl. Acad. Sci. USA 40 (1954) 586; L. Solomon, The orders of the finite Chevalley groups, J. Algebra 3 (1966) 376 |
| `bourbaki-lie1975` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean` | N. Bourbaki, Lie Groups and Lie Algebras, Ch. VIII §13 (C₁ = A₁) |
| `bps1988` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/ZPoleAsymmetriesAndSin2ThetaEffBridge.lean` | J. Bernabéu, A. Pich & A. Santamaría, Phys. Lett. B 200 (1988) 569. |
| `brack1972` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/FccLatticeOtsukaAndTwoSidedBeta4.lean` | Brack et al., Rev. Mod. Phys. 44 (1972) 320 — deformed ground-state variational envelope |
| `bradendisneyhogg2024` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean` | H. W. Braden & L. Disney-Hogg, Lett. Math. Phys. 114 (2024), 40 (arXiv:2208.11666) **(DO NOT merge onto `braden-disney-hogg-2022` (Eur. J. Math. 10, 3); this site cites Lett. Math. Phys. 114 (2024) 40 (arXiv:2208.11666))** |
| `brambilla2005` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/LongWavelengthEffectiveActionSu2AndFluxTube.lean` | N. Brambilla, A. Pineda, J. Soto, A. Vairo, Rev. Mod. Phys. 77 (2005), 1423–1496 |
| `brannen2006` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N26ElectronWordAndKoidePhaseBridge.lean` | C. A. Brannen, The Lepton Masses (2006) |
| `broadhurst1991` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean` | D. J. Broadhurst, N. Gray, K. Schilcher, Z. Phys. C 52 (1991) 111 |
| `broughton1990` | 1 | `folio/quantum-observable-universe/lean/QOU/MassTheory/BringS4LegendreFamily.lean` | S. A. Broughton, The equisymmetric stratification of the moduli space and the Krull dimension of mapping class groups, Topology Appl. 37 (1990) 101–113. **(DO NOT merge onto `broughton1991` (JPAA 69, 233); this site cites Topology Appl. 37 (1990) (*equisymmetric stratification*))** |
| `cantarella-deturck-gluck2000` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/FluidDynamics/DeTurckGluckHelicityBound.lean` | J. Cantarella, D. DeTurck, H. Gluck, *Upper bounds for the writhing of knots and the helicity of vector fields* (2000) — the `ℝ³` proof. **(DO NOT merge onto `cantarella-deturck-gluck2001` (JMP 42, 876); this site cites *Upper bounds for the writhing of knots and the helicity of vector fields* (2000/2001))** |
| `cirigliano-et-al2023` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronLifetimePathwayAClosure.lean` | V. Cirigliano et al., Phys. Rev. Lett. 131 (2023) 061801. **(DO NOT merge onto `cirigliano2022` (PRL 129, 121801); this site cites PRL 131 (2023) 061801)** |
| `cleveland1998` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | B. T. Cleveland et al. (Homestake), "Measurement of the Solar Electron Neutrino Flux with the Homestake Chlorine Detector", Astrophys. J. 496 (1998), 505–526 (`2.56 ± 0.23` SNU). |
| `deligne-milne1982` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean` | P. Deligne & J. S. Milne, Tannakian Categories, LNM 900 (1982), 101–228 **(Chapter II (pp. 101–228, *Tannakian Categories*) of held book entry `deligne-milne-ogus-shih1982` (LNM 900, 1982): either register `deligne-milne1982.json` (`chapter`/`incollection`) or repoint to `[deligne-milne-ogus-shih1982] Ch. II`)** |
| `dolgachev2012` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BaryonTrialitySuperselectionAndN6CoCasimir.lean` | I. V. Dolgachev, Classical Algebraic Geometry: A Modern View, CUP (2012), Ch. 6 |
| `e871-1998` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/F1F4F2F6CustodialQuarticAndSweedlerLockAttack.lean` | D. Ambrose et al. (BNL E871), Phys. Rev. Lett. 81 (1998) 5734 (K_L -> mu e). |
| `eht2019` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N28StrongFieldShadowQnmAndEchoBridge.lean` | Event Horizon Telescope Collaboration, Astrophys. J. Lett. 875 (2019) L1–L6 |
| `eht2022` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N28StrongFieldShadowQnmAndEchoBridge.lean` | Event Horizon Telescope Collaboration, Astrophys. J. Lett. 930 (2022) L12–L17 |
| `eichten1990` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean` | E. Eichten, B. Hill, Phys. Lett. B 243 (1990) 427 |
| `enders1999` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean` | J. Enders, H. Kaiser, P. von Neumann-Cosel, C. Rangacharyulu, A. Richter, Phys. Rev. C 59 (1999) R1851–R1854 |
| `enders2005` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean` | J. Enders, P. von Neumann-Cosel, C. Rangacharyulu, A. Richter, Phys. Rev. C 71 (2005) 014306 |
| `epstein-petronio1994` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean` | (an exposition of Poincaré's polyhedron theorem) |
| `ericson1973` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | M. Ericson, A. Figureau, and C. Thévenet, "Pionic field and renormalization of the axial coupling constant in nuclei", Phys. Lett. B 45 (1973), 19–22 (Lorentz–Lorenz `Δ`-hole GT quenching). |
| `euler1735` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BernoulliInvExpSeries.lean` | L. Euler, De summis serierum reciprocarum (1735). |
| `federman1966` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean` | P. Federman, H. R. Rubinstein, I. Talmi, Phys. Lett. 22 (1966) 208 |
| `foot-joshi-lew-volkas1990` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/TwistChargeAnomalyReduction.lean` | R. Foot, G. C. Joshi, H. Lew, R. R. Volkas, Mod. Phys. Lett. A 5 (1990) 2721. |
| `fricke-klein1897` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean` | R. Fricke & F. Klein, Vorlesungen über die Theorie der automorphen Functionen, Vol. 1 (1897) |
| `frodden-ghosh-perez2011` | 1 | `folio/quantum-observable-universe/lean/QOU/Core/HorizonCorpusArea.lean` | Phys. Rev. D 87 (2013), 121503. |
| `fujita-ikeda1965` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GamowTellerIkedaAndSolarCaptureBridge.lean` | J.-I. Fujita and K. Ikeda, "Existence of isobaric states and beta decay of heavier nuclei", Nucl. Phys. 67 (1965), 145–177. |
| `garoufalidis2015` | 1 | `folio/quantum-observable-universe/lean/QOU/MassTheory/HabiroPochhammerMuonGapAndYeBridge.lean` | S. Garoufalidis, R. Kashaev, Res. Math. Sci. 2 (2015) 11 **(DO NOT merge onto `garoufalidis-kashaev2015` (CNTP 9, 549); this site cites Garoufalidis & Kashaev, Res. Math. Sci. 2 (2015) 11)** |
| `geiger-nuttall1911` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyAlphaChainsAndSeparation.lean` | H. Geiger, J. M. Nuttall, Phil. Mag. 22 (1911) 613–621 |
| `gentile1940` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/N20NonCircularLevelAlgebraBridge.lean` | G. Gentile, Osservazioni sopra le statistiche intermedie, Nuovo Cimento 17 (1940) 493–497. |
| `glendenning1997` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/BogutaBodmerUnifiedRMFCouplings.lean` | N. K. Glendenning, Compact Stars (Springer, 1997) |
| `gompfstipsicz1999` | 1 | `folio/quantum-observable-universe/lean/BraidKnotOctonion/KirbyPlumbingTree.lean` | R. Gompf, A. Stipsicz, 4-manifolds and Kirby calculus, AMS GSM 20, 1999, ch. 5–6 |
| `grimus-luhn2008` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean` | W. Grimus & C. Luhn, JHEP 09 (2008), 024 |
| `guichon1988` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/N43N44N47AetherRingAndSpinOrbitUnificationBridge.lean` | P. A. M. Guichon, Phys. Lett. B 200 (1988) 235–240. |
| `hartle1967` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/BuchdahlKeplerSpinAndILoveQBridge.lean` | J. B. Hartle, Astrophys. J. 150 (1967) 1005–1029 |
| `hashimoto2006` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean` | O. Hashimoto, H. Tamura, Prog. Part. Nucl. Phys. 57 (2006) 564–653 |
| `hashizume1958` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean` | Y. Hashizume, Osaka Math. J. 10 (1958), 283–300 |
| `jacobi1829` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/GaussMassLatticeTheta.lean` | C. G. J. Jacobi, Fundamenta nova theoriae functionum ellipticarum (1829). |
| `jennings1990` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean` | B. K. Jennings, Phys. Lett. B 246 (1990) 325–328 |
| `kaul-majumdar2000` | 1 | `folio/quantum-observable-universe/lean/QOU/Core/HorizonCorpusArea.lean` | Phys. Rev. Lett. 84 (2000), 5255–5257. |
| `kruppa1998` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringFlavourCartanAndFoldedYukawaShell.lean` | A. T. Kruppa, Phys. Lett. B 431 (1998), 237–242 |
| `kuribayashi-kimura1990` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringKleinDegenerationYJunctionAndL6a4Sym2.lean` | A. Kuribayashi & H. Kimura, J. Algebra 134 (1990), 80–103 |
| `lakshmibai-raghavan` | 1 | `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/StandardMonomial/Independent.lean` | Ch. 4 (standard monomials on Schubert varieties) |
| `leclerc-thibon1996` | 1 | `folio/quantum-observable-universe/lean/MathlibExt/MisraMiwa/SingularVectors.lean` | B. Leclerc, J.-Y. Thibon, Canonical bases of q-deformed Fock spaces, Int. Math. Res. Not. 1996 |
| `lewittes-1963` | 1 | `folio/quantum-observable-universe/lean/QOU/MathlibExt/RiemannHurwitz/Lewittes.lean` | Lewittes, Automorphisms of compact Riemann surfaces, 1963. |
| `lima2006` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean` | N. Li, B.-Q. Ma, Phys. Lett. B 637 (2006) 250 |
| `lipkin1978` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean` | H. J. Lipkin, Phys. Lett. B 74 (1978) 399; Phys. Rev. Lett. 41 (1978) 1629 |
| `loiudice1978` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/M1ScissorsModeAndEndersSumRuleBridge.lean` | N. Lo Iudice, F. Palumbo, Phys. Rev. Lett. 41 (1978) 1532–1534 |
| `lowdin1950` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean` | P.-O. Löwdin, J. Chem. Phys. 18 (1950), 365–375 |
| `ma-et-al2024` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronLifetimePathwayAClosure.lean` | P.-X. Ma et al., Phys. Rev. Lett. 132 (2024) 191901. |
| `magnus1935` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean` | W. Magnus, J. Reine Angew. Math. 173 (1935), 165–176 |
| `maskit1971` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean` | (Poincaré's theorem for fundamental polygons/polyhedra) |
| `mayer1940` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean` | J. E. Mayer & M. G. Mayer, Statistical Mechanics, Wiley (1940) (Virial B₂) |
| `montvay-munster1994` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean` | I. Montvay and G. Munster, Quantum Fields on a Lattice, Cambridge Univ. Press (1994), Ch. 1-2 |
| `morpurgo1989` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GammaGammaQuarkHookAndColemanGlashow.lean` | G. Morpurgo, Phys. Rev. D 40 (1989), 2997–3011 |
| `morton1988` | 1 | `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/HomflyMFW.lean` | https://doi.org/10.1017/S0305004100064057 |
| `mottelson-valatin1960` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearRotationalBandsAndBCSCrankingBridge.lean` | B. R. Mottelson and J. G. Valatin, "Effect of Nuclear Rotation on the Pairing Correlation", Phys. Rev. Lett. 5 (1960), 511–512 (Coriolis anti-pairing phase transition at critical angular frequency `ω_c`). |
| `mumford1983` | 1 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/GaussMassLatticeTheta.lean` | D. Mumford, Tata Lectures on Theta I, Birkhäuser (1983), Ch. I §7. |
| `myers1977` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` | W. D. Myers, W. J. Swiatecki, T. Kodama, L. J. El-Jaick, E. R. Hilf, Phys. Rev. C 15 (1977) 2032–2043 |
| `nakazawa2015` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/DoubleLambdaXiHypernucleiAndOctetNS.lean` | K. Nakazawa et al. (Kiso), Prog. Theor. Exp. Phys. 2015 (2015) 033D02 |
| `noble1980` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean` | J. V. Noble, Phys. Lett. B 89 (1980) 325–327 |
| `polyak1997` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/BraidLengthFiltrationComponentsAndBrunnianBirth.lean` | On Milnor's triple linking number |
| `rayleigh1879` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/Wave2CmRecoilBohrWheelerBinding.lean` | Lord Rayleigh, "On the capillary phenomena of jets", Proc. R. Soc. Lond. 29 (1879), 71-97 (quadrupole surface and electrostatic deformation expansion). |
| `riska1989` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/FewNucleonPionMECAndF20.lean` | D. O. Riska, Exchange currents, Phys. Rept. 181 (1989), 207 |
| `rocamaza2013` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean` | X. Roca-Maza et al., Phys. Rev. C 87 (2013) 034301 **(DO NOT merge onto `roca-maza2013` (PRC 88, 024316); this site cites PRC 87 (2013) 034301 (ISGQR/IVGDR))** |
| `sachs1947` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/FewNucleonPionMECAndF20.lean` | R. G. Sachs, Magnetic moments of light nuclei, Phys. Rev. 72 (1947), 91 |
| `sagawa2007` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/ISGMRBreathingModeAndIncompressibilityBridge.lean` | H. Sagawa, S. Yoshida, G.-M. Zeng, J.-Z. Gu, X.-Z. Zhang, Phys. Rev. C 76 (2007) 034327 |
| `sakharov1966` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronOctetDecupletSpectrumBridge.lean` | Ya. B. Zeldovich, A. D. Sakharov, Yad. Fiz. 4 (1966) 395 [Sov. J. Nucl. Phys. 4 (1967) 283] |
| `scheerbaum1976` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/ReebBondSpinOrbitD3ProfileN43.lean` | R. R. Scheerbaum, Nucl. Phys. A 257 (1976) 77-108 |
| `schubert1949` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/HadronBondMassTowerAndDiracSquareBridges.lean` | H. Schubert, S.-B. Heidelberger Akad. Wiss. (1949), 3. Abh. |
| `schutzenberger1953` | 1 | `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean` | M. P. Schützenberger, C. R. Acad. Sci. Paris 236 (1953), 352–353 |
| `schwinger1980` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/Wave2CmRecoilBohrWheelerBinding.lean` | J. Schwinger, "Thomas-Fermi model: The leading correction", Phys. Rev. A 22 (1980), 1827-1832 (Dirac-Schwinger `Z^(5/3)` exchange-gradient term). **(DO NOT merge onto `schwinger1981` (PRA 24, 2353, *second correction*); this site cites PRA 22 (1980) 1827–1832 (*leading correction*))** |
| `sobiczewski-litvinov2014` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyAlphaChainsAndSeparation.lean` | A. Sobiczewski, Yu. A. Litvinov, Phys. Rev. C 89 (2014) 024311 |
| `villars1947` | 1 | `folio/quantum-observable-universe/lean/QOU/StandardModel/FewNucleonPionMECAndF20.lean` | F. Villars, The magnetic exchange moment for ³H and ³He, Helv. Phys. Acta 20 (1947), 476 |
| `wigner1957` | 1 | `folio/quantum-observable-universe/lean/QOU/Nuclear/IsobaricAnalogIMMEBridge.lean` | E. P. Wigner, "Isotopic Spin — A Quantum Number for Nuclei", in Proc. Robert A. Welch Found. Conf. on Chemical Research, Vol. 1 (1957), 67–91 (quadratic Isobaric Multiplet Mass Equation from first-order two-body isovector and isotensor Coulomb operators). |

---

Done when:
- Category A (`750` sites) and Category C (`10` sites) `.lean` `-- Ref:` comments are repointed (`0` Lean code/signature changes);
- Category B (`150` sites / `125` keys; `124` if `deligne-milne1982` repoints to `deligne-milne-ogus-shih1982` Ch. II) entries are registered in `folio/references/<key>.json` + `folio/schema/references.ts` `ORDER` with verified metadata;
- `python3 scripts/check-citation-keys.py --strict` exits **`0`** (`0` dangling citation keys across the entire corpus).


## 2026-12-30 02:44Z — Category A (`750` sites) + Category C (`10` sites) Drained in Ready PR `#21697` (`910 -> 150`)

- Opened **Ready Non-Math Comment-Provenance PR [`litlfred/qou#21697`](https://github.com/litlfred/qou/pull/21697)** (`Closes #21693`, branch `claude/au3d-repoint-dangling-lean-ref-comments-2026-12-30` @ `ca31cae62b1ed25e433dd0b52961cd9573e1bd0b`, **`9/9 PASS`** on `merge-guard.ts`):
  - Repointed **100% of Category A (`18` keys, `750` sites)** and **100% of Category C (`1` key, `10` sites)** across `752` disjoint library `.lean` files under `folio/quantum-observable-universe/lean/` (`+760 / -760` pure `-- Ref:` comment lines; `0` Lean code/import/declaration edits; `0` `.md`/`.ts`/`references.ts` edits; `0` overlap with `#21664` or sibling worktrees).
  - `python3 scripts/check-citation-keys.py`: corpus-wide unresolved sites reduced **`910 -> 150` (`-760` sites = `-83.5%`)**; resolved `references.ts` entries `21,501 -> 22,251`; resolved block labels `11 -> 21`.
  - `strangler-ratchet-diff.py --fast --jobs 1 --base origin/main`: **16/16 ratchets clean**; `kg-update-check.sh --check`: **KG-UPDATE: PASS**.
- **Remaining after `#21697` merges:** Only **Category B (`125` distinct keys across `150` sites)** below — registering missing `folio/references/<key>.json` files + `folio/schema/references.ts` `ORDER` slots (respecting the 11 near-collision guards) once `#21664` lands.

## 2026-12-30 05:01Z — Wave-12 Disjoint Drain (`-3` More Sites in Ready PR `#21711`, Combined `-763 / 911` -> `148`) + `references.ts` Contention Check

- Opened **Ready Non-Math Bibliography & Provenance PR [`litlfred/qou#21711`](https://github.com/litlfred/qou/pull/21711)** (`Closes #21710`, `bd4543ac254bf5ad1c564579ece2e7142d72e5d5`, **`9/9 PASS`** on `merge-guard.ts`, `0` overlap across all 100 open PRs including `#21697`):
  1. `BarrettWestburyBorel.lean:16`: `[barrett-westbury1993] -> [barrett1993]` (`hep-th/9310164v2`, *Spherical categories*, Adv. Math. 143 (1999) 357–375).
  2. `HabiroPochhammerMuonGapAndYeBridge.lean:55-56`: `[garoufalidis2015] -> [garoufalidis-kashaev2017]` (*From State Integrals to q-Series*, Math. Res. Lett. 24 (2017) 781–801, `arXiv:1304.2705` — the original comment blended *Res. Math. Sci.* 5 (2018) 11 / 2 (2015) 1 with *Math. Res. Lett.* 24) and `[habiro2000] -> [habiro2002-sl2]` (*Geom. Topol. Monogr.* 4 (2002) 55–68).
  3. `N70BringTowerCeilingAndMajoranaParityBridge.lean:63`: fixed post-`#21664` dangling `in-repo-pointer` regression (`910 -> 911`) by updating `folio/quantum-observable-universe/introduction/intro-named-choices.md -> folio/meqou-foundations/introduction/intro-named-choices.md`.
- **`folio/schema/references.ts` lock note for remaining `148` Category-B sites (`123` keys):** `folio/schema/references.ts` (which throws at module load if a new `folio/references/<id>.json` file is added without an `{ id: "<id>" }` slot in `ORDER`) and `references.bib` are currently modified in **12 open PRs** (`#21526, #21508, #21501, #21499, #21448, #21444, #21423, #21403, #21391, #21369, #21368, #21365`), and `Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean:82` (`deligne-milne1982 -> deligne-milne-ogus-shih1982`) is touched by `#21501/#21423/#21403/#21391/#21369/#21368`. Once those open `references.ts` PRs merge/close, register the remaining `122` Category-B JSON files + `ORDER` slots in one conflict-free batch (`148 -> 0`).

## 1. Support: connected FCC cluster shapes (up to O_h and translation)

- size 1: 1 shapes, 1 clique, 0 non-clique
- size 2: 1 shapes, 1 clique, 0 non-clique
- size 3: 4 shapes, 1 clique, 3 non-clique
- size 4: 20 shapes, 1 clique, 19 non-clique
- size 5: 131 shapes, 0 clique, 131 non-clique
- size 6: 1211 shapes, 0 clique, 1211 non-clique

## 2. Production cell model: cell terms on a fixed labelled placement

### Z=1 N=1 (A=2): B_strong = 2.278280187 MeV, Coulomb = 0.0 MeV; exhaustive check: True
- strong, connected rank 1: 0.0 MeV
- strong, connected rank 2: 2.278280187 MeV
- Coulomb, rank 2 (all clusters): 0.0 MeV
- labelled shapes with a nonzero strong cell term: 1 of 3; non-clique among them: 0
### Z=1 N=2 (A=3): B_strong = 9.132415849 MeV, Coulomb = 0.0 MeV; exhaustive check: True
- strong, connected rank 1: 0.0 MeV
- strong, connected rank 2: 6.352067153 MeV
- strong, connected rank 3: 2.780348696 MeV
- Coulomb, rank 2 (all clusters): 0.0 MeV
- Coulomb, rank 3 (all clusters): 0.0 MeV
- labelled shapes with a nonzero strong cell term: 3 of 5; non-clique among them: 0
### Z=2 N=2 (A=4): B_strong = 27.218588 MeV, Coulomb = 0.1551521231 MeV; exhaustive check: True
- strong, connected rank 1: 0.0 MeV
- strong, connected rank 2: 12.70413431 MeV
- strong, connected rank 3: 11.12139479 MeV
- strong, connected rank 4: 3.393058904 MeV
- Coulomb, rank 2 (all clusters): 0.1551521231 MeV
- Coulomb, rank 3 (all clusters): 0.0 MeV
- Coulomb, rank 4 (all clusters): 0.0 MeV
- labelled shapes with a nonzero strong cell term: 6 of 8; non-clique among them: 0
### Z=6 N=6 (A=12): B_strong = 84.12679115 MeV, Coulomb = 1.707866711 MeV; exhaustive check: True
- strong, connected rank 1: 0.0 MeV
- strong, connected rank 2: 68.0772319 MeV
- strong, connected rank 3: 75.0694148 MeV
- strong, connected rank 4: 13.57223562 MeV
- strong, connected rank 5: -406.42087 MeV
- strong, connected rank 6: 811.2437054 MeV
- Coulomb, rank 2 (all clusters): 1.707866711 MeV
- Coulomb, rank 3 (all clusters): 3.15684518e-41 MeV
- Coulomb, rank 4 (all clusters): -3.702118439e-40 MeV
- Coulomb, rank 5 (all clusters): 1.291436665e-40 MeV
- Coulomb, rank 6 (all clusters): -2.129435567e-39 MeV
- labelled shapes with a nonzero strong cell term: 191 of 698; non-clique among them: 185
    - 6-site open (2p4n) x1: 11.163759 MeV each
    - 6-site open (3p3n) x2: 10.853828 MeV each
    - 6-site open (4p2n) x3: 5.6839582 MeV each
    - 6-site open (2p4n) x3: 5.6839582 MeV each
    - 6-site open (3p3n) x9: 5.5368113 MeV each
    - 6-site open (3p3n) x6: 5.5368113 MeV each
    - 6-site open (2p4n) x4: 5.359319 MeV each
    - 6-site open (4p2n) x4: 5.359319 MeV each
### Z=8 N=8 (A=16): B_strong = 117.60605 MeV, Coulomb = 3.041163062 MeV; exhaustive check: None
- strong, connected rank 1: 0.0 MeV
- strong, connected rank 2: 101.6330744 MeV
- strong, connected rank 3: 122.3353426 MeV
- strong, connected rank 4: 23.75141233 MeV
- strong, connected rank 5: -1037.51281 MeV
- strong, connected rank 6: 2543.30226 MeV
- Coulomb, rank 2 (all clusters): 3.041163062 MeV
- Coulomb, rank 3 (all clusters): 6.887662212e-41 MeV
- Coulomb, rank 4 (all clusters): -9.527932726e-40 MeV
- Coulomb, rank 5 (all clusters): 4.649171993e-40 MeV
- Coulomb, rank 6 (all clusters): -9.229467364e-39 MeV
- labelled shapes with a nonzero strong cell term: 301 of 1326; non-clique among them: 295
    - 6-site open (2p4n) x1: 11.163759 MeV each
    - 6-site open (4p2n) x1: 11.163759 MeV each
    - 6-site open (3p3n) x4: 10.853828 MeV each
    - 6-site open (4p2n) x8: 5.6839582 MeV each
    - 6-site open (2p4n) x8: 5.6839582 MeV each
    - 6-site open (3p3n) x16: 5.5368113 MeV each
    - 6-site open (3p3n) x16: 5.5368113 MeV each
    - 6-site open (2p4n) x8: 5.359319 MeV each

## 3. Composition-typed cell terms: AME2020 (target) vs production (model)

AME has no entry for [(0, 2), (2, 0)]: read as B = 0 (no bound system). Labelled.
- (Z=0, N=2) rank 2: AME 0.0000, model 1.7955, missing cell -1.7955 MeV
- (Z=1, N=1) rank 2: AME 2.2246, model 2.2783, missing cell -0.0537 MeV
- (Z=2, N=0) rank 2: AME 0.0000, model 1.6404, missing cell -1.6404 MeV
- (Z=1, N=2) rank 3: AME 4.0327, model 2.7803, missing cell 1.2523 MeV
- (Z=2, N=1) rank 3: AME 3.2689, model 2.7803, missing cell 0.4886 MeV
- (Z=2, N=2) rank 4: AME 4.7943, model 3.3931, missing cell 1.4012 MeV
- uniform convention: b3(3H) AME 1.8081 / model 2.2976; b3(3He) AME 1.0443 / model 2.1424; b4(4He) AME 9.2434 / model 4.5138 MeV
- Past rank 4 the composition inversion is ill-conditioned: its alternating binomial weights sum to 2^A in absolute value, so cell terms of tens to hundreds of MeV appear in both AME and the model. Cell terms must be read per labelled shape on a placement (section 2), where the sum is local.

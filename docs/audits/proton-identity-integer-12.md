# The integer 12 in the proton identity: what is known and what is missing

Gap 13 in the pipeline-gap ranking of 2026-12-24. Status: **not derived**. Nothing in the paper changes here, and no number moves.

The identity, from `conj:proton-borromean-assembly`, is

    m_p / m_e = 2 · Vol(4_1) · F_Bor(q) / ħ_q²  −  12,     F_Bor(q) = |tr_M(β_Bor)| · [3]_q! / q³,

with β_Bor = V³ and V = σ₁σ₂⁻¹. This identity is the q₀ calibration. The constant 12 is labelled *Selected* in `prop:proton-identity-second-mass-functional`.

## 1. Four readings, and all four give 12 on β_Bor

| Reading | Formula | Value on β_Bor |
|---|---|---|
| Assembly law (the stated hypothesis) | dim V_(2,1) · \|S₃\| | 2 · 6 |
| Classical limit of the trace factor | 2 · F_Bor(1) | 2 · [3]₁! · tr(identity) = 2 · 6 |
| Word length | 2 · (number of crossings of V³) | 2 · 6 |
| Ideal tetrahedra | N_tet of the mapping torus of β_Bor (the closure with its braid axis) | 12 |

F_Bor(1) = 6 because (s₁s₂)³ = 1 in S₃, so the trace at q = 1 is that of the identity.

**Checked with SnapPy 3.3.2 on 2026-12-24.**
- The closure of V³ together with its axis is `otet12_00009` (also `L12n2208`). It has 4 cusps and volume 12.1792992770 = 12 v₃ = 6 · Vol(4_1).
- SnapPy triangulates it with 12 tetrahedra, every one with the regular shape e^{iπ/3}.
- Volume 12 v₃ forces at least 12 ideal tetrahedra, so the regular decomposition is minimal.
- The axis manifold of V alone is `m203` (also `6^2_2`): 4 regular tetrahedra. `otet12_00009` is a 3-fold cyclic cover of `m203`.
- Neither one covers the figure-eight complement `m004`: SnapPy finds no cover of degree 2 or 6.

On the tetrahedra reading the identity is the same as

    m_p / m_e = N_tet · ( v₃ · F_Bor(q) / (3 ħ_q²) − 1 ),     N_tet = 12,

an exact rewriting, since Vol(4_1) = 2 v₃. Each regular tetrahedron would then carry the same term, and the "−1" would be one electron vacuum for each tetrahedron. This is a reading, not a derivation.

## 2. Why the proton cannot decide between them

All four readings agree on the one word that is calibrated. A shift of the integer moves q₀ (d ln α⁻¹ / d ln q ≈ 6.84 at q₀), so the proton row cannot test the constant. That is already recorded in the block.

## 3. The muon test: each reading, applied uniformly, fails

The lepton relation m_μ/m_e = Vol(4_1) / ħ_q² has **no** constant, and it already misses CODATA 2022 by only 211 ppb at the proton pin. If any of the readings is applied to the figure-eight knot in the same way, it predicts a constant of order one:

- **Tetrahedra:** the complement of 4_1 is 2 regular ideal tetrahedra, giving −2.
- **Classical trace:** a single-word trace with value 1 at q = 1 gives −1 or −2.
- **Word length:** the figure-eight is the closure of σ₁σ₂⁻¹ (2 crossings), giving −4.

Each of these is a shift of 0.5 % to 2 % in m_μ/m_e, about 10⁴ times the measured miss. So every reading needs a rule for which words get the constant. The only such rule on record ("braid words with an axis") is stated without derivation.

## 4. What a derivation would need

1. **A derived assembly law.** The linear law m_p = dim V_(2,1) · (m_μ F_Bor − |S₃| m_e) is the hypothesis of the conjecture. Deriving it would derive the 12.
2. **Or a state-sum mass functional on the ideal triangulation.** It must give each regular ideal tetrahedron of a braid-axis mapping torus a constant −m_e, and give the figure-eight complement none. That second requirement is the hard part: both manifolds are built from the same regular tetrahedron. A candidate must explain the difference, for example through the axis cusp or the fibration over S¹ by a disk with 3 punctures.
3. **A second calibrated word on which the readings differ.** Words of the form Vⁿ separate them: N_tet = 4n, there are 2n crossings, and the trace at q = 1 is that of a 3-cycle unless 3 divides n. No such word is a measured particle in the paper today.

Until one of these exists, the 12 remains a Selected integer, and it should stay labelled as one.

## 5. Literature checked

The tetrahedra and covering facts come from SnapPy (Culler, Dunfield, Goerner, Weeks) and its census, and the volume bound from the maximality of the regular ideal tetrahedron (Haagerup–Munkholm). The corpus readings are in `prop:proton-identity-second-mass-functional`, `conj:proton-borromean-assembly`, `observations/mu-p-residual-two-readings.md` and `observations/epistemic-status-of-calibrations.md`.

To reproduce:

    python3 -c "import snappy; M=snappy.Manifold('Braid:[1,-2,1,-2,1,-2]'); print(M.identify(), M.volume(), M.num_tetrahedra(), set(M.tetrahedra_shapes('rect')))"

## 6. Follow-up (2026-12-24): the q-analogue route is ruled out

A preregistered probe is in `computations/proton_twelve/` (prereg, probe, witness and result). It asks which constant c\* would make the proton identity and the lepton relation hold together. With the CODATA 2022 ratios, **c\* = 11.999552 ± 0.000047**.

- Every O(ħ_q²) deformation of 12 that was tried, namely 2[3]_q!, 2[3]_q!/q³, 2F_Bor(q) and 4[3]_q, misses c\* by between 3,700 and 65,000 σ.
- The constant is therefore an exact integer to 37 ppm. A derivation has to count something (a group order, crossings or tetrahedra); a quantum dimension is ruled out.
- 12 itself sits 9.5 σ above c\*. That is the known muon-side residual, so it belongs to the pole term or to the lepton relation, not to the constant.

## 7. The counting route cannot be closed by search

Integer invariants, from SnapPy 3.3.2:

| Manifold | Cusps | Regular tetrahedra | H₁ | Symmetry group order |
|---|---|---|---|---|
| figure-eight complement `m004` (muon) | 1 | 2 | Z | 8 |
| Borromean braid with its axis `otet12_00009` (proton) | 4 | 12 | Z⁴ | 48 |

Only two values are fixed: the constant is 12 for the proton and 0 for the muon. Many simple combinations of these invariants give that pair, for example N_tet·(cusps − 1)/3. Picking one would be a fit to two numbers, which the calibration rule forbids. So the counting route needs a structural derivation of the assembly law, m_p = dim V_(2,1)·(m_μ F_Bor − |S₃| m_e): a reason why a three-strand Hecke trace carries a vacuum of |S₃| electron masses while the figure-eight term carries none. An enumeration cannot supply that reason. That derivation is the open item that remains.

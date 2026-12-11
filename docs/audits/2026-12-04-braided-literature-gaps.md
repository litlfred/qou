# Braided monoidal literature QOU was not using: gaps closed, unknowns linked

Thread "Find unused braided monoidal literature", 2026-12-04. Complements
`2026-12-04-strand-tracking-and-braided-laws-literature.md` (Joyal–Street, Shum, Drinfeld–Kohno,
Majid, Drinfeld centre are there). Labels: **Derived** = sorry-free Lean in this PR;
**Candidate** = a cited theorem that would give new algebraic Lean; **Reading** = interpretation.
No empirical value enters any statement below. Nothing here adopts a sign bit or changes an axiom.

## Derived in this PR

`HeckeTemperleyLieb/TLSignTwist.lean` (items 1 and 3):

| Theorem | Statement | Literature |
|---|---|---|
| `signTwistEquiv` | `e_i ↦ −e_i` is an `R`-algebra isomorphism `TL(δ) ≃ TL(−δ)`, any index type and adjacency | Kazhdan–Wenzl 1993 (N = 2 case) |
| `qIntBal_neg`, `qdim_neg` | `[n]_{−ζ} = (−1)^{n+1}[n]_ζ`; the quantum dimension of `f_j` changes by `(−1)^j` (Frobenius–Schur sign of spin `j/2`) | |
| `sMatrix_neg` | `S_{ij}(−ζ) = (−1)^{(i+1)(j+1)+1} S_{ij}(ζ)` | |
| `colourWeight_sign_blind` | the colour weights `w_k = [k+1]/[2]^k` (former N16, the N13 trace of `P_k`) are unchanged by `ζ ↦ −ζ` | |
| `neg_isPrimitiveRoot_of_even`, `sMatrix_neg_det_ne_zero_of_even` | level `ℓ = k+2` even: `−ζ = ζ^{ℓ+1}` is a Galois conjugate primitive root; the twisted `S` is nondegenerate | Ng–Schauenburg 2010, Dong–Lin–Ng 2015 |
| `twisted_qdim_last_of_odd`, `twisted_last_transparent_of_odd`, `sMatrix_neg_det_eq_zero_of_odd` | `ℓ` odd: in the twisted data the invertible simple `f_k` has dimension `−1` and is transparent (`S_{ik} = d_i d_k` for all `i`), so `det S = 0` | Müger 2000, Bruguières 2000 |

`HeckeTemperleyLieb/TLGaloisSMatrix.lean` (item 2): `tildeS_pow`, `tildeS_mod`,
`galois_signed_column`: for `c` coprime to `2ℓ`, `ζ ↦ ζ^c` sends each simple column `b` to `±` a
simple column `b'` (Coste–Gannon, Ng–Schauenburg, Dong–Lin–Ng, for this family).

### What this settles

* **The fusion rules cannot fix the `sl₂` sign** (the algebra tower at `δ` and `−δ` is the same
  algebra), but traces can.
* **At odd level, nondegeneracy fixes it**: only one sign gives a modular category; the other has a
  transparent invertible object of dimension `−1`.
* **At even level, nothing algebraic fixes it**: the two signs are exchanged by a Galois
  automorphism of `ℚ(ζ)`. Any choice between them is a choice of complex embedding, the one
  archimedean step of §7e.
* **Positivity fixes it at every positive `q`** (`positivity_fixes_sign`, Derived): at `q > 0` every
  quantum dimension is positive and `[2]_{−q} < 0`. The pinned `q₀ ≈ 1.10998` is positive, so in
  production the Kazhdan–Wenzl sign is already fixed and is **not** a third open bit. Positivity is
  blind to `q ↦ q⁻¹` (`positivity_blind_to_inversion`), so it does not touch χ.
* **The colour weights do not depend on the sign**, so the mass-tower colour slot (N13/N16) is
  sign-free.

## The time bit χ is a relative orientation (Derived, `HeckeTemperleyLieb/ConventionDMirror.lean`)

For `a = q − q⁻¹` and the convention-D parameter `z = q³/(q²+1)`, the mirror data `(−a, z − a)` of
`MarkovTraceSymmetries.mirror_law` are exactly the convention-D data at `q⁻¹` (`zD_inv`). So
`conventionD_mirror`: a convention-D trace at `q` on the mirror of a word equals one at `q⁻¹` on the
word. No convention-D trace observable sees χ alone; only χ times the orientation of the words is
seen. The words are oriented by N5 (positive lepton ladder) and the pin chooses `q₀ > 1`, so χ is
the relative orientation of those two existing choices. C acts on coefficients and fixes real `q₀`;
every trace observable at real `q₀` lies in `ℚ(q₀)` and is fixed by it, so C is seen only by data
that carry `i` (Stokes phases, chirality `γ = ι e₁e₂`, Bring's complex structure).

**C is not fixed by any of the non-sl₂ structure either** (`HeckeTemperleyLieb/ConjugationInvisible.lean`,
Derived for the trace part): a ring automorphism fixing `q` fixes every value `f(q)g(q)⁻¹q⁻ⁿ`,
`f, g ∈ ℤ[X]`, which is the shape of every trace observable. Bring's conjugation `c` is a central,
fixed-point-free isometry (`BringReflectionParity`): Bring is reflexible, so no S₅-equivariant
Bring datum fixes the orientation. The Dirac relations are symmetric under `γ ↦ −γ`
(`OneOrderingSignBits`, PR 11357). So C is the orientation of the one archimedean step (the choice
of complex embedding, `√−1`). It can be tied to the other conventions (Bring's orientation, the
Stokes phase, the chirality grading are one bit up to derived relative signs, PR 11357), but no
algebraic datum can fix it. Mod 5, where `2² = −1`, the mirror becomes inner (`BringChiralityBits`):
that is where χ and C meet algebraically.

## Linkages to the open unknowns (Reading unless marked)

| Unknown | Link |
|---|---|
| Sign bits χ, C (qou-pm7s, "record both, adopt none") | The Kazhdan–Wenzl sign is `q ↦ −q`, neither χ (`q ↦ q⁻¹`) nor C (conjugation, fixes real `q₀`), and it is fixed by `q₀ > 0` / positivity (Derived). So the open bits stay exactly χ and C; positivity cannot fix χ (Derived), and C fixes real `q₀`. Earlier note: at most one of them can be the `sl₂` Kazhdan–Wenzl sign. That sign is fixed by modularity at odd level, and is a Galois/embedding choice at even level (Derived). Which of χ, C it is, if either, is open |
| Chirality and hypercharge bits (qou-h0zz, qou-n24q) | For `sl₃` the Kazhdan–Wenzl twist is a cube root of unity, not a sign, so it cannot be a ±1 bit. The Witt-group route is item 6 (a sibling thread owns it) |
| N30 colour factor `(−q⁻¹)^{n₊}` | The `−q⁻¹` is the same `q ↦ −q` substitution as the sign twist on the `sl₂` part; whether N30's sign is a convention or a choice depends on this |
| N13 Markov parameter `z = q³/(q²+1)` | `z(−q) = −z(q)`: the mass channel itself sees the sign, while the colour weights (N16) do not (Derived for the weights) |
| Electron weight `m_e = [4]/q³` | Production uses the balanced bracket (`m_e = (q²+1)(q⁴+1)/q⁶`, e.g. `computations/probes/ring_binding/ring_binding_probe.py`), so the electron ring mass is sign-blind (Derived: `electronUnit_sign_blind`). The energy unit `U = m_e/f`, `f = q²(q²−1)/(q⁴+1)`, is even in `q` too |
| Gauge group = `Aut⊗(τ)` (Doplicher–Roberts tension, earlier audit E5) | Müger/Deligne: the symmetric part of a braided category is its Müger centre, `≅ Rep(G, z)`. A transparent invertible object of dimension `−1` generates `sVec`, Deligne's `z` (fermion parity). So the odd-level twist is the choice between a modular and a spin (super-modular) category (Reading; twist `θ_k` not computed here) |
| Q_β gaps, mass-tower ledger rows | No direct link found beyond the sign-blind colour weights |

## The other four items (Candidate; not done here)

| # | Result | Source | Gap |
|---|---|---|---|
| 4 | Ocneanu rigidity: fusion categories have no deformations; FP dimensions are algebraic integers | Etingof–Nikshych–Ostrik, Ann. Math. 162 (2005) | Structural reason for `no_fib_pentagon_rat` (#11371); Davydov–Yetter complex for the associator tower |
| 5 | Commutative algebras in `SU(2)_k` are ADE; E6, E8 via the binary icosahedral group | Kirillov–Ostrik, Adv. Math. 171 (2002) | Which algebra objects `A` fit in `(C, A, τ)` at roots of unity; Bring (2,3,5) |
| 6 | Pointed braided = metric groups; Witt group; Lagrangians | DGNO, Selecta 16 (2010); DMNO, Crelle 677 (2013) | Hypercharge anomaly (#9729) as a Witt condition. Taken by the thread "Pursue Witt class condition for hypercharge" |
| 7 | Natural rational associators with denominator bound `D(n)` via `GT_p`-fixed `p`-adic associators | Alekseev–Podkopaeva–Ševera, arXiv 1002.2331 | Exact denominators for the degree ≥ 6 tower (`RationalAssociator/GeneralStep.lean`). It does not remove the archimedean step: Bar-Natan (q-alg/9606021) also needs a non-rational associator |

References to verify before ingestion: Tuba–Wenzl (Crelle 581, 2005, math/0301142), Müger (Adv.
Math. 150, 2000), Coste–Gannon (PLB 323, 1994), Ng–Schauenburg (CMP 300, 2010), Dong–Lin–Ng (ANT 9,
2015), ENO 2005, Kirillov–Ostrik 2002, DGNO 2010, DMNO 2013, Alekseev–Podkopaeva–Ševera 2010.

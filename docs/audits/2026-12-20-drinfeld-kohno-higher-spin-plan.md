# Drinfeld–Kohno for every 𝔰𝔩₂-module: plan (2026-12-20)

Owner card tap 2026-12-20 21:05:23Z, "Prove higher spin too", on `thm` block
`mass-endomorphism/drinfeld-kohno-theorem` (bean qou-86jb, issue #14866).

## Where we start

Proved on main, standard axioms: for `V = ℂ²` and every coupling with `q` not a root of unity,
the rescaled KZ monodromy of `B_{m+1}` on `V^{⊗(m+1)}` is conjugate to Jimbo's `Ř`
(`QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex_σ`; `ℂ^d`/`𝔤𝔩_d`: `KohnoAssemblyGL`). The proof
is Kohno's rigidity argument: both representations factor through the semisimple Hecke algebra
`H_{m+1}(q)`, are continuous in the coupling, and agree at `q = 1`
(`conj_of_isPreconnected_hecke`). Two-point local monodromy is in
`KZHolonomy/LocalMonodromy` (Frobenius series at a collision of two points).

## Literature

- Kohno, Monodromy representations of braid groups and Yang–Baxter equations, Ann. Inst. Fourier 37 (1987): `𝔰𝔩₂`, generic coupling, via rigidity and the eigenvalues of local monodromy.
- Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990): every `𝔤`, every `V`, formal coupling, via the KZ associator.
- Kassel, Quantum Groups (1995), Ch. XIX; Etingof–Frenkel–Kirillov, Lectures on representation theory and KZ equations (1998).
- Etingof–Motorin–Varchenko–Zhu, arXiv:2003.04588 (the `𝔤𝔩(1|1)` case; our audit 2026-10-11 adapts it).
- Kohno, Homological representations of braid groups and KZ connections, J. Singularities 5 (2012): highest-weight subspaces of `V_λ^{⊗n}` for `𝔰𝔩₂` match Lawrence's homological representations.

## Route chosen: fusion (cabling) into the Hecke rigidity already proved

Let `V_k = Sym^k ℂ²` (spin `k/2`). It is the image of the `q`-symmetriser `p_k ∈ H_k(q)` acting
on `(ℂ²)^{⊗k}`, and at `q = 1` of the ordinary symmetriser.

1. **Jimbo side, algebraic.** Jimbo's `Ř` for `V_k ⊗ V_k` is the `k`-strand cable of the
   fundamental `Ř`, restricted to `p_k ⊗ p_k`. So the `B_n`-action on `V_k^{⊗n}` factors through
   the corner algebra `e H_{kn}(q) e`, `e = p_k^{⊗n}`, which is semisimple when `H_{kn}(q)` is.
   Ring-first; no analysis. (Needs: `q`-symmetriser idempotent and its absorption
   `p_k σ_i = q p_k`, cabling of braid words into `H_{kn}`; the corpus has spectral projectors
   in `HeckeTemperleyLieb`.)
2. **KZ side, analytic (the crux).** The `n`-point KZ system for `V_k` is the limit of the
   `kn`-point system for `ℂ²` as the points collide in clusters of `k`: near the cluster
   divisor the connection has a regular singularity with residue `Σ_{a<b in cluster} Ω_{ab}`,
   which acts on `p_k (ℂ²)^{⊗k}` by a scalar. Hence the `n`-point monodromy for `V_k` is the
   cabled `kn`-point monodromy restricted to `e`, up to one scalar per crossing. In Lean this
   generalises the two-point Frobenius-series analysis of `LocalMonodromy` to a cluster of `k`
   points (a regular singular system along a normal-crossings divisor, with a parameter).
3. **Rigidity.** With both sides factoring through `e H_{kn}(q) e`, the existing argument
   (continuity in the coupling, base point at `q = 1`, rank of central idempotents) gives the
   conjugacy for every `q` off the roots of unity, as in `kz_conj_jimbo_complex`.
4. **General `V`.** Every finite-dimensional `𝔰𝔩₂`-module is a direct sum of `V_k`; mixed
   tensor products `V_{k_1} ⊗ ⋯ ⊗ V_{k_n}` are the same construction with `e = p_{k_1} ⊗ ⋯ ⊗ p_{k_n}`
   (the pure braid group acts; the full `B_n` permutes isotypic factors).

## Pieces already in the corpus for Step 1

- `HeckeTemperleyLieb/TrivialCentralIdempotent.lean`: the trivial-block idempotent
  `e = P(q)⁻¹ Σ_w T_w` of `H_{k}(q)` over a commutative ring, with `σ_i e = q e = e σ_i`
  (`σ_mul_e`, `e_mul_e`): this is the `q`-symmetriser `p_k` (Iwahori normalisation).
- `HeckeTemperleyLieb/CoxeterParabolicInclusion.lean`: parabolic inclusions of Hecke algebras
  (`iotaPar`), the start of the cabling map `H_k^{⊗n} → H_{kn}`.
- `HeckeTemperleyLieb/TLCableBraiding.lean` (bean hkmt) already has, in Temperley–Lieb
  `TL_N(δ)` (the `𝔰𝔩₂` quotient of the Hecke algebra, which is where `𝔰𝔩₂` lives): the cable
  crossing `C s n m` of two blocks, its naturality on every element placed in either block
  (`C_mul_pl_left`, `C_mul_pl_right`), invertibility, the hexagons, and the action of the full
  twist on the Jones–Wenzl projector `p_n`. With `p_k` the Jones–Wenzl projector (image
  `Sym^k ℂ²`), naturality gives that `C` commutes with `p_k ⊗ p_k`, so the cabled braid group
  acts on the corner `e TL_{kn} e`. **Step 1 is therefore mostly in the corpus**; what is left is
  to state the `B_n`-representation on the corner and, if the paper's `Ř` for `V_k` is taken
  from `U_q(𝔰𝔩₂)`, to identify it with the cabled crossing through `q`-Schur–Weyl duality.
- Rigidity should then run over `TL_{kn}` (semisimple off the roots of unity) rather than
  `H_{kn}`; the `ℂ²` KZ representation factors through TL because the `𝔰𝔩₂` residue
  `P − ½` is an affine function of `e_i`.

## Cost and risk

Step 1: about one session (mostly in the corpus, see above). Step 3: small, reuses the `ℂ²` assembly. Step 4: bookkeeping.
Step 2 is research-scale: multi-point asymptotics of KZ solutions are not in Mathlib or the
corpus. Risk: the cluster-collision analysis may need a regular-singular theory in several
variables; fallback is an iterated two-point collision (collide one point at a time into the
cluster), which stays one-variable and reuses `LocalMonodromy`.

## Order

Step 1 first (ring-first, checkable now), then Step 2 one variable at a time, then 3 and 4.
The block's general statement stays cited until Step 4 lands; no content change before then.

## Step 2 done (2026-12-22)

The cluster collision is proved in one variable, the size `ε` of the clusters, with no regular-singular
theory in several variables. Files: `QOU/Transcendental/MassTheory/KZHolonomy/Cabling/`.

- The monodromy of the clustered points is holomorphic in `ε` down to `ε = 0`
  (`exists_isFundSol_differentiableOn`: solve the ODE in the disc algebra) and satisfies the Lax equation
  `ε Y' = [M(ε), Y]`, because all branches of the flat section solve the same linear equation in `ε`.
- At a non-resonant residue the Lax equation is rigid: one gauge `H(ε)` conjugates every `Y(ε)` to
  `Y(0)` (`lax_eq_conj`). This gives `exists_conj_cable`.
- The residue is non-resonant when `k − nκ` is a unit for all integers `k ≥ 1`, `n`
  (`nonResonant_clusterSum`), since sums of transpositions inside clusters satisfy a polynomial with
  integer roots over `ℤ` (`SwapSum.exists_int_roots`, by the Jucys–Murphy step).
- With `kz_conj_jimboN_complex_σ` for all strands: `kzBlock_conj_cabledJimbo`, for `(ℂ^d)^{⊗(k+1)}` at each
  point, at every `q` off the roots of unity.

Step 3 is not needed in this form: the comparison on all strands is already the rigidity argument.
What remains for `V_k = Sym^k ℂ²` is the corner: the same unit carries the symmetriser of each block to
the `q`-symmetriser, so both sides restrict.

# Item 3 (geometry → Hecke): a connection-carrying Step-2 class, and the `n = 3` negative

**Date:** 2026-12-04 · **Beans:** `qou-z5xp` (primary), `qou-d0qq`, `qou-9634` ·
**Red-team source:** [`2026-12-04-gg-derivation-chain-red-team.md`](2026-12-04-gg-derivation-chain-red-team.md),
report [`A-cat-stokes.md`](2026-12-04-gg-red-team/A-cat-stokes.md) rows 2c–2e.
Nothing here is committed; the files are on disk only.

## 1. Literature (read first)

| Source | Held? | What it gives here |
|---|---|---|
| Kohno, Ann. Inst. Fourier 37 (1987) | `library/kohno1987-aif` | KZ monodromy on `Conf_n` factors through `H_n(q)` and is equivalent to the quantum-group braiding. This is the theorem formalised as `KohnoAssembly.kz_conj_jimbo*`. |
| Drinfeld, quasi-Hopf algebras (1990/91) | `library/drinfeld1991-quasitriangular` | Kohno–Drinfeld equivalence via the KZ associator; not used in Lean here. |
| Toledano Laredo, *Flat connections and quantum groups* (2002) | `library/arxiv-math-0205185v1` | A review of Kohno–Drinfeld, plus the analogue for the Casimir connection `∇_C` on the Cartan. Same template: monodromy of a named flat connection equals a named quantum braiding. |
| Boalch, *G-bundles, isomonodromy and quantum Weyl groups* (2002) | `library/arxiv-math-0108152v4` | Monodromy and Stokes data of irregular connections realise quantum Weyl groups. Background only. |

None of these sources says anything about a "substrate" or "aether" connection, or about pulling KZ
back along the root map of the colour cubic. On the literature side, that identification is open:
it would be a new theorem, not a citation.

## 2. What was done

### (a) A Step-2 class that carries the connection: **Derived** (the implication)

New file: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/KZMonodromyTower.lean`,
namespace `QOU.Mass.KZGeom`.

`KZMonodromyTower T q ε χ κ c φ U` has these fields. Every field other than the shadow refers to the
connection.

* `transport`: `U m j` is the parallel transport (`IsTransport`) of the flat 𝔰𝔩₂ KZ form
  `kzForm permRep κ c` along the half-turn `genPath j` on `Conf_{m+1}(ℂ)`.
* `gen`: `φ m (T.g j) = e^{2πiκc} · P_{j,j+1} · U m j 1`. The tower generator is the local
  monodromy.
* `scalar`, `χ_q`: `φ m` is `R`-linear through `χ`, and `χ q = e^{2πiκ}`.
* `separating`: the levels `m ≥ N` separate the points of `A`.
* `shadow_at_one`: `ε(q) = 1`. This field is not geometric; it is copied from `HeckeMonodromy`.

What the file proves:

* `localMonodromy_eq`: every transport has local monodromy `kzBraidRep(σ_j)`, by uniqueness of
  transport.
* `gen_eq_kzHeckeC`: `φ m (T.g j) = kzHeckeC m c κ (σ_j)`.
* **`KZMonodromyTower.heckeMonodromy : HeckeMonodromy T q ε`.** The quadratic, braid and
  far-commutation relations are pulled back from the KZ Hecke representation through `φ`.

No instance is given. An instance needs a tower that embeds in the KZ monodromy algebras, together
with the substrate connection being KZ (open, see §3). The class covers `Conf_{m+1}(ℂ)` only; the
colour-cubic pull-back is not formalised.

### (b) `n = 3` `KZPullbackGeneratorsKZ`: **Negative, scope (b) for the excluded class**

New file: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/KZPullbackTrivialHolonomy.lean`,
namespace `QOU.Mass.KZPullbackTrivial`.

* `kzGen3_not_scalar`: at every real coupling `t`, the KZ generator `kzGen3 c t j` is **never**
  `λ·1`. Proof: it is conjugate to Jimbo's `Ř_{j,j+1}` (`kz_conj_jimbo_real`), and `Ř_{j,j+1}` has
  an off-diagonal entry equal to `1` (`strandBraid_offdiag_zero/_one`).
* `not_of_image_scalar`: if `φ` sends **one** tower generator to a scalar multiple of the identity,
  then `KZPullbackGeneratorsKZ` fails at every `t`.
* `coupling_eq_zero_of_image_one`, `not_of_image_one`: the trivial-holonomy case, proved a second
  way from the Hecke quadratic alone. It forces `q = e^t = 1`.

Consequences:

* An abelian (scalar-valued) connection, which includes `A⁰ = X dz` acting by scalars on the fibre,
  is excluded as the aether connection at any coupling.
* The exclusion rests on a proved invariant: a scalar is fixed by conjugation, and the KZ/Jimbo
  generator is not scalar. That makes it scope (b), but **only for scalar-holonomy connections**.
* No substrate instance was found. The class has no candidate: the framework defines no non-abelian
  connection on the colour-cubic family. The KZ tower itself still inhabits the class, as its
  docstring says.

### Side result: W2 of the red-team, kernel-checked

`#print axioms` gives `[propext, Classical.choice, Quot.sound]` for both
`KohnoAssembly.kz_conj_jimbo` and `kz_conj_jimbo_real`. The olean's `srcsha` matches its source.
**KZ → Hecke for all `n` is proved.** Bean `qou-9634` and `HeckeMonodromy.lean:33` lag this result.

## 3. Proposed docstring corrections (NOT applied)

**`HeckeTemperleyLieb/HeckeMonodromy.lean:31–34`.** Replace
"For `n ≥ 3` the braid relation needs holonomy over configuration space (bean `qou-9634`); and that
the substrate connection *is* KZ is open (bean `qou-d0qq`)." with:

> For every `n` the KZ monodromy satisfies the Hecke and braid relations and is conjugate to Jimbo's
> `Ř` (`KohnoAssembly.kz_conj_jimbo`, `kz_conj_jimbo_real`; sorry-free, standard axioms only). A
> class whose fields are the KZ transport, and which implies this one, is
> `KZGeom.KZMonodromyTower` (`KZMonodromyTower.heckeMonodromy`). It is open that the substrate
> connection *is* KZ (bean `qou-d0qq`: P1–P3 for the aether connection; `KZPullbackGeneratorsKZ`
> at `n = 3`). No scalar-holonomy connection can be it
> (`KZPullbackTrivial.not_of_image_scalar`).

**`HeckeMonodromy.lean:68–73` (class docstring).** Replace the clause "the generators are the
monodromies of the substrate connection around the branch points of the colour cubic, so they
satisfy … (the Picard–Lefschetz transposition on the two colliding roots, `shadow_involution`)"
with:

> **The Hecke presentation of the tower, plus a shadow over `q ↦ 1`.** The fields are the Hecke
> quadratic with `h = q − q⁻¹`, the braid and far-commutation relations, and `ε(q) = 1`. Nothing
> here refers to a connection: the Hecke tower itself inhabits the class
> (`LaurentHeckeMonodromy`), and on that instance the shadow sends every generator to `1`, the
> trivial character, not a transposition. The geometric statement, that the generators are
> monodromies, is the stronger class `KZGeom.KZMonodromyTower`, which implies this one. That the
> classical colour-cubic monodromy is a transposition is a separate, numerically measured fact
> (`colour_cubic_branch_monodromy_probe.py`), not a consequence of these fields.

Also proposed: `LaurentModel.shadow_nontrivial : Nontrivial ℤ` (l.240) is a statement about `ℤ`.
Either delete it or restate it as `evalOne ≠ 0`.

## 4. Verification

LEAN_PATH comes from `scripts/lean-direct-env.sh`. All runs used
`lean -DautoImplicit=false -s 65536`; `lake build` was never run.

* `KZMonodromyTower.lean`: exit 0, run against the real paper olean tree.
* `KZPullbackTrivialHolonomy.lean`: exit 0. This run needed a scratch overlay, because the restored
  `QOU/MassTheory/KZPullbackHypothesis.olean` is **stale**: its srcsha `871468e0…` differs from the
  source `0b37d1df…`, and it lacks `common_unit_conj_braid`. The overlay is a symlink copy of the
  paper build tree under the scratchpad. In it, `KZPullbackHypothesis` and `KZPullbackGeneratorsKZ`
  were rebuilt from source. No olean in the repository tree was written.
* `#print axioms` on all 7 new declarations checked (`heckeMonodromy`, `localMonodromy_eq`,
  `gen_eq_kzHeckeC`, `coupling_eq_zero_of_image_one`, `not_of_image_one`, `kzGen3_not_scalar`,
  `not_of_image_scalar`): each gives `[propext, Classical.choice, Quot.sound]`. There is no
  `sorryAx` and no new axiom.

## 5. What remains open

1. **The identification (`qou-d0qq`).** A non-abelian connection on the colour-cubic family whose
   local monodromy realises `KZPullbackGeneratorsKZ` at `n = 3`, or P1–P3 for the aether
   connection. Research; not closable in a day. Constraint now proved: its holonomy around a branch
   point cannot be scalar.
2. **An instance of `KZMonodromyTower`.** This needs a Markov-trace tower embedded in the KZ algebras
   of all levels. The natural candidate is the Hecke colimit at `q = e^{2πiκ}`, with injectivity
   from Kohno plus semisimplicity at generic `κ`. Not attempted.
3. **The shadow.** `ε(q) = 1` is still a bare field. The geometric version would be the `κ = 0`
   limit (`kzBraidRep_zero_σ`, a transposition), but a single tower at fixed `κ` does not carry it.
   A family over `κ` would be needed.
4. Bean `qou-9634` can be re-titled to record that it is closed on the KZ side, if the owner agrees.

## 3. Front C follow-up (PR #11624): the repair, an instance, and what it forces

**The old class is empty at `m ≥ 2`.** `KZMonodromyTower` asks for `φ m : A →+* End((ℂ²)^{⊗(m+1)})`
on the whole tower. Since the class derives the Hecke relations for every generator, `φ m` is a
finite-dimensional representation of `H_∞(q)`. At generic `q` that is a sum of the two characters,
because every other Specht module of `H_n` has dimension `≥ n − 1`. So the generators would commute,
but the KZ monodromies do not. This is a remark; the Specht-dimension input is not in Lean.

**Repair, Derived.** `KZMonodromyTowerLevel` (`KZMonodromyTowerLevel.lean`) puts `φ m` on `T.H m`.
It still implies `HeckeMonodromy`, and the old class maps into it (`ofGlobal`).

**Instance, Derived.** `KZMonodromyTowerInstance.kzInstance` gives an instance at every `κ` with
`e^{2πiκ}` not a root of unity. The tower is the Jimbo image tower
(`BraidKnotOctonion/JimboImageTower.lean`), i.e. `TL_∞ = H_∞/rad(tr_D)` inside `End((ℂ²)^{⊗∞})`.
Its trace is the convention-D quantum trace. Each level map is conjugation by the Kohno
intertwiner. Axioms: `propext`, `Classical.choice`, `Quot.sound`. Limit: at fixed `κ` the shadow
`ε` is forced to be trivial, because over `ℂ` a ring map with `q·1 ↦ 1`, `q ≠ 1`, lands in `0`.

**What it forces, Derived (implication).** `KZForcesConventionD.markov_param_eq_D_or_q` proves
that in any instance at generic `κ`, `χ z = q` (the trivial-character trace) or
`χ z = q³/(q² + 1)`.

**Effect on red-team row 3b ("z_D: mass channel conditional on N = 2").** Before this, row 3b had
two separate inputs: `dim V = 2` (step 1's definitional choice) and the choice of Markov trace
(convention D). If the aether connection is the KZ connection on `V = ℂ²`, the second input is no
longer free. The only non-trivial Markov parameter such a tower admits is `z_D`. So row 3b's
condition becomes the single choice "aether = KZ on `ℂ²`" (step 2, `qou-d0qq`). `N = 2` is part
of that choice, not removed by it. The row stays conditional, now on one named choice instead of
two. Nothing is wired. `QSubstrate.markovParameter` (still convention C) is untouched.

## 4. Front C: the shadow as a κ-family (stacked on #11624)

At one fixed κ the scalars are ℂ, so a ring map with q ↦ 1 lands in the zero ring and the shadow of
`kzInstance` is `PUnit`. With the coupling as a variable the shadow is nontrivial:

- `BraidKnotOctonion/JimboImageTowerHighestWeight.lean` — e₀⊗⋯⊗e₀ is an eigenvector of every Jimbo
  braiding, so the (v₀, v₀) entry is a ring map `hwA` on the Jimbo image tower, σ ↦ q (the
  one-row, highest-weight character).
- `BraidKnotOctonion/JimboImageTowerLaurent.lean` — the convention-D Temperley–Lieb tower over
  R = ℤ[q, q⁻¹, (q²+1)⁻¹] (`towerR`, inside the tower over Frac R), with an R-valued trace
  (`MarkovTraceFamily.tr_baseMap_mem_range`, no choice in a def), z = z_D, and the shadow
  `εAR = εR ∘ hwR : AR → ℤ[1/2]` with every generator ↦ 1. Also: evaluation R → F at any
  transcendental x, and its extension to Frac R.
- `QOU/Transcendental/MassTheory/KZMonodromyTowerFamily.lean` — `kzFamilyInstance`:
  `KZMonodromyTowerLevel towerR qU εAR χ κ c φ U` for every κ with e^{2πiκ} transcendental (all but
  countably many κ). `heckeMonodromy_family` (since replaced by the algebraic `towerR_heckeMonodromy`, §4d): `HeckeMonodromy` with the nontrivial shadow, because
  the generators are KZ monodromies.

What it does not do: the shadow is the trivial character at q = 1, not the Picard–Lefschetz
transposition (as for `LaurentHeckeMonodromy`). Aether = KZ stays a named choice; nothing is
wired; q₀ untouched. Axioms: propext, Classical.choice, Quot.sound.

### 4a. The transposition shadow

`BraidKnotOctonion/JimboImageTowerPermShadow.lean` gives a second shadow of the same R-tower, with
`εP : AR →ₐ[R] A1`, where A1 is the Jimbo image tower at q = 1 over ℚ. That tower is the permutation
action of S_{n+1} on (ℚ²)^{⊗(n+1)}.

- **What εP does:** level n sends ρ_n(x) to the image of x at q = 1. This is well defined because
  Jimbo's action over R itself, `jR`, determines both. The levels are glued by
  `Subalgebra.iSupLift`.
- **The theorems:**
  - `εP_g`: εP(g_n) is the generator of A1.
  - `gA1_matrix`: at level n+1 that generator is the flip of tensor factors n and n+1 (`rCheck_one`).
  - `εP_g_sq`: εP(g_n)² = 1.
  - `εP_g_ne_one`: εP(g_n) ≠ 1, because its trace is z(1) = 1/2 while tr 1 = 1.
  - So each generator's shadow is a transposition, not the trivial character.
- **Use in the KZ files:** `kzFamilyInstance` (and `towerR_heckeMonodromy`, §4d) take any shadow ε
  over q ↦ 1, and both εAR and εP qualify.
- **Not proved:** that the colour-cubic monodromy is this transposition is still the measured
  probe fact. Nothing is wired.

### 4b. The colour-cubic side: every branch point is a Morse branch point

`BraidKnotOctonion/ColourCubicMorseBranch.lean` proves, by exact certificates over any
commutative ring of characteristic zero, everything about the colour cubic that the probe's
"local monodromy is a transposition" rests on:
- **disc_of_critical:** Δ = a·P + b·∂ₓP, so wherever two sheets meet, Δ(z) = 0.
- **curve_smooth:** 10 = a·P + b·∂ₓP + c·∂_zP, so the curve has no singular point.
- **no_triple_root:** 20 = a·P + b·∂ₓP + c·∂²ₓP, so three sheets never meet.
- **disc_simple_roots:** 8000 = u·Δ + v·Δ′, so there are six distinct branch points.
- **morse_branch_point:** at every critical point of z, ∂²ₓP ≠ 0 and ∂_zP ≠ 0.

What remains is one classical step and one model choice:
- **Classical step (algebraic part now proved, §4c; archimedean step cited):** the square-root local model. A nondegenerate
  critical value of a one-dimensional projection has local monodromy equal to the swap of the two
  meeting sheets (Picard–Lefschetz in dimension one; Arnold, Gusein-Zade and Varchenko, Vol. II,
  Ch. 1). Mathlib has no branched-cover monodromy to formalise it with.
- **Model choice (not proved):** that the aether shadow is the colour-cubic cover.

The probe's numerical continuation is now a check of the classical step, not the evidence for it.

### 4c. The square-root local model, algebraically (Carl, Dec 4 8:23 PM ET: "try to do the last formalization")

Mathlib's `Henselian` module is not in our olean cache, so the formal implicit function theorem
was written directly:

- **`MathlibExt/PowerSeriesHensel.lean`** (namespace `PowerSeries.Hensel`, any commutative ring):
  Hensel's lemma for `R⟦X⟧`. If `f ∈ R⟦X⟧[Y]` reduces mod `X` to a polynomial with a simple root
  `w₀` (`f̄(w₀) = 0`, `f̄′(w₀)` a unit), the Newton iterates `w ↦ w − f(w)·f′(w)⁻¹` converge
  `X`-adically to a root with constant term `w₀` (`root_spec`). Constructive: no completeness
  instance, no choice beyond `Ring.inverse`.
- **`BraidKnotOctonion/ColourCubicSquareRootModel.lean`** (any commutative ring): at a critical point
  `P = ∂ₓP = 0` with `a = 3x₀ + z₀ + 1 = ∂²ₓP/2`, `b = ∂_zP`, put `z = z₀ − a b s²`. Then
  `P(x₀ + b s w, z₀ − a b s²) = b² s² f(w)` with `f ≡ a(w² − 1) mod s`, so Hensel gives `w(0) = 1`.
  Proved: `sheetPlus_root`, `sheetMinus_root` (the mirror `σ: s ↦ −s` fixes `z`),
  `coeff_one_sheet_sub` (`x₊ − x₋ = 2bs + O(s²)`), `cubic_factor`
  (`P(Y, z) = (Y − x₊)(Y − x₋)(Y − x₃)` over `R⟦s⟧`), `constantCoeff_thirdSheet` (`x₃(0) = x₀ − a`),
  and `transposition`: with `∂²ₓP` and `2∂_zP` units, the three sheets are as stated and `σ` swaps
  `x₊ ↔ x₋` and fixes `x₃`. Over a char-0 field the unit hypotheses are `morse_branch_point`.

Remaining, now exactly one archimedean step (cited): the series converge (they are algebraic) and
continuing `s = √((z₀ − z)/(ab))` once around `z₀` is `s ↦ −s`, so the loop monodromy is `σ`.
The model choice "aether shadow = colour-cubic cover" is unchanged (not proved, not wired).
Literature: Eisenbud, *Commutative Algebra*, Thm. 7.3 (Hensel); Arnold–Gusein-Zade–Varchenko
Vol. II Ch. 1 (Picard–Lefschetz). The Newton proof is standard; nothing here is new mathematics,
it is the formal record that the transposition shadow needs only the one cited step.

### 4d. Strangler drain (Dec 5): one archimedean step per KZ module

#11624 and #11675 entered with `Strangler-admit` lines (per-theorem debt +9). These are drained. No statement is weakened, and no sorry or axiom is added.
- **Algebraic, over a commutative ring** (`HeckeTemperleyLieb/SeparatedLevelRelations`):
  - `heckeMonodromy_of_heckeImages`: levels acting through χ, generators acting as Hecke images, gives HeckeMonodromy.
  - `tl_of_heckeImages`: e₀e₁e₀ = e₀ pulls back.
  - `markov_param_dichotomy_of_heckeImages`: (Q − χz)((Q + Q⁻¹)(Q − χz) − 1) = 0.
  - `eq_conjHom_of_intertwines`.
- **Algebraic, Jimbo towers** (`JimboImageTower`, `JimboImageTowerLaurent`; field-bound files that already have exceptions, no new binders):
  - `gA_quad`, `gA_braid`, `gA_far_comm`.
  - `tower_heckeMonodromy`: any shadow over q ↦ 1, at any q with q² + 1 ≠ 0. This replaces `heckeMonodromy_kz`.
  - `towerR_heckeMonodromy`: the ℤ[q, q⁻¹, (q²+1)⁻¹] tower. This replaces `heckeMonodromy_family`, which the audit classed as algebraic.
  - `φW`, `φW_ψ`, `φW_algebraMap`, `φW_injective`. These replace `kzHeckeC_eq` and `φ_ψ`.
  - `towerκ_z` is the existing `tower_z`.
- **KZ modules, each with exactly one archimedean step:**
  - `KZMonodromyTowerLevel`: `gen_eq_kzHeckeC`. Its HeckeMonodromy corollary is `heckeMonodromy_of_heckeImages` with ρ = kzHeckeC.
  - `KZMonodromyTowerOfGlobal` (new): `ofGlobal`.
  - `KZMonodromyTowerInstance`: `kzInstance`. `exists_isKohno` is dropped; the existence is `kz_conj_jimbo_complex`.
  - `KZForcesConventionD`: `markov_param_eq_D_or_q`, with `tl_rel` folded into the algebraic pull-back.
  - `KZMonodromyTowerFamily`: `kzFamilyInstance`.
- Per-theorem debt on this branch is 8120 (baseline 8120, grew 0). `strangler-ratchet-diff --base origin/main` is clean.

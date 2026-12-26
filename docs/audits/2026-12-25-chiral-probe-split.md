# `ChiralProbeSplit`: derivation, reduction, independence (bean qou-huev, 2026-12-25)

- **Bean:** `qou-huev` (follow-up to [`2026-12-25-huev-rho-custodial.md`](2026-12-25-huev-rho-custodial.md), §"Discharge attempt").
- **Branch:** `claude/chiral-probe-split-2026-12-25`. No PR and no content-block change. The owner card
  chose "Open PR, Lean and audit only" for the ρ = 1 math PR; this branch is Lean and audit only.
- **Lean:** [`QOU/StandardModel/ChiralProbeSplitReduction.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ChiralProbeSplitReduction.lean)
  (imported in `lean/QOU.lean`). Checked with `lean -DautoImplicit=false -s 65536`: exit 0, no warnings.
  `#print axioms` reports only `propext`, `Quot.sound` and, for the quaternion `simp` steps,
  `Classical.choice`. There is no new axiom, no `sorry`, no matrix type, no field, no fraction and no
  ℝ/ℚ, and no `LinearMap` (the generators are plain maps with additivity and `R`-homogeneity fields, keeping the file at pre-transcription stage T2). Every statement holds over an arbitrary `[CommRing R]`; where a statement needs `2` to be
  cancellable, that is a hypothesis. No measured value is used, nothing is fitted, and no probe was run.

## ChiralProbeSplit: derivation / reduction / independence

### Verdict

**Reduced, and independent of the core as the core stands.** `ChiralProbeSplit` splits into three parts.

| Part | Status | Lean |
|---|---|---|
| (a1) The cable Jucys–Murphy word is the ordered product of a single-crossing loop round each Higgs strand, with `s² − 1 = h s` for each loop | **Derived** from the Hecke relation | `single_crossing_loop`, `loop_round_strand0`, `jm_factorisation`, `jm_first_order` |
| (b) The right letter is Cartan-valued (`g′ B k`) | **Derived.** It follows from (a2) together with corpus structure: hypercharge commutes with `SU(2)_L` and is a scalar on the complex doublet. The Cartan direction is the complex structure `J` of `V`, so `T₃ᴿ = J`. It is not a separate choice. | `right_of_left_linear`, `commutes_k_cartan`, `RealifiedDoubletGauge.right_letter`, `hypercharge_breaks_eps` |
| (a2) **Gauge embedding:** the gauge generators act on `X_H` as they act on the realified Higgs doublet `H ∈ V` (left factor = weak index, right factor = the `(H̃, H)` label). They do **not** act by the natural tensor action on `A ⊗ A*`. Equivalently, the two loops carry independent probe states. | **Genuinely new.** It is not derivable from the core and it contradicts the natural reading. | `RealifiedDoubletGauge` (Conditional structure, no instance), `chiralProbeSplit_iff_realified`; independence: `coev_invariant_iff_diagonal`, `eval_invariant_iff_diagonal`, `invariant_vacuum_massless`, `natural_model_excludes_split`, `natural_hypercharge_zero`, `independence_witness`, `realified_witness` |

`chiralProbeSplit_iff_realified` shows that `ChiralProbeSplit` and `RealifiedDoubletGauge` give the same words. The reduced premise therefore says nothing extra. It says less in form, because it is a symmetry condition and not a formula:

- the `SU(2)_L` generator is `J`-linear, commutes with the `ε`-conjugation `H ↦ H̃` (the `sl₂` action preserves the volume form of `Λ²V ≅ 𝟙`) and is skew;
- the hypercharge generator commutes with `SU(2)_L` and with `J`, and is skew.

From these conditions alone, `left_of_J_C_linear` forces the generator to be left multiplication, and `right_of_left_linear` with `commutes_k_cartan` forces a right Cartan letter.

**Caveat on the old class.** `ChiralProbeSplit` as written in `HiggsCovariantShadowObstruction.lean` puts the shadow map in as a data field. Nothing ties that field to the corpus word, so the class can be instantiated by definition. "No instance" is a convention, and the class has no logical force on its own. The premise has content only when `shadow` is read as the shadow of the corpus covariant derivative. `RealifiedDoubletGauge` has the same limitation. Its fields record which symmetry conditions the gauge action must meet. It still does not tie that action to a braid word in the corpus.

### Why the split is not in the core (independence)

`def:higgs-bidoublet-vacuum` sets `X_H = A ⊗ A*` and makes the vacuum the **coevaluation morphism**
`η : 𝟙 → X_H`. Its stated reason is Schur's lemma: a nonzero vacuum point has to be a morphism. Suppose the gauge group acts by tensor automorphisms, which is the natural Tannakian action. Then a letter `P` on `A` acts on `A*` by the contragredient, and the word on `X_H` is the diagonal `P Φ − Φ P`. Lean proves the following.

- `coev_invariant_iff_diagonal`, `eval_invariant_iff_diagonal`: `η` is annihilated, or `ε` is annihilated for every `Φ`, **iff** the word is diagonal.
- `invariant_vacuum_massless`: if `η` is a morphism for the gauge action, every gauge mass vanishes.
- `natural_model_excludes_split`: if `ε` is a morphism for the gauge action, then `gaugeMassForm = 0`.
- `natural_hypercharge_zero`: a scalar hypercharge acts on `A ⊗ A*` by `y − y = 0`, so the natural action gives no `B` coupling at all.

There are two models on the same objects `(X_H, η, ε)`:

1. **Natural model.** The gauge action is the tensor action, so the word is diagonal. `η` and `ε` are morphisms, `SU(2)_V` is unbroken, and `m_W = m_Z = 0`. `ChiralProbeSplit` fails (`independence_witness`: over ℤ the electroweak word does not annihilate `1`, while every diagonal word does).
2. **Realified-doublet model.** `SU(2)_L` acts by left multiplication and `U(1)_Y` by right multiplication by `k`. `ChiralProbeSplit` holds, and the masses are non-zero (`realified_witness`: `normSq = 2` over ℤ).

The core axioms do not say which action is the gauge action, so `ChiralProbeSplit` is independent of the core. The independence is also structural. In the realified model `η` is a morphism only for the custodial diagonal. It is **not** a morphism for `SU(2)_L × U(1)_Y`, and that is exactly what spontaneous breaking requires. So the extra datum is this: the gauged subgroup `SU(2)_L × U(1)_{T₃ᴿ}` embeds in `Aut F(A) × Aut F(A*)` away from the diagonal. It meets the diagonal in `U(1)_em`.

### Answers to the key questions

1. **Does the chirality bit (N37, left-handed doublet) single out `V_L`?** No.
   - N37 chooses which half of `Λ•5` is matter. It is a global charge-conjugation convention.
   - Under the `V_L ↔ V_R` swap (quaternion conjugation), `X_H` is self-conjugate. `star_covWordGen` and `star_covWordGen_normSq` show that the swap exchanges the left and right letters and preserves the kinetic word.
   - So which factor is called "left" is a convention of the N37 kind. The central parity `(a_L, a_R) = (1, −1)` of `ElectroweakVevCustodialClosure` labels the factors too. Neither one attaches a probe to only one factor. The issue is not the labelling; it is that the probe has to act on one factor only.
2. **Is "independent probe states on the two strands" a consequence of the tensor product (product Markov trace `z₂·z₃`)?** No.
   - The product trace factorises colour ⊠ weak. Both factors of `X_H = A ⊗ A*` lie in the weak channel, with the same rank-two object, since `A* ≅ A` by `ε`.
   - Independence would follow from a ⊠ factorisation `X_H ≅ A ⊠ (𝟙_{+y} ⊕ 𝟙_{−y})`, with the right factor in the hypercharge (Witt / U(1)-graded) channel. That restatement of the right factor of `def:higgs-bidoublet-vacuum` *is* (a2).
   - In that reading `Hom(𝟙, X_H) = 0`, so the vacuum is not a morphism of the gauge category. This conflicts with fact 1 of that definition.
3. **Does Cartan-only on the right follow from `U(1)_Y ⊂ SU(2)_R` being the gauged subgroup? Is that a recorded choice?**
   - Given (a2), Cartan-only is **derived**, not chosen. A generator that commutes with `SU(2)_L` is a right letter, and if it is also a scalar on the complex doublet (hypercharge as the scalar `y_H` on `V`, N12) it is a right Cartan letter.
   - `cartanHypercharge` in `ElectroweakVevCustodialClosure` is the ring form of this statement. It enters there as a definition inside the named premise `VevLoopOverCustodialRDoublet` (§3b-cond, no instance), not as an N-row.
   - (a2) does not reduce to an existing N-row. The nearest is **N12**: "once a non-zero doublet vacuum in `V` is adopted". A non-zero vacuum *vector* of the gauged doublet `H ∈ V ⊗ 𝟙_{y_H}` is precisely the realified-doublet model.
   - So the honest statement is: (a2) = N12's adopted doublet vacuum + the identification of `X_H`'s real form with the realification of `H` + minimal coupling (the covariant word is the infinitesimal gauge action on `H`). The second item is the one the corpus currently contradicts by reading `X_H = A ⊗ A*` with the vacuum as a morphism.

### What changes downstream

- The ρ = 1 row stays **Conditional**. Its premise can now be stated as `RealifiedDoubletGauge`, plus the identification of the corpus covariant derivative with that action. This replaces the formula-shaped `ChiralProbeSplit`.
- Any content change belongs on an owner card. Two options: (i) restate fact 1 of `def:higgs-bidoublet-vacuum` as "η is a morphism for the custodial diagonal", or (ii) add the gauge-embedding premise as a named choice. This branch makes neither change.
- q ≠ 1 is still open: whether a q-deformed realified action keeps `kin_Z/kin_W = N/g²`. The braid statements (`jm_factorisation`, `jm_first_order`) hold at generic `q`, and the word order is kept throughout.

### Literature checked

- **Chamseddine, Connes & Marcolli (2007)**, "Gravity and the standard model with neutrino mixing", Adv. Theor. Math. Phys. 11, 991–1089, doi:10.4310/ATMP.2007.v11.n6.a3 (`references: chamseddine-connes-marcolli-2007`; held at `library/arxiv-hep-th-0610241v1/`; the reference marks it HUMAN-REVIEW unreviewed; metadata from the arXiv record, not re-verified this session).
  - Prop. 2.11 (sec. 2.4, read): in `A_LR = ℍ_R ⊕ ℍ_L ⊕ M₄(ℂ)` the order-one condition with an off-diagonal Dirac operator cuts the right quaternions down to `ℂ`. This gives `A_F = {(λ, q_L, λ, m)} ≅ ℂ ⊕ ℍ ⊕ M₃(ℂ)`.
  - Prop. 3.5 (sec. 3.5, read): the Higgs is a quaternion-valued field `H = φ₁ + φ₂ j`, with `H̃ = jH`.
  - This is prior art for both halves. The chiral split is an *input* there (the left–right algebra acts on `H_L` and `H_R` separately). The Cartan-only right action is *derived* there, from the order-one condition, just as (b) is derived here from `J`-linearity.
- **Connes & Lott (1991)**, "Particle models and noncommutative geometry", Nucl. Phys. B Proc. Suppl. 18B, 29–47, doi:10.1016/0920-5632(91)90120-4 (`references: connes-lott1990`). The finite algebra `ℂ ⊕ ℍ` is a choice made there; its unitaries give `U(1) × SU(2)` acting on the left and right factors. Not reread this session; cited from the reference record.
- **Furey & Hughes (2022)**, "Division algebraic symmetry breaking", Phys. Lett. B 831, 137186 (`references: furey-hughes2022`; library copy §2.2 read). The complex structure is chosen as a left/right multiplication operator `L_c`/`R_c` on a division algebra. The same mechanism appears here: `T₃ᴿ = J = R_k`.
- Already cited in the parent audit: Sikivie–Susskind–Voloshin–Zakharov (1980), Logan (2014) §5.3 and Plantey–Solberg (2024), for the custodial bidoublet and the gauged `U(1)_Y ⊂ SU(2)_R`. Jucys (1974), Murphy (1981) and Okounkov–Vershik (1996), for JM elements commuting with the diagonal action.
- Library scan: `library-question-scan.ts "custodial bidoublet hypercharge right Cartan gauged subgroup chiral covariant derivative"`. Top hits were Furey–Hughes 2022, Plantey–Solberg 2024, Logan 2014, Furey 2025 and CCM 2007. Nothing in the held library derives the chiral gauge embedding from a braided-category vacuum morphism. Within the library searched, the tension in "Why the split is not in the core" was not found addressed.

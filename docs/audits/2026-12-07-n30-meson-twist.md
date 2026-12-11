# N30, the meson half: the Hopf meson's singlet factor `q^{−16/3}` from N34 (2026-12-07)

Milestone `qou-nt00`. Follows [held reductions](2026-12-07-n-table-held-reductions.md) §(a) and [colour–flavour](2026-12-07-n-table-colour-flavour.md) §1. The owner held back folding N30 into N34 because `ColourSingletUniqueCharacter` covers the baryon factor only, not the meson's `q^{−16/3}`. This audit closes that gap. It changes no register row, block, number, `q₀` or scored row. No measured value is used.

Lean: [`QOU.StandardModel.MesonSingletTwistForced`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MesonSingletTwistForced.lean) (new). It compiles lean-direct with no `sorry` and uses only the axioms `propext`, `Classical.choice` and `Quot.sound` (§ Build).

## Summary

| Question | Answer | Confidence |
|---|---|---|
| Is the meson factor forced by N34? | **Yes, up to one cube-root choice.** In any ribbon category carrying N34's `W`, `m = λ⁴` and `m³ q¹⁶ = 1`, where `λ` is the actual eigenvalue of the colour braiding on `Λ²W`. | high (algebra), medium-high (modelling) |
| Which convention for `q^{1/3}`? | `q^{1/3} := s = κ⁻¹ = λ² q³`, the cube root carried by the colour braiding itself (`c_{W,W} = κ·σ_Hecke`). With it, `θ_W = s⁸ = q^{8/3}` and `m = s⁻¹⁶ = q^{−16/3}` exactly. | high |
| Is that a further choice? | Over a linearly ordered field (real `q`): **no**, the factor is unique (`meson_unique_ordered`). Over `ℂ`: there are exactly three values `s⁻¹⁶ζ²` (`ζ³ = 1`), one for each braiding normalisation `κ` with `κ³ = q⁻¹`. This is the same as the corpus's choice of `t` with `q = t³`. | high |
| New finding | The register's baryon factor `(−q⁻¹)^{n₊}(−q)^{n₋}` and its meson factor `q^{−16/3}` are **not singlet values of the same braiding** unless `q = 1` (`register_pair_obstruction`). The baryon value is Hecke-normalised (`κ = 1`, as in the `sl₃` probe). In the braiding that gives `q^{−16/3}`, the baryon crossing is `−q^{−4/3}`. The two readings agree on every word with `n₊ = n₋`, the Borromean proton included, so `q₀` and every scored row are unaffected. | high |

## 1. Literature

- **Ribbon twists.** In a ribbon category the twist satisfies `θ_{X⊗Y} = c_{Y,X} c_{X,Y}(θ_X ⊗ θ_Y)`, `θ_𝟙 = id`, `θ_{X*} = (θ_X)*`, and `θ_X` is the partial trace of `c_{X,X}` (Reidemeister I with framing). Sources: Turaev, *Quantum Invariants of Knots and 3-Manifolds* (1994), ch. I and XI (`turaev1994`); Kassel, *Quantum Groups*, GTM 155 (1995), ch. XIV (`kassel1995`); Bakalov–Kirillov, *Lectures on Tensor Categories and Modular Functors* (2001), ch. 2–3 (`bakalov-kirillov2001`).
- **Values for `U_q(sl_N)`.** `θ_λ = q^{⟨λ, λ+2ρ⟩}`, so the fundamental of `sl₃` has `θ_W = q^{8/3}` and the adjoint has `θ₈ = q⁶` (Bakalov–Kirillov ch. 3; Reshetikhin–Turaev, CMP 127 (1990) 1). The `sl_N` R-matrix is the Hecke (`gl_N`) one times `q^{−1/N}`, so it needs a chosen `q^{1/N}` (Turaev ch. XI; Kirby–Melvin, Invent. Math. 105 (1991) 473, for `N = 2`).
- **Hopf link through the twist.** The double braiding on the summand `𝟙 ⊂ W ⊗ W̄` is `θ_𝟙/(θ_W θ_W̄)`. The Hopf link invariant is the sum of these over channels, weighted by quantum dimension (Turaev ch. II; Bakalov–Kirillov ch. 3). The full-channel version is `ColourContentMesonProbe`.
- **Hecke-type categories and their dimensions.** Markov traces on `H_n(q)` and the trace of the antisymmetriser: Jones, Ann. of Math. 126 (1987) 335 (`jones1987`); Wenzl, Invent. Math. 92 (1988) 349; Aiston–Morton 1998 (`aiston-morton-1997`). A braided category with `SL(N)` fusion rules is fixed by `q` and an `N`-th root (Kazhdan–Wenzl, Adv. Soviet Math. 16 (1993) 111; corpus `ColourKazhdanWenzlTwist`).

## 2. What is proved

**Setting** (ring-first). The ground ring is a commutative ring `R` with a unit `q` (`q·qi = 1`). `W` is simple, so `End W` is scalars. The actual colour braiding has eigenvalue `μ` on `Sym²W` and `λ` on `Λ²W`. Hecke type means `c = κσ`, so `μ = −q²λ`. The other scalars are `d = dim_q W`, `α = ptr(c_{W,W})`, `t = θ_W`, `u = θ_{W̄}`, and `m`, the scalar of the Hopf clasp on `Hom(𝟙, W ⊗ W̄)`. Each hypothesis of the structure `MesonDatum` is a ribbon axiom applied to N34's volume form, listed in the module docstring. No real power appears anywhere.

1. **The antisymmetriser** (§1). `anti3 = Σ_w (−μ)^{3−ℓ(w)} c_w` is killed by `c_i − λ` (`gens_mul_anti3`), satisfies `anti3² = chi3 • anti3` (`anti3_sq`), and has the Markov trace `trL3` (`trace_anti3`). So `dim_q Λ³W = 1` reads `Tr(anti3) = chi3`.
2. **The volume form fixes the dimension** (§2, `dim_factor`). `dim Λ²W = dim W̄ = d` and `dim Λ³W = 1` give `(d − 1)(q² + 1)(q⁴ + q² + 1 − q²d) = 0` over any commutative ring. Over a domain, `d = [3]` (`dim_eq_q3`). The excluded root `d = 1` is the invertible `W` (`Sym²W = 0`, `W^{⊗3} ≅ 𝟙`). That `W` also has a volume form and is not self-dual, so "rank three" is used here: as `d ≠ 1`, i.e. `Sym²W ≠ 0`.
3. **The meson is forced** (§3, `meson_factor_forced`):
   - `θ_W λ² = 1`, from `Λ²W ≅ W̄` and `θ_{W̄} = θ_W` (`twist_mul_lam_sq`);
   - `m = λ⁴`: the meson factor is the fourth power of the baryon crossing (`meson_eq_lam_pow_four`), with no fractional power and no dimension input;
   - the kink `θ_W = ptr c`, with `d = [3]`, gives `θ_W = −q⁴λ` and so `λ³q⁴ = −1`;
   - hence `m³ q¹⁶ = 1`. With `s := λ²q³ = −λθ_W q⁻¹ = κ⁻¹`: `s³ = q`, `θ_W = s⁸`, `λ s⁴ = −1`, `m s¹⁶ = 1`.
4. **Exactly one choice remains: which cube root** (§4).
   - `datumOfCubeRoot`: every unit `s` with `s³ = q` gives a datum, so the hypotheses are consistent.
   - `cube_root_change`: replacing `s` by `sζ` (`ζ³ = 1`) keeps `q` and multiplies `m` by `ζ²`. The three values are distinct in a domain (`cube_root_values_distinct`).
   - `meson_cube_eq`: any two data over the same `q` have the same `m³`.
   - `meson_unique_ordered`: over a linearly ordered field, `m` is unique.
5. **The register's pair** (§5).
   - `register_pair_obstruction`: if the actual crossing were `λ = −q⁻¹`, then `q = 1`.
   - `honest_eq_weight_mul_sign`: the actual baryon factor `λ^{n₊}λ^{−n₋}` is `κ^{n₊}κ^{−n₋}` times `ColourSingletUniqueCharacter.signChar`.
   - `borromean_weight_one`: the two agree on the Borromean proton.

**Convention for the fractional power.** `q^{a/3} := s^a`, where `s = κ⁻¹` is the inverse of the scalar by which the colour braiding differs from the Hecke generator. Equivalently, it is the corpus's `t` (`q = t³`, `LabelledMassTrace`), read as the braiding's own cube root. For real `q > 0`, `s` is the real cube root.

**Cross-checks.** `ColourSingletFramingPhase` derives `κ¹⁸ = q⁻⁶` and `θ_W⁹ = q²⁴` from two singlet equations. Both follow from `κ³q = 1` here. In the Hecke (`gl₃`) normalisation of `sl3_colour_factor_probe.py` (stabilisation factor `q³ = θ_W`), the meson singlet would be `θ_W^{−2} = q^{−6}`, and `Λ³W = det` braids nontrivially with `W` (double braiding `q²`). So that normalisation does not realise N34's `Λ³W ≅ 𝟙` as an object of a braided category.

## 3. Verdict and confidence

**The meson factor is covered.** Given N34 (rank three in the sense `Sym²W ≠ 0`, the volume form, and not self-dual), together with the reading of N30 on `Hom(𝟙, −)`, the Hopf meson's singlet factor is `λ⁴`, with `λ³q⁴ = −1`. It equals `q^{−16/3}` in the stated convention, and it is unique for real `q`. The only freedom is the cube root `κ⁻¹` of `q`. That is a freedom of the braiding, not of N30, and the corpus already fixes it by writing `q = t³`.

- The algebra has **high** confidence: it is all proved, ring-first.
- The modelling step has **medium-high** confidence. This step is that the six scalar hypotheses are what the ribbon axioms give on N34's `W`. They are standard, but they are stated as scalar hypotheses rather than derived inside a Mathlib ribbon category.
- Folding N30 into N34 is now **medium-high to high**, subject to the baryon-normalisation point below.

**Exact obstruction found.** The register's baryon factor `(−q⁻¹)^{n₊}(−q)^{n₋}` is Hecke-normalised. The meson factor `q^{−16/3}` is in `sl₃` normalisation. No braided category with N34's `Λ³W ≅ 𝟙` has both, for `q ≠ 1`. They differ by `κ^{n₊−n₋}`, which is `1` on the proton, so nothing scored moves. N30's text (and `LabelledMassTrace.ColourSingletChannelRule.baryon_singlet`) should either:
- use `(−q^{−4/3})^{n₊}(−q^{4/3})^{n₋}`, or
- name the `κ`-stripping as a convention. That convention has no consistent extension to `W`–`W̄` crossings: in `gl₃` it gives the meson `q^{−6}`.

Changing either is a content change, so it waits for the owner.

## 4. Owner question (card)

**Fold N30 into N34 now, or keep it?** The meson half is now proved. The baryon formula in the row comes from a different normalisation than the meson.

| Option | What changes | Count | Risk | Scored rows |
|---|---|---|---|---|
| **A (recommended).** Fold N30 into N34, and restate the baryon factor in the meson's braiding: `(−q^{−4/3})^{n₊}(−q^{4/3})^{n₋}`, with `q^{1/3} = t` the braiding's cube root | N30 retires as a Reading of N34 (`colourFactor_unique`, `meson_factor_forced`). Math PR: `labelled-mass-trace.md`, the N30/N34 rows, `LabelledMassTrace.baryon_singlet` | −1 | low: the proton and `q₀` are unchanged (`borromean_weight_one`) | none |
| B. Fold N30, keep the Hecke-normalised baryon formula, and record `κ`-stripping as a convention | N30 retires, and a convention row is added | −1 | the convention is not defined on `W`–`W̄` crossings, so the meson value is not covered by it | none |
| C. Keep N30 as its own row, cite this file, and fix nothing | the text gains one citation | 0 | the inconsistency stays in the row | none |

If the owner says nothing, nothing changes (C in effect). No PR is opened for A without the owner's tap (ask before any math PR).

## Build

```
cd /home/claude/qou/folio/quantum-observable-universe/lean
LEAN_PATH=/tmp/apcp_out:/tmp/cpwork/out:/tmp/wo_out:$(cat /tmp/leanws/lp.txt) LEAN_NUM_THREADS=1 \
  nice -n 19 lean QOU/StandardModel/MesonSingletTwistForced.lean \
  -o /tmp/apcp_out/QOU/StandardModel/MesonSingletTwistForced.olean      # exit 0, 0 warnings
/tmp/apcp_scripts/build.sh QOU.StandardModel.MesonSingletTwistForced    # exit 0
#print axioms (10 main declarations): propext, Classical.choice, Quot.sound  # exit 0
```

The only dependency is `QOU.StandardModel.ColourSingletUniqueCharacter`, for `signChar`, and Mathlib.

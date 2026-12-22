# The flavour W as a local module of a Frobenius algebra in quantum SU(2)

Date: 2026-12-19. Branch `claude/condensed-flavour-w-2026-12-19`.
Preregistration: `computations/eightfold_way/PREREGISTRATION_condensed_flavour_w.md`
(commit fc1eeb8909, before the first run).
Probe: `computations/eightfold_way/condensed_flavour_w_local_modules_probe.py`;
witness `condensed-flavour-w-local-modules.witness.json` (exact arithmetic in Q(ζ_L), L = 8(k+2), square roots via Gauss sums; no measured input,
`fitted_parameters = 0`).

## 0. Answer

The flavour datum asks for W with Λ³W ≅ 𝟙 and Hom(𝟙, W ⊗ W) = 0. No summand of V^{⊗n}
qualifies, because every simple object of quantum SU(2) is self-dual (fusion-rule invariant,
audit 2026-09-03). A **local module** of a commutative special Frobenius algebra A in the
V-category is not such a summand, and it can be non-self-dual.

Over the Kirillov–Ostrik list of such algebras (D-type at 4 | k, E₆ at k = 10, E₈ at k = 28):

| algebra | level | non-self-dual local pair? | classical dim of its restriction to V |
|---|---|---|---|
| D, k = 4n, n odd | 4, 12, 20 | **yes** (C = S² swaps f₊, f₋) | k/2 + 1 = 3, 7, 11 |
| D, k = 4n, n even | 8, 16, 24 | no | 5, 9, 13 |
| E₆ | 10 | no (rank 3, a √2 object) | — |
| E₈ (the 2I / Bring cover) | 28 | no (rank 2, Fibonacci) | — |

So **k = 4 is the only level in that list with a non-self-dual local pair whose restriction to V
has classical dimension 3**. There the local modules are 𝟙, f₊, f₋, all of quantum dimension 1,
twist 1/3, fusion ℤ/3: the modular data of SU(3)₁. Both f± restrict to L₂ = Sym²V, the spin-1
object, which is the classical SO(3) ⊂ SU(3) embedding. Choosing which of f± is W is the
duality W ↦ W*, i.e. Out(SU(3)).

The D-pattern (non-self-dual iff n odd) was preregistered as an expectation without a citation;
the probe confirms it for n = 1..6. The resolved fixed-point phase is i^n, unique among the four
fourth roots of unity at every level tested.

## 1. Literature

- Kirillov, Ostrik 2002 (`kirillov-ostrik2002`, held; corpus block
  `kirillov-ostrik-ade-bring`): commutative separable algebras in SU(2)_k and their local modules.
- Fuchs, Schellekens, Schweigert 1996: fixed-point resolution of simple-current extensions
  (the formula used for the resolved S-entries).
- The conformal embedding SU(2)₄ ⊂ SU(3)₁ is standard (Bais–Bouwknegt 1987; Di Francesco–Mathieu–
  Sénéchal ch. 17). Rowell–Stong–Wang 2009: a rank-3 modular category with a non-self-dual pair
  is pointed ℤ/3, used for the E₆ case.

## 2. What this does and does not give

- **Gives.** A non-self-dual W built from V and one Frobenius algebra, with no new object
  postulated. The fusion-rule obstruction does not apply, because W is a local module, not a
  summand. The level-one SU(3)₁ that the hypercharge Witt-class block uses as a named choice is
  here produced from SU(2)₄.
- **Does not give.** (i) A W at the real q₀: the construction lives at a root of unity
  (k = 4, q = e^{iπ/6}). This is the same obstruction as the compact [−1] twist
  (`2026-12-19-out-su3-and-the-compact-twist.md`): a conjugate pair needs a phase.
  (ii) A derivation of k: the level is selected here by "dimension-3 restriction", which is the
  flavour datum's own condition, so it is a consistency selection, not a derivation from the
  axioms. (iii) Categorical dimension 3: f± have quantum dimension 1; the 3 is the classical
  dimension of the restriction to V.
- **The Bring cover (E₈, k = 28) does not carry W.** Its local modules are self-dual.

Scope (a) throughout. W stays an axiom datum until (i) and (ii) are addressed.

## 3. Corpus-grep

`corpus_search` was not run; greps over `folio/`, `docs/audits/`, `beans/defs/` and
`library/INDEX.md` for `SU(3)_1`, `conformal embedding`, `local module`, `condens`, `octonion`,
`common cover`. Hits: `kirillov-ostrik-ade-bring` (E₈ at 28, Fibonacci local modules),
`hypercharge-glue-witt-class` (SU(3)₁ as a named level-one choice), `FlavourLevelSelection`
(PSL(2,7) level-7 lead), `OctonionColourActionBaseModule` (colour SU(3) from 𝕆). None derives
SU(3)₁ from SU(2)₄ or tests self-duality of local modules.

## 4. Lean

`QOU/EightfoldWay/FlavourLocalModuleSU3LevelOne.lean`, over a generic `[CommRing R]` with
`ω² + ω + 1 = 0` and `3r² = 1` (no `Matrix`, no `Field`):

- `resolved_entries`: the fixed-point entries `(S_ff ± x)/2`, where `S_ff = -r` from the
  SU(2)₄ data and `x = r(2ω + 1)`, equal `rω` and `rω²`.
- `phase_sq`: `x² = -1`.
- `S_sq_eq_C`: `S² = C`, the swap of `f₊` and `f₋` (non-self-dual).
- `S_mul_Sbar`: unitarity.
- `ST_cube`: `(ST)³ = x·S²` with `T = diag(1, ω, ω)`.
- Verlinde fusion `fusion_11_c`, `fusion_12_c`: `f₊ ⊗ f₊ = f₋` and `f₊ ⊗ f₋ = 𝟙`.
- `flavour_condition`: `Hom(𝟙, f₊ ⊗ f₊) = 0`.

Lean-direct exit 0. `#print axioms` gives propext, Classical.choice and Quot.sound only. No
sorry and no native_decide.

The file checks the k = 4 data. It does not derive the level, and it does not place the data
at q₀.

# Conjectures on cuts (bean qou-tnz2), 2026-12-04

Carl (20:37Z): conjectures are restated on cuts too. Carl (20:47Z): group the
transcendentals by family. This note lists the cut vocabulary (merged-ready,
proved) and the **draft** restatements, one governing conjecture per family.
**Adopted** by Carl's own tap, 2026-12-04 21:01Z ("Adopt all families as
drafted"): the cut forms are the primary statements; the real-number forms are
proved-equivalent views. Ledger row in `docs/coordination/owner-rulings.md`.

## 1. Vocabulary (this PR, proved, no sorry, no axiom)

`QOU/Core/ConjectureCutForms.lean` (no ℝ): statements about rational probes only.

| Shape | Meaning |
|---|---|
| `IsIrrationalCut c` | `c` contains no rational |
| `PolyApart P c` | `P` is bounded away from 0 by a rational `δ` on a probe box of `c` |
| `AlgIndepCuts c` | every nonzero `P ∈ ℚ[X₁..Xₙ]` is apart at `c` |
| `LinIndepCuts c` | every nonzero integer linear form is apart at `c` |
| `IsAlgebraicCut c` | some nonzero `P ∈ ℚ[X]` is not apart at `c` |
| `CutsConverge k v` / `CutsConvergeRate k v r` | cut sequence approaches a cut, with or without a rate over ℚ |

`QOU/Transcendental/Realisation/ConjectureCutRealisation.lean` proves each shape
is equivalent to the usual statement about the real points: `isIrrationalCut_iff`,
`polyApart_iff`, `algIndepCuts_iff`, `isAlgebraicCut_iff`, `linIndepCuts_iff`,
`cutsConverge_iff`. So a restatement on cuts changes no content; it only moves
the statement off ℝ. Archimedean step: T2 `exists_unique_real` (reused).

`QOU/Core/MertensEpsForm.lean` (separate PR on main): `mertensEpsBound_iff`, the ε = p/q form of
Littlewood's RH bound equals `MertensSqrtBound` (main, #11394). Agreed with the
RH thread: one RH statement, not two.

## 2. Restatements by family (adopted)

### Done in this PR
- `QOU/Core/AlternatingSeriesStep.lean`: period cuts with no analysis, the
  `X`-adic tower `Σ (−1)ᵏ aₖ Xᵏ` at `X = 1` with Leibniz's rate `aₙ` (proved over
  ℚ). Instances: Catalan `G`; `S` with `Cl₂(π/3) = (√3/2)·S`.
- `QOU/Core/PeriodConjectureCuts.lean`: primary statements
  `BorromeanVolumeIrrationalCut`, `FigureEightVolumeIrrationalCut` (`3S² ≠ q²`,
  no `√3` needed), `FigureEightBorromeanLinIndepCut`.
- `Bridges/Periods/Catalan.lean`, `Bridges/Periods/ClausenPiThird.lean`:
  `catalanConstant_eq_value`, `clausenPiThird_eq`, and the three equivalences
  with `BorromeanVolumeIrrational`, `FigureEightVolumeIrrational`,
  `FigureEightBorromeanLinIndep`.

### Done in the π batch (stacked on the bridges thread's π bridge)
- `QOU/Core/PeriodTranscendenceCuts.lean`: `FigureEightVolumeTranscendentalCut`,
  `BorromeanVolumeTranscendentalCut`, `PiFigureEightAlgIndepCut`,
  `PiBorromeanAlgIndepCut` (GKZ, open) and `CDTCut` (literature theorem, named,
  not assumed).
- `Bridges/Periods/PeriodTranscendence.lean`: each is equivalent to the
  real-number statement (transcendence of `Vol(4₁)`, `Vol(Borromean)`;
  algebraic independence of `π` with `S`, `G`; `1, π², S` linearly independent).

### Volume conjecture batch (owner 21:56Z: algebraic stays algebraic)
- `Core/AlgebraicRootCut.lean`: algebraic numbers as root-isolation cuts
  (rational bisection, rate `(b−a)/2ⁿ`); realisation: the real point is a root.
- `Core/PolynomialCut.lean`: `P(c)` for `P ∈ ℚ[X]`; realisation `P(x)`.
- `Core/VolumeConjectureCuts.lean`: `cosCut N` (largest root of Chebyshev
  `U`/fourth-kind on `[1 − 25/N², 1]`), `kashaevCut N` (`J_N(4₁)` as an integer
  polynomial in it), and `VolumeConjectureFourOneCut`: for `2πa < Vol < 2πb`,
  eventually `exp(Na) < J_N < exp(Nb)`, compared by rational probes. No log, no √.
  Next: identify `cosCut N` with `cos(2π/N)` (realisation) and derive the cut
  statement from the proved `tendsto_log_kashaev_vol`.

### Still to do (waiting on bridges)

Coev: none of these needs `[Coev]`. Where no rate is known the statement is a
plain `Prop` (that *is* the conjecture); where a rate is known it is a theorem.

### Periods: Grothendieck–Kontsevich–Zagier
- **P1.** `GrothendieckPeriodConjecture` for the four knot periods becomes
  `AlgIndepCuts ![πCut, vol41Cut, catalanCut, vol52Cut]`; equivalent to the
  current class at the real points by `algIndepCuts_iff`.
- **P2.** `FigureEightVolumeIrrational`, `BorromeanVolumeIrrational`,
  `FiveTwoVolumeIrrational` become `IsIrrationalCut`; `QOUVolumesLinIndep`
  becomes `LinIndepCuts`. CDT (proved literature) is `LinIndepCuts ![1, π², L(2,χ₋₃)]`.
- **P3.** Volume conjecture: `CutsConverge (kashaevLevelCut K) (volCut K)`.
  4₁, Whitehead chain, Borromean: `CutsConvergeRate` theorems from the level
  cuts (#11408, #11452, #11492). General hyperbolic knot: rate-free `Prop`.
  *Status (cos-root-cut branch):* the 4₁ case is a **theorem** on cuts:
  `Bridges/Periods/VolumeConjectureFourOne.volumeConjectureFourOneCut`
  (eventually `exp(Na) < J_N < exp(Nb)` by rational probes when
  `2πa < Vol(4₁) < 2πb` on probe boxes), derived from the proved real limit
  `tendsto_log_kashaev_vol`. The inputs are `realise (cosCut N) = cos(2π/N)`, N ≥ 4
  (`Bridges/Exponential/CosRootOfUnity`, Chebyshev `U` sign change plus
  `sin(Nθ/2)` zeros), and `Realisation/CutOrderRealisation` (probe order and
  probe-box positivity at the real point).

### Exponential: Schanuel
- **E1.** `SchanuelConjecture` (real form): if `LinIndepCuts z` then some
  n-subtuple of `(z, expCut ∘ z)` is `AlgIndepCuts`. Complex Schanuel needs
  complex cuts (pairs of real cuts); drafted after the Exp bridge (tnz1).

### Gamma: Rohrlich–Lang
- **G1.** `RohrlichLangConjecture` (#11515) becomes: admissible `v` with
  `IsAlgebraicCut (gammaMonomialCut v)` lies in the saturation. Needs the
  Γ-at-rationals bridge (Gauss product, tnz1).
  *Status (rohrlich-lang-cuts branch):* the hypothesis side is done.
  `Core/MonomialAlgebraicCut` (`MonomialAlgebraicCut f c`: a Laurent monomial in
  cuts is algebraic, via the homogenised polynomial, no division) with
  `Realisation/MonomialAlgebraicRealisation.monomialAlgebraicCut_iff`;
  `Core/GammaMonomialCuts` (`gammaCut`, `piGammaCuts`, `GammaMonomialAlgebraicCut b a m`
  for positive rational arguments, squared to clear `π^{1/2}`) with
  `Bridges/Gamma/GammaMonomial.gammaMonomialAlgebraicCut_iff`
  (↔ `IsAlgebraic ℚ (√π^b ∏ Γ(aⱼ)^{mⱼ})`). The final assembly against
  `RohrlichLangConjecture` waits on #11515 (translation reduces admissible
  arguments to `(0,1]`).

### Liouville: no governing conjecture
- **L1.** Only `IsIrrationalCut` plus an approximation-speed shape (irrationality
  measure from probe widths). No conjecture to restate.

### RH (no cut needed)
- **R1.** Keep `MertensSqrtBound` as the primary RH statement (pure integer
  arithmetic, no archimedean step); Littlewood's equivalence stays cited
  (`LittlewoodMertens`); RH stays open.

No empirical value enters any of these.

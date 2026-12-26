# Does the muon argument give the slope of the proton law? (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*.
[Preregistration](../../computations/probes/proton_slope_gluing/PREREGISTRATION.md), [probe](../../computations/probes/proton_slope_gluing/probe.py), [output](../../computations/probes/proton_slope_gluing/probe.out.txt).
Nothing is wired, no pin moves, and the constant 12 is not touched.

The proton law is `m_p/m_e = 2 F_Bor · Vol(4₁)/ħ² − 12`, with `F_Bor = tr_M(V³)·[3]!/q³`, `V = σ₀σ₁⁻¹`, `p = q⁻¹`, `ħ = 1 − p`.

## Result

**Only the pole 1/ħ² carries over. The factor 2·F_Bor does not.**

The muon argument (PRs #19809, #19821) has two parts. Mass is additive on exact sequences of modules over the vacuum ring A, which gives 1/ħ². The undressed mass is a sum over tetrahedra, which gives a volume. For a word w this allows

  mass = m_e · v(w) · G(w)/ħ²,

with v(w) a bundle volume in units of Vol(4₁) and G(w) the graded count of copies of A. A derivation needs one choice of v and one of G that give 1 for the muon and 2·F_Bor for the proton. I tested five choices of v and three of G. No pair gives both.

## The table

Exact in the Laurent series ring ℤ((p)). The last two columns are values at q = 1, where the targets are 1 and 12.

| volume | count of copies | muon | proton | at q = 1 |
|---|---|---|---|---|
| bundle of the word, punctured torus | one | yes | no | 1, 3 |
| same | closure over the unknot, `[2]² tr_M` | yes | no | **1, 12** |
| same | `tr_M·[3]!/q³` | no | no | 1.5, 18 |
| bundle of the word, three strands | one | no | no | 2, 6 |
| same | closure, or `tr_M·[3]!/q³` | no | no | 2, 24 or 3, 36 |
| bundle of the letter V, punctured torus | one, or closure | yes | no | 1, 1 or 1, 4 |
| same | `tr_M·[3]!/q³` | no | no | 1.5, 6 |
| bundle of the letter V, three strands | `tr_M·[3]!/q³` | no | **yes** | 3, 12 |
| same | one, or closure | no | no | 2, 2 or 2, 8 |
| bundle of the connector `X e⁻¹` | one, or closure | yes | no | 1, 0 |
| same | `tr_M·[3]!/q³` | no | no | 1.5, 0 |

## Four obstructions

1. **The volume counts letters.** The bundle of `V³` is the 3-fold cyclic cover of the bundle of V, so a sum over tetrahedra gives 3 Vol(4₁), or 6 on three strands. The law uses the volume of one letter.
2. **The connector reading gives zero.** The muon's volume comes from its connector `μe⁻¹`. The proton's connector `V³e⁻¹` has trace 0 in SL(2,ℤ), so it has finite order and volume 0. The same holds for `Vⁿe⁻¹`, computed for n = 1 to 6.
3. **The 2 needs a different bundle.** It is the volume of the three-strand bundle of V in units of the punctured-torus one. Read that way for both words, the muon would weigh 2 Vol(4₁)/ħ².
4. **F_Bor does not count states.** In ℤ((p)) its coefficients are whole but have both signs: `−p⁻⁴ + 3p⁻² − 3 + 8p² − 8p⁴ + …`, ending in ±16. After dressing, `F_Bor/(1 − p)²` is still negative in degrees −4 and −3 (first 60 coefficients computed). So the slope is not the mass of a module of states. It can only be an alternating count, as for a complex.

## What the proton law must assume

With the additive mass extended to complexes, the slope follows from three assumptions:

- the undressed state is one copy of the three-strand bundle of the letter V, and not of `V³`;
- the number of dressed copies is the alternating count `F_Bor`;
- the muon uses the punctured-torus bundle instead.

The normaliser `[3]!/q³` is not one of the obstructions. It is the honest count `1 + 2p² + 2p⁴ + p⁶` of permutations by length. The signs come from the trace. The Jones polynomial is the alternating count of Khovanov homology, so a complex for the numerator of the trace exists. I have not built one for `F_Bor`, which also needs the division by `[2]`.

## A pattern at q = 1, not adopted

One pair gives the muon for every q and the proton at q = 1: the bundle of the word with its closure over the unknot, that is `Vol(bundle of w) · J(w)/J(unknot)`. There `12 = 3 · 4` in place of `2 · 6`. For q ≠ 1 it gives `3[2]² tr_M(V³)` and not `2F_Bor`, which is 35 % more at q₀.
I knew this before running the probe and it was found by looking. It is a different law and the masses rule it out with the constant 12.

## Scope

- The five volumes and three counts are the ones the two premises suggest. Others are not excluded.
- The torus-bundle covers and volumes are standard, and SnapPy gives 6.08965 = 3 × 2.02988 for `(RL)³`. The three-strand volume 2 Vol(4₁) for V is on main (m203, cited there).
- The muon thread's note on `qou-ku91` (PR #19831) had already said that two copies of the dressed connector and `F_Bor` would have to be explained. This audit shows that the same two premises cannot explain them for the choices listed.

## Literature

Cooper and Krushkal, *Categorification of the Jones–Wenzl projectors*, [arXiv:1005.5117](https://arxiv.org/abs/1005.5117): complexes of this kind. Found by search, not read. Khovanov homology as a categorification of the Jones polynomial: Khovanov 2000, from memory.
Corpus: `2026-12-15-proton-law-plan-of-attack`, `2026-12-07-proton-identity-second-functional`, `2026-12-15-proton-normaliser-colour-singlet`, Lean `ProtonBlochRelation.lean`.

## Status of `qou-ku91`

Stays open. The missing piece is now sharper: a reason for an alternating count of dressed copies of one letter's bundle.

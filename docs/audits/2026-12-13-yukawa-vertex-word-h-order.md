# Yukawa vertex word: h-order of ψ²H³ and ψ²XH

Date 2026-12-13. Bean `qou-wlkl` (Yukawa step). Owner card "All three, in that order".
Scope (a): exact arithmetic, a Reading, never Derived. Preregistration:
[`PREREGISTRATION.md`](../../computations/probes/dim6_yukawa/PREREGISTRATION.md), committed before the probe ran.

## Answer first

The Yukawa word is taken from the weak-carrier result (PR #14160, `HiggsChiralConnection`), not
re-derived. With it, the last two dimension-6 gaps close: **ψ²H³ has connected order h²** (tree) and
**ψ²XH has h³** (loop). That gives six placements, with no failures.

The structural point is sharper than the numbers. Under both #14160 readings, the Yukawa word's
departure from classical is a **central scalar**. P1 gives `σ − σ⁻¹ = h·1`; P2, the cup–cap `q − σ`,
gives `q − 1`. So a Yukawa factor contributes exactly one power of h, multiplies the rest of the
connected part by that scalar, and can never be a zero divisor. The two readings agree on the order (1)
and differ only in the scalar (`h` against `q − 1 = h/2 + O(h²)`). So **the unpicked vacuum scalar
of #14160 does not affect any h-order here.**

**Caveat.** Under P1 the Yukawa "word" is literally `h` times the identity. It has no braid content
of its own, and inserting it only multiplies by h. That says the Reading has no flavour or chirality
structure at this level. It says nothing about Yukawa couplings.

## Results

| class | AEW | product (Reading) | connected order | without Yukawa |
|---|---|---|---|---|
| ψ²H³ | tree | Y₁·H, H = σ⁸, on the same, shared and disjoint strands | 2 | 1 |
| ψ²XH | loop | Y₁·V·H, on the same, shared and disjoint strands | 3 | 2 |

* Claim 1 passes. `Y₁ = h·1` exactly, and `D₊(Y₁) = D₋(Y₁) = h·1`.
* Claim 3 passes. In every product the connected part equals `h ×` (the connected part without Y₁), exactly.
* The earlier claim 1 (equality iff the leading-symbol product is nonzero) passes on all six.
* As before, the product shapes are chosen to match the AEW tree/loop count. The agreement is
  built in, not predicted.

Data: [`yukawa_results.json`](../../computations/probes/dim6_yukawa/yukawa_results.json),
script [`yukawa_probe.py`](../../computations/probes/dim6_yukawa/yukawa_probe.py).

## Lean

[`QOU/StandardModel/YukawaDeparture.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/YukawaDeparture.lean)
is sorry-free, depends only on the axiom propext, and was checked with lean-direct with exit 0.

* `y1_departure`, `y1_connected`: `σ − σ⁻¹ = h` and `(σ − σ⁻¹)·C = h·C`.
* `y2_departure`, `y2_connected`: `(q − σ) − (1 − σ) = q − 1` and the same for products.
* `yukawa_not_zero_divisor`: for a left-regular scalar `s`, `s·C = 0 ↔ C = 0`.

## All eight Warsaw classes now

| class | AEW | connected h-order (Reading) |
|---|---|---|
| ψ⁴, H⁶, ψ²H³ | tree | 2 |
| X³, X²H², ψ²XH | loop | 3 |
| ψ²H²D | tree | 3 (D = Jucys–Murphy, counted as a factor) |
| H⁴D² | tree | 4 (same) |

The only rows that break the tree→h², loop→h³ pattern are the derivative classes, and only because
D is counted as a factor. That choice is open
([`2026-12-13-jucys-murphy-derivative-word.md`](2026-12-13-jucys-murphy-derivative-word.md) §Open).

## Literature

* Chamseddine–Connes, *The spectral action principle*, CMP 186 (1997), §3: the Higgs as the
  off-diagonal L/R part of the Dirac operator (used by #14160 for P1).
* Arzt–Einhorn–Wudka, Nucl. Phys. B 433 (1995): ψ²H³ is tree-generated and ψ²XH is loop-generated.
* Grzadkowski et al., JHEP 10 (2010) 085: the Warsaw basis.

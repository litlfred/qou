# Results: Bigelow's B₅ Burau-kernel word in the irreducible H₅(q) modules

Preregistration: [`PREREG.md`](PREREG.md) (committed first). Script: [`probe.py`](probe.py),
output: [`probe.out`](probe.out). Exact arithmetic in ℚ(q) (sympy `DomainMatrix` over `QQ(q)`);
runtime about one minute. No measured value enters.

## Checks

- All seven modules satisfy (T_i − q)(T_i + 1) = 0 and the braid relations exactly.
  Dimensions 1, 4, 5, 6, 5, 4, 1; the trace of σ₁ at q = 1 is the S₅ character on a
  transposition (1, 2, 1, 0, −1, −2, −1).
- **C1 / C1′ pass:** ρ_(4,1)(β) = I and ρ_(2,1,1,1)(β) = I. So the transcription of the word is
  right. (The freely reduced word has length 118; Bigelow states 120. The control is the check
  that matters, and it passes.)
- **C2 passes:** the one-dimensional modules give 1.

## Q1

| module | dim | ρ(β) |
|---|---|---|
| (5) | 1 | 1 |
| (4,1) (reduced Burau) | 4 | I |
| (3,2) | 5 | **≠ I** |
| (3,1,1) | 6 | I |
| (2,2,1) | 5 | **≠ I** |
| (2,1,1,1) | 4 | I |
| (1⁵) | 1 | 1 |

**Answer:** β is not in ker(B₅ → H₅(q)). Bigelow's element does not refute
`conj:gauge-hecke-realization` for n = 5. In particular the two-row (Temperley–Lieb/Jones)
module (3,2) does not kill it. Certificate: the (0,0) entry of ρ_(3,2)(β) − I is
−(q−1)⁵(q+1)(q²+1)²(q²−q+1)(q⁴−q³+q²−q+1)² P₄₀(q) / q²⁴ with P₄₀ of degree 40 (full
polynomial in `probe.out`); at q = 2 it equals −6670681699985325/16777216 ≠ 0.

**Not preregistered, stated after the fact:** ρ_(3,1,1)(β) = I. The expected reason:
for S_n the hook module (n−2,1,1) is Λ²(n−1,1), and the q-analogue (hook modules of H_n(q)
as exterior powers of the reduced Burau module) would make every hook module kill whatever
Burau kills. This reason is not checked here beyond the computation agreeing with it; a
citation is needed before it is used anywhere. (2,1,1,1) is likewise Λ³ of (4,1). The review that proposed this probe expected
(3,1,1) to be a place where β might survive; it cannot.

## Q2

Both commutators [(σ₁σ₂)³, β] and [(σ₁σ₂σ₃)⁴, β] act as I on (4,1), (3,1,1), (2,1,1,1)
and the 1-dimensional modules (forced by normality) and as ≠ I on (3,2) and (2,2,1).
They gain nothing over β.

## Reading and limits

This is a statement about one element. It says nothing about whether
B₅ → H₅(q) is faithful. It does sharpen the lead in row 3: the open question is
equivalent to faithfulness of the (3,2) ⊕ (2,2,1) part on ker(Burau), since the hook part
factors through Burau. A next probe would take other known Burau-kernel elements for
n = 5 (if any are in print) through (3,2).

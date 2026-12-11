# Results: Bigelow's Burau-kernel braids in the generic Hecke algebra

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit 8a73c5c, pushed before the probe ran).
Producer: [`bigelow_hecke_probe.py`](bigelow_hecke_probe.py) (exact: ℤ[q^{±1}] and sympy `QQ(q)`; no floats).
Outputs: [`beta5.result.json`](beta5.result.json), [`beta6.result.json`](beta6.result.json).
Re-run: `nice -n 15 python3 bigelow_hecke_probe.py beta5 beta6` (about 30 s single-threaded).

## Checks that held

- Transcription: the unreduced Burau matrix of β₅ (122 letters, 118 after free reduction,
  exponent sum 0) and of β₆ (44 letters) is exactly the identity over ℤ[t^{±1}].
- Every seminormal model used satisfies the quadratic, braid and far-commutation relations
  exactly over ℚ(q); dimensions are the standard-tableau counts (Σ dim² = 120, 720).

## Outcome

**β₅ is not trivial in H₅(q).** In the T_w basis ρ(β₅) has all 120 coefficients non-zero;
the coefficient of T_e is a palindromic Laurent polynomial of span q^{−35}…q^{35}, not 1.

Per irreducible of H₅(q):

| λ | dim | ρ_λ(β₅) = I ? |
|---|---|---|
| (5), (1⁵) | 1 | yes |
| (4,1) Burau, (2,1,1,1) | 4 | yes |
| (3,1,1) | 6 | **yes** |
| (3,2) | 5 | **no** (all 25 entries of ρ − I non-zero) |
| (2,2,1) | 5 | **no** (all 25 entries non-zero) |

Example certificate: (ρ_{(3,2)}(β₅) − I)₀₀ at q = 2 equals −6670681699985325/2²⁴ ≠ 0.

**β₆ is not trivial in H₆(q).** Trivial in every hook (6), (5,1), (4,1,1), (3,1,1,1),
(2,1⁴), (1⁶); non-trivial in every non-hook (4,2), (3,3), (3,2,1), (2,2,2), (2,2,1,1).

So neither of Bigelow's elements refutes faithfulness of B_n → H_n(q) for n = 5, 6.
This is a negative result for refutation: it does **not** prove faithfulness, and
`conj:gauge-hecke-realization` keeps its status (open for n ≥ 5).

## Deviation from the preregistered expectation

The preregistration listed (3,1,1) among the modules where β₅ might act non-trivially. It acts
trivially there. The pattern in both runs, trivial on every hook and non-trivial on every
non-hook, has a structural explanation (not formalised here): the hook module S^{(n−k,1^k)}
is the k-th exterior power of the reduced Burau module (each σ_i acts on Λ^k Burau with
eigenvalues 1 and −t only, so Λ^k Burau factors through H_n(q), and it matches the hook).
Hence **every** Burau-kernel braid acts trivially on all hooks, and for n = 5

  ker(B₅ → H₅(q)) = ker Burau ∩ ker ρ_{(3,2)} ∩ ker ρ_{(2,2,1)}.

Since T_i ↦ −qT_i^{−1} exchanges S^λ and S^{λ'}, ker ρ_{(2,2,1)} is the mirror image of
ker ρ_{(3,2)}, and (3,2) is the non-trivial summand of the B₅ Jones (Temperley–Lieb)
representation. So for n = 5 the question reduces to: does a Burau-kernel braid exist whose
image and its mirror image both act trivially in the Jones summand (3,2)? Whether the Jones
representation of B₅ is faithful is itself open (Bigelow, arXiv:math/0012086).

## Literature consulted

- Bigelow 1999, *Geom. Topol.* 3, 397–404 (arXiv:math/9904100): the words of β₅ (§3) and β₆ (Fig. 4).
- Bigelow, "Does the Jones polynomial detect the unknot?" (arXiv:math/0012086): ties Jones/Hecke
  faithfulness to unknot detection; for B₄ uses commutators [(σ₁σ₂)³, β] of Burau-kernel β.
- arXiv:math/0505064 (braid groups and Iwahori–Hecke algebras): faithfulness of B_n → H_n over
  ℚ(q₁,q₂) is open; by Long it holds iff some irreducible summand is faithful; n = 4 is
  equivalent to Burau faithfulness.
- Bharathram–Birman–Brendle (arXiv:2607.05283), already cited for n = 4.
No paper found evaluates Bigelow's β₅ or β₆ in the non-Burau Hecke summands.

## Not done

- No Lean: the brief allowed Lean only for an exact matrix identity, and no identity holds
  except the Burau one, which is Bigelow's published theorem.
- Natural next probe (not preregistered): Bigelow-style commutators [γ, β₅] with γ chosen to
  centralise the image of the (3,2) module, mirroring his B₄ argument with (σ₁σ₂)³.

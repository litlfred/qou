# Connected channel with a Pauli column cap: the runaway is the Pauli-forbidden symmetric block

**Date:** 2026-12-05 · **Bean:** `qou-3q7t` · **Follows:** #11772 (`docs/audits/2026-12-05-a3-connected-channel.md`) ·
**Probe:** `computations/probes/a3_connected_channel/a3_pauli_column_cap.py` (mpmath 50 dps, proton pin) ·
**Tier:** zero-fit diagnostic under a preregistered rule. Nothing wired. No Lean.

## 0. Result

#11772 found that the connected channel of the convention-D trace on the torus word `c^(A+1)`, with scale
`E⁺(A)`, is close at A ≤ 4 and overbinds 4.6× and 20× at A = 5, 6. This note tests one preregistered repair:
keep only the Young blocks that the Pauli principle allows for nucleons with four spin-isospin states.

**Verdict: scope-(a) negative.** With the cap, A = 5 and A = 6 come out *unbound* (−51.8 and −4.5 MeV against
about +27 and +30 MeV). The preregistered pass band (±20 %) is missed by far.

**What it shows, and this is the useful part.** Split block by block, the connected trace has the same sign
pattern at every A = 2..6: the one-row (fully symmetric) block is positive and every other block is negative.

| A | `(A)` | other blocks (sum) | `C_A` total | blocks with `λ₁ ≤ 4` |
|---|---|---|---|---|
| 2 | +1.4232 | −0.3795 | 1.0437 | 1.0437 |
| 3 | +2.3912 | −0.7765 | 1.6148 | 1.6148 |
| 4 | +4.9958 | −1.5977 | 3.3981 | 3.3981 |
| 5 | +12.981 | −3.8099 | 9.1708 | **−3.8099** |
| 6 | +41.381 | −10.727 | 30.654 | **−0.2155** |

(Values are `y_λ χ^λ(P_conn W_A)/z_D^(A−1)`; blocks with three or more rows have `y_λ = 0` in convention D.)

So all the binding of this word sits in the symmetric block, and that block is exactly the one the Pauli
principle forbids once A ≥ 5 (five nucleons cannot all share one spatial state with only four internal states).
The runaway found in #11772 is not a scale problem: it is binding in a Pauli-forbidden channel. The blocks
Pauli allows are all repulsive under this word.

## 1. Preregistration

Written 2026-12-05T10:23:58Z, before any A ≥ 5 number under this rule; copied to
`computations/probes/a3_connected_channel/pauli_column_cap_preregistration.md`. Rule: read the Hecke block
`λ` as the spatial symmetry (σ eigenvalue `q` = same row = symmetric); four internal states force the
conjugate shape to have at most four rows, so keep `λ₁ ≤ 4`. Word, connected projection, `z_D` and `E⁺(A)`
unchanged. Fixed in advance: A ≤ 4 unchanged by construction; A ≥ 9 has no allowed two-row block, so B = 0
there, so the rule could never be a law for all A under convention D. Pass if A = 5, 6 land within ±20 %.

## 2. Literature

* Wigner, Phys. Rev. 51 (1937) 106: spin-isospin SU(4) supermultiplets; the s shell holds four nucleons.
* Hecke-algebra Schur–Weyl duality (Jimbo 1986; Dipper–James): the Young block `λ` of `H_n(q)` pairs with the
  `U_q(gl_m)` module of shape `λ`, nonzero only for `ℓ(λ) ≤ m`. Here `m = 4` is applied to the conjugate shape.
* Seminormal form: Hoefsmit (1974), Ram (1997). Ocneanu trace: Jones, Ann. Math. 126 (1987).

## 3. Checks

* Seminormal matrices satisfy the quadratic, braid and far-commutation relations to 8e-51.
* `Σ_λ y_λ χ^λ(P_conn W_A)` reproduces the #11772 connected trace at A = 2..6 to 2e-50.
* A = 2, 3, 4 reproduce #11772 (²H −0.036 %, ³H −12.4 %, ³He −3.8 %, ⁴He −0.36 %).
* `y_λ` is solved from the trace on Coxeter elements of each cycle type (square, invertible system).

## 4. What this changes for `qou-3q7t`

* The revival named in #11772 §6.3 ("a word whose connected trace saturates") now has a sharper form: the
  word must bind in Pauli-*allowed* blocks. Under `c^(A+1)` they are all negative at every A tested.
* A ≤ 4 agreement in #11772 is binding in the symmetric block, which is Pauli-allowed only up to A = 4. That
  is consistent with the s-shell picture (⁴He closes the s shell), but it is an observation, not a derivation.
* Open next step: a rule, fixed before comparing, that gives positive weight to Pauli-allowed blocks with
  `λ₁ ≤ 4`; or a proof that no positive braid word does under convention D's two-row support (where A ≥ 9
  has no allowed block at all, so heavier binding cannot come from this channel).

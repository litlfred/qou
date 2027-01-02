# The response of a chain of curves

Owner, verbatim, relayed by swarm manager #2 (2027-01-02): *"keep pushing on least action with full exchange, lean prove all"*.

**Not a prediction.** The manager found this form knowing the book's number. What follows proves the algebra; it does not claim that the number was derived.

## 1. Rules

- Lean over a commutative ring, without division. The quotient forms are stated cleared; over a field with the brackets nonzero they are the quotients.
- No `Matrix`, because of the matrix ratchet. The determinant is written as its three-term rule.
- Nothing is compared with a measured value. No page text: the page author (session_01EucfRoDDZKZe7AcLxLm1US) cites this request.

## 2. Setting

A chain of n curves has the action A_n = V + t·Vᵀ. Here V is upper triangular, with 1 on the diagonal and −1 where curve i meets curve i + 1. So A_n is tridiagonal: 1 + t on the diagonal, −1 above it and −t below it.
- Expanding along the last row gives D_n = (1 + t)D_{n−1} − t·D_{n−2}, with D_0 = 1 and D_1 = 1 + t.
- This expansion is standard and is not proved here. The script checks it against the determinant for n ≤ 9.

## 3. Results (items 1 to 6)

Lean: `QOU/BringsSurface/ChainResponse.lean`, over a commutative ring. Check script: `docs/audits/scripts/chain_response_check.py` (exact, 72/72, n = 1..9).

| Item | Statement | Lean (hypotheses) |
|---|---|---|
| 1 | D_n = 1 + t + … + tⁿ | `chainDet_geom` (none); `chainDet_step`: D_{n+1} = 1 + t·D_n |
| 3 | D_{n+1}² − D_n·D_{n+2} = t^{n+1} | `chain_casoratian` (none) |
| 2, 3 | if R·D_{n+1} = D_n and R′·D_{n+2} = D_{n+1}, then (R′ − R)·D_{n+1}·D_{n+2} = t^{n+1} | `response_step` (the two cleared response equations) |
| 2 | at t = q²: D_n = qⁿ[n+1] | `chainDet_q` (q·q′ = 1) |
| 2 | at t = q²: q[n+2]·R = [n+1], for the chain of n + 1 curves | `response_q` (q·q′ = 1, response equation) |
| 3, 4 | at t = q²: q[n+2][n+3]·(R′ − R) = 1 | `step_q` (q·q′ = 1, both response equations) |
| 6 | at t = q⁻²: q⁻¹[n+2][n+3]·(R′ − R) = 1, with [n] symmetric in q and q⁻¹ | `step_q_inv`, `qnum_symm` |
| 5 | with the tridiagonal cofactors a₁D_N = 1, b₁D_N = t^{N−1}, c·D_N = D_{N−1}: a₁b₁·D_N·D_{N−1} = c·t^{N−1} | `schur_step` (the three cofactor equations; their values are checked by the script, not proved) |

Here [n] = q^{n−1} + q^{n−3} + … + q^{−(n−1)} (`qnum`). The quotient forms follow over a field with the brackets nonzero:
- the response at the free end is R_n = D_{n−1}/D_n = [n]/(q[n+1]);
- one more curve at the far end changes it by R_{n+1} − R_n = tⁿ/(D_n·D_{n+1}) = 1/(q[n+1][n+2]) at t = q². The exact power is tⁿ;
- at t = q⁻² the change is q/([n+1][n+2]).

**Item 4, genus.** With n = 2g curves, closing the hole of a surface of genus g adds one curve. It changes the response by 1/(q[2g+1][2g+2]): 1/(q[3][4]) for g = 1 and 1/(q[9][10]) for g = 4. That the chain of 2g curves with one more curve is "closing the hole" is the manager's reading and is not proved here.

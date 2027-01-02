# `conj:fl-leaves-in-cells` at n = 4: the rank of κ on the Bruhat cells of Sp(4)

Thread "Drain the open-conjectures milestones", 2027-01-02. Bean qou-3saf.

## The question

Proposition 5.6 of Fothleitner (2003), first claim: every tetraplectic leaf of
Sp(n) lies in one cell Z_w. The paper's proof rests on Lemma 5.5, which is false
(erratum E5.2). This edition proved the claim for n ≤ 3 by a rank count: on every
lower cell of Sp(3) the rank of κ is 15 or 18 away from ΣP_wΣ, and that is not a
multiple of 4, so no leaf passes there. At the points ΣP_wΣ no leaf passes for
any n. For n ≥ 4 the claim was open at the other points of the lower cells.

## Literature

The quatrisson and tetraplectic setting comes only from the source thesis. The
Poisson analogue, where symplectic leaves lie in Bruhat cells, is Lu (1999) and
Soibelman (1991). Its proof uses the U(2)-invariance of the symplectic form on
C², which fails for the quaternionic volume on H² (erratum E5.2). We found no
later work on the quaternionic case.

## Computation (exact)

Script: `computations/fl_kappa_rank_bruhat_cells.py`.

- **The point.** For each w ∈ S_4 the script takes a reduced word and the
  rational point σ₀R^{a₁}σ₁⋯R^{a_m}σ_m of the cell of w. Here the σ_i are
  diagonal rational unit quaternions, and the R^a are real rotations with
  Pythagorean cosine and sine.
- **The rank.** It computes the rank of κ(g)^♯ = (Ad_gΛ − Λ)^♯ modulo a prime
  near 2³¹. Reduction mod p cannot raise the rank. So the rank mod p equal to
  36 = dim Sp(4) proves that the rank over ℚ is 36.
- **Checks.** The script gives 7 for Sp(2), as in erratum E5.5. It gives 15 and
  18 on the cells of lengths 1 and 2 of Sp(3), as in the proof of Proposition
  5.6. Three different choices of point in each of the cells 01201, 010 and 0120
  give the same ranks.

| length of w | dim Z_w | rank of κ at the point |
|---|---|---|
| 0 | 12 | 0 |
| 1 | 16 | 23 (all three cells) |
| 2 | 20 | 30 (all five) |
| 3 | 24 | 33 for 012, 120, 201, 210; **32** for 010 and 121 |
| 4 | 28 | 35 (all five) |
| 5 | 32 | **36** (all three) |
| 6 | 36 | 36 |

## What this shows

1. **Full rank on the cells of length 5.** The rank of κ is 36 at a point x of
   each cell of length 5. Full rank is an open condition, so κ^♯ is onto on a
   neighbourhood N of x in Sp(4). That neighbourhood meets the open cell, which
   is dense. Each cell is connected and real-analytic, so the rank is 36 off a
   nowhere-dense analytic subset of it.
2. **Consequence.** Every connected open subset of the full-rank locus satisfies
   conditions 1 and 2 of Definition 3.7 in the rank reading, which is the one
   used for n = 3. So a tetraplectic leaf through x is open in Sp(4), and it
   meets the open cell as well as the cell of length 5. **For n = 4 the
   conjecture holds at these points exactly when no tetraplectic leaf passes
   through them.** Only condition 4 of Definition 3.7 can rule that out: the
   4-form ψ with i_ψ ξ⁹ = ξ⁸ must be a tetraplectic structure. The rank count
   says nothing about condition 4.
3. **The n = 3 method stops here.** On the cells of length 1, 2 and 4, and on
   the cells 012, 120, 201 and 210, the rank at the point is 23, 30, 35 or 33.
   None of these is a multiple of 4. If the rank is constant on those cells off
   ΣP_wΣ, the n = 3 argument settles them; showing that needs an exact
   computation over the whole cell, like the Sturm step for n = 3. On the cells
   010 and 121 the rank is 32 = 4·8, which is larger than the cell's dimension
   24. On the cells of length 5 it is 36. On these five cells the rank count
   allows a leaf, and a leaf there would leave the cell.

## Status

- The conjecture stays open for n = 4.
- It is reduced to one question about condition 4 of Definition 3.7 near the
  cells of length 5, and at the generic points of the cells 010 and 121.
- The finding is exact but not in Lean. No page has changed yet; a status line
  for `rem:fl-leaves-in-cells-known` waits on the owner's card.

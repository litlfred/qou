# Navier–Stokes methods on the QOU tower (Dec 4 2026)

Carl asked whether Navier–Stokes methods apply to the tower convergence questions
(the `lim¹` obstruction, Habiro depth, the horn split, the Kashaev `O(1/N²)` bounds) and to
the transcendence questions (Vol(4₁), the `f₂` motivic layer). No empirical input is used
anywhere; RH is treated as open.

## Ranked list

| Rank | NS method | Tower analogue | Status |
|---|---|---|---|
| 1 | Energy method on Galerkin truncations (a non-increasing quantity bounded below forces the approximations to settle) | The image of level `n+k` in level `n` only shrinks in `k`; with finite-dimensional levels the dimension is the energy, so the images stop shrinking (Mittag-Leffler) and `lim¹ = 0` | **Proved in Lean** (this PR) |
| 2 | Blow-up alternative / BKM (a single quantity decides regularity vs blow-up) | On an integral tower the images can shrink forever; the obstruction is then a `p`-adic number that is not an integer. Gray's dichotomy (for countable towers `lim¹` is 0 or uncountable, and 0 iff Mittag-Leffler) is the literature form | **2-adic example proved in Lean**; Gray's theorem cited, not formalised |
| 3 | Leray projection (project onto the divergence-free part; pressure is the Lagrange multiplier) | Reynolds averaging `|G|⁻¹ Σ γ` onto the invariants; it kills `H¹` at a finite level over `ℚ` and fails exactly at primes dividing `|G|` | Already on PR #11394 (`quantumModular_finite`); reframing only |
| 4 | Foias–Temam Gevrey regularity and spectral (exponential) Galerkin convergence | Garoufalidis–Zagier series are Gevrey-1; optimal truncation plus Borel resummation would turn the Kashaev `O(1/N²)` remainder into an exponentially small one | Research; matches the "optimal-truncation remainder" step of the 4₁ folding thread |
| 5 | Littlewood–Paley shells and Bernstein inequalities | Habiro depth filtration `I_n = ((q;q)_n)` as dyadic shells | Weak; no concrete inequality found |
| 6 | Energy balance "dissipation beats production" | Apéry's criterion: linear forms `|L_n| ≤ e^{−an}` with denominators `≤ e^{bn}`, `a > b`, gives irrationality | Framing only. NS methods produce no new linear forms, so they give nothing new for Vol(4₁) or for injectivity of the `f₂` period map |

Honest verdict on transcendence: no. The transcendence questions are arithmetic (they need
new linear forms or a period conjecture), and the NS toolbox is estimates. The only bridge is
rank 6, which is a reading of Apéry's criterion, not a new input.

## What was proved

`MathlibExt/TowerMittagLeffler.lean` (Mathlib only):

* `img k n`: the image of level `n + k` in level `n`, defined by recursion on `k` (no index
  casts). `img_antitone`: it only shrinks.
* `shift_surjective_of_mittagLeffler`: if the images stabilise at every level, the shift map
  `a ↦ (a n − q (a (n+1)))` is onto, i.e. `lim¹ = 0`. Proof by partial sums
  (`psum_sub_mem_img`) into the stable images, then one-level-at-a-time lifting.
* `mittagLeffler_of_isArtinian`, `shift_surjective_of_finiteDimensional`,
  `shift_surjective_of_finite`: Artinian levels, finite-dimensional levels over a field, and
  finite abelian levels are all Mittag-Leffler.
* `mittagLeffler_of_sandwich`, `img_eq_top_of_surjective`, `map_img_le`: images that all
  contain a fixed submodule with Artinian quotient stabilise; tower maps send images into images.
* `isShift_pTower_iff`: on `ℤ ←×p ℤ ←×p ⋯`, `c` is a shift iff some integer `z` is congruent to
  every partial sum `Σ_{j<m} p^j c_j` mod `p^m`, i.e. iff the `p`-adic sum `Σ p^j c_j` is an
  integer. So `lim¹ = ℤ_p/ℤ` exactly, with the class of `c` given by `Σ p^j c_j`.
* `p_adic_not_shift`: on `ℤ ←×p ℤ ←×p ⋯` (`p ≥ 3`), the constant sequence 1 is not a shift.
* `two_adic_not_shift`: on `ℤ ←×2 ℤ ←×2 ⋯`, `(1,0,1,0,…)` is not a shift, because a solution
  would make the 2-adic number `Σ 4ᵏ = −1/3` an integer. So integral towers can carry `lim¹`.

`MathlibExt/QuantumModularTowerEnergy.lean` (stacked on #11394):

* `isLimCoboundary_of_finiteDimensional_invariants`: on a slash tower of `ℚ`-vector spaces
  whose invariants are finite-dimensional at every level, level-wise coboundaries glue.
* `isLimCoboundary_of_finite_group`: over `ℤ`, with one finite group, onto transition maps
  and finitely generated levels, level-wise coboundaries glue (norm sandwich).

All sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound` only.

## Consequence for the RH restatement

PR #11394 left one room for a nontrivial functional equation on the tower: `lim¹` of the
invariants (or `SL₂(ℤ)` on `ℙ¹(ℚ)` directly). This PR closes that room in two cases.

* **Over `ℚ`** (`isLimCoboundary_of_finiteDimensional_invariants`): finite-dimensional
  rational invariants at every level. The Habiro levels tensored with `ℚ`,
  `ℚ[q]/((q;q)_n)`, have dimension `n(n+1)/2`, so there is no room.
* **Over `ℤ`, one finite group** (`isLimCoboundary_of_finite_group`, follow-up from Carl's
  pick "integral Habiro stable images"): if a single finite group `G` acts, the transition
  maps are onto, and the levels are finitely generated, the norm `Σ_γ x|γ` of a lift of an
  invariant `x` is an invariant at any higher level that maps to `|G|·x`. So every image of
  the invariant tower contains the norms, the quotient by the norms is a finitely generated
  group killed by `|G|` (hence finite), and the images stop shrinking
  (`mittagLeffler_of_sandwich`). So `lim¹ = 0` even integrally. This covers the integral
  Habiro levels `ℤ[q]/((q;q)_n)` (free of rank `n(n+1)/2`, transition maps onto) under the bar
  involution `q ↦ q⁻¹`, or under `(ℤ/N)ˣ` at a fixed `N`.

What can still survive, by Milnor's sequence, is `lim H¹` of the levels, and with one finite
group each `H¹` is killed by `|G|`: torsion only. A non-torsion functional equation on the
tower therefore needs a group that acts through finite quotients that grow with the level
(the cyclotomic/Galois tower `(ℤ/N)ˣ` with `N` growing, `SL₂(ℤ/N)` with `N` growing, an
Iwasawa-type situation), or an infinite group acting directly (`SL₂(ℤ)` on `ℙ¹(ℚ)`). The
2-adic example `two_adic_not_shift` shows integral `lim¹` exists in general, so the
remaining room is real but must come from growing groups. Next concrete step: test the
cyclotomic tower with growing `N` for Mittag-Leffler failure.

## Growing groups: the cyclotomic tower

Levels: functions on (or the ring of) `μ_{p^n}`, with `(ℤ/p^n)ˣ` acting, so the acting group
grows with the level. The answer depends on the transition maps.

* **Restriction transitions** (restrict a function on `μ_{p^{n+1}}` to `μ_{p^n}`; this is the
  direction of the Habiro projections `ℤ[q]/((q;q)_{n+1}) → ℤ[q]/((q;q)_n)`). The Galois orbits
  on `μ_{p^n}` are the sets of primitive `p^j`-th roots, `j = 0..n`, so the invariants are
  `ℤ^{n+1}` and restriction drops the last coordinate. That is onto, so `lim¹ = 0`. No room.
* **Trace transitions** (`Tr : ℤ[ζ_{p^{n+1}}] → ℤ[ζ_{p^n}]`, the Iwasawa direction). The
  invariants are `ℤ` at every level and the trace of `1` is `p` (for `n ≥ 1`), so the invariant
  tower is `ℤ ←×p ℤ ←×p ⋯`, and `lim¹ = ℤ_p/ℤ ≠ 0`. Proved: `p_adic_not_shift` (`p ≥ 3`, the
  constant sequence 1 is not a shift; its `p`-adic solution is `1/(1−p)`) and
  `two_adic_not_shift` (`p = 2`, solution `−1/3`).

So the only `lim¹` room found for a non-torsion functional equation is the norm-compatible
(Iwasawa) direction, where the obstruction is a `p`-adic number. That is where `p`-adic
`L`-functions live in Iwasawa theory (Kubota–Leopoldt, via norm-compatible systems; cited,
not formalised). The QOU Habiro tower runs in the restriction direction, so it has no room. A
functional equation carrying `L`-values on the QOU side would need either trace-type
transitions or `SL₂(ℤ)` acting on `ℙ¹(ℚ)` directly. RH stays open: this locates where the
structure can sit, it proves nothing about zeros.

## The Bost–Connes tower carries the room

The Bost–Connes / Iwasawa-algebra tower `ℤ[ℤ/p^n]` with pushforward along `ℤ/p^{n+1} → ℤ/p^n`
is a trace-direction tower. In orbit-sum coordinates (`O_j` = sum of the elements of order
`p^j`) the pushforward on invariants is `O_0 ↦ O_0`, `O_1 ↦ (p−1)O_0`, `O_j ↦ p·O_{j−1}` for
`j ≥ 2`. Reading off the top orbit sum is a map of towers onto `ℤ ←×p ℤ` (`bcTop_comm`), and
maps of towers send shifts to shifts (`shift_map`). So the sequence with `1` on the top orbit
sum at every level is not a shift (`bc_not_shift`, `p ≥ 3`): the Bost–Connes invariant tower
has `lim¹ ≠ 0`, with the `ℤ_p/ℤ` room. The orbit-sum formulas are the hand computation above
(fibre sizes `φ(p^j)/φ(p^{j−1}) = p` for `j ≥ 2`); the group-ring model itself is not built in
Lean.

So of the towers in play, the room for a non-torsion functional equation sits in the
Bost–Connes direction (pushforward/trace), not the Habiro direction (projection). This links
the lim¹ question to the Bost–Connes intake (`/mnt/project-files/bost-connes-intake-2026-12-04/gap-map.md`).

## Matching the Kummer tower (PR #11487)

The RH thread's Kummer tower is the ideal tower `p^e ℤ_(p) ⊂ ℚ`, with `lim¹ = ℤ_p/ℤ_(p)`; the
tower here is `ℤ ←×p ℤ`, with `lim¹ = ℤ_p/ℤ`. They sit in one exact sequence

    0 → ℤ_(p)/ℤ → ℤ_p/ℤ → ℤ_p/ℤ_(p) → 0.

`isShift_smul_pTower_iff`: the class of `c` dies in `ℤ_p/ℤ_(p)` iff `d • c` is a shift for some
`d` prime to `p`, iff the `p`-adic sum `Σ p^j c_j` is a rational `z/d`. So:

* Every Kummer class is the image of a `ℤ ←×p ℤ` class (write the `p`-adic `ζ`-value in base
  `p`); through the top orbit sum it is also hit from the Bost–Connes tower.
* The explicit examples so far (`−1/3`, `1/(1−p)`, the Bost–Connes constant-1 class) are
  rational: they lie in the kernel `ℤ_(p)/ℤ` and die in the Kummer tower
  (`p_adic_const_rational`). They are denominator effects, not `ζ`.
* A Kummer class is nonzero exactly when the Kubota–Leopoldt value is irrational, which is the
  RH thread's statement. The two pictures agree; the Bost–Connes side adds the kernel
  `ℤ_(p)/ℤ`, which is torsion and carries no `ζ` information.

## SL₂(ℤ) on ℙ¹(ℚ)

The energy argument does not apply. It needs finite-dimensional levels and, to make the
levels trivial, a finite group. SL₂(ℤ) is infinite, and it does not have the congruence
subgroup property, so its cohomology is not a limit over the finite quotients SL₂(ℤ/N). The
room is at a single level, with no `lim¹` needed: for `V_{k−2}` (polynomials of degree
`k−2`, finite-dimensional over `ℚ`), PSL₂(ℤ) = ℤ/2 * ℤ/3 and Mayer–Vietoris give

    H¹(PSL₂(ℤ), V) = V / (V^S + V^U),   dim = dim V − dim V^S − dim V^U + dim V^G.

This is a dimension count, the energy bookkeeping done exactly. The probe
`computations/probes/sl2_eichler_shimura_count/` computes it with exact rational arithmetic
for even `k = 4..38` and finds `2·dim S_k + 1` every time, which is Eichler–Shimura
(`M_k ⊕ S_k`). The `+1` is the Eisenstein class, whose period polynomial is built from
Bernoulli numbers (Kohnen–Zagier, *Modular forms with rational periods*, 1984), so `ζ` at
negative integers enters here too, at a single level.

So the two places where room exists are: the Bost–Connes / Kummer trace direction (`lim¹`,
`p`-adic, nonzero exactly at irrational `p`-adic `ζ`-values), and SL₂(ℤ) on finite-dimensional
`V_{k−2}` (single-level `H¹`, Eichler–Shimura). Neither touches the critical line. RH open.

## Not done

* Gray's dichotomy in Lean.
* A Gevrey/Borel remainder for the 4₁ Kashaev sum (owned by the 4₁ folding thread).
* Any transcendence input.

# Operator GMO for the flavour orders with s between u and d (2026-12-19)

Thread "Finish eightfold SU(3) and GMO". Follows
[`2026-12-04-eightfold-flavour-s1-gap-map.md`](2026-12-04-eightfold-flavour-s1-gap-map.md) §5,
which said the orders with `s` between `u` and `d` "need the non-simple-root `U_q(sl₃)`
coproduct and were not run". Preregistration:
[`computations/eightfold_way/PREREGISTRATION_gmo_middle_orders.md`](../../computations/eightfold_way/PREREGISTRATION_gmo_middle_orders.md).
Probe: [`computations/eightfold_way/gmo_middle_orders_root_sl2_probe.py`](../../computations/eightfold_way/gmo_middle_orders_root_sl2_probe.py).

## Literature
The non-simple root vectors `E_θ = E₁E₂ − q^{±1}E₂E₁` and their `U_q(sl₂)` relations are
Lusztig's braid-group root vectors (Jantzen, *Lectures on Quantum Groups*, ch. 8). q-deformed
octet GMO from `U_q(su₄) ⊃ U_q(su₃)` (Gavrilik, hep-ph/0103325) fits `q` and is not used.

## Method
Exact over `ℚ(q)`. Jimbo braiding in index order, Murphy elements forward (`σ`) and
reversed (`σ⁻¹`), octet projector from the Hecke sums, isospin as the root `sl₂` of `U_q(sl₃)`
joining `u` and `d`, acting through the `U_q(sl₃)` coproduct; the normalisation is fixed by
`[E_θ, F_θ] = (K_θ − K_θ⁻¹)/(q − q⁻¹)` on `V^{⊗3}`, and the generators are checked to commute
with `σ₁`, `σ₂` and the octet projector. Isospin-symmetric weights `w_u = w_d = a`,
`w_s = a + δ`. Control: `u<d<s` reproduces `MurphyOctetQDeformedGmo.lean` exactly
(`GMO/(Ξ − N) = (q²−1)²(2q²+3)/((q⁴+q²+1)(q²+3))`, `+0.0185` at `q₀`).

| order | orientation | GMO/(Ξ − N) at q₀ | (Σ⁰ − Λ)/(Ξ − N) at q₀ |
|---|---|---|---|
| u<d<s | forward | +0.0185 | −0.098 |
| u<d<s | reversed | −0.0172 | +0.108 |
| s<u<d | forward | −0.0184 | −0.098 |
| s<u<d | reversed | +0.0174 | +0.109 |
| u<s<d | forward | −0.0098 | −0.0997 |
| u<s<d | reversed | +0.0115 | +0.1085 |
| d<s<u | forward | +0.0066 | −0.0981 |
| d<s<u | reversed | −0.0081 | +0.1107 |
| data (PDG, comparison only) | | −0.068 | +0.203 |

Closed forms, ratios to Ξ − N (all q > 1):
- u<s<d fwd: GMO = −q²(q²−1)²(q²+4) / ((q²+1)(q²+3)(q⁴+q²+1))
- u<s<d rev: GMO = q²(q²−1)²(2q⁴+4q²−1) / ((q²+1)(2q⁸+q⁶+3q⁴+4q²+2))
- d<s<u fwd: GMO = −(q²−1)²(q⁴−4q²−2) / ((q²+1)(2q⁸+4q⁶+3q⁴+q²+2))   (changes sign at q² = 2+√6)
- d<s<u rev: GMO = −(q²−1)²(4q²+1) / ((q²+1)(3q²+1)(q⁴+q²+1))
- Σ⁰ − Λ, middle orders: ∓(q²−1)(q⁴+1)(q⁴+4q²+1)/(2q²(q²+1)(q⁴+q²+1)) · δ (− forward, + reversed).

Findings (prereg outcome classes):
1. (A) for u<s<d, and also for the adjacent order s<u<d (see the table): the lock "GMO > 0 ⇔ Λ > Σ⁰" of signs_of_orientation FAILS in both
   orientations (it reverses: GMO > 0 ⇔ Σ⁰ > Λ). (B) for d<s<u: reversed, the lock holds for every q > 1; forward, it holds for
   1 < q² < 2+√6 (which contains q₀) and fails above, where the forward GMO turns negative.
2. In all eight cells the Λ–Σ⁰ order is fixed by the orientation alone, for every q > 1:
   forward ⇒ Λ above Σ⁰, reversed ⇒ Σ⁰ above Λ. The flavour order never moves it.
   So the bit χ is exactly the Λ–Σ⁰ bit; the GMO sign is χ combined with the order.
3. Magnitudes stay short of the data in every cell: |GMO|/(Ξ−N) ≤ 0.0185 against 0.068
   (≥ 3.7× short), (Σ⁰−Λ)/(Ξ−N) ≤ 0.111 against 0.203 (≥ 1.8× short).
No order or orientation is chosen here. Scope (a): this operator, first-level weights.

## Lean
[`QOU/EightfoldWay/MurphyOctetMiddleOrders.lean`](../../folio/quantum-observable-universe/lean/QOU/EightfoldWay/MurphyOctetMiddleOrders.lean)
(Stage T2: `[CommRing R]` tables, no `Matrix`, no `Field`; sorry-free, axioms `propext`,
`Classical.choice`, `Quot.sound`; checked with `lean -DautoImplicit=false -s 65536`).
It builds the braiding blocks, the octet projectors (Hecke identity and idempotence), the
root-`sl₂` isospin tables (checked to commute with the braiding) and the singlet/triplet
projectors for `u<s<d` and `d<s<u`, then derives the closed forms above as theorems
(`xi_minus_n*`, `gmo*`, `sigma0_minus_lambda*`). Over any strictly ordered commutative ring:
- `lambda_order_of_orientation`: for `1 < q`, `0 < δ`, forward puts Λ above Σ⁰ and reversed
  puts Σ⁰ above Λ, in both middle orders;
- `gmo_lock_fails_USD`: in `u<s<d` the lock "GMO > 0 ↔ Λ above Σ⁰" is false in both
  orientations;
- `gmo_lock_DSU_rev`: in `d<s<u`, reversed, GMO < 0 and Σ⁰ above Λ;
- `gmo_lock_fails_SUD`: the order `s<u<d` (isospin a simple root) is also proved: there
  forward gives GMO < 0 with Λ above Σ⁰ and reversed gives GMO > 0 with Σ⁰ above Λ, so the
  lock fails in both orientations. Closed forms: GMO = ∓q⁴δ(q²−1)²(q²+1)·{3q⁴+q²+1 | 3q²+2},
  Σ⁰ − Λ = −q⁴δ(q²−1)(q²+1)²(q⁴+q²+1) forward, +3q⁶δ(q²−1)(q²+1)² reversed.

## For the owner
The merged lemma `gmo_sign_iff_lambda_above_sigma0` (`MurphyOctetQDeformedGmo.lean`) is
stated for the order `u<d<s` and is correct there. For the orders `u<s<d` and `s<u<d` the same lock
runs the other way; only the orientation fixes the Λ–Σ⁰ order in every order. Whether to restate the lock in the paper as order-dependent, or to
prove the order-independent Λ–Σ⁰ statement in Lean, is a separate step for the owner;
this PR changes no content block and adds one new Lean file.

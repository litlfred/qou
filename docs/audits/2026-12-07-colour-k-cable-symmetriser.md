# Colour `k`: the `q`-symmetriser of a cable on a generic braided tower

Issue #12724. Closes gap 1 of `2026-12-07-mass-tower-cable-cut-and-exact-renewal.md` (PR #12649).
Pure algebra over a commutative ring; no measured value; no division.

## Preregistration (written before any Lean)

**Claim.** On any `MarkovTrace` with `BraidedTower` whose generators satisfy
`g_m² = h g_m + 1` with `q h + 1 = q²` (Hecke: `h = q − q⁻¹`), define for a cable based at `b`

* `asc b 0 = 1`, `asc b (j+1) = asc b j · g_{b+j}` (the minimal coset representative `s_b ⋯ s_{b+j−1}`),
* `Sym b 0 = 1`, `Sym b (k+1) = Sym (b+1) k · Σ_{j=0}^{k+1} q^j asc b j`.

Then for every `k` and every cable generator `b ≤ i ≤ b + k − 1`:
`Sym b k · g_i = q · Sym b k` and `Sym b k · g_i⁻¹ = (q − h) · Sym b k`.
Hence `Sym b k` absorbs the whole cable algebra, and `cable_cut` / `cable_chain` hold with
`P = Sym b k` for every colour `k`.

**Route.** No `T_w` basis and no Matsumoto theorem. Two braid-word moves on `asc` (far
commutation; `asc_j g_i = g_{i+1} asc_j` below the top letter by the braid relation), and the
quadratic relation at the top letter. The coefficients close because `q^p + h q^{p+1} = q^{p+2}`.

**What would refute it.** A cable generator `g_i` for which the two neighbouring coset terms do
not recombine; the Lean proof either closes for all `k` or names the failing case.

**Not claimed.** That `Sym b k` equals `Σ_w q^{ℓ(w)} T_w` term by term in a model with a `T_w`
basis (true in `H_n(q)` by the coset factorisation `W = W_J · D^J`, a remark here, not a theorem);
any value of `tr(Sym b k)`.

## Result

All of the preregistered claim holds, in `QOU/MassTheory/MTower/CableSymmetriser.lean`
(lean-direct clean, sorry-free; `#print axioms` gives only `propext`, `Classical.choice`,
`Quot.sound`).

| Lean | Statement |
|---|---|
| `asc_far` | `asc_j · g_i = g_i · asc_j` for `i > b + j` (far commutation). |
| `asc_shift` | `asc_j · g_i = g_{i+1} · asc_j` for `b ≤ i` and `i + 1 < b + j` (braid relation). |
| `sym_mem` | `Sym b k` lies in the cable window `b … b + k − 1`. |
| **`sym_mul_g`** | `Sym b k · g_i = q · Sym b k` for every cable generator. |
| `sym_mul_ginv` | `Sym b k · g_i⁻¹ = (q − h) · Sym b k` (Hecke: `q⁻¹`). |
| `sym_absorbs` | `Sym b (k+1)` absorbs the whole cable algebra. |
| `sym_mul_self` | `Sym² = μ · Sym` for some `μ` (no inversion of `μ`). |
| `sym_one` | `Sym b 1 = 1 + q g_b` (= `q (g_b + q⁻¹)`, the colour-2 element of `two_symmetriser_absorbs`). |
| **`colour_cable_cut`** | `tr(a P c) · tr(P) = tr(a P) · tr(P c)` with `P = Sym b (k+1)`, every `k`. |
| **`colour_cable_chain`** | The chain glued along cables of any colours factorises, one `tr(P_i)` per interface. |

**Why no coset basis is needed.** The coset factorisation `W = W_J · D^J` is used as a
*definition* (a recursion), not as a basis theorem. Absorption of `g_{b+p}` is then a term-by-term
computation on the `k + 2` coset terms: far terms commute and are absorbed by the upper
symmetriser; terms below the top letter shift the generator up by one (braid relation) and are
absorbed the same way; the two neighbouring terms `j = p`, `j = p + 1` recombine through the
quadratic relation, `q^p + h q^{p+1} = q^{p+2}`, which is exactly `q h + 1 = q²`. Only the
`BraidedTower` relations are used, and nothing is divided.

**Cross-check (evidence, not proof).** `computations/probes/colour_cable_symmetriser/sym_check.py`
expands the recursion in `H_{k+1}(q)` on the `T_w` basis for `k = 1 … 4` (up to `S_5`) and compares
with `Σ_w q^{ℓ(w)} T_w`, in exact rationals at `q = 3/2` and `q = 7/5`: equal in every case.

## Literature

The factorisation of the `q`-symmetriser over minimal coset representatives is standard:
Dipper–James, *Representations of Hecke algebras of general linear groups*, Proc. LMS 52 (1986),
§2–3 (the elements `x_λ = Σ_{w ∈ S_λ} T_w` and their coset expansions); Mathas, *Iwahori–Hecke
algebras and Schur algebras of the symmetric group*, AMS ULECT 15 (1999), §3.1 (distinguished coset
representatives, `T_w = T_d T_v`, `ℓ(dv) = ℓ(d) + ℓ(v)`); Jimbo, *A q-analogue of U(gl(N+1)),
Hecke algebra, and the Yang–Baxter equation*, Lett. Math. Phys. 11 (1986) (the `q`-symmetriser as
the image of the Jones–Wenzl-type idempotent before normalisation). What is new here is only that
the recursion, taken as a definition, gives absorption on any braided tower without a basis.

## Downstream

The cut law now holds at every colour, so the binding sweep that cuts chains through cables
(thread "Speed up binding sweeps with cable cuts") may use `colour_cable_chain` for colour `k ≥ 3`.
Value of `tr(Sym b k)` is not computed here (on the Hecke tower it is the quantum-dimension-type
factor; open as a follow-up).

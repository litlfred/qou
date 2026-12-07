# Preregistration: centre chart E_Z against the trace (herm) chart on the production words

Committed before the probe `chart_as_trace_probe.py` is run (2026-12-07). Gap B1/B5 of
`docs/audits/2026-12-07-mass-binding-conditionals-inventory.md`.

## What is compared

For each production piece Y in {p, n, G, bond.p, bond.n, bond.G, spect.p, spect.n, spect.G} of
`computations/mtower_colour_fidelity.py` (same words, same `q0` from `load_q_50dps`, same fusion
engine `mtower_fusion_engine`, arb at 360 bits) and each colour k = 1..K:

- centre chart (production): `Rc_k = [k+1]^n Σ_J [J+1] t_J²/d_J / J_k(W)²`;
- trace chart (`QOU_MTOWER_CHART=herm`): `Rh_k = [k+1]^n J_k(W†W) / J_k(W)²`, W† the reversed word;
- off-centre energy `O_k = Σ_J [J+1] A^{2n} ‖M_J − (tr M_J/d_J) 1‖_F²`, M_J the channel matrix.

## Predictions (fixed before the run)

1. **Pythagoras (exact identity, Lean `CentreTraceChart.pythagoras`).** `J_k(W†W) = J_k(E_Z(W)†E_Z(W)) + O_k`
   for every piece and k, to within the arb ball radii, because ρ(σ_g) is symmetric in the path
   basis (orthogonal q-6j recoupling), so ρ(W†) = ρ(W)ᵀ. A violation larger than the radii would
   refute the claim that the production dagger is the transpose.
2. **Order.** `Rh_k ≥ Rc_k` for every piece and k (`O_k ≥ 0`, positive quantum dimensions at q0 > 1).
3. **Equality only on central words.** `Rh_k = Rc_k` iff every channel matrix of W is scalar. We
   predict no production piece is central, so `Rh_k > Rc_k` strictly for every piece and k ≥ 1.
4. Reported without selection: `Rc_k`, `Rh_k`, `Rh_k/Rc_k − 1`, and the dimensionless bindings
   B(2H, 3H, 3He, 4He; cells P and G) of both charts, assembled exactly as the production script
   does (same τ_k, same slot function f, same flavour order). No outcome is a target; nothing is fitted.

## Truncation

K = 6 (cost; the production uses K = 20). The comparison is chart against chart at the same K, so the
common colour tail does not enter the difference beyond k ≤ 6; the bindings are labelled "K = 6
partial sums", not production numbers.

## Arithmetic

python-flint arb balls (360 bits) and mpmath at 90 digits for f; no floating point, no fitting.

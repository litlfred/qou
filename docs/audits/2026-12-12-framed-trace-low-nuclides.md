# Framed trace on the low nuclides: raw versus framed (2026-12-12)

Scope (a). Conditional column only; the raw column stays the default; no row is Derived.
Preregistration: `computations/probes/framed_trace_low_nuclides/PREREGISTRATION.md` (written before the run).
Probe: `computations/probes/framed_trace_low_nuclides/framed_trace_low_nuclides.py`; output `computations/framed_trace_low_nuclides.out.json`.
Lean class: `QOU/Core/FramedTraceReading.lean` (no instance, no `sorry`, lean-direct exit 0).
Issue: #13866.

## What the production mass code uses
* The word trace is `tr_m_atom_zn` on `atom_braid_word_3A` (the 3A-strand network: 11 letters per nucleon plus one letter per bond), at the proton-pin q0.
* The dashboard column `B_sym` is `alpha ln(tr_free/tr_atom)` plus a fixed writhe shift `-alpha ln(1-h)/2 * n_de`
  (`_chain_writhe_shift`). So production already removes writhe by a hand-set factor `(1-h)^(1/2)` per unit of bond exponent. The framed trace replaces that by `q^(-N e)`, N = 2.
* The headline `m_can_3d` (`B_3d_simplex`) and the constituent masses do not read the word trace. By code reading (not rerun): the tetrahedral simplex file has no trace call; the constituent masses use the six-letter Borromean core, whose exponent sum is 0. Both are unchanged by framing.

## Exponent sums (weighted: sigma +1, sigma^-1 -1, averaged letter 0, colour-weighted p-n letter delta/2)
Proton block 3, neutron block 1 (from the free words: 2H 4, 3H 5, 3He 7, 4He 8). Bond letters: pp letter sigma (+1), nn letter sigma^-1 (-1), pn letter +0.00069.
Words with nonzero bond exponent: 3H (nn bond, -1), 3He (pp bond, +1), 7Li (net -1). 2H, 4He, 6Li have net bond exponent 0.0007. Every word has nonzero nucleon exponent, which cancels in `tr_free/tr_atom` as a scalar but not through the averaged letters (their framed shift is not a scalar).

## Table: binding and mass, raw versus framed (N = 2)
Columns: B = binding in MeV from the trace route. "raw" = unnormalised ratio. "production" = raw plus the existing writhe shift (what `/dashboard-low` prints as B_sym). "framed" = Conditional. Binding error = (B - B_AME)/B_AME in percent. Mass = Z m_p + N m_n - B (dashboard two-term constituents); mass error in percent against the AME nuclear mass.

| nuclide | bond exponent | B_AME | B raw | B production | B framed | B err % raw | B err % production | B err % framed | mass err % raw | mass err % production | mass err % framed |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 2H | 0.0007 | 2.225 | 2.861 | 2.861 | 2.953 | +28.6 | +28.6 | +32.8 | -0.0349 | -0.0348 | -0.0398 |
| 3H | -0.9993 | 8.482 | 6.697 | 6.201 | 5.906 | -21.0 | -26.9 | -30.4 | 0.0623 | 0.0800 | 0.0905 |
| 3He | 1.0007 | 7.718 | 4.932 | 5.428 | 5.906 | -36.1 | -29.7 | -23.5 | 0.0986 | 0.0809 | 0.0639 |
| 4He | 0.0007 | 28.296 | 8.768 | 8.767 | 8.860 | -69.0 | -69.0 | -68.7 | 0.5230 | 0.5230 | 0.5205 |
| 6Li | 0.0007 | 31.994 | 14.674 | 14.674 | 14.766 | -54.1 | -54.1 | -53.8 | 0.3083 | 0.3083 | 0.3066 |
| 7Li | -0.9993 | 39.245 | 18.510 | 18.014 | 17.719 | -52.8 | -54.1 | -54.8 | 0.3163 | 0.3239 | 0.3284 |

Control: N = 0 reproduces the raw traces to relative 0.0 (harness check passed on all six).

## Reading
* The framed binding does not close the gap to AME for any nuclide: 4He is still 69 % under, 6Li 54 %, 7Li 55 %. Mass errors move by at most 0.011 percentage points.
* Preregistered decision rule (smaller absolute mass error than the production column, counted over six): framed is better on 3He, 4He, 6Li and worse on 2H, 3H, 7Li. Three of six. No improvement claim.
* Framing makes 3H and 3He agree: both give B = 5.906 MeV (raw 6.697 vs 4.932, production 6.201 vs 5.428). The nn sigma^-1 bond and the pp sigma bond get the same weight, so the isospin mirror is exact under the reading (register row N32). AME has 8.482 vs 7.718, a 0.76 MeV split that the framed reading removes; the Coulomb term (E_C in the dashboard) is what separates the mirrors, so this is not an error by itself, but it means the trace column carries no pp/nn asymmetry at all.
* 3H moves 6.201 to 5.906 and 7Li 18.014 to 17.719: the bond exponent -1 words move by the same -0.295 MeV.
* The absolute-trace column `B_can0 = alpha (tr_free - tr_atom)` shrinks by a factor 2 to 12 under framing (e.g. 4He 0.330 to 0.063) and its mass error moves by under 0.01 percentage points.

## Commutative ring
Yes. Over any commutative ring R with q a unit the reading needs only: the Hecke relation (giving `sigma^-1 = sigma - h`), the stabilisation factors `z` and `z - h`, and the identity `z - h = q^-4 z` for the N = 2 fibre value (needs `q + q^-1` a unit, or the cleared form). Proved in `FramedTraceReading.lean`: `fibre_ratio`, `fibre_ratio_unit`, `lift_letter`, `framed_stab_pos/neg`, and `framed_curl_blind` (framed mass is blind to the sign of a curl under the class). The class `FramedTraceReading` carries the Conditional premise `mass = framed trace`; it has no instance.

## Assumptions to name
1. The lift of a Hecke letter `sigma + d` to the group algebra has no identity term (`a sigma + b sigma^-1`, `a + b = 1`). A different lift changes the averaged and colour-weighted letters.
2. N = 2 is the fibre dimension; no other N was run.
3. Only the 1D chain words (A <= 7) were run. 3D simplex binding is a different construction.

## Options for the owner
1. Keep raw (default). Cost none; framed stays a Conditional column.
2. Adopt framing as a register convention row (like N37/N45). Cost: all trace-route columns move; the existing writhe shift in `_chain_writhe_shift` would be retired in favour of `q^(-N e)`. Risk: removes the 3H/3He trace asymmetry. Commits to the lift in assumption 1.
Recommendation (judgement): option 1 until the lift is derived; the result is neutral on mass error (3 of 6).

## Addendum: the lift derived from diagram independence (owner request 17:05Z)
* Markov invariance of `f(b) = mu^n lambda^e tr(b)` needs `lambda mu z = 1` and `mu (z - h) = lambda`. With `z - h = q^(-2N) z` these force `lambda^2 = q^(-2N)` (`markov_forces_lambda`) and are solved by `lambda = q^(-N)`, `mu z = q^N` (`markov_solution`). So the framing factor `q^(-N e)` is derived from diagram independence, not chosen. Sign `lambda = -q^(-N)` is the only other solution in a domain.
* The framed generator `s = q^(-N) sigma` satisfies `s - q^(-2N) s^-1 = q^(-N) h` (`framed_generator_relation`).
* The framed functional does not descend through the Hecke relation: applied to `sigma - sigma^-1 - h` at `b = 1` it leaves `-h` (`framed_not_descending`). So a lift of each Hecke letter to the braid group algebra is needed. The corpus defines the averaged letter `sigma - h/2` and the colour-weighted letter `sigma - h(1/2 - delta/4)` as weight-1 averages over crossing sign (`mass_at_3A_proper.py` docstring, line 617), i.e. convex combinations of `sigma` and `sigma^-1`; that is the lift used, with no identity term. This rests on that corpus definition; a different definition of the letter changes the lift.
* Categorical counterpart (from PR 13853, not imported): `ptrRight_stabilise_twist` gives the positive kink `ptr(beta_{V,V}) = theta_V`; the negative kink is open there. The bridge from `theta_V` to the scalar `lambda^-1` is not done here.
* Downstream: 72 files under `computations/` call `tr_m_atom_zn` or the chain writhe shift; none besides the dashboard low group has been rerun with framing.

## Addendum 2: Q_β family and electron rows (framed as a Conditional column, N=2)

Probe: `computations/probes/framed_trace_low_nuclides/framed_trace_rows.py`, output `framed_trace_rows.out.json`. Raw stays default; nothing is wired as Derived.

| row | trace raw | trace framed | Q raw (MeV) | Q framed (MeV) | vs CODATA raw | vs CODATA framed |
|---|--:|--:|--:|--:|--:|--:|
| Q_β scored V³ (exponent sum 0) | 0.0769805346 | 0.0769805346 | 0.3498789749 | 0.3498789749 | −55.2775 % | −55.2775 % |
| m_n, Δ_pn (inherit Q_β) | unchanged | unchanged | | | | |
| nuc11_interleaved history cell (e=3) | 0.154194885 | 0.08244842677 | 0.7008206503 | 0.3747307185 | −10.4192 % | −52.1009 % |
| electron σ0σ1σ0 (e=3) | 0.6911664784 | 0.3695686064 | | | | |
| trefoil σ0³ (e=3) | 0.8485266071 | 0.4537094976 | | | | |

m_μ, α_em⁻¹ and m_K/m_π are not word traces and do not move. delta_S was not computed.
Caveats: the Markov normalisation μⁿ is not applied; the 72 consumer files were counted, not rerun.

## Addendum 3: Markov normalisation μⁿ (checked, not adopted)

Markov invariance gives μ = q^N / z = [2] at N=2. Multiplying by μ^n (n = 3 strands) on top of the framed trace:

| cell | framed | framed × μ³ | vs CODATA (framed → framed × μ³) |
|---|--:|--:|--:|
| scored V³ (e=0) | 0.3499 MeV | 2.845 MeV | −55.28 % → +263.7 % |
| nuc11_interleaved (e=3) | 0.3747 MeV | 3.047 MeV | −52.10 % → +289.5 % |

μⁿ changes the scored V³ row too, which has e=0, so it is not a framing effect. The scored trace already carries its own [2]-type normalisation, so applying μⁿ on top double-counts it. The worse nuc11 cell is the factor q^(−6) = 0.5347 from e=3; nothing here shows it is physical. Not adopted. delta_S_short_normal_form (raw trace 0.106236, word not yet extracted) is not framed: its exponent sum is needed first.

## Addendum 4: the framed binding equals α(A−1) ln μ (observation)

With μ = [2] = 2.01090 (ln μ = 0.69858) and α = 4.2275 MeV, the quantity α(A−1) ln μ is 2.953 (A=2), 5.906 (A=3), 8.860 (A=4) MeV. These equal the framed B_sym column for 2H, 3H/3He and 4He (2.953, 5.906, 5.906, 8.860). So the framed binding of the low nuclides is, to the digits shown, the Markov strand factor and carries no information about the word. That is why 3H and 3He coincide. Consequence: the framed column cannot be read as a prediction until the strand normalisation of the production trace (tr(1)=1 convention, μ^(n−1) versus μ^n) is read from `tr_m_atom_zn`. Scope (a): a statement about this column, not about framing in general.

## Addendum 5: why the framed binding is word-blind (derived and checked)

Probe: `computations/probes/framed_trace_low_nuclides/framed_bond_factor_check.py` (output `.out.txt`). Scope (a).

* The production trace is normalised `tr(1) = 1` at every strand count (measured n = 3, 6, 9 at q0: `sum_lambda y_lambda f^lambda = 1` to 1e-48). So the strand factor `mu^n` is already absent; Addendum 3's `mu^n` would double-count, and the open question of Addendum 4 (`mu^(n-1)` versus `mu^n`) is settled: neither, the convention is `mu^0`.
* In that convention one Markov stabilisation letter `sigma` joining a new component has `tr = z_D = q^2/[2]`. The framed value is `q^(-2) z_D = 1/[2]` exactly (0.49729054560491555599 both sides, 30 digits).
* The framed binding is `alpha ln(tr_free/tr_atom)`. Each bond letter of the chain words joins separate components (the bond graph is a tree), so each contributes exactly `1/[2]` to `tr_atom` and `1` to `tr_free`. Hence `B_fr = alpha (A-1) ln[2]` (`ln[2] = 0.698581`), word-independent. This is the content of Addendum 4, now derived: for tree-like networks the framed (writhe-free, `tr(1) = 1`) trace is the unlink value, so it cannot see the word. It would first differ from `(A-1) ln[2]` on a bond graph with a cycle, not in A <= 7 chain words.
* Consequence: the framed column is a statement about the strand count, not a prediction, and no rerun of consumers with `q^(-N e)` can improve a tree-network binding row. The 3H/3He coincidence and the neutral mass-error verdict follow.
* Consumer triage (grep heuristic, not a rerun): of the 72 files calling `tr_m_atom_zn` or `_chain_writhe_shift`, 25 use only ratio or log forms, 3 only absolute differences (`per_braid_tower.py`, `deuteron_from_scratch_ledger.py`, `hbar_q_order_of_binding_observables_probe.py`), 7 both (`binding_canonical.py`, `mass_binding_dashboard.py`, two he4 probes, `h6_wedderburn_block_unbinding_probe.py`, `binding_chain_floor_corrected_probe.py`, `z_resolved_b3_mirror_split_probe.py`), 37 neither pattern. Per-file list: `consumer_triage.txt`. The Q_β, Δ_pn, m_n rows are word traces with exponent sum 0 (unchanged, Addendum 2) or inherit Q_β.
* Still open: framing on a bond graph with cycles (A >= 8 clusters, 3D simplex), and the negative-kink categorical bridge (`theta_V` to `lambda^-1`).

## Addendum 6: a bond-graph cycle makes the framed trace word-sensitive; kink status

Probe: `computations/probes/framed_trace_low_nuclides/framed_cycle_check.py` (output `.out.txt`). Scope (a), one small word, not a nuclide.

* Path `sigma1 sigma2` (tree, e = 2): framed trace 0.247297886748 = `1/[2]^2` exactly, as Addendum 5 predicts.
* Triangle `sigma1 sigma2 sigma1` (the electron-word shape, cycle, e = 3): framed trace 0.369568606358, which is 1.4944 times the tree value. So the framed trace first sees the word once the bond graph has a cycle. This does not say a nuclide at A >= 8 has such a cycle or what its binding is; that needs the real word at n = 24 strands, not run.
* Negative kink (from the thread owning PR 13853, as of 19:13Z): only the positive kink `ptr(beta_{V,V}) = theta_V` is proved (`T0KinkLemma.lean`). The negative curl is a Conditional class `CurlIsTwist.curl_neg`. The expectation there is that the Drinfeld kink of `beta^-1` is `theta^-2`, not `theta^-1`, so `lambda^-1 = q^2` is not to be assumed from it. No Lean source gives `theta_V` as the scalar for N = 2; `WeightTwist` (sl3, no instance) and the sl2 values `q^(2j(j+1))` are the only related statements.

## Addendum 7: closing items (from PR 13873)

**Strand normalisation.** Per the finding in PR 13893 the production trace already has tr(1) = 1, so a μⁿ factor is not applied (it would double-count). The column in this PR stays the exponent-sum framing only. Addendum 4's observation (framed binding = α(A−1) ln μ) is kept as an observation about this column, not as a derived normalisation.

**delta_S.** `delta_S_short_normal_form` is a Hecke element with coordinates (h²/2, −h/2, −h/2, 0, 0, 0) on the basis (γ, σ0, σ1, …), monomial exponents (0, 1, 1). Framing each basis monomial (basis-representative framing; not well defined on the Hecke algebra, see `framed_not_descending`): raw trace −0.1062356398 gives 0.48284 MeV (−38.28 % vs CODATA); framed (N=2) trace −0.0821106058 gives 0.37320 MeV (−52.30 %). Output: `framed_trace_deltaS.out.txt`.

**Kink bridge (scalar shadow).** `framed_pos_curl_one`, `framed_neg_curl`, `framed_neg_curl_sq` in `FramedTraceReading.lean`. They take the twist scalar t as a hypothesis (the instantiation of PR 13853's `ptrRight_stabilise_twist` for a simple V is not done, since that PR is not merged here). The positive curl multiplies the framed trace by 1. The negative curl is Conditional: the factor is 1 iff its scalar is t⁻¹; if it is the expected θ⁻² (open in PR 13853) the factor is t⁻¹ ≠ 1, i.e. framing would NOT be curl-blind for negative curls.

**Checks.** KG update check PASS (after mounting layers). Probe float64 guard clean after one annotated line. The full precision-gates run reported RED on ratchets (q0 anchor, import-time dps, never-raises-dps, float64 padding, module-const, raw-float64, reference-literal, CODATA stale-edition, f64-into-mpmath, mpf json, docstring labels, scriptFile provenance, witness-value copy); it regenerated contended witnesses which were reverted. This PR touches none of those ratchet inputs besides two new probe files, but a baseline comparison against main was not run.

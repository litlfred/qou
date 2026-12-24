# Deriving the five extra premises behind H_q from the Markov-trace / Hecke axioms

Date 2026-12-06. **Conditional, never Derived.** No measured value is read, compared or wired. PR 12419, the N-table and the scorecards are not touched; the neutron thread's null set stays N = 12 (nothing here is scanned against an observable).
Preregistered first: `computations/probes/hq_grand_canonical/PREREGISTRATION.md`. Probe: `computations/probes/hq_grand_canonical/probe.py` (exact sympy, 23/23 pass, `probe_out.txt`). Lean: `folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverses/HqMarkovTowerPremises.lean` (`lean -DautoImplicit=false -s 65536`, exit 0, no `sorry`, axioms propext / Classical.choice / Quot.sound only; generic `[CommRing R]`, explicit `qi` with `hq : q*qi = 1`, no `[Field]`, no `field_simp`). Follows `2026-12-06-hq-derivation-attempt.md` and `2026-12-06-hq-gap-and-hecke-series.md`; their results are used, not repeated. Notation: `h = q - 1/q`, `o = h/[2]`, `z = q^3/(q^2+1)` (convention D), `zb = z(1/q)`.

## 0. Literature first
- **Held, sections tier (grep this session).** `arxiv-1909.06797v5` sec. 4 "Partition function for Young lattice": the grand canonical partition function over Young diagrams. `arxiv-2105.09342v1` sec. 3: q-deformed growth, `Z = sum_k t^k sum_{lambda in Y_k} P_q(lambda)`, "where t > 0 is called fugacity". Both give the *form* (n-graded sum, fugacity) with a **positive** fugacity and the Plancherel measure as the weight; neither says a vertex weight is such a sum. `arxiv-2106.07444v2` sec. 7: the Markov trace of Ocneanu/Jones as a Hecke trace, used here for the weights. `arxiv-0911.4494v2` sec. 6: Molien series. The `ocr/` tier of all four was checked for the same terms: none of the four carries an `ocr/` directory (nothing to grep there). Not a statement of absence for the other directories.
- **Corpus.** `computations/probes/ocneanu_weights_are_sl_n_quantum_dimensions.py` and `canonical_markov_weights_h3_are_sl2_dimensions.py`: convention D is the N = 2 member of the Ocneanu family, `w_lambda = dim_q(V_lambda^{sl_2})/[2]^n`, with the frame-general formula in `(z, z_- = z - hbar)` (`prop:markov-z-reconciliation`); `y_(1^3) = 0` is the sl_2 row bound. I re-ran the first probe: 12/13 assertions pass; the one FAIL is the text-presence check "the corpus supplies the frame-general weight formula" (a documentary check, not arithmetic; not investigated). The derivation of the weights from the Ocneanu product is **not** redone here beyond n = 3 (below); for general n I rely on that corpus probe and on sl_2 Schur-Weyl (Jimbo, Wenzl `wenzl1988`, Kassel `kassel1995`, standard statements, books not re-opened).
- **New observation relative to the corpus**: the corpus already has `z_- = z - hbar`; what it does not have (grep of `docs/audits`, `computations`) is the reading of `z_- - z` as a per-level fugacity, nor `y_(n) = h_n(p+, p-)`. I did not search the beans. Nothing in the held papers states either.

## 1. The reorganisation that does most of the work
All exact (probe, Lean).
- **R1. Markov weights are Schur functions of two Gibbs probabilities.** With `p+ = q/[2]`, `p- = q^-1/[2]` (`p+ + p- = 1`, `p+p- = [2]^-2`; Lean `pp_add_pm`, `pp_mul_pm`): `y_(n) = [n+1]/[2]^n = h_n(p+,p-)`, `y_(1^k) = e_k(p+,p-)`, hence `y_(1) = 1`, `y_(1,1) = [2]^-2`, `y_(1^k) = 0` for `k >= 3`. Probe P2 (n <= 12). Lean: `yRow_succ`: `y_(n+1) = p+ y_(n) + p-^(n+1)`, so `y_(n+1)/y_(n) -> p+ = (1+o)/2` for `q > 1` (identity exact; the limit is a remark, not formalised).
- **R2. Markov restriction is the Pieri recursion.** `tr_{n+1}|H_n = tr_n` says parent weight = sum of child weights; for two-row shapes this is `[j+1] = ([j+2] + [j])/[2]`, Lean `branching` (all n, j); probe P2 checks all two-row shapes n <= 10. The earlier audit's "Pieri forces `[n+1]`" is therefore the Markov branching rule, not an extra input.
- **R3. Koszul reciprocity in Markov weights.** `(sum_n s^n y_(n)) * (1 - y_(1) s + y_(1,1) s^2) = 1`, exactly (Lean `markov_reciprocity`, truncated form with explicit remainder; probe P3 to order 14); the column polynomial is **finite precisely because `y_(1^3) = 0`** (convention D). Equivalently `Y(s) = 1/((1 - s p+)(1 - s p-))` (`euler_two_factor`, P9).
- **R4. The fugacity.** `zb = z - h` (Lean `zb_eq`, from `z[2] = q^2` and `zb[2] = q^-2`; probe P5) and `o = h/[2]`, so `-o = (zb - z)/[2]`, `h = z(q) - z(1/q)`, `1 + o = 2z/q`. Hecke gives `sigma^-1 = sigma - h` and `tr(x sigma^-1) = (z - h) tr(x)` (Lean `trace_inv`). Thus `s := zb - z = -h` is the difference of the two stabilisation parameters, and
  **`H_q = Y(-h) = sum_n (zb - z)^n y_(n)^D`** (probe P4), left twin `Y(+h)`; and **`1/H_q = sum_k y_(1^k) h^k = 1 + h + o^2`**, a finite sum with *positive* fugacity `h = z - zb`.
  (`o^2 = y_(1,1) h^2`: the "o^2" in `1 + h + o^2` is the rank-2 column weight, not a free term.)

## 2. Per-premise verdicts
Verdict classes: DERIVED (Lean, generic ring) / reduces to named premise / refuted.

**(1) Variable-n (grand-canonical) vertex: reduces to a named premise.**
Derived: the tower supplies the index set and the weights, `y_(n)^D = [n+1]/[2]^n`, consistent under restriction (R2). Not derived: any weight `s^n` on the level n. Missing hypothesis, exactly: *(T) the vertex amplitude equals `sum_n s^n y_(n)^D` with one fugacity `s` per tower level.*
Negative (probe P7/P8 D6, Lean `stab_partial`): the only n-graded sum the Markov axioms *do* produce is the stabilisation sum `sum_k t^k tr_{n+k}(b sigma_n ... sigma_{n+k-1}) = tr_n(b)/(1 - t z)`, geometric and braid-independent. At `t = -o` and `q = 2` it is `25/49`, against `H_q = 50/143`. It is not a one-row sum and not `H_q`. Further, Markov invariance means n is a gauge for closures (the same link sits at every n >= n0), so an n-sum over *links* overcounts unless the weight is tuned; nothing in the axioms tunes it (scope (a), a category statement, not computed).

**(2) Bosonic Sym vs fermionic Lambda: refuted as an independent premise; it is the same premise as the sign in (4).**
Convention D does not select Sym. It kills the column family beyond n = 2 (`y_(1^3) = 0`), which makes the Lambda series the *polynomial* `1 - s + y_(1,1)s^2`, and the Sym series is its exact reciprocal (R3). Both survive in the Wedderburn sum. So "Sym at fugacity `-h`" and "1 / (Lambda polynomial at fugacity `+h`)" are one statement (`1/H_q = 1 + h + o^2`); D4 of the earlier audit is the *same polynomial un-inverted*. What D does fix is the **number of variables, N = 2** (row bound), used in (5). Missing hypothesis: *(Recip) the weight is the reciprocal of the Markov column polynomial at fugacity `z - zb`* (equivalently Sym at `zb - z`). Nothing selects reciprocal over polynomial; the Gibbs "uniform/Gibbs" ratio has the reciprocal shape `(1/2)/p`, which is suggestive but is not an argument (the per-mode Gibbs factors do not match, see section 3).

**(3) K-weights `q^{+-1}` vs sigma-eigenvalues: DERIVED given (1).**
Once the amplitude is built from Markov weights, the weights *are* quantum dimensions `[n+1] = sum_i q^{n-2i}` (K-eigenvalues of the sl_2 vector rep, normalised by `[2]`), so the factors are `p+-` and `H_q` follows; the sigma-eigenvalue series `H_sigma` is the Molien series of Hecke *characters* and uses no Markov weight (and is bar-even, hence cannot be handed; earlier audit). Conditional on the identification of convention D with the N = 2 quantum trace: exact for n = 3 here (probe P1: solving `tr(1) = 1, tr(s1) = z, tr(s1 s2) = z^2` gives `y_(3) = [4]/[2]^3`, `y_(2,1) = 1/[2]^2`, `y_(1^3) = 0`), for general n by the corpus probe and Schur-Weyl.

**(4) Fugacity `t = -o`, sign and coordinate: partly derived, reduces to a named premise.**
Derived (Lean, generic ring): the *size and sign* `-o = (zb - z)/[2]` come from the two stabilisation parameters; `h = z - zb` is the skein constant (`sigma - sigma^-1 = h`); `o` is `h` over the quantum dimension. This is a source for `o` as a coordinate (`o = (z - zb)/qdim V`) and for the sign (`zb < z` for `q > 1`). The sign is not free: under the bar involution `s -> -s` while all `y` are bar-even, so *the sign of `s` is the handedness* (`H_R = Y(-h)`, `H_L = Y(+h)`); choosing the sign is choosing the chirality, consistent with the earlier N5. Not derived: that the per-level factor is `zb - z` and not another bar-odd quantity. Missing hypothesis: *(F) per-level fugacity `s = zb - z`, i.e. one factor `(sigma^-1 - sigma) = -h` per level.* Negative: with the dimension-normalised fugacity `-o` placed on Markov-normalised weights one gets `Y(-o)`, `625/1036` at `q = 2`, not `H_q` (decoy D7); the `[2]` bookkeeping is part of (F). Positive fugacity (the literature's `t > 0`) corresponds to the left twin (D9, `-50/7` at `q = 2`, outside the convergence region there).

**(5) Exponent = modes: DERIVED given (1).**
`Y(s) = 1/((1 - s p+)(1 - s p-))` (`euler_two_factor`): two factors = two rows = N = 2 (the row bound that convention D enforces). The "2" counts modes, **not vertices**. This settles which of the two readings in the earlier audit's section 1.3 the Markov route supports: the Gibbs vertex-count reading `(1+o)^-2` (up mode twice) is not what comes out; the two readings still differ at `lambda^3` (earlier probe) and this note does not move `(1+o)^-2`.

**Net.** Five premises reduce to two named ones: **(T+F)** the amplitude is the tower sum with per-level fugacity `zb - z`, and **(Recip)** the row family rather than the column polynomial. In the single most economical form: *`H_q = [sum_{k<=2} y_(1^k) (z - zb)^k]^{-1}`*. Premises (3) and (5) are consequences, not premises.

## 3. Negatives (scope as marked; negatives carry equal weight)
- N-a (a): Markov invariance gives no n-weighting; the Markov-forced n-sum is the geometric `1/(1 - t z)` (D6), not `H_q`.
- N-b (a): D does not select Sym over Lambda; it only fixes N = 2. Sym-at-`-h` and 1/Lambda-at-`+h` are identical, so (2) is not independent evidence.
- N-c (a): the fugacity `zb - z` is *a* natural bar-odd quantity, not shown to be forced; per-level repetition `(zb - z)^n` is the premise.
- N-d (b, exact, previous audit): per-mode Gibbs factors `1/(1 +- o)` are not the Fock mode factors `1/(1 + h p+-)` of `Y(-h)` (`h p+ = q o`, `h p- = o/q`), so this reading does not make `H_q` the Gibbs vertex-count weight.
- N-e: convergence of `Y(-h)` needs `q o < 1`, i.e. `q^3 - q^2 - q - 1 < 0`; outside it `H_q` is a continuation. The finite form `1/D` has no such restriction.
- N-f: everything proved is generic algebra of the two-variable Schur functions; it cannot see why a *vertex* carries a Hilbert-series weight. That remains the conjecture.

## 4. The Conditional class (content-bearing, no instance)
```lean
class HqTowerVertexWeight (q qi ei z zb amp : R) : Prop where
  hq : q * qi = 1
  he : (q + qi) * ei = 1                       -- ei = [2]^-1
  markovD : z * (q + qi) = q ^ 2               -- convention D
  markovD_bar : zb * (q + qi) = qi ^ 2         -- the same at 1/q, = z - h
  tower : ∀ M : ℕ,                             -- premises (T), (Recip), (F)
    amp - ∑ n ∈ range (M + 1), (zb - z) ^ n * yRow q qi ei n
      = amp * (yRow q qi ei (M + 1) * (zb - z) ^ (M + 1)
          - yRow q qi ei M * ei ^ 2 * (zb - z) ^ (M + 2))
```
`yRow n = [n+1] ei^n`. The field `tower` says `amp` is the sum of the tower series with the exact remainder the Markov reciprocity (R3) gives, so no topology is assumed. Proved consequence `amp_mul_den : amp * (1 + (q - qi) + ((q - qi) * ei)^2) = 1`, i.e. `amp = 1/(1 + h + o^2) = H_q`. The class is satisfiable whenever `1 + h + o^2` is a unit, so being instantiable is **not** evidence for it; no instance is supplied and nothing is wired. It sits beside, and does not replace, `HilbertSeriesVertexWeight`.

## 5. Candidate count
New decoys, none scanned: D6 `1/(1 + o z)` (25/49), D7 `Y(-o)` (625/1036), D8 `1 + o + o^2/[2]^2` (1036/625), D9 `Y(h)` (-50/7); all differ from `H_q = 50/143` and `(1+o)^-2 = 25/64` at `q = 2`. If scanned with the neutron set: 12 + 4 = 16.

## 6. Not done
Weights for general n were not re-derived from the Ocneanu product (n = 3 exact only; the rest rests on the corpus probe, 12/13). The `H_q` identification of the *vertex* with a tower sum is untouched. Library `ocr/` tiers of the four held papers do not exist. Beans not consulted. The Lean file is a library file, not in a content-block manifest; checked `lean`-direct only (no sweep). The strangler guard result is reported in the hand-off message.

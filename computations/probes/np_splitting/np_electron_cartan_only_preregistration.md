# Pre-registration: does the electron strand couple only through the Cartan (EM) part?

Date: 2026-12-03. Issue #10910. Owner question (2026-12-03 13:32Z): "nothing interacts with
electron? can we show? only through EM/cartan?" Written and committed **before**
`np_electron_cartan_only_probe.py` exists.

## Set-up

The pole is the hydrogen electron strand (`docs/audits/2026-12-03-pole-identity-and-kernel-shape.md`
§A): it winds once round the nucleon strands, T₀ = σ² on the electron–nucleon crossing, with the
same Jimbo Ř as quark–quark crossings, state traced. Left and right placement give V³ n − p
−0.694484 and −0.714309 at q = 111/100.

Split the monodromy Ř² on (electron, quark) into its diagonal (Cartan) and off-diagonal parts.
"Couples only through the Cartan part" means T₀ is diagonal in the strand basis. Two Cartan-only
versions are tested:

- **W (weight Cartan):** the Cartan factor of the universal R-matrix monodromy, q^{H⊗H} times the
  Jimbo normalisation, = diag(q², 1, 1, q²) on (uu, ud, du, dd). Electron state traced.
- **E (charge Cartan, EM line):** the electron is a spectator with charge −1; crossing a quark of
  charge Q gives the line monodromy t^{2 Q_e Q} (the §31 hadron charge line, HadronChargeLineCoulomb),
  i.e. T₀ = diag(t^{−4/3}, t^{2/3}) on the adjacent nucleon strand. t is the §31 coupling, free.

## Predictions

1. **The ruled pole is not Cartan-only.** The ud block of Ř² is [[1, h],[h, 1+h²]]: an off-diagonal
   term h that swaps the u/d label of the electron strand with the quark's. So in the current
   hydrogen element the electron does interact beyond EM: it exchanges flavour with a quark. This
   is an artefact of the electron strand carrying the quark's C² label.
2. **Cartan-only breaks the type-B relation.** Both W and E fail T₀σT₀σ = σT₀σT₀ for q ≠ 1 (E: for
   t ≠ 1), consistent with §1 of the type-B audit (diagonal non-scalar boundaries are not type-B
   representations of the Jimbo Ř).
3. **Cartan-only commutes with K_q and the sector projectors** (it conserves every strand's
   label), unlike the ruled pole.
4. **The side still matters.** For W and for E at generic t, left and right V³ n − p differ. No
   symmetry of the readout maps left to right (strand reversal needs u↔d, which inverts K_q and
   changes the charges).
5. **E carries a free parameter.** E's n − p depends on t; at t = 1 it is the type-A kernel value
   −0.692956 on both sides. Nothing in the corpus fixes t (§31, §37: a unitary t gives no real
   energy). So Cartan-only does not make the side irrelevant; it trades it for t.

## What would change the verdict

- If W or E satisfied the type-B relation, a Cartan-only electron would be a consistent boundary.
- If left and right agreed identically in q (and t), the side would be irrelevant under that
  coupling, and prediction 4 fails.

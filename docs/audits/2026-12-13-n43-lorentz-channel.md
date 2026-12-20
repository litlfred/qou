# N43: the Lorentz channel of the well reduces the factor 2, it does not derive it (2026-12-13)

Thread "Derive N43 spin-orbit normalisation". Scope (a). Nothing wired, no model number changed, no measured
value enters any statement. Preregistration (pushed before the run, commit 07dd87938):
[`computations/probes/n43_lorentz_channel/PREREGISTRATION.md`](../../computations/probes/n43_lorentz_channel/PREREGISTRATION.md).
Probe and witness in the same directory (exact sympy). Lean:
[`QOU/MassTheory/SpinOrbitLorentzChannel.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/SpinOrbitLorentzChannel.lean).

## The question
N43 (register row "Nuclear shell and bond") leaves three clauses open: (b) raw $q^{-2}(q-1)$ against kinetic
$q-1$, (c) a shared radial length between the Reeb term and the well, (d) the Thomas reduction. The corpus
premise $(q_0-1)/2$ is half the two-field value $\kappa = q-1$, and earlier tests found no forcing argument for
the 1/2: not the Thomas half (it lives in the vector coupling, audit 2026-12-05-thomas-half-test), not an
orientation average (PRs 12210, 12215, 12216), not a trace weight (audit 2026-12-05-n43-factor-half-derivation).
This pass asks the one mechanism in the literature that produces an exact factor 2 in a spin-orbit strength:
the Lorentz character of the well.

## Literature first
Ginocchio, arXiv nucl-th/9710019 (read): for $H = \alpha\cdot p + \beta(m+V_S) + V_V$ the upper component obeys
$\sigma\cdot p\,(E+m+V_S-V_V)^{-1}\sigma\cdot p + V_V + V_S$, so the well enters the spin-orbit term only through
$V_V - V_S$. Spin symmetry (no $l\cdot s$) at $V_S = V_V$, pseudospin symmetry at $V_S = -V_V$. Serot and Walecka
(held as `serot-walecka1986`) give nuclear mean fields with $V_S \approx -V_V$; this is the textbook reason the
relativistic spin-orbit is about twice the Thomas (vector-only) value.

## Result (all four preregistered claims hold, exact)
Harmonic scalar $S = s r^2/2$, vector $V = k r^2/2$, tensor (Reeb, Dirac-oscillator) coupling $f$; $\sigma\cdot L$
coefficient $c$ of the upper component, from two exact $l=1$ eigenstates.

| claim | statement | outcome |
|---|---|---|
| P1 | $c$ depends on $(s,k)$ only through $k-s$ (exact) | holds |
| P2 | scalar only $=$ vector only at $k=-s$ (exact) | holds: $c_S = -4s/(4m+2\epsilon+s r^2)^2$ |
| P3 | balanced $s=-k$ $=$ vector only at $2k$ (exact); leading factor 2 | holds: $k/(2m^2)$ against $k/(4m^2)$ |
| P4 | leading $c = -f + (k-s)/(4m^2)$; the $-f$ piece is channel-blind | holds |

Lean (generic ring, sorry-free): `reebLift_sq` gives $(aD+M\Gamma)^2 = a^2D^2 + a[D,M]\Gamma + M^2$ for an even
Reeb lift $M$, and `reebLift_sq_of_comm` shows a constant lift has no cross term (no $l\cdot s$ source). The
channel arithmetic `wellLS_balanced_eq_two_mul_iff` states: the well value is twice the vector-only value iff
$s=-k$. `raw_cross_weight`, `kinetic_cross_weight`: clause (b)'s two numbers are the cross weight before and after
dividing the square by its kinetic weight $q^{-2}$; `kinetic_ne_two_mul_raw`: they are never a factor 2 apart
unless $q^2 = 2$.

## Verdict
* **Reduction.** If the spin-orbit is carried by the well, an exact factor 2 between two readings is the same
  statement as channel balance $V_S' = -V_V'$. So N43's 1/2 is equivalent to "the reference value $\kappa = q-1$
  is a balanced-channel value, the physical one single-channel" (or the reverse), and to nothing finer.
* **Not a derivation.** The Reeb (tensor) term that sets $\kappa$ is channel-blind at leading order (P4), so its
  own Lorentz structure cannot give the 1/2. The corpus operator $\mathcal D = q^{-1}\nabla + \hbar_q\iota_\xi\nabla$
  on its spinor module has a $\Gamma$-type (mass) Reeb term and no identity-coupled term, so it does not fix the
  balance. The factor stays a choice; it is now a named physical choice (Lorentz split of the well) rather than
  a bare number.
* **Clause (b).** The raw and kinetic readings differ by $q^{-2}$, never by 2; the 1/2 is independent of (b).
* **Clause (c).** `reebLift_sq_of_comm`: with a constant Reeb lift the cross term is zero, so the spin-orbit needs
  a radial profile of the lift. Clause (c) (shared radial scale) is therefore load-bearing, not a convention.

## Caveats
Scope (a). Harmonic potentials, leading orders in $1/m$. At order $1/m$ the tensor coefficient is rescaled by
$1 + (k-s)r^2/(4m) - \epsilon/(2m) + \dots$, which also depends on $k-s$; that is an energy correction, not an
overall factor 2. Identifying the corpus $\Gamma$ (chirality on $S^2_q$) with the Dirac $\beta$ (scalar channel)
is a Reading. The corpus premise parameters were not mapped to $f$, $k$, $s$.

## Register edit proposed
N43 stays counted. Add to its statement: "The factor 1/2 between the premise and $\kappa = q-1$ is, in the Dirac
reduction, equivalent to the Lorentz split of the well (balanced $V_S = -V_V$ versus one channel); the corpus
operator does not fix that split. Clause (b) differs by $q^{-2}$, never 2." Sent to "Close the N-table choices".

## The weight 1/[2] (owner question 2026-12-13 19:08Z: "does 1/[2] work? derivable?")
Preregistration (pushed before the work): `computations/probes/n43_qdim_half/PREREGISTRATION.md`.
Value: $1/[2]_q = 1/(q+q^{-1}) = 0.497290546$ at $q_0$, 0.54 % below 1/2; $\kappa = (q-1)/[2] = 0.0546913$ against the
premise 0.0549893. It tends to 1/2 as $q \to 1$. Not chosen by any comparison.

* **R1, doublet average** (divide by the quantum dimension $[2]$ of the spin-1/2 doublet): fails as a derivation for the
  same reason as the classical 1/2; it needs an equal weight per state, which the projector algebra does not supply (PR 12216).
* **R2, framed curl factor**: derived identity (Lean `QOU/MassTheory/SpinOrbitFramedCurlWeight.lean`, sorry-free,
  axioms propext, Quot.sound). With the corpus two-row fibre value $z\,[2] = q^2$ (FramedTraceReading), the framed
  curl factor at $N = 2$ is exactly $1/[2]$ for both signs: $(q^{-2}z)[2] = 1$, $(q^{2}(z-h))[2] = 1$
  (`framed_pos_curl_weight`, `framed_neg_curl_weight`, `framed_curl_weight_sign_blind`). So $1/[2]$ is a corpus
  object, the writhe-blind framed curl factor on the spin doublet, and $\kappa\,[2] = q-1$ is the q-analogue of the
  premise $\kappa\cdot 2 = q-1$ (`kappa_qdim`).
* **Not derived:** that the N43 spin-orbit weight equals that curl factor. This link is a Reading. It is the
  natural one (spin-orbit is the twist of the spin ribbon, PR 11272), but nothing in the corpus forces it.

Verdict: 1/[2] is a named candidate with a corpus meaning, $w = q^{-2}z_D$ on the two-row fibre; scope (a), N43 stays counted.

## Non-abelian Stokes / braid linearisation, and where a vector term would live (owner 2026-12-13 19:11Z, 19:12Z)
Preregistration (pushed before the run): `computations/probes/n43_braid_monodromy/PREREGISTRATION.md`. Probe and
witness in that directory, exact sympy with $s = q^{1/2}$.

* **B1 holds (l = 1, 2, 3).** The monodromy $M = R_{21}R_{12}$ on $V_l\otimes V_{1/2}$ (the holonomy of a small loop
  around a crossing pair, which is what non-abelian Stokes integrates) has eigenvalue $q^{2l}$ on $j=l+\tfrac12$
  (multiplicity $2l+2$) and $q^{-2l-2}$ on $j=l-\tfrac12$ (multiplicity $2l$), i.e. $M = q^{4L\cdot S}$ exactly.
* **B2.** The linearised braid relation gives the $l\cdot s$ operator exactly, with weight 4 (in units of $\log q$)
  per $L\cdot S$: an integer, no $1/[2]$, and the $\tfrac12$ of $S=\sigma/2$ is not deformed.
* **B3.** $1/[2]$ is the normalised trace over the spin factor ($\dim_q V_{1/2} = q+q^{-1}$), not a coefficient of $L\cdot S$.
* **Verdict on the curl-factor reading.** Not supported by the monodromy. It is kept as the Conditional class
  `SpinOrbitCurlWeightReading` (no instance; `SpinOrbitFramedCurlWeight.lean`), from which
  `kappa_mul_qdim` ($\kappa[2]=q-1$) and `weight_sign_blind` are derived.

**Where the vector term has to live.** In the Dirac Hamiltonian the scalar $S$ multiplies $\beta$ and the vector $V$
multiplies the identity (the $\gamma^0$ time component, entering as $E\to E-V$). Both commute with the spin rotation
generators, so both are spin scalars, orthogonal to the $\mathfrak{su}(2)$ spin subalgebra in
$\mathfrak u(2)=\mathfrak u(1)\oplus\mathfrak{su}(2)$ under the trace form. What separates them is $\beta$: $S$
anticommutes with the odd (kinetic) part, $V$ commutes with everything. Corpus analogues:
* The Reeb term $\hbar_q m\Gamma$ is $\beta$-type ($\Gamma$ plays $\beta$ on the even spinor module), so it is the scalar channel.
* The monodromy has no central part: its exponents sum to zero with multiplicities (`monodromy_exponent_traceless`,
  Lean), so $\log M$ is orthogonal to the identity. Linearised braiding supplies pure $L\cdot S$ and no vector channel.
* The only central (spin-scalar, $\Gamma$-commuting) phase in the corpus braid structure is the framing/writhe
  $U(1)$ factor ($\theta$, $q^{-Ne}$). Reading: it is the candidate carrier of $V$. The framed-trace reading strips
  it ("framed traces see no writhe"), which would put the corpus in the one-channel case. Not derived.

## The curl-factor Reading has no instance (owner card 2026-12-13, "Add content field, test instance")

The first version of `SpinOrbitCurlWeightReading` only defined `w = q⁻²z`, so any field gave a one-line
instance and the class asserted nothing. It now carries a content field, `ls_match`. On `V_l ⊗ V_{1/2}`
the monodromy `R₂₁R₁₂` has eigenvalues `q^(2l)` and `q^(−2l−2)`, and `2L·S` takes the values `l` and
`−(l+1)`. So the monodromy's `l·s` coefficient is `b_l = (q^(2l) − q^(−2l−2))/(2l+1) = q⁻¹(q − q⁻¹)[2l+1]/(2l+1)`.
The Reading requires `(q − 1)·w·(2l+1) = c·(q^(2l) − q^(−2l−2))` for every `l ≥ 1`, with a single
normalisation `c`.

`no_instance_of_one_lt` (Lean, sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound`) proves
there is no such instance over `ℝ` with `q > 1`. The rungs `l = 1, 2` force `5(q² − q⁻⁴) = 3(q⁴ − q⁻⁶)`.
But `5(q² − q⁻⁴) − 3(q⁴ − q⁻⁶) = −q⁻¹(q − q⁻¹)³(3(q² + q⁻²) + 4)`, which is strictly negative for `q > 1`,
so the equality cannot hold.

Scope: this is a scope-(b) exclusion, and the invariant is the `l`-shape `[2l+1]/(2l+1)`. The proof uses
only `w ≠ 0`, so it excludes every `l`-independent spin-orbit weight read off the braid monodromy, not just
`1/[2]`. The two sides agree at first and second order in `log q` and first differ at third order, so a
constant weight survives only as a leading-order statement. N43's ½ therefore stays the Lorentz-split
choice of the well.

## Framing phase as the vector channel (preregistered `computations/probes/n43_framing_phase/`)

The framing/writhe U(1) phase was the one corpus candidate named for a vector (V) channel. It was
tested in Lean (`SpinOrbitLorentzChannel.lean`, sorry-free; axioms at most `propext`,
`Classical.choice`, `Quot.sound`):

- F1, `framingGauge_sq` and `framingGauge_cross`: a unit `u` that commutes with `Γ` and with the well
  `M` (the framing phase, constant or position-dependent) conjugates the operator. The Reeb cross term
  becomes `u·[D, M]Γ·u⁻¹`, so the spin-orbit spectrum is unchanged. A gauge phase is isospectral.
- F2, `centralShift_sq`: a constant central shift `V` gives `(X + V)² = X² + 2VX + V²`, and the Reeb
  cross term `a[D, M]Γ` is unchanged. A constant framing rate shifts energies only.
- F3 (open, not adopted): a V channel needs a central term that does not commute with `D`, which here
  means a writhe rate that depends on radius. The corpus defines no such writhe density, so this stays a
  Reading.

Verdict: the framing phase is excluded as the V channel in both its static (gauge) and constant forms.
This is a scope-(b) exclusion; the invariants are isospectrality and centrality. N43's ½ remains the
Lorentz-split choice, now with no corpus carrier left for the vector half.

Note: the bean `qou-nr43` update could not be pushed. `branch-store.ts push --id beans` fails on an
unrelated platform validator, `library-section-map.json` (family `folio-library-section-map/v1` is not
listed by kind `library`). The update is recorded in this audit instead.

## The thrice-punctured line X = P¹∖{0,1,∞} over ℤ and over R (owner 2026-12-13; prereg `computations/probes/n43_thrice_punctured/`)

Literature: Kim, arXiv math/0409456 (a unipotent-π₁, p-adic proof that X(ℤ[S⁻¹]) is finite);
Dan-Cohen–Wewers, arXiv 1209.0276 (depth two, p-adic log and Li₂) and 1311.7008. Abstracts were read;
the full texts are not ingested. Prior work in this repo: §13 of
`2026-12-12-basis-free-confinement-level-literature-and-statement.md`.

Proved in `ThricePuncturedLineHalf.lean` (sorry-free; axioms at most `propext`, `Classical.choice`,
`Quot.sound`), with X(R) = {u : u, 1 − u units}:
- K1, `no_int_points`: X(ℤ) is empty.
- K2, `one_sub_mem` and `inv_mem`: X(R) is stable under the S₃ generators.
- K3, `neg_one_mem_iff`, `two_mem`, `half_mem`: −1 ∈ X(R) iff 2 is a unit, and then 2, ½ ∈ X(R).
  ℤ[½] is the smallest such ring, with X(ℤ[½]) = {−1, 2, ½}. That last equality is elementary and is
  cited, not proved in Lean.
- K4, `neg_qsq_mem` and `framed_weight_eq`: if q and [2] are units then −q² ∈ X(R), and the corpus
  framed weight q⁻²z_D equals q·(1 + q²)⁻¹, i.e. q times the S₃-image (1 − u)⁻¹ of u = −q². At q = 1 this
  is the point ½.
- K5 (cited): the local KZ monodromy at 0 on V_l ⊗ V_½ is R₂₁R₁₂ (Drinfeld–Kohno), which we computed as
  exactly q^(4L·S). Over ℤ the integral object is the R-matrix over ℤ[q^(±1/2)]. Associators exist over
  ℚ (Drinfeld; restated as Etingof–Kazhdan q-alg/9506005 Thm 1.1), so ζ(2) is not the obstruction. The
  obstruction to a ℤ-form is denominators: the degree-2 term is ±(1/24)[t₁₂, t₂₃]
  (ζ(2)/(2πi)² = −1/24). There is no integral associator to use here. (Corrected 2026-12-13 after a relay
  from the uploads-literature thread, PR 14197. The earlier wording blamed ζ(2); the conclusion is
  unchanged.)

Limit (what is possible). Over ℤ there are no points, and the ½ does not exist. Over any R the ½ exists
exactly when X has the point −1 (equivalently 2, or ½), and its q-deformation 1/[2] exists exactly when
X has the point −q². This locates N43's ½ arithmetically. It does not derive it: Kim's method decides
which points exist, not which weight a physical term carries, and the braid monodromy (the Betti/étale
local monodromy) carries no ½. Scope (a).

## Literature addendum (2026-12-13, from the uploads-literature thread, PR 14197)

- Serot–Walecka, QHD review (nucl-th/9701058, ref `serot-walecka1997-qhd`, §§2–3). The Lorentz scalar
  self-energy (attractive, couples to ρ_s) and the vector self-energy (repulsive, couples to ρ_B) are each
  several hundred MeV. They cancel in the central potential and add in the spin-orbit potential. This is
  the balanced case S = −V of `wellLS_balanced`, the factor 2 over vector-only. A corpus vector carrier
  would need the opposite sign to the scalar in the central term and the same sign in the spin-orbit
  term. The couplings there are fitted to saturation, so this is a template only and enters no proof.
- Kim 2005 (math/0409456, ref `kim2005-motivic-siegel`) has now been read in full. It proves finiteness of
  S-integral points only and does not compute X(ℤ[½]). That set is taken from Dan-Cohen–Wewers
  (1209.0276), as cited above.

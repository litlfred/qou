# Self-energy of a closed-loop strand (quark, neutrino): what is defined, and the vortex route

Date: 2026-12-03. Issue #10974. Thread "Derive self-energy of closed-loop strands".
Preregistration: `computations/probes/closed_loop_self_energy/PREREGISTRATION.md` (own commit
`035e541ed`, before the probe). Probe: `closed_loop_self_energy_probe.py` → `.out.txt`,
`.result.json`. Exact sympy and Fractions; mpmath at 90–120 working digits for cross-checks.
**9 of 10 preregistered checks held; E5 failed as written** (see §4). Probe only: no Lean, no
content block, no row, nothing wired. Scope (a) except where an invariant is named.

Owner question, verbatim: *"For things like cork or neutrinos that are closed loops, what are we
calculating for their self energy? There is some vorticity there and can we use that mapping from
vortices to braids to get an energy? Self-energy"*. "cork" is read as **quark**.

## 1. Short answer

1. **The corpus mass computes zero self-energy for a closed loop's framing.** `def:mass-identity`
   uses the framing-corrected trace; a curl of either sign cancels exactly
   (`NucleonCurlFramingCancels.lean`, PR #9628; owner ruling 2026-11-27). What is left for one
   unknotted loop is its loop value (quantum dimension), which the Markov normalisation sets to 1,
   so `c·ln(1) = 0` under the energy bridge. The neutrino (unknot) and each quark loop of `β_Bor`
   (each component is an unknot) get the same value.
2. **The canonical words carry no self-framing on quark or neutrino loops anyway** (E1): the
   neutrino and all three `β_Bor` components have self-writhe 0, and `β_Bor` has all pairwise
   linking 0. Only the electron (`f = +1` on its 2-strand component) and muon (`f = −1`) carry
   self-framing, and the mass removes it.
3. **The vortex route needs a core length.** The Coulomb and Biot–Savart self-energies of a loop
   depend on `a/R` and diverge like `2 ln(R/a)` (E4). The q-Kelvin blocks name a core radius `a_q`
   but no block defines it. Taking `a` from data would be an empirical input.
4. **There is one finite, scale-free loop self-energy: the Möbius energy.** It subtracts the
   arc-length singularity instead of a core: exactly `4` for a round loop of any radius (E3). The
   corpus already identifies its diagonal (contact) term with the Jones polynomial
   (`lem:jones-mobius-diagonal`), but that identification is **not formalised** (the Lean only
   rearranges given hypotheses). Being scale-free, it has energy dimension zero: it is a shape
   energy, not a Coulomb energy (which needs `1/length`). For an unknot it gives the same value
   (round minimum 4, Jones 1) to the neutrino and to every quark loop.
5. **No defined candidate separates neutrino from quark loops, or u from d**, except through a
   charge weight `Q²`, which is an extra input (the owner ruled the `qᵢ` must be derived,
   2026-11-22).

## 2. Candidate self-energies and their status

| candidate | definition | status | neutrino vs quark |
|---|---|---|---|
| framing / ribbon twist | `f·ln θ_V`, `f` = self-writhe | **derived to be 0** in the corpus mass (curl cancellation); `f = 0` on these loops anyway | both 0 |
| loop value | `c·ln d_V` (Markov-normalised `d = 1`) | defined; `c` (the bridge constant) not derived | both 0 |
| Jones contact term | `C(ϱ) = J_K(q)` | **conjecture-level**: stated in `lem:jones-mobius-diagonal`, not formalised | both `J = 1` |
| Möbius energy | O'Hara / FHW, arc-length subtraction | classical, finite, scale-free; `= 4` for a round loop | both min 4 |
| vortex line energy | `½ρΓ²R(ln(R/a) + const)` with `Γ → Γ_q = [j]_q[j+1]_q` | **undefined**: needs core `a` (empirical) | differ only via `Γ` |
| Coulomb self-energy | `(Q²/4πR)·2 ln(4R/a)` | **undefined**: needs core `a` | `Q_ν = 0`; u, d by `Q²` |

## 3. Bearing on the n−p EM gap (PR #10962)

PR #10962 names strand self-energy as one candidate for the missing 0.21–0.93 MeV. Two exact
facts (E6):

* For any strand charges `a` (u) and `b` (d), uud → udd moves `ΣQᵢ²` and `Σ_{i<j}QᵢQⱼ` by the
  **same** amount, `b² − a²` (`−1/3` at SM charges). So a `Q²` self term has the same charge factor
  as the pair term, and the total is `(1 + r)·E_pair`, `r` = self coefficient / pair coefficient.
* For an abelian twist `θ_Q = x^{Q²}`, balancing (`θ_{a⊗b} = M θ_a θ_b`) gives `M = x^{2ab}`, so
  `r = 1/2` for **log-twist** energies.

Window (E7, quoted #10962 numbers, nothing adopted): the band `[−1.30, −0.58]` MeV needs
`r ∈ [0.580, 2.542]`. The one structural value, `r = 1/2`, gives `−0.5505` MeV, **outside** the
band, and in any case it applies to twist logarithms, while #10962's pair term is a Coulomb sum,
and the twist enters only through framing, which is 0 on these loops and cancelled by the mass.
**So a strand self-energy cannot be credited with the gap on current evidence.** For the
Coulomb reading, `r` is a ratio of a pair distance to a core size: the same missing length.

## 4. Preregistered checks

| | claim | result |
|---|---|---|
| E1 | component sizes, self-writhe, linking for ν, `β_Bor`, e, μ, τ | held (all five) |
| E2 | curl cancels in the corrected trace | cited, PR #9628 (not re-run) |
| E3 | Möbius energy of a round loop `= 4`, scale-invariant | held (sympy exact; mpmath 4.0 to 45 digits) |
| E4 | Coulomb / Biot–Savart `R·E` depends on `a/R`, leading `2 ln(R/a)` | held; closed forms `−2 ln tan(θ₀/4)` and that minus `4 cos(θ₀/2)`, `θ₀ = 2 arcsin(a/2R)` |
| E5 | no block defines `a_q` or `L_q` as a function of `q` alone | **failed as written**: the grep found `L_q = L/(2π)` in `kelvin-dispersion-derivation-steps.md`. Read after the run (post hoc, E5b): that defines `L_q` from the physical length `L`, not from `q`; no block defines `a_q`. The substance stands; the mechanical check did not |
| E6 | `Δ ΣQ² = Δ ΣQQ = b² − a²`; balancing `r = 1/2` | held |
| E7 | window `r ∈ [213/367, 933/367]`; `r = 1/2` → `−0.5505` MeV, outside | held |

Harness fixes between run 1 and run 2 (run 1 kept as `run1_harness_bugs.out.txt`): E3 and E4
numerical cross-checks lost digits at 50 dps near the singular endpoints (raised working precision;
the exact sympy values were already correct); the E5 grep matched `\lambda_q` (added a left word
boundary). No expectation was changed.

## 5. Obstructions, plainly

* **Core length.** Every vortex or Coulomb self-energy of a thin loop needs a core size; the
  corpus has none derived. This is the same missing length as #10962's cell length, one level down.
* **Scale-free means dimensionless.** The only finite scale-free candidate (Möbius / Jones contact)
  has no `1/length`, so turning it into MeV needs the energy unit `E₀` of the `c·ln τ` bridge,
  whose constant is not fixed (2026-12-03 energy-bridge vetting).
* **Flavour blindness.** Every defined candidate gives identical values on unknotted loops; a
  neutrino/quark or u/d difference must come from the strand's representation or charge label,
  which is not yet derived.

## 6. What would move this

* A derivation of the loop's representation label (charge as a colour of the strand) from the
  γγ construction, giving `d_V ≠ 1` or a twist on a loop that the mass does not cancel.
* Formalising `lem:jones-mobius-diagonal`'s identification `C(ϱ) = J_K(q)` (currently a caveat).
* A derived core size `a_q` (or a reason the Möbius regularisation, not a core, is the right one).

Coordinates with #10962 (EM n−p), #10967 (chiral holonomy). No duplication: neither computes
loop self-energy.

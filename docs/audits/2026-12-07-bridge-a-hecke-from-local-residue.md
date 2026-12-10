# Bridge A: what the masses need is smaller than P1–P3

**Date:** 2026-12-07 · **Base:** main `c7db7d4bd` · structural gap 9 of the 2026-12-07 gap audit
**Lean:** [`QOU/MassTheory/BridgeAHeckeFromLocalResidue.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAHeckeFromLocalResidue.lean)
**Earlier:** [`2026-11-15-bridge-a2-lagrangian-kz.md`](2026-11-15-bridge-a2-lagrangian-kz.md),
[`2026-12-03-triple-collision-residue-eigenvalue-route.md`](2026-12-03-triple-collision-residue-eigenvalue-route.md),
[`2026-12-03-deligne-global-kz-proposal-vet.md`](2026-12-03-deligne-global-kz-proposal-vet.md)

No measured value enters anything here.

## 1. The gap as stated

The gap audit says: conjugacy of KZ to Jimbo is proved given P1–P3, but P1–P3 are open, so
"the Hecke algebra the masses use is posited, not derived from the Lagrangian". The open pieces
listed on 2026-12-03 are P2 for `n ≥ 4` (triple-collision residues, general matrix case),
`KZPullbackGenerators` for `n = 3`, regularity at infinity, and P1 itself (nothing in
`def:categorical-lagrangian` mentions `Conf_n`).

## 2. Two statements under one name

Bridge A has been used for two different statements.

| | Statement | Frame-dependent? | Consumed by a scored row? |
|---|---|---|---|
| **BA-KZ** | the action's `∇` equals `∇_KZ` (on the nose, or up to gauge) | yes (on the nose) | no |
| **BA-Hecke** | the monodromy generators satisfy the Hecke presentation (`HeckeMonodromy`) | no | yes: every Markov-trace mass |

The masses use the Markov trace on `H_n(q)`. That trace is defined on the algebra, so the masses
need BA-Hecke only. P1–P3 were introduced to prove BA-KZ, which implies BA-Hecke through
Drinfeld–Kohno. BA-Hecke has a much shorter route.

## 3. BA-Hecke from P1 and one local condition

**Claim.** Suppose

* **(P1)** the action defines a flat connection on the trivial bundle `V^{⊗n}` over `Conf_n`,
  equivariant for `S_n` (so it descends to `Conf_n / S_n`), and
* **(L)** at one generic point of each diagonal `z_i = z_j` it has a logarithmic pole whose
  residue is `α + βP_{ij}`, with `P_{ij}` the flip of the two colliding factors and
  `2β ∉ ℤ ∖ {0}`.

Then the half-monodromies, divided by the scalar `e^{πiα}`, satisfy the Hecke presentation with
`q = e^{πiβ}`.

**Proof.**

1. *Braid and far commutation.* A local system on `Conf_n / S_n` is a representation of its
   fundamental group, which is `B_n` (Artin; Fox–Neuwirth 1962). So the half-monodromies satisfy
   the braid relations and far commutation with no condition on the residues.
2. *Quadratic, locally.* Near a generic point of the diagonal the pole is logarithmic and
   non-resonant, so a local holomorphic gauge brings `∇` to `d + R₀ dlog(z_i − z_j)` with `R₀`
   constant (Levelt 1961; Deligne 1970, II.1). Averaging over the swap makes the gauge
   equivariant. The half-monodromy is then conjugate to `P · exp(πi R₀)`, and
   `exp(πi(α + βP)) = a + bP` with `a ± b = e^{πi(α ± β)}`.
3. *The algebra* (Lean, sorry-free):
   * `halfMonodromy_quad`: `P² = 1` gives `(τ − (a+b))(τ + (a−b)) = 0` for `τ = P(a + bP)`.
   * `conj_quad`: the same quadratic holds for every conjugate `uτu⁻¹`, so for the
     half-monodromy at any base point.
   * `hecke_quad_of_eigen`: with `a + b = cq`, `a − b = cq⁻¹`, `c = e^{πiα}`, the element
     `c⁻¹τ` satisfies `σ² = (q − q⁻¹)σ + 1`, which is the field `HeckeMonodromy.quad`.
4. Dividing every generator by the same scalar `c` keeps the braid relations, so all three
   fields of the presentation hold. ∎

## 4. What this removes from the open list

| Item | Needed for BA-Hecke? | Why |
|---|---|---|
| P2 constancy of residues (Arnold class) | **no** | only the local normal form at one point is used |
| P2 (c), triple collisions, `n ≥ 4` | **no** | no point of a triple collision is used |
| Reeb invariance, regularity at infinity | **no** | no global form of `∇` is used |
| `KZPullbackGenerators` (`n = 3`) | **no** | braid relations come from `π₁`, not from KZ |
| Drinfeld–Kohno, Deligne full faithfulness | **no** | no comparison with KZ is made |
| `α ∈ ℤ` (2026-11-15 audit, P3 item 4) | **no** | `e^{πiα}` is a character of `B_n`, absorbed by the writhe normalisation |
| P1 | **yes** | it is what makes the half-monodromies a `B_n` representation |
| pair-locality of the residue at one point | **yes** | it gives exactly two eigenvalues |

One point is enough: by `TripleCollisionResidueConstant` (and flatness, which makes the residue a
parallel section along the diagonal), the conjugacy class of the residue is the same at every
point of a connected diagonal.

**What stays open after this note.** One postulate: *the action defines an `S_n`-equivariant
flat connection on `V^{⊗n}` over `Conf_n`, with a logarithmic pole along each diagonal and a
pair-local residue there.* That is P1 plus the local half of P3. Whether the Lagrangian supplies
it is the remaining structural question; the analytic items (P2, triple collisions, infinity,
`KZPullbackGenerators`) leave the critical path and stay relevant only to BA-KZ.

**What this does not do.** It does not show that the *value* of `β` is fixed by the action. It
shows that, once the action gives a two-eigenvalue pair residue, the Hecke relation follows, with
`q` read from that residue. Nor does it identify the representation with Jimbo's; the trace does
not need that.

## 5. A side remark on P1: the bundle is trivial

The 2026-11-15 audit left open whether the algebraic bundle that Riemann–Hilbert produces on
`Conf_n` is trivial in rank `> 1`. It is, in every rank `≥ n + 1`, which covers `V^{⊗n}`
(`dim V^{⊗n} = N^n ≥ 2^n ≥ n + 1`):

* `Conf_n = Spec R`, `R = ℂ[z_1, …, z_n][Δ⁻¹]`, `Δ = ∏_{i<j}(z_i − z_j)`.
* Localisation (Quillen 1973): `G_0(ℂ[z]) → G_0(R)` is onto. For regular rings `G_0 = K_0`, and
  `K_0(ℂ[z]) = ℤ`. So `K_0(R) = ℤ`: every projective `R`-module is stably free.
* Bass cancellation (Bass 1964): a stably free module of rank `> dim R = n` is free.

Not formalised (Mathlib has neither theorem). It is off the BA-Hecke route of §3, which takes the
trivial bundle as part of P1; it matters only if P1 is instead obtained from the braiding by
Riemann–Hilbert.

## 6. Literature

* **Levelt 1961**, *Hypergeometric functions* (local normal form of a non-resonant logarithmic
  pole); **Deligne 1970**, *Équations différentielles à points singuliers réguliers*, LNM 163,
  II.1 and II.5. Used in §3 step 2.
* **Fox–Neuwirth 1962**, *The braid groups*, Math. Scand. 10; Artin's presentation. Used in §3
  step 1.
* **Kohno 1987** and **Drinfeld 1990**: the BA-KZ route; not used here.
* **Bass 1964**, *K-theory and stable algebra*, Publ. IHÉS 22; **Quillen 1973**, *Higher
  algebraic K-theory I*, LNM 341. Used in §5.
* **Schlesinger 1912; Jimbo–Miwa–Ueno 1981**: isomonodromic families are flat logarithmic
  connections on configuration space whose residues vary along the diagonals (generally as
  transcendental functions such as Painlevé VI). So flatness and log poles alone do not force
  constant residues; the general `n ≥ 4` case of P2 (c) is a question about rational solutions,
  in a given frame. That is a further reason to keep it off the critical path.

None of these is held in `library/`. Corpus grep for "half-monodromy", "Levelt" and
"Schlesinger" in `folio/` and `docs/`: the local formula `σ = P · exp(iπP/κ)` is already in
[`2026-12-06-g2-kz-gauge.md`](2026-12-06-g2-kz-gauge.md), for the KZ connection itself. No earlier
statement was found of the reduction in §3, that the Hecke presentation needs P1 and the local
residue only, not P2 or Drinfeld–Kohno.

## 7. Proposed follow-ups (owner's call; nothing here changes content)

1. Restate the Bridge A blocker list as one postulate (P1 + local pair residue) for BA-Hecke, with
   P2 and `KZPullbackGenerators` moved under BA-KZ.
2. An assembly theorem `heckeMonodromy_of_localResidue` that feeds the three lemmas into
   `HeckeMonodromy`, with the braid relations as a hypothesis named for `π₁(Conf_n/S_n) = B_n`.

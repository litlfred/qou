# Bridge A's P1 from the aether colimit

**Date:** 2026-12-08 · **Base:** main `0c251307f` · bean `qou-xp08` (structural gap 9)
**Lean:** [`QOU/MassTheory/BridgeAP1FromAether.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAP1FromAether.lean)
(sorry-free, no new axiom; axioms among `propext, Classical.choice, Quot.sound`)
**Earlier:** [`2026-12-07-bridge-a-one-postulate.md`](2026-12-07-bridge-a-one-postulate.md) (PR #13161),
[`2026-11-15-bridge-a2-lagrangian-kz.md`](2026-11-15-bridge-a2-lagrangian-kz.md) §P1,
aether colimit (PR #13145), aether network shunt (PR #13152),
`QOU/BraidsAndKnots/HeckeReebHolonomyLaplacian.lean`.

No measured value enters anything here. No content block changes. §5 is a proposal.

## 1. Result in one paragraph

P1 says the action's `n`-body sector is a factorizable local system on `Conf_n / S_n`. It has
three parts. **The algebraic part is now proved** from the aether colimit: level `n` of the
Temperley–Lieb tower `TL_∞ = colim TL_{n+1}(q + t)` carries the representation `σᵢ ↦ gᵢ = q − eᵢ`
of the Artin group, and every half-twist goes to the image of **one** two-body element under an
algebra map `TL_2 → TL_{n+1}`. The Hecke quadratic, and the two-idempotent shape that #13161
takes from Levelt–Deligne, follow from the loop relation `eᵢ² = (q + t)eᵢ`. **The topological
part is cited**: `B_n = π₁(Conf_n/S_n)` (Artin; Fox–Neuwirth) and the loop that rotates a cluster
once is the full twist `Δ²`. With it, the Reeb-loop holonomy of a cluster is `Δ²_k`, and on the
top channel it is `q^{k(k+1)}`. Drinfeld–Kohno is not needed for that reading. **One thing is
missing**: nothing in the corpus says that the action's `n`-body sector *is* level `n` of the
aether tower. That identification is the whole remaining content of P1.

## 2. Proved

All in `QOU.MassTheory.BridgeAP1FromAether`, over a commutative ring `K` with `q t = 1`.
`E i` is the generator `eᵢ` of `TLFin K (q + t) n` (`n` generators, `n + 1` strands).

| Statement | Lean |
|---|---|
| `gᵢ = q − eᵢ` has inverse `t − eᵢ` | `heckeGen_mul_inv`, `heckeGenInv_mul` |
| Hecke quadratic `(gᵢ − q)(gᵢ + t) = 0`, from `eᵢ² = (q+t)eᵢ` | `heckeGen_quad` |
| far commutation, braid relation, from the TL relations | `heckeGen_far_comm`, `heckeGen_braid` |
| with `u(q + t) = 1`: `Π₋ = u eᵢ`, `Π₊ = 1 − u eᵢ` complementary orthogonal idempotents and `gᵢ = qΠ₊ − tΠ₋` | `heckeGen_normalForm` |
| **P1, algebraic:** `BraidGroup n →* (TL_{n+1})ˣ`, `σᵢ ↦ gᵢ` | `monodromy`, `monodromy_σ` |
| **Cluster factorization:** `pairEmbed i : TL_2 →ₐ TL_{n+1}`, `e₀ ↦ eᵢ`, and `ρ(σᵢ) = pairEmbed i (g₀)` (one two-body element, trivial transport) | `pairEmbed`, `monodromy_local_factor` |
| the tower inclusion keeps `gᵢ`: a cluster's monodromy does not see the spectators added above | `incl_heckeGen` |
| the Artin full twist goes to `Δ² = (g₀⋯g_{n−1})^{n+1}` | `monodromy_fullTwist` |
| on the Jones–Wenzl projector `p_n`: `p_n gᵢ = q p_n`, so `p_n Δ² = q^{n(n+1)} p_n` | `jw_mul_heckeGen`, `jw_mul_heckeFullTwist` |

`#print axioms`: `heckeGen_quad` and `incl_heckeGen` use `propext, Quot.sound`. The others use
`propext, Classical.choice, Quot.sound`. No `Ring.inverse` in the new file, no field, no `exp`.

**Why the TL tower is the aether's.** #13145 defines the aether colimit as
`TL_∞ = colim_n TL_{n+1}(δ)` with a tracial Markov state (`MarkovColimitState.markovState_comm`).
#13152 proves that the Markov weights on its Bratteli diagram, the half-line, are forced to be
`[j+1]` at `δ = q + t` (`markov_weights_unique`, `tl_weights_unique'`), and that the aether
network is that half-line. So `δ = q + t` is the aether's loop value. The file uses nothing
beyond the TL relations at that value.

**What this changes in #13161.** Both of its cited inputs lose their role on this route. The
braid relations come from the TL relations, so Artin is needed only to read `B_n` as
`π₁(Conf_n/S_n)`, not to prove anything. The quadratic comes from the loop relation, so the
Levelt–Deligne normal form is not needed: `heckeGen_normalForm` gives its shape directly, with
`c = 1`.

## 3. Cited, not formalised

| Input | Use | Source |
|---|---|---|
| `π₁(Conf_n(ℂ)/S_n) = B_n` | the representation above is the monodromy of a local system on `Conf_n/S_n` (the associated bundle of the universal cover) | Artin 1925; Fox–Neuwirth 1962 |
| the loop rotating a cluster of `k+1` points once about its centre, far from the rest, is `Δ²_k`, and `Δ²` generates the centre of `B_{k+1}` | the Reeb loop of a cluster has holonomy `ρ(Δ²_k)` | Chow 1948; Kassel–Turaev 2008, ch. 1 |

There is no `Conf_n` or `π₁` in the tree, so both stay cited. Neither is a physical input.

**The geometric reading of the Reeb Laplacian.** `HeckeReebHolonomyLaplacian` says its Murphy
elements are relative full twists, `Δ²_{k+1} = Δ²_k · L_{k+1}`, and its docstring leaves "`Δ²_k` is
the holonomy of the Reeb loop of a cluster" to Bridge A and Drinfeld–Kohno. On this route the
reading needs only the two cited facts above: the local system is the one built from `ρ`, so its
holonomy along the cluster's rotation loop is `ρ(Δ²_k)` by construction. Drinfeld–Kohno would be
needed only to identify this local system with the KZ local system of a connection, which is the
analytic half of Bridge A (P3), not P1. On the top channel the value is `q^{k(k+1)}`
(`jw_mul_heckeFullTwist`), which is `Π_{j≤k} q^{2j}`, the product of the Murphy eigenvalues
`L_j ↦ q^{2c_j}` on the one-row shape. Not done here: feeding `heckeGen` into
`HeckeGeneratorsBelow` (that file is over a field).

## 4. What is missing, exactly

**The identification.** `def:categorical-lagrangian` is an endomorphism of one object `A`. It
assigns no state space to `n` points. P1 needs:

> the `n`-body sector of `ℒ_q` is `End(V₁^{⊗n})`, level `n` of the aether colimit `TL_∞`,
> with `V₁` the generating object.

Everything after that line is proved (§2) or cited topology (§3). There are two ways to get it.

1. **As a definition.** Define the `n`-body sector of the action as level `n` of the aether
   colimit. P1 then holds by §2 and §3, and the postulate class of #13161 has an instance on the
   aether tower (one step remains: a `MarkovTrace` on `TL_∞` with `g = c⁻¹ρ(σ)`, which is the
   `MarkovTower` link #13152 lists as open).
2. **As a consequence of the aether conjecture.** The aether-colimit verdict states as conjecture
   that the Frobenius–Hopf aether is the coend of the category the networks generate, and the
   Karoubi plan (milestones M4 onward, after #13145) aims at `Karoubi(TL) ≃ Rep U_q(𝔰𝔩₂)`. If
   `def:frobenius-hopf-aether`'s braided category `C` is `Karoubi(TL)` at `V₁`, the
   identification follows, and Bridge A's postulate is no longer a separate assumption: it is
   that conjecture.

**Scope.** This covers the `𝔰𝔩₂` sector, where the producers' weights are `[j+1]`
(`markov_fn = qint(j+1)` in `tetrahedral_3d_simplicial_binding.py`, Tier 1 of #13161 §6). The
colour sector (`𝔰𝔩₃`, three-row Hecke) is not a TL quotient. The same argument needs the
`𝔰𝔩₃` quotient of the Hecke algebra (the `A₂` web relations) in place of TL. That is not done.

**What P1 does not need.** No value of `q`, no measured quantity, and no Sugawara relation. The
Sugawara/Ward-identity gap of #13161 §4(b) concerns deriving the eigenvalues from a connection
(P3). On this route the eigenvalues are those of the aether's TL tower.

## 5. Proposal (not applied)

Option (1) of §4 is a content decision for the owner: it would add one sentence to the Bridge A
conjecture block proposed in #13161 §5, making P1 a theorem from the aether colimit plus cited
topology, and leaving as the only postulate the identification of the action's `n`-body sector
with the aether tower (option 1) or the aether-coend conjecture (option 2).

## 6. Literature

* **Artin 1925**, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4; **Fox–Neuwirth 1962**, *The braid
  groups*, Math. Scand. 10.
* **Chow 1948**, *On the algebraical braid group*, Ann. Math. 49: the centre of `B_n` is generated
  by `Δ²`.
* **Kassel–Turaev 2008**, *Braid Groups*, GTM 247, ch. 1: configuration spaces, the full twist.
* **Jones 1983**, *Index for subfactors*, Invent. Math. 72; **Jones 1987**, *Hecke algebra
  representations of braid groups and link polynomials*, Ann. Math. 126: `g = q − e` and the
  braid representation of the TL tower.
* **Goodman–de la Harpe–Jones 1989**, *Coxeter Graphs and Towers of Algebras*, MSRI 14.
* **Kohno 1987**; **Drinfeld 1990**: needed only for the analytic identification with KZ.

The corpus grep (`folio/`, `docs/`; "n-body sector", "Conf_n", "aether colimit", "TL_∞",
"Reeb loop") found the P1 hypotheses of `BridgeAStokesNBody` and `BridgeAP2Regular` (which take
P1 as given) and no statement identifying the action's `n`-body sector with the aether tower.

## 7. Not done

* No content block, ACCURACY.md, computation or bean status changed.
* No `MarkovTrace` instance on `TL_∞`, so no instance of `BridgeAFactorizableAction` yet; that
  needs #13161 and the `MarkovTower` link of #13152.
* `𝔰𝔩₃` colour sector.
* Topology of `Conf_n` (cited).

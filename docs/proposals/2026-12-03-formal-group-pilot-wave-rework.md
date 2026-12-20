# Proposal: rework the exposition with formal groups early and a pilot-wave reading

Status: **proposal only.** No content block changes until the owner approves. It is built
only from what survived the review (`review.md`), and it uses the photon form
`γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`.

## Why

A reader of the current paper meets the Hecke traces (Structural Mechanics), Bring's surface,
the jet tower (Foundations, `lifting-and-descent`) and Madelung/Nelson (Dynamics) as separate
modules. The discussion's one durable idea is that a single object ties them together: the
**formal group of the aether** and its trace shadows. Putting that object early lets every
later chapter say which layer it works in, and lets the trace-only no-go results read as
theorems about that object rather than as failed fits.

## 1. A formal-group section in Foundations (new, about 4 pages)

Place it in `models-of-qous` after the axioms, or at the head of `lifting-and-descent`.

1. **The object.** Take the base ring `R[[h]]`, with `h = q − q⁻¹` a formal deformation
   parameter, and the completed unit group `Ĝ_n = H_n(R[[h]], q)^×`. Specialising to a
   number `q₀` comes later, at the archimedean wall.
2. **The photon is a tangent vector.** *Superseded (2026-12-14, issue #14247): the tangent space of `Ĝ_n` at `1` is all of `H_n`, not `W₁`; `W₁` is tangent only to the photon slice `1 + W₁`, which is not a subgroup and is not conjugation-stable. See `prop:photon-gauge-blind-readout` and the sibling proposal `2026-12-03-exposition-rework-formal-groups-pilot-wave.md`, Move 1.* Original text: `W₁ = span{σ₀, σ₁, σ₀σ₁⁻¹}` and the photon chart is
   `γ = 1 + w` with `w ∈ W₁`. The weights `(φ₀, φ₁, φ₀₁)` are the three 1-jet coordinates
   (`m/m² = W₁*`). The k-photon filtration `F_k` is dual to the jets `J^k = O(Ĝ)/m^{k+1}`
   (Demazure–Gabriel distributions). *Status: framework. The duality map still has to be
   written down precisely before it is stated as a proposition.*
3. **Rulings 102/104 in this language.** The brane tower `T(A) = Sym_A Ω¹` is the jet tower.
   It has no Frobenius pairing: `Sym` has no top socle, so there is no level-wise
   self-duality and no ambidexterity. `lem:descent` uses only the conditional expectation
   `E = ℓ∘r`. Say this once, here, so later chapters do not reach for duality the tower does
   not have.
4. **Two involutions.** One is the Nakayama twist `ν`, R-linear: `τ(ab) = τ(bν(a))` and
   twisted ambidexterity. The other is the bar involution `‡`, `q ↦ q⁻¹`, `σ ↦ σ⁻¹`, which
   is particle ↔ antiparticle. They satisfy `‡∘ν = ν⁻¹∘‡` (Lean `nu_dag`, already on main).
   The Hopf coproduct and the Frobenius coproduct are named separately.
5. **First structural theorem: a trace is a character of the formal group.** Any trace is
   additive on the formal group law (`trace_bch3`, this PR), so a trace-only binding
   functional cannot see interaction. This is the clean form of `BondScaleUniversality` and
   motivates the non-trace ingredients the nuclear chapters need. Pair it with Jimbo's
   Schur–Weyl blindness: `H_n(q)` cannot see `T₃`.
6. **The Borromean core as a two-photon product.** `V³ = γ(0,0,qh)·γ(0,0,−q⁻¹h)` (on main).
   Over ℚ(q) the factorisation ideal has 8 points: the corpus pair plus one irreducible
   S₆ sextic (audit §11.2). State the term-wise-neutral uniqueness theorem (on main).
   Mention ℚ(q)-rational uniqueness only as a computer-algebra fact until it is in Lean.

## 2. A pilot-wave reading of the Dynamics part (reframe, no new physics)

In `stochastic-mechanics` and `fluid-dynamics`, add one framing section that names two
layers, and label it as a **reading**, not a derivation:

- **Guiding layer:** the trace shadows `Π₀(ψ) = tr(ψ)` and `Π₁(ψ)(w) = tr(ψw)` as cochains on
  the DEC complex of Bring's surface (V, E, F = 30, 60, 24). Theorems available: the Hodge
  split with dim H¹ = 8 and the energy, enstrophy and harmonic-circulation identities
  (`DECNavierStokes.lean`), and the exact discrete chain rule with the logarithmic mean
  (`LogMeanChainRule.lean`, this PR). The chain rule is what makes `div(ρ u_osm) = ν Δρ`
  exact on a finite mesh.
- **Excitation layer:** braid words and formal-group elements `exp(w)` that ride on the
  guiding layer.
- **Say plainly what is not claimed:** no Bell/CHSH violation is shown, measurement collapse
  is not derived, and `nelson_consistency` is the scalar identity `ℏ_q²/2 = 2ν_q²`. The
  leading order in `q − 1` is Euler, not Navier–Stokes (`nuQ_one_add_le`).

## 3. Smaller exposition fixes

1. **Conditioned or unconditioned trace.** In `mass-theory`, add a convention box: every mass
   functional says whether it is `tr(eO)` or `tr(eO)/tr(e)`. A Schur-element factor such as
   `q^{±3}` cancels from conditioned quantities (`normalized_expectation_smul`, this PR).
2. **Schur elements.** Wherever `H₃` Schur elements are tabulated, use the balanced-convention
   values `c_(3) = q³[2][3]`, `c_(2,1) = [3]`, `c_(1³) = q⁻³[2][3]` (this PR's Lean).
3. **Energy charts.** In `ACCURACY.md` and the binding-error-budget prose, say that
   `E_osc = E₀/ℏ_q` by definition (`eOsc_div_eZero`, this PR). The ratio 10.09 is not a fit
   and not a discovery.
4. **β-decay.** Report the `Q_β` energy miss (factor 2.4) and the τ_n rate miss separately.
5. **Holography/CFT language.** "Holographic principle" no longer appears in any `.md` block
   on main; the jet-prolongation prose is already in that state. Keep it so: the colim/lim
   duality is Cartier jet/arc duality, not AdS/CFT.

## Follow-ups (not in this PR)

- A Lean proof of ℚ(q)-rational uniqueness of the corpus factorisation: a certified no-root
  or irreducibility proof for the sextic.
- A Lean check of the modular-framed algebra `⟨H₆, F₁…F₆⟩` commutation claims (A2).
- The S₅-module structure of `H¹(Bring)` (E5): `2·V` or `V ⊕ V′`?

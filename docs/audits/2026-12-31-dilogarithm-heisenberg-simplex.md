# The correct statement behind `conj:topological-mass-dilogarithm`: a Heisenberg multiplicative integral over a simplex (2026-12-31)

**Owner, verbatim:** "try to find correct". This was the reply to a card on `conj:topological-mass-dilogarithm` that offered "state the limit", "Recycle Bin" or "leave". Swarm manager #2 proposed a candidate, checked by hand only; this audit proves or refutes it. No content block changes. A proposed replacement text is given in §5, for an owner card.

## Literature and corpus

- **On main:**
  - `prop:crossed-module-inertia-central`: the inertia of a crossed module is central, and two surface holonomies with the same boundary differ by a central element.
  - The qou-8p6w G2/G3 audit (`docs/audits/2026-12-31-qou-8p6w-g2-g3.md`): under the corpus crossed module INN(G_q), with injective feedback, the multiplicative integral over a closed surface E_i is 1, so the conjecture as stated fails there.
  - `prop:mtower-radial-trace-log`: −Li₂^q(−x) is the symmetric Jackson integral of ln(1+t)/t.
- **Classical source:** Hain 1994, *Classical Polylogarithms* (`folio/references/hain1994.json`), describes the dilogarithm through the Heisenberg (depth-two unipotent) quotient of the fundamental group of ℙ¹ ∖ {0, 1, ∞}. Ramakrishnan's regulator via the Heisenberg group (`ramakrishnan1989`) and Deligne's tangential base points are the standard background. The statement in §2 is a known classical fact, written out here as a Yekutieli multiplicative integral. It is a citation, not a new derivation.
- The coupling to Minhyong Kim's connection A dz/z + B dz/(z − 1) (math/0409456 §3) is the same object, with z ↦ −z.

## 1. The algebraic core (Lean, no `sorry`)

Lean file: `QOU/LiftingDescent/HeisenbergIteratedIntegral.lean`. It works over any commutative ring. The Heisenberg group is written as triples, with (a,b,c)·(a′,b′,c′) = (a+a′, b+b′, c+c′+ab′).

| Lean name | statement |
|---|---|
| `hmul_comm_central` | the commutator of (a,0,0) and (0,b,0) is the central element (0,0,ab): the holonomy round a rectangle is a central area |
| `prod_steps` | the ordered product of steps (aᵢ, bᵢ, 0) is (Σaᵢ, Σbᵢ, Σ_{i<j} aᵢbⱼ): its central coordinate is the discrete iterated sum, the Riemann sum of ∫∫_{s<t} a(s) b(t) |
| `hmul_hinv` | the inverse is correct |

Checked with lean-direct: Lean 4.35.0, `LEAN_NUM_THREADS=1`, `-DautoImplicit=false -s 65536`. Exit 0. Axioms: propext only. The passage from Riemann sums to integrals is ordinary analysis and is not formalised.

## 2. The classical statement (q = 1): proved by hand

**Setup.**
- Let 𝔥 be the real Heisenberg Lie algebra spanned by e₀, e₁ and e₀₁ = [e₀, e₁], with e₀₁ central, and let H = exp 𝔥.
- Take the crossed module INN(H) = (H, H, Ad, id). This is the same type as the corpus's INN(G_q), with the group changed.
- On the (s,t)-plane, let α = e₀ dt/t + e₁ ds/(1+s).
- For 0 < z < q, let Δ_z = {0 < s < t < z}, a closed disc with boundary.

**Fake curvature forces β.**
- dα = 0, and ½[α∧α] = [e₁, e₀] (ds/(1+s)) ∧ (dt/t) = −e₀₁ ω, where ω = ds∧dt/((1+s)t).
- Vanishing fake curvature, F_α − Φ(β) = 0 with Φ = id, therefore forces β = −e₀₁ ω. Nothing is chosen.
- β is central. So Yekutieli's twisted multiplicative integral over Δ_z is the exponential of an ordinary integral:

  MI∫_{Δ_z}(α, β) = exp(−e₀₁ ∫_{Δ_z} ω).

**Value.** By Fubini, ∫_{Δ_z} ω = ∫₀^z (dt/t) ∫₀^t ds/(1+s) = ∫₀^z ln(1+t)/t dt = −Li₂(−z). So the central coordinate of the multiplicative integral is Li₂(−z), that is, ∓(−Li₂(−z)). The sign is fixed by the orientation (ds∧dt against dt∧ds) and the ordering convention. That is a convention to state, not a free parameter.

Checked at z = 1/2, 50 digits: −Li₂(−1/2) = 0.44841420692364620244, and the quadrature of ln(1+t)/t agrees to all printed digits.

**Stokes.**
- By Yekutieli's 2-dimensional Stokes theorem and `prop:crossed-module-inertia-central`, the multiplicative integral equals the holonomy of α round ∂Δ_z.
- The diagonal edge s = t carries the one-variable form e₀ dt/t + e₁ dt/(1+t). This is the depth-two Knizhnik–Zamolodchikov connection on ℙ¹ ∖ {0, −1, ∞}, so the boundary holonomy contains the KZ path holonomy from 0 to z. By `prod_steps` in the limit, its e₀₁ coordinate is the iterated integral above.
- **Cut-off needed.** The edge s = 0 carries e₀ dt/t, which is singular at t = 0. The surface integral converges (the integrand ln(1+t)/t is bounded near 0), but the boundary holonomy needs a regularised, tangential base point at t = 0 (Deligne). Yekutieli's theorem applies to the cut-off simplex {ε < t}; letting ε → 0, the surface side converges and the boundary side is the tangentially regularised holonomy.

**Verdict: the candidate is CORRECT at q = 1, as a statement about a simplex with boundary, the Heisenberg crossed module INN(H), and the depth-two KZ form.** It is the classical Heisenberg description of the dilogarithm (Hain 1994).

## 3. The q-version

Exact identities, termwise on the series, for |z| < q:

- **Jackson outer, ordinary inner** (the corpus slot functional): h Σ_{m≥0} ln(1 + z q^{−(2m+1)}) = Σ_n (−1)^{n+1} zⁿ/(n[n]_q) = −Li₂^q(−z). Proof: expand the log and sum the geometric series in m, using h q^{−n}/(1 − q^{−2n}) = 1/[n]_q. Checked numerically at q₀, 1.01 and 1.0001: equal to all printed digits.
- **Ordinary outer, q-inner** (the conjecture's own form): ∫₀^z ln_q(1+t)/t dt with ln_q(1+t) = Σ (−1)^{n+1} tⁿ/[n]_q, which gives the same series.

So −Li₂^q(−z) is the simplex integral of §2 with exactly one of the two integrations replaced by its symmetric Jackson version, in either order. **Proved:** both identities, as identities of convergent series. **Analogy only:** calling the mixed sum a "multiplicative integral". In the Jackson direction the product over the lattice points is a product of central factors, so its order does not matter. No Yekutieli-type theorem for a discrete/continuous mixed region is cited or proved here.

## 4. What the correct statement is not

- It is not about the pair (∇_A q, L∧F⁺) of an instanton connection.
- It is not over an exceptional divisor E_i: that surface is closed, and by G2 its multiplicative integral is trivial.
- It is not a mass or a part of a mass. The mass is the closed braid trace (`def:mass-identity`, rulings of 27–28 December).
- z is a free endpoint, not a quantity derived from a braid. Setting z = |V̂_i| would be an identification, not a derivation.
- The crossed module is INN of the Heisenberg group, not INN(G_q).

Whether this coefficient survives the closed trace that defines the mass is the separate dilogarithm test (draft #22259, test (ii)). A unipotent holonomy's trace sees only the dimension, so the expected answer there is that it does not.

## 5. Proposed replacement (owner card; not applied)

**Retire** `conj:topological-mass-dilogarithm` to the Recycle Bin (fsh-guts), with the G2 refutation as its reason. **Add** a new proposition, kind `proposition`, label `prop:dilogarithm-heisenberg-simplex-integral`, title "The dilogarithm as a Heisenberg multiplicative integral over a simplex", in the multiplicative-integration section:

> *Let $\mathfrak h$ be the real Heisenberg Lie algebra with basis $e_0, e_1, e_{01} = [e_0, e_1]$, $e_{01}$ central, $H = \exp\mathfrak h$, and let $(H, H, \mathrm{Ad}, \mathrm{id})$ be its inner crossed module. On the $(s,t)$-plane let $\alpha = e_0\,dt/t + e_1\,ds/(1+s)$, and for $0 < z < 1$ let $\Delta_z = \{0 < s < t < z\}$. Vanishing fake curvature forces $\beta = -e_{01}\,ds \wedge dt/((1+s)t)$, and*
> $$ \mathrm{MI}\!\!\int_{\Delta_z} (\alpha, \beta) = \exp\bigl(\mathrm{Li}_2(-z)\, e_{01}\bigr). $$
> *By the two-dimensional Stokes theorem this is the holonomy of $\alpha$ round $\partial\Delta_z$ with a tangential base point at $t = 0$; its diagonal edge carries the depth-two Knizhnik–Zamolodchikov connection of $\mathbb P^1 \setminus \{0, -1, \infty\}$.*

Plus a remark carrying the q-version (§3): one integration made symmetric-Jackson, which gives −Li₂^q(−z), and the explicit statement that this is an analogy at the level of multiplicative integration. The domain is stated as 0 < z < 1 for the classical case, so that the series converges on the real line without analytic continuation; |z| < q is the q-domain. The Lean shim would point to `HeisenbergIteratedIntegral` (the algebraic core), with the analytic limit cited (Hain 1994) rather than formalised.

**Free choices for the card:**
- (a) Retire the conjecture and add this proposition, or keep the conjecture's label and replace its body.
- (b) Where the proposition sits: the multiplicative-integration section of geometry-and-mass, or lifting-and-descent next to `prop:crossed-module-inertia-central`.
- (c) Whether to include the q-version remark.

**Default if the owner says nothing:** nothing in the paper changes.

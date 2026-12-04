# S-polynomial table for the particle braid words: findings

Date 2026-12-04. Criteria: [`PREREGISTRATION.md`](PREREGISTRATION.md) (committed first, `ee52b2db2`).
Code: [`spoly_particle_table_probe.py`](spoly_particle_table_probe.py) (the S-polynomial table;
output `result.json`, [`full-table.md`](full-table.md)) and
[`particle_relations_probe.py`](particle_relations_probe.py) (order-independent relations; output
`relations.json`). All exact over `ℚ(q)` or `ℚ(q)[φ]`; nothing evaluated at `q₀`, nothing
compared with a measured value. Lean: `QOU/StandardModel/ParticleSPolyRelations.lean`.

## Literature first

- Compositions (S-polynomials) of intersection and inclusion, and the Composition–Diamond lemma:
  Bokut–Chen, *Gröbner–Shirshov bases and PBW theorems*, arXiv:1502.06472 §2 (held,
  `library/arxiv-1502.06472v1`). The GS basis of `H₃` used here (`aa → ha+1`, `bb → hb+1`,
  `bab → aba`) is the standard one; Bokut and co-authors give GS bases for braid groups and
  Coxeter/Hecke presentations (Bokut–Chainikov–Shum 2007 is not held).
- No published source was found that reads S-polynomials **between particle words** as particle
  relations. The corpus has no earlier plan for this table (grep of `docs/`, `folio/`,
  `computations/`, `beans/defs/` and the project files, 2026-12-04). The nearest corpus work is
  `docs/audits/2026-11-21-electron-word-gs-interactions.md` (products with the photon, not
  compositions).

## 1. The S-polynomial table

11 particle elements (`V`, `γ(φ)`, `e⁻`, `e⁺`, `μ`, `τ`, `β_Bor`, `4₁`, `L₊`, `M`, `T₃`),
both orders of each pair: **120 compositions, 5 reduce to 0**.

| zero composition | why |
|---|---|
| `S(e⁻, e⁻)`, `S(e⁺, e⁺)` at `ab·a·ba` | `e⁻ = Δ`, and `Δ·σ₁σ₀ = σ₀σ₁·Δ` (`Δ` conjugates `σ₀ ↔ σ₁`) |
| `S(e⁻, L₊)` overlap and inclusion | `e⁻ = L₊·σ₀` |
| `S(τ, 4₁)` at `a[ba]` | `τ = σ₀·4₁` as words |

Four nonzero compositions are a multiple of one particle (R2):

| composition | equals |
|---|---|
| `S(e⁻, V)` at `ab·a·b` | `h·e⁻` |
| `S(4₁, e⁻)` at `b·a·ba` | `−h·T₃` (the trefoil word) |
| `S(τ, L₊)` at `ab·a·b` | `−h·T₃` |
| `S(e⁻, T₃)` at `ab[a]` | `−q²h/(q⁴−q²+1)·L₊` |

Content (R3): 99 of 115 nonzero compositions have content 1; the factors that occur are `h`,
`q⁴ − q² + 1 = Φ₁₂(q)`, `q`, `q²`. One composition has zero convention-D trace (R4):
`S(4₁, τ)` at `b·a·ba`.

**Caveat on the table itself.** An S-polynomial depends on the monomial order and on dividing by
leading coefficients. Most nonzero entries just restate the skein relation `σ − σ⁻¹ = h` (the
`h` contents). And since every braid word is invertible in `H₃`, completing any pair to a full
Gröbner basis gives the whole algebra. So the table's entries are not invariants. The relations
below are; they were read off the table and then checked without any order.

## 2. Order-independent relations (the useful output)

### 2a. Minimal linear relations among the words (at most 4 words; complete list)

Over `ℚ(q)`, with `1 + h² = (q⁴ − q² + 1)/q² = Φ₁₂(q)/q²`:

1. **Lepton–vertex relation** `(1 + h²)(e⁻ − τ) = h·V + h²·μ`.
   Four elements of a 6-dimensional algebra are generically independent, so this is not forced by
   counting. It ties the three charged-lepton words of the 2026-11-28 ladder to the photon vertex.
2. **Vertex cubic** `V³ = 1 + h²V − h²V²`, i.e. `β_Bor = 1 + h²(V − 4₁)`, equivalently
   `(V − 1)(V² + (1 + h²)V + 1) = 0`. The proton core and the figure-eight word are the cube and
   square of the vertex, and this is the vertex's minimal polynomial.
3. `Φ₁₂(L₊ − V) = q²h·T₃ − q²h²`: the skein relation `L₊ − V = hσ₀` combined with
   `T₃ = (1 + h²)σ₀ + h`. Nothing new.

### 2b. Products

`V² = 4₁`, `V³ = β_Bor` (by definition), `e⁻e⁺ = 1`, and two word identities that put the
ladder on the vertex: **`μ = σ₀³·V = T₃·V`** and **`τ = σ₀·V² = σ₀·4₁`**. So the muon is the
trefoil word times one vertex and the tau is one crossing times two vertices. Commuting pairs: `V, 4₁, β_Bor, M` pairwise, and
`e⁻, e⁺`. `e⁻²` is central (it is the full twist `Δ²`).

### 2c. Characters on the Wedderburn blocks (3), (2,1), (1³)

| word | `χ_(3)` | `χ_(2,1)` | `χ_(1³)` |
|---|---|---|---|
| `V` | 1 | `−Φ₁₂/q²` | 1 |
| `e⁻` | `q³` | **0** | `−q⁻³` |
| `e⁺` | `q⁻³` | **0** | `−q³` |
| `μ` | `q³` | `−(q²−1)Φ₃Φ₆Φ₁₂/q⁵` | `−q⁻³` |
| `τ` | `q` | `(q²−1)Φ₂₀/q⁵` | `−q⁻¹` |
| `β_Bor` | 1 | `−Φ₁₂(q⁸ − 2q⁶ − 2q² + 1)/q⁶` | 1 |
| `4₁` | 1 | `(q⁸ − 2q⁶ + q⁴ − 2q² + 1)/q⁴` | 1 |
| `L₊` | `q²` | `−1` | `q⁻²` |
| `M` | `q⁶` | `−Φ₁₂/q²` | `q⁻⁶` |
| `T₃` | `q³` | `(q²−1)Φ₃Φ₆/q³` | `−q⁻³` |

(`Φ₃Φ₆ = (q² + q + 1)(q² − q + 1)`, `Φ₂₀ = q⁸ − q⁶ + q⁴ − q² + 1`.) Checked:
`tr_D = Σ y_λ χ_λ` with `y_(1³) = 0`, `y_(2,1) = q²/(q²+1)²`, `y_(3) = (q⁴+1)/(q²+1)²`.

What the characters say:

- The one-dimensional blocks see only the writhe: `χ_(3) = q^w`, `χ_(1³) = (−q⁻¹)^w`. So `e⁻`, `μ`
  and `T₃` (writhe 3) are indistinguishable there, and all writhe-0 words are trivial there.
- **The electron is the only word in the list with `χ_(2,1) = 0`.** Under convention D its trace is
  carried by the trivial block alone, `tr_D(e⁻) = q³(q⁴+1)/(q²+1)²`.
- `Φ₁₂(q) = q⁴ − q² + 1` is the shared factor: it divides `χ_(2,1)` of `V`, `μ`, `β_Bor` and `M`,
  and is the coefficient `q²(1 + h²)` in relations 1 and 2. `M` and `V` have the same
  `(2,1)` character.
- `χ_(2,1)(μ) = χ_(2,1)(T₃)·χ_(2,1)(V)`.

## 3. What this does and does not establish

- Relations 1 and 2 and `μ = T₃V` are identities in `H₃(q)`, proved in Lean over any commutative
  ring (`lepton_vertex_relation`, `vertex_cubic`, `vertex_cubic_factored`,
  `muon_eq_trefoil_vertex`, `tau_eq_crossing_vertex_sq`). They are statements about the words, not about particles: every
  word–particle assignment is an ansatz.
- Nothing is wired as Derived and no number moves. Whether relation 1 has a physical reading (for
  example a lepton mass relation through `tr_D`) is not tested here; taking traces of relation 1
  gives `(1 + h²)(tr e⁻ − tr τ) = h tr V + h² tr μ`, an identity of rational functions, with no
  measured input.
- Scope: `H₃` only. Nucleon words on more strands (`nuc11_interleaved`, the nucleus chains) are not
  in the table.

# Chiral holonomy on the smallest nuclear cycles: what handedness can and cannot do

Date: 2026-12-03. Thread "Test chirality and torsion in nuclear energies".
Preregistration: `computations/probes/chiral_holonomy/PREREGISTRATION.md` (own commit, `db9b0885b`,
before the probe). Probe: `computations/probes/chiral_holonomy/chiral_holonomy_probe.py` →
`chiral-holonomy.witness.json`. Exact sympy, symbolic `q`, no energy scale, no measured value.
7 of 7 preregistered expectations held. Probe only: no Lean, no content block, no row. Scope (a)
except where an invariant is named.

## 1. Owner hypothesis, stated as a conjecture (not adopted)

**Conjecture (chiral holonomy energy).** The handed (mirror-odd) holonomy of the Hecke/braid
connection around cycles of the nuclear graph contributes an energy term missing from binding,
activation and rebound energies; it is odd under mirror (`σ ↦ σ⁻¹`, block scalars `q ↦ q⁻¹`), and
it separates pp / nn / np or the two orientations of the tetrahedron. Extension (owner): the
tetrahedron can store chiral energy in higher tower levels, to be released later.

## 2. What the corpus already has

| item | where | status |
|---|---|---|
| right-hand rule: `q > 1` fixes a right-handed clasp sign; mirror negates `h = q − q⁻¹`; `tr_q(Ř² − Ř⁻²) = q⁴ − q⁻⁴` | `prop:suq2-kirchhoff-gyrator-right-hand-rule`, `QOU/Core/Suq2NetworkElectrodynamics.lean` | sorry-free |
| a chiral holonomy already in the binding chain: the full twist (Murphy product `Φ_n`) acts on block `λ` by `q^{2c(λ)}`, giving `T(T+1) + n(n−4)/4` | G2 isospin twist, `QOU/Nuclear/IsospinCasimirTwist.lean` (PR #9660) | block scalar proved; that a nucleus contains `Δ²` is **G5, open** |
| balancing forces the isospin twist from the isospin braiding | `QOU/BraidsAndKnots/IsospinTwistFromBalancing.lean` | proved, JM spectrum as named hypothesis |
| handedness tied to isospin in the old production word: pp bond `σ`, nn bond `σ⁻¹` | `charge_symmetry_bond_probe.py` (witness: `L_nn/L_pp − 1 = 0.30`) | far above the derived p/n split; word superseded by the γγ rule (owner, 2026-11-15) |
| non-abelian Stokes on the aether connection | `docs/audits/2026-12-03-deligne-global-kz-proposal-vet.md` | needs P1–P3 (Arnold class, constant residues), **open** |

So the owner's "something chiral" is partly present already: the G2 twist is exactly a
mirror-odd holonomy (the full twist), with sign fixed by the right-hand rule. It is not wired,
because G5 and its energy scale are open.

## 3. Probe results (all preregistered, all held)

| | claim | result |
|---|---|---|
| E1 | every braid word (all 600 words of length ≤ 4 on `n = 3`, ≤ 3 on `n = 4`, with `σ` and `σ⁻¹`) has the same trace on the isospin weight spaces `T_z = μ` and `−μ` | 0 failures |
| E2 | with the quantum-trace weight `K^{⊗n}` the ratio between `μ` and `−μ` is `q^{4μ}`, the same for every word; mirror inverts it | 0 failures |
| E3 | triangle `σ₁σ₂` on the ³H/³He block (`T = ½`): `x² + x + 1`, pure cube roots of unity; on `T = 3/2`: `q²` | held |
| E3 | ⁴He ground block (`T = 0`, `(2,2)`): 4-cycle `σ₁σ₂σ₃` gives `(x−1)(x+1)`; all three tested faces give `x² + x + 1`; mirror the same | held |
| E4 | planar tetrahedral network (quantum 6j, 181 admissible labelings with twice-spin ≤ 3) is unchanged by `q ↦ q⁻¹` | 0 failures |
| E4 | framing: `Ř²` eigenvalues `q^{±2}` give `θ_{j=2}/θ_{j=0} = q⁴` by balancing, i.e. the Casimir `j(j+2)/2` in units of `ln q` | held |
| E5 | a chiral holonomy exists: the quantum trace of `σ₁³` is not bar-invariant, yet its traces on `μ` and `−μ` agree | held |

## 4. What this means

1. **Handedness of the braid connection cannot break charge symmetry.** E1 is Jimbo–Schur–Weyl
   duality: `V^{⊗n}_μ ≅ V^{⊗n}_{−μ}` as `H_n(q)`-modules (Jimbo 1986), so no element of `H_n(q)`,
   chiral or not, distinguishes ³H from ³He on a weight-space trace. This is a structural
   exclusion **for weight-space traces of `H_n(q)` elements**, invariant cited; it is not an
   exclusion of charge-symmetry breaking in general. The only mirror-odd quantity that is also odd
   in `T_z` is the Cartan factor `q^{4μ}` (E2), which is abelian, word-independent and
   charge-like. So the corpus's ΔB bottleneck (`hcs : χpp = χnn`) is not where a missing chiral
   holonomy would hide: a chiral term with charge-symmetry breaking must come from the Cartan
   (U(1)) part, the same place Coulomb lives, or from a word whose handedness is tied to flavour
   (the old `σ` / `σ⁻¹` assignment, already measured as too large).
2. **The ground blocks carry no chiral holonomy energy at nucleon level.** On the ³H/³He block and
   the ⁴He ground block every cycle holonomy is a root of unity, so `ln|holonomy| = 0` for both
   orientations. Chiral energy appears only on higher-isospin blocks (`T = 3/2` at `n = 3`:
   `±2 ln q` per triangle loop). This is the precise form of "stored in higher towers": a handed
   holonomy energy is present in excited isospin blocks and absent in the ground blocks, and its
   block dependence is the G2 Casimir `T(T+1)`.
3. **Left and right tetrahedra have equal planar value.** The two orientations differ only by
   framing twists `θ_j^{±1}`, whose log is `± j(j+2)/2 · ln q` and grows quadratically with the
   level. A framed tetrahedron can hold that energy; with `q > 1` its sign is fixed (right-hand
   rule). Releasing it needs a change of framing or of isospin block, which is where an
   activation or rebound path would see it. Within one block and one framing it cancels.

## 5. Derivable now, blocked, needs consent

* **Derivable now (done here, scope a):** items 1–3 for `n = 3, 4`. A general-`n` Lean statement
  of E1 (weight-space traces of `H_n(q)` are `μ ↦ −μ` symmetric) is a standard theorem and could
  be formalised; not done in this PR.
* **Blocked:** whether a nucleus's operator contains `Δ²` (G5); which level (`n = A` or `3A`); the
  energy scale of the chiral term (the G2 scale `κ = 2Λ ln q₀` rests on C9-Λ); a genuine
  non-abelian Stokes holonomy of the aether connection over the network needs P1–P3.
* **Needs the author's consent:** adding a content block or Lean statement for item 1 or 3;
  any Conditional row (a compiled Lean conjecture class first, per the 2026-12-03 rule).

## 6. Coordination

Not duplicated: quantum pressure (thread "quantum pressure", PR #10906), n–p kernel (#10923),
nuclear Q_β pieces (#10932), the edge-braid-algebra and nuclear-operator dictionary threads.
Item 1 is relevant to the binding thread's charge-symmetry item (#10932 §4 item 3): it supports
proving `χpp = χnn` for any flavour-blind word as a theorem.

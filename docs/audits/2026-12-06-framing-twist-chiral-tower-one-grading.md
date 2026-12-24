# Framing, twist, chiral step and q-tower: one grading, three roles (2026-12-06)

Requested by ofri. Scope (a): nothing is wired and no production weight is changed.
Probe: `computations/probes/framing_weights_one_grading/framing_grading_probe.py` (sympy exact
identities, mpf numerics at the proton pin q₀ = 1.1099785827513808 as a display value, witness
`framing-grading.witness.json`). Lean (generic commutative ring with `q` a unit, rational identities stated with denominators cleared and quotients by `Ring.inverse`; restated off `[Field R]` on 2026-12-07 for the base-ring ratchet; `lean`-direct exit 0, sorry-free, axioms
only propext/Classical.choice/Quot.sound; `inv_hecke` uses propext only):
[`QOU/Core/FramingGrading.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/FramingGrading.lean)
(`contentSum_four` = P1, `twist_eq_framing`, `inv_hecke` = P2, `zD_framing`, `zD_ratio`, `trace_inv`,
`qint_bar`, `jackson_ratio`) and
[`QOU/Core/QTetBarEven.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/QTetBarEven.lean)
(`tetEval_bar`). Not Lean-proved: P3 (the n = 3 Ocneanu weights, checked in sympy; the vanishing at
z_D is already `threeRow_eq_zero_of_jones_ocneanu`) and P4 (exact checks only). The `precision-gates.sh`
preflight could not run (`qou_substrate` does not import here).

## Literature first
Standard sources, **not re-read in this pass** (cited from memory, to be checked before any of it
reaches a content block): Kauffman–Lins, *Temperley–Lieb recoupling theory* (1994), already the
reference in `QTetrahedron.lean`; Turaev–Viro (1992); Kirby–Melvin (1991) for the ribbon element
θ_j; Costantino (2007) for 6j asymptotics against hyperbolic volume; Neumann–Zagier (1985) for the
π²/Q filling asymptotics. The library holds documents mentioning Kauffman (`grep -l kauffman
library/*/structure.json`) but `library/INDEX.md` returned no row for Kauffman, Turaev, Costantino
or Morrison, so the earlier request for the Morrison thesis is still unmet.

## 1. The hypothesis: framing, twist, chiral step and q-tower are one thing

**Answer: one central grading, played in three roles. Not one operator.**

Let C(λ) be the content sum of the Young diagram λ (an integer, q-free, mirror-even).

| object | what it is | mirror q → 1/q |
|---|---|---|
| Casimir / content sum C(λ), spin Casimir J(J+1) | integer grading | even |
| full twist Δ² on block λ = q^{2C(λ)} | central element, exp of the grading | odd (Δ² ↦ Δ⁻²) |
| ribbon framing θ_m = q^{m(m+2)/2}, m = 2·spin | the same exponential on SU_q(2) | odd (θ ↦ θ⁻¹) |
| chiral step σ ↔ σ⁻¹ | automorphism ι of the Hecke algebra, H(q) → H(1/q) | it **is** the mirror |
| Bratteli q-tower step n → n+1 | multiplies Δ² by q^{2·content of the added box} | odd |
| Tait-graph tower (`TaitGraphTower.lean`) | integer Laplacian determinants, one edge per step | no q at all |
| fold-ribbon readout (σ₀σ₁⁻¹)^m | alternating chirality, exponent sum 0 | even (amphichiral) |

### Proved
* **P1 (framing = twist up to an n-dependent scalar).** For two-row λ = (n−k, k), m = n−2k:
  `2·C(λ) = n(n−1)/2 + m(m+2)/2 − 3n/2`.
  Hand proof: C = [(n−k)(n−k−1) + k(k−3)]/2; substitute k = (n−m)/2 and expand. Verified exactly
  for 439 shapes, n ≤ 40 (`content_identity`). Hence Δ²|_λ = q^{n(n−1)/2}·θ_m / θ₁ⁿ, where
  σ = q^{1/2}·R (the Hecke normalisation) accounts for the factor q^{n(n−1)/2}. Inside a fixed n,
  twist and framing differ by one scalar that does not depend on the block. At n = 2, J = 1:
  q² = q·q⁴/q³. ✓.
* **P2 (the chiral step is the bar involution).** σ⁻¹ satisfies the Hecke relation with q ↦ 1/q
  (checked on the explicit 2-dimensional H₃ rep; Δ² on (2,1) is 1 = q^{2·0}). So the chiral step
  is not a step of the grading; it flips the sign of the exponent.
* **P3 (the Markov weights are mirror-even, the traces are not).** At z_D = q³/(q²+1) the n = 3
  Ocneanu weights are y_(3) = (q⁴+1)/(q²+1)² = [4]/[2]³, y_(2,1) = q²/(q²+1)² = 1/[2]², y_(1³) = 0:
  exactly SU_q(2) quantum dimensions over [2]ⁿ, all bar-even. All mirror-odd content of
  tr(σ) = Σ y_λ χ_λ(σ) sits in the eigenvalues q, −q⁻¹, i.e. in the twist. Also tr(σ⁻¹) = z_D(1/q)
  and z_D(q)/z_D(1/q) = q⁴.
* **P4 (spin-orbit exponent).** θ_J/(θ_ℓ θ_s) = q^{4 ℓ·s} with ℓ·s = [J(J+1) − ℓ(ℓ+1) − s(s+1)]/2.
  Checked exactly for ℓ ≤ 4, s = 1/2. The classical ½ in ℓ·s is therefore already the Casimir
  half; the quantum object is the exponential q^{4ℓ·s}.

### Reading (convention-dependent)
* The Bratteli step multiplying by q^{2·content} is the standard Jucys–Murphy statement. I
  spot-checked n = 3 only, so it is a standard fact here, not a result of this pass.
* "Same thing" is true as a statement about one central grading C. It does not hold for the
  operators: Δ² is central, σ is not, ι is an automorphism not an element.

### Fails
* **Chiral step ≠ twist.** (σ₀σ₁⁻¹)^m has exponent sum 0, so it carries no twist. The fold-ribbon
  chiral alternation is writhe-neutral (consistent with `QTetFoldRibbon.lean`: even chains are
  amphichiral). A twist needs a net sign.
* **Tait-graph tower ≠ q-tower.** It is q-free; it meets q only after conductances 1, q, q⁻¹ are
  assigned, which is the chosen dictionary the owner ruling records (electrical gluing only).
* **Shapes with three or more rows.** q^{2C} is still defined but P1 has no spin interpretation;
  convention D kills them anyway (y_(1³) = 0, P3).
* **The Q_β ladder tower uⁿ** is an h-adic expansion, not tested here.

## 2. What this says about the three framing-weight choices

The test that decides each: **is the weight bar-even (dimension data) or does it carry an odd power
q^a, which is a framing choice?**

| choice | candidates (q₀) | bar parity | verdict |
|---|---|---|---|
| edge share | 1/2 = 0.5, 1/[2] = 0.49729, z_D = q²/[2] = 0.61269 | even, even, **odd factor q²** | **z_D derived** given a Markov trace on the TL quotient (below); 1/2 and 1/[2] are not |
| spin-orbit coefficient | ½, 1/[2] = 0.497, q−1 = 0.110, tanh(λ/2) = 0.0521, (q−q⁻¹)/4 = 0.0523 | even, even, neither, odd, odd | class fixed, member not fixed |
| ball moment | 3/5 = 0.6, [3]/[5] = 0.58304 (−2.83 %), Jackson q-integral = q⁻²[3]/[5] = 0.47322 (−21.13 %) | even, even, **odd factor q⁻²** | [3]/[5] is tetra-compatible; Jackson is a framing choice |

**(1) Edge share: derived.** z_D = q^{1/2}·θ_{1/2}/[2] (q^{1/2}: Hecke normalisation; θ_{1/2} = q^{3/2}:
one curl; 1/[2] = 1/d per strand). Its even part is 1/[2], its odd part is exactly one framing unit.
On H₃, y_(1³) vanishes at z = z_D and at z = q and nowhere else of the candidates
(`y111_at`): at z = 1/[2] it is q⁶(q²−1)/((q²+1)²(q⁴+q²+1)) ≠ 0, so 1/[2] is not a Markov trace on the
TL quotient, and z = 1 gives the corpus's c(1) ≠ 0. So if the edge share is an Ocneanu/Markov
trace weight, z_D is forced, and 1/2 is only z_D at q = 1. Production already uses z_D. **Not
settled by this:** the exponent (v/n_e) in s = z_D^x, which is a separate question.

**(2) Spin-orbit: class fixed, member open.** The twist gives q^{4ℓ·s}, whose bar-odd part is
sinh(4λ ℓ·s). A coupling that is a twist effect must be a bar-odd function of q; 1/2 and 1/[2] are
even, so they can only be the classical Casimir half, not a twist coefficient. q−1 is odd only up to a factor q.
tanh(λ/2) = (q−1)/(q+1) and (q−q⁻¹)/4 are odd. These differ by about a factor 10 from 1/2, so this is
not a 1 % question. I did **not** re-derive what the production coefficient multiplies in PRs
12145/12376/12343, so I do not say which production value is wrong.

**(3) Ball moment: the hazard is real.** Jackson base p = q²: ∫₀¹ xⁿ d_p x = p^{−n/2}/[n+1], so
⟨r²⟩ = q⁻²[3]/[5]. The even part [3]/[5] is the dimension swap (−2.8 %). The remaining −19 % is a
bare q⁻² from the non-symmetric measure, a framing-type factor no q-tetrahedron datum fixes, and
the base (q or q²) is a second free choice. Recommendation (my judgement): [3]/[5] or 3/5 only.

## 3. Are the q-tetrahedron weights correct?
**Now partly testable.** `QTetBarEven.lean` defines the Kauffman–Lins evaluation (formula transcribed from memory of the 1994 text; only the trivial value Tet[0 0 0; 0 0 0] = 1 was checked, not a nonzero known 6j) and proves `tetEval_bar : tetEval q⁻¹ = tetEval q` for every colouring, for any normalisation built from quantum factorials. Before this file: `QTetrahedron.lean` is combinatorics only (its header
says the TL 6j evaluation is a separate file that does not exist). Standard fact: in the
tetrahedral-symmetric normalisation the TL 6j and Turaev–Viro weights use only d_j = [2j+1] and
square-root vertex normalisations, all bar-even; framing θ enters only in unnormalised
Kauffman–Lins vertices and cancels. So every odd weight in production (barycentric 1 : q² : q,
conductances 1, q, q⁻¹, fold-ribbon signs) is a chiral dictionary, not a 6j output. That is
consistent with the corpus's own labels, and nothing is shown wrong against a 6j because no 6j is
evaluated. The remaining step is to validate `tetEval` against known 6j values and then compare production weights to it.

## 4. The proposed picture (knot complement, exceptional divisor, volume, conductance)

| link | status |
|---|---|
| Knot complement has an ideal tetrahedral triangulation with gluing equations (4₁: two regular ideal tetrahedra, Vol = 2.02988) | standard (Thurston, Neumann–Zagier) |
| Quantum tetrahedra (TL 6j) vs ideal hyperbolic tetrahedra | different objects; related by 6j asymptotics (Costantino) and the volume conjecture, standard but not re-read here |
| A crossing is a meridian turn in the exceptional-divisor fibre S_p, holonomy q, boost of rapidity ln q | corpus reading (`meridian-exceptional-divisor-note`); `stepHolonomy_eq_pow` proved, class `CellFibreSteps` has no instance |
| Interaction changes vertices of an electrical network on the tetrahedra | chosen dictionary (QTetFoldRibbon readout; owner ruling: gluing only, no physical claim) |
| That change lives where the hyperbolic volume lives | **untested, and the meridian is cusp (boundary) data; volume is a bulk integral** |
| Volume controls conductance/impedance scaling | **not supported**: see below |

* Volume enters the corpus through q₀ only (m_μ/m_e = Vol(4₁)/ħ_q², CAL-2 proxy). Then Vol → q₀ →
  conductances 1, q, q⁻¹. That is a calibration route, not a mechanism that makes Vol scale a network.
* The Conditional hyperbolic edge reading 2 ln q = 0.2087 describes a **finite regular** tetrahedron
  whose volume is ≈ (√2/12)ℓ³ ≈ 1.07×10⁻³, about 1900 times smaller than Vol(4₁), and ideal
  tetrahedra have infinite edges. So that reading cannot carry Vol(4₁) of the complement.
* Kashaev (2026-12-05 audit): ⟨4₁⟩_N cannot carry Vol/ħ² by value; only the ħ-derivative of the log
  does. Volume lives in an action/energy-type log-derivative, not in a conductance value.
* **The honest bridge is framing.** A framing integer is a Dehn-filling slope on the cusp torus.
  Neumann–Zagier: Vol(M_{p,q}) = Vol(M) − π²/Q(p,q) + O(Q⁻²), with Q the cusp quadratic form.
  Schläfli (dVol = −½ Σ ℓ_e dΘ_e) pairs edge length with dihedral angle, so it can link the
  2 ln q length to volume change, but it needs a dihedral deformation the corpus does not supply.
  The corpus carries the effective NZ statement only as the conditional class `NZDeficit`.

## 5. What to do (my recommendation, a judgement)
1. Record P1–P4 as the framing classification; require every odd q-power in a production weight to
   name its framing number (exponent of θ) and say whether it is a chosen dictionary entry.
2. Keep z_D (derived); drop nothing. Use [3]/[5] or 3/5, not Jackson, until an instance fixes the framing.
3. Validate `tetEval` against known 6j values, then compare weights 1 : q² : q against it.
4. Default if nobody answers: nothing changes in production.

# Higgs–gauge vertex words and the custodial relation ρ = 1 (bean qou-huev, 2026-12-25)

- **Bean:** `qou-huev` (parent `qou-4iop`, blocking `qou-bukc`).
- **Branch:** `claude/huev-rho-custodial-2026-12-25`. No PR: a math PR needs an owner card.
- **Lean:** [`QOU/StandardModel/HiggsGaugeVertexWordsCustodialRho.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsGaugeVertexWordsCustodialRho.lean)
  (imported in `lean/QOU.lean`). Compiles with `lean -DautoImplicit=false -s 65536`, exit 0, no
  warnings; `#print axioms` on the main theorems gives only `propext, Classical.choice, Quot.sound`
  (from Mathlib's `ring`), no new axiom, no placeholder proof, no matrix type, no field, no ℝ/ℚ.
- **Probe:** [`computations/probes/huev_rho_custodial/`](../../computations/probes/huev_rho_custodial/)
  (preregistration committed in `f7af651fe11` before the first run).

## Verdict

**Conditional, with one named premise.** Given the custodial bidoublet closure that landed on
2026-12-24 (Higgs object `X_H = End V = V ⊗ V*` with vacuum the coevaluation, hypercharge
`Y = T₃ᴿ` acting on the `V_R` factor), the four Higgs–gauge vertex words `H W W`, `H Z Z`,
`H H W W`, `H H Z Z` and the mass words are *derived* from one covariant word, and ρ = 1 follows
in ring form with θ_W defined by the couplings (photon masslessness), not by the mass ratio. What
is not derived is that the corpus's covariant derivative **is** that gauge word:

> **Missing premise `HiggsCovariantWordCustodialShadow`.** The classical shadow of the
> Jucys–Murphy covariant derivative `D = s₁ s₀² s₁ − 1` (`YukawaCovariantReading`,
> `YukawaCovariantVertexWords.lean`, status Conditional) acting on `X_H` is the left `SU(2)_L`
> letter `g (W₁ i + W₂ j + W₃ k)` plus the right letter `g' B k` (`Y = T₃ᴿ`), and the Higgs kinetic
> word is the pivotal norm of `D Φ` (at q = 1, `Quaternion.normSq`).

The closure *does* force ρ = 1 once this premise is granted: the custodial vacuum is the only
input that distinguishes ρ = 1 from ρ ≠ 1 (the triplet contrast below), and the 2026-12-24
closure supplies exactly that vacuum. Status for the N/F tables: the ρ = 1 row moves from
"stated as a W(A₃) symmetry" to "proved from the vertex words, conditional on
`HiggsCovariantWordCustodialShadow`"; it is not Derived.

## Literature first

- **Ross & Veltman (1975)**, "Neutral currents and the Higgs mechanism", Nucl. Phys. B 95,
  135–147: introduce ρ = m_W²/(m_Z² cos²θ_W) and show ρ = 1 at tree level for doublet Higgs
  fields. *Metadata from memory, not in `references.bib`; network to Crossref/INSPIRE was refused
  in this session, so unverified.*
- **Veltman (1977)**, "Limit on mass differences in the Weinberg model", Nucl. Phys. B 123,
  89–99, doi:10.1016/0550-3213(77)90342-X (`references.bib: veltman1977`, checked against
  INSPIRE 2026-12-18): the one-loop Δρ from doublet mass splitting; ρ − 1 measures custodial
  breaking.
- **Sikivie, Susskind, Voloshin & Zakharov (1980)**, "Isospin breaking in technicolor models",
  Nucl. Phys. B 173, 189–207 (`references.bib: sikivie-susskind-voloshin-zakharov1980`; the bib
  marks its DOI unrecorded and the paper unread): names the custodial SU(2) — the bidoublet
  vacuum ∝ 1 leaves the diagonal SU(2)_V unbroken, which forces m_W = m_Z cos θ_W at tree level.
- **Logan (2014)**, TASI 2013 lectures, arXiv:1406.1786, §5.3 eqs. (180)–(181)
  (`references.bib: logan2014-tasi-higgs`, read 2026-12-13): bidoublet Φ, vacuum ∝ identity.
  Also gives the textbook single-multiplet formula ρ = Σ(T(T+1) − Y²)v²/Σ 2Y²v², used in §8 of
  the Lean file.
- **Plantey & Solberg (2024)**, Nucl. Phys. B 1006, 116650 (`references.bib:
  plantey-solberg2024-custodial`): SO(4) = (SU(2)_L × SU(2)_R)/Z₂ on bidoublets broken to SO(3)_C.
- Contrast cases (from memory, unverified, not in `references.bib`): Higgs triplets give ρ ≠ 1
  unless arranged custodially (Georgi & Machacek 1985, Nucl. Phys. B 262, 463; Gunion, Vega &
  Wudka 1990, Phys. Rev. D 42, 1673); the septet (T, Y) = (3, 2) is the next single multiplet
  with ρ = 1 (Hisano & Tsumura 2013, Phys. Rev. D 87, 053004).

Nothing here is new physics: the result is the textbook tree-level statement. What is new is
that it is stated in ring form over the corpus's bidoublet vacuum, with the vertex words
written out and the one corpus premise it needs named.

## Corpus grep (what was already on main)

- `ElectroweakVevCustodialClosure.lean` (PR #18946, ruling 2026-12-24 22:35Z): bidoublet,
  `cartanHypercharge = diag(u, u⁻¹)` on `V_R`, `ε_R` invariance, σ = −1. Supplies premises P1–P2
  below; it says nothing about gauge-boson masses.
- `N12WZCarrierMassAndF18CurvedQBridge.lean` (#19212), `n12_custodial_rho_and_sirlin_shift_closure`:
  its "ρ₀ = 1" takes `hcW : m_Z · c_W = m_W` as a hypothesis, i.e. defines cos θ_W as the mass
  ratio, so ρ₀ = 1 there is definitional. It is not a derivation of ρ = 1 and does not discharge
  this bean.
- `F1F4CustodialEffectiveActionBridge.lean` (#19176), `ElectroweakF1F4F5CustodialBridge.lean`:
  Hecke symmetriser / O(4) equipartition / quartic; no gauge-mass words.
- `GaugeSelfCouplingBracket.lean`, `GaugeSelfCouplingValue.lean` (qou-v1me): the W W V
  self-coupling bracket; no Higgs leg.
- `YukawaCovariantVertexWords.lean` (PR #14082): `YukawaCovariantReading` — the JM word `covD`,
  Conditional. This is where the missing premise sits.
- `ElectroweakVevFixedPointDecomposition.lean`, `ElectroweakConditionalDischarge.lean`: vev fixed
  point; no ρ statement.
- `appendix-standard-model/sm-operator-comparison-tables.md` row 21–23: "custodial W(A₃)
  symmetry (ρ_tree = 1)" — stated, not proved.

## What is proved (Lean names)

Premises used as definitions (P1–P3): (P1) `X_H` real form `ℍ[R]`, vacuum `φ·1`
(`def:higgs-bidoublet-vacuum`); (P2) covariant word `D Φ = L Φ − Φ (g' B k)` (`covWord`), i.e.
SU(2)_L on the left, `Y = T₃ᴿ` on the right; (P3) kinetic word `normSq`. P2+P3 together are the
missing premise above.

1. `vacuum_custodial_fixed` — `u (φ·1) u⋆ = φ·1` for every unit `u`: the closure's vacuum is
   custodial.
2. `covWord_custodial_equivariant`, `gaugeMass_custodial_invariant` — the word is equivariant
   under the diagonal action; at g' = 0 the mass form is invariant under every custodial rotation
   of `(W₁, W₂, W₃)`, so the three W's are degenerate.
3. `kinetic_word_on_vacuum` — `normSq(D(φ·1)) = φ²(g²W₁² + g²W₂² + (gW₃ − g'B)²)`.
4. `neutral_rotation`, `vertex_words_expansion` — with `W₃ = gZ + g'A`, `B = −g'Z + gA`,
   `N = g² + g'²`, the kinetic word of `(v + h)·1` is
   `m_W²(W₁²+W₂²) + m_Z²Z² + h(HWW(W₁²+W₂²) + HZZ Z²) + h²(HHWW(W₁²+W₂²) + HHZZ Z²)`,
   with `m_W² = v²g²`, `HWW = 2vg²`, `HHWW = g²`, `m_Z² = v²N²`, `HZZ = 2vN²`, `HHZZ = N²` and no
   photon term (no tree-level `Hγγ`, `HZγ`).
5. `rho_eq_one_ring_form` — `m_W² · N · N = m_Z² · 1 · g²` (kinetic weights `kin_Z = N`,
   `kin_W = 1`; cos²θ_W = g²/N), equivalently `m_W²_phys (g² + g'²) = m_Z²_phys g²`; plus
   `κ_W = κ_Z`: `HWW·m_Z² = HZZ·m_W²`, `HHWW·m_Z² = HHZZ·m_W²`, `HVV² = 4 m_V² HHVV`.
6. `rho_eq_one_normalised` — unit rotation `c² + s² = 1` with massless photon `gs = g'c`:
   `(gc + g's)² = g² + g'²` and `v²g² = v²(g² + g'²)c²`, i.e. `m_W² = m_Z² cos²θ_W`.
7. `triplet_kinetic_word`, `triplet_rho_defect`, `triplet_rho_one_iff` — a `Y = 0` triplet vev
   `v_T k` (not custodially fixed) gives `m_W²N² − m_Z²g² = 4g²v_T²N²`; over a domain with
   `2 ≠ 0`, `g ≠ 0`, `N ≠ 0`, ρ = 1 iff `v_T = 0`. So ρ = 1 is a consequence of the custodial
   vacuum, not of the algebra alone.
8. `multiplet_rho_one_iff_pell`, `multiplet_examples` — one multiplet: ρ = 1 iff
   `n² − 1 = 3m²` (`n = 2T+1`, `m = 2|Y|`); doublet (2, 1) and septet (7, 4) pass, triplets fail.
9. `nonvacuous_integers` — concrete integer instance (g = 3, g' = 4, v = 2).

## Probe (preregistered)

`python3 computations/probes/huev_rho_custodial/huev_rho_custodial_probe.py` (sympy, exact),
witness `huev_rho_custodial.witness.json`. E1–E5 as preregistered (all `true`); the E3 values
match the Lean coefficients. **E6 deviated:** the list also contains `(n, m) = (1, 0)`, the
trivial singlet (`1 − 1 = 0 = 3·0`), where ρ is `0/0` and no breaking occurs. The preregistered
list omitted it; the remaining five pairs `(2,1), (7,4), (26,15), (97,56), (362,209)` are as
expected and both triplets fail. The expectation was not edited.

## Open (what would make it Derived)

1. Derive `HiggsCovariantWordCustodialShadow`: show the classical shadow `(D − 1)/h → JM` of the
   tower word acts on `X_H = A ⊗ A*` by left multiplication (SU(2)_L) and by the right Cartan
   `T₃ᴿ` (hypercharge), with coupling ratio g'/g left free (ρ = 1 does not need its value).
2. q ≠ 1 (quantities carry quantum dimensions). The vacuum η is invariant under the diagonal
   U_q(sl₂) and the q-adjoint triplet is irreducible, so by Schur any invariant mass form and
   any invariant kinetic form on the triplet are proportional and the W-triplet stays degenerate
   at g' = 0. That argument is not formalised; whether the q-deformed right Cartan letter keeps
   `kin_Z/kin_W` and `m_Z²/m_W²` in the ratio N/g² (no tree-level T parameter at order h²) is
   untested. No vertex operators or 6j symbols are commuted in the classical-shadow proof.
3. The ρ = 1 row of `sm-operator-comparison-tables.md` (21–23) could cite the Lean once an owner
   card approves the content change.

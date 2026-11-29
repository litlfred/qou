# Audit Report — Direct Braid-Word Readout of Electron On-Shell, `(n, ℓ, m_ℓ, s)`, Pauli `2n²` Capacity, & Atomic (`2..118`) / Nuclear (`2..126`) Magic Shells (`qou-bwsh`)

**Date:** `2026-11-28`  
**Branch:** `claude/braid-word-on-shell-and-magic-readout-20261128`  
**Bean:** `qou-bwsh`  
**Pin & Discipline:** `q0Anchor = "proton"`, `WORK_DPS = 95` / `OUT_DPS = 85`, `0 float64`, `0 sorry`, `0` custom axioms, `0 Real.*`, `NO FITTING EXCEPT CAL-1/2/3`, `aether` terminology throughout

---

## 1. What Was Missing Before `qou-bwsh`

1. **`ElectronLevelWord.lean`:** proved `n = w - 2` only as an implication from `levelWord n = σ₀σ₁σ₀σ₂⋯σₙ`, without a general signed braid-word extractor or positive Markov destabilization operator.
2. **`ElectronShell.lean:60`:** hardcoded `nobleGasMagic := {2, 10, 18, 36, 54, 86}`, omitting `118` (Oganesson) and leaving Madelung `(n + ℓ, n)` crossing-cost closure unformalized.
3. **Ununified On-Shell Predicate:** topological Hopf-core reduction (`σ₀σ₁σ₀`), `[CommRing R]` Hecke quadratic shell, and `𝓑₃`-dressed Wedderburn LP-cone stability (`AtomicAndHadronicLpStabilityCommRing.lean`) were not unified into constructive `IsFreeElectronOnShell` / `IsBoundElectronOnShell` predicates (nor bridged to `CategoricalLagrangianDMCubic.BringHKData.onShell`).

---

## 2. Lean 4 Formalization (`QOU/BraidsAndKnots/BraidWordOnShellAndMagicReadout.lean`, `0 sorry`, `0 Real.*`)

### §1 — Signed Braid-Word Invariants & Electron On-Shell Predicates
- **`exponentSum_evalSignedGenInBraidGroup`:** proves syntactic `wordWrithe` agrees identically with `BraidGroup.exponentSum` on all signed Artin words.
- **`destabilizePosCurls_ofLevelWord` & `wordWrithe_eq_destabilized_add_curls`:** proves by induction for **all `n ≥ 1`** that `ofLevelWord n` strips `n - 1` terminal positive Markov curls to `electronGroundCore = [σ₀⁺, σ₁⁺, σ₀⁺]`, and for *every* signed word `w`, `wordWrithe w = wordWrithe (destabilizePosCurls w) + countDestabilizedPosCurls w`.
- **`electronGroundCore_hopf_topology` & `electronCore_intertwines_and_fullTwist_central`:** proves `electronGroundCore` induces `(0 2)` on `Fin 3` (`2` closure components, `twiceHopfInterWrithe = 2` so `lk = +1`), `E₁ = T₀ T₁ T₀` swaps `T₀ ↔ T₁`, and `E₁² = Δ₃²` is central in `⟨T₀, T₁⟩` with cleared eigenvalues `{q⁶, 1, q⁻⁶}`.
- **`boundElectronOnShell_dressed_and_bare_refuted` & `offShell_braid_words_refuted`:** proves `ofLevelWord n` is bound on-shell under `𝓑₃`-dressed Wedderburn pairing (`h2WedderburnDressedVolume`), refutes bare `σ₀⁻¹` (`h2WedderburnBareVolume`) for every word, and refutes positron `σ₀⁻σ₁⁻σ₀⁻`, 1-component trefoil `(σ₀σ₁)²`, bare `σ₀⁻`, and negative-curl `σ₀σ₁σ₀σ₂⁻`.

### §2 — Direct `(n, ℓ, m_ℓ, s)` Braid-Word Readout & Pauli `2n²` Capacity
- **`readSubshellL_lt_principal` & `readMagneticML_bounds`:** because `eₙ` carries `n - 1` stabilized curl strands `{2, ..., n}`, well-formed Jucys–Murphy angular meridian loops satisfy `0 ≤ ℓ < n` automatically, and axial loop orientations satisfy `-ℓ ≤ m_ℓ ≤ ℓ`, with exact round-trip theorem `canonicalOrbitalBraidWord_readout`.
- **`pauli_three_electron_antisymmetriser_gram_zero` & `coulombShellCapacity_eq_two_sq`:** links `h3AntisymmetriserCleared q` vanishing in `gramMatrix z h` under Convention D (`maxPauliOrbitalOccupancy = 2`) to `subshellCapacity ℓ = 2(2ℓ + 1)` and `∑_{ℓ < n} 2(2ℓ + 1) = 2n²`.

### §3 — Derived Atomic (`2..118`) & Nuclear (`2..126`) Magic-Shell Closures (`0` Hardcoded Magic Sets)
- **Pure-Coulomb Closures (`coulombCumulative_closed_form_and_values`):** proves `3 * coulombCumulative N = N(N + 1)(2N + 1)` and `[2, 10, 28, 60, 110]`.
- **Madelung Noble-Gas Closures (`madelung_noble_gas_magic_1_to_7` & `canonicalNobleGasBraidCloud_magic_and_openShell_false`):** saturating all `(n, ℓ)` strictly preceding `(P + 1, 0)` in `(n + ℓ, n)` order evaluates **by theorem** to **`[2, 10, 18, 36, 54, 86, 118]`** (`nobleGasMagic ⊂ derivedNobleGasMagic7`), verified on 118-electron braid clouds by `isMagicAtomicBraidCloud`.
- **Nuclear Borromean Closures (`derived_nuclear_magic_eq_canonical`) & `H_A(q)` Palindromicity (`gsLengthHistogram_palindrome_all`):** splitting `(N + 1)(N + 2) = 2(N + 1) + N(N + 1)` across the `|S₃| = 3! = 6` threshold (`N(N + 1) > 6 ↔ 3 ≤ N`) evaluates **by theorem** to **`[2, 8, 20, 28, 50, 82, 126] = QOU.Conjectures.magicNumbers`** (`= QOU.Common.magicSet`), and `gsLengthHistogram A` is proved palindromic for **all `A : ℕ`**.

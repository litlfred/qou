# N26 invariant rework: sorting the 66 word-dependent blocks

Owner, 2026-12-13 19:14Z: word-dependent quantities are *"computing in wrong place"*; card: *"Invariant rework first, then naming"*. Owner 2026-12-14 10:08Z: *"Go"*. Inventory: groups B, C, D of [`2026-12-13-n26-conjugacy-class-restatement.md`](2026-12-13-n26-conjugacy-class-restatement.md) (66 blocks).

## What counts as invariant here

N26 is stated on conjugacy classes in `B_n`. So a quantity is in the right place when it is a function of the class.

- **Invariant on the class:** the writhe `p − m`, the braid index `n`, the closure link and its invariants, every Markov trace, the Hecke characters `χ_λ`, and the crossing energy `𝔈 = (p − m) cosh λ + d(β) sinh λ`, where `d` is the HOMFLY degree plus `n − 1`. The last one is MFW-sharp on positive and homogeneous words (Lean: `MFWBraidedTraceDegree`, `MFWHomogeneousColumns`, `MFWOcneanuInstance`).
- **On a homogeneous word (each `σ_i` with one sign only) the letter count `p + m` equals the trace degree `d(β)`** (MFW equality, Cromwell; Lean `MFWHomogeneousColumns`), so it is a class invariant. Every particle word in use is homogeneous: `σ₀σ₁σ₀`, `σ₀^k`, the muon word `σ₀⁴σ₁⁻¹` (`d = 5`, writhe 3) and the tau word `σ₀²σ₁⁻¹σ₀σ₁⁻¹` (`d = 5`, writhe 1). `def:crossing-energy` already says this. Counts quoted for these words are already class quantities.
- **Not invariant:**
  - a coefficient of a Hecke element on one standard basis element `T_w`, and sums of such coefficients (the `net`). These are well defined for the element, because the `T_w` basis is canonical (Matsumoto), but they change under conjugation. They are not class functions.
  - splitting a word's letters among products, for example the β-decay "3 + 0 + 7" split of the ten crossings of `T(3,5)`;
  - building a word letter by letter (the γγ construction).

The level words `e_n = σ₀σ₁σ₀σ₂⋯σ_n` all close to the Hopf link. Their braid index `n + 1` and writhe `n + 2` are class invariants but not link invariants. Under the class reading the shell–writhe correspondence survives.

## The three themes

| Theme | What depends on the word | Blocks | Proposed handling |
|---|---|---|---|
| 1. Counts on homogeneous words | "3 positive crossings", `n_c = 3`, `q^ℓ` domain weight, `3q` crossing energy | about 25 | **Already invariant** (`d = p + m`). No edit needed, except where a block still states a superseded crossing-energy formula (for example `E_× = q + q⁻¹` in `introduction/chapter-overview.md`). |
| 2. Basis coefficients | `c_{e⁻}`, `net(𝔑)`, "electron channel" of nucleon and atom normal forms, the γγ lepton channel `φ₀₁ψ₀ + φ₁ψ₀₁` | about 16 | Owner card: character channels `y_λ χ_λ`, or label the coefficients as basis bookkeeping |
| 3. Letter splits and generation counts | β-decay "3 + 0 + 7"; the generation index `n = 3, 5, 7` (read in the two-strand tower `T(2,2k+1)`, not from the three-strand words, whose `d` values are 3, 5, 5); the γγ letter-by-letter build | about 12 | Later owner card, after theme 2 |

The rest of the 66 (about 13) only name the word, for example in mirror and palindrome statements. They belong to the naming sweep, not to the rework.

The theme counts are a keyword sort (script in the session log). Each block is read again before it is edited.

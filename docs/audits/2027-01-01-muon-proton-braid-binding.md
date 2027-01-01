# What the braid relation gives for a muon bound to a proton

Date: 2027-01-01. Asked by the owner: follow the braid relation through to the spectral side for a muon bound to a proton, and look at the specific normal-form reduction steps that bind it. Nothing here changes a page, a number or a production formula, and no measured value is used.

Expectations were written before computing (`computations/probes/muon_proton_pair/preregistration.md`).
**Lean** = `QOU/Observations/MuonProtonPair.lean`, no `sorry`, standard axioms. **Checked** = exact arithmetic
(`two_routes_probe.py`, `mixed_steps_probe.py`, same folder) at q = 2, 3/2, 5/7. **On main** = already in the paper or its Lean.

## Answer

The two routes give the same result, but it is not the Coulomb binding. The braid relation fixes the shape 1/n² and how the
two masses enter. It does not fix the strength, and it gives no relation between the two masses.

## 1. Which strands meet

| Pair | One full turn | Gives |
|---|---|---|
| muon V, proton colour W | identity (on main, independent strands) | nothing |
| charge line L with L | the number u^(2mn) | one phase, the same on every state |
| muon V, proton V | quadratic relation, two eigenvalues | section 2 |

- The pair's turn is the time of the pair divided by the times of its parts. For a neutral pair the pair's time is 1, so the
  turn exactly undoes the two self times (**Lean** `time_pair`, `neutral_pair`).
- The muon sees only the proton's total charge, not its three strands (**Lean** `turn_three`).
- L is the hypercharge line. That only electric charge is left at long range is an assumption here.

## 2. Normal-form route

Words from the pages: muon σ₀⁴σ₁⁻¹, proton (σ₀σ₁⁻¹)³, both read on V, 3 + 3 strands. This reading is an assumption.

- **No connector:** the mixed steps are only far commutations, coefficient 1. No binding.
- **One connector crossing** (the page's proton-electron crossing is one σ⁻¹): the trace factorises. The factor is the same
  for every pair of words, so it knows nothing of the muon or the proton (**checked**).
- **A full turn of one cluster round the other** (18 crossings; the smallest connector that treats the
  three strands of each alike). **All binding sits in one kind of step: σ² → hσ + 1, h = q − 1/q, where the two strands are
  one of the muon and one of the proton.** Drop h in those steps and keep it in all others, and the normal form is that of
  the two separate words, with trace ratio 1 (**checked** at q = 2, in all three orders). Braid and commutation steps have coefficient 1.
  `def:strand-force` already defines a force by one full turn; why no other power works is in `2027-01-01-full-turn-and-furey-charge.md`.
- With h kept everywhere the result does not depend on the order (**checked** in three orders). Scaling the mixed h by 1/2 does
  depend on it, so "the share of one mixed step" has no meaning. Only all or nothing does.

## 3. Spectral route

Duality turns the same element into blocks: muon spin j, proton spin j', pair spin J. The turn is the number

  q^(2[J(J+1) − j(j+1) − j'(j'+1)]),

the difference of Casimirs. So, with a_j and b_j' the traces of the words on their blocks,

  trace = Σ a_j b_j' [2J+1] q^(2[C(J) − C(j) − C(j')]) / [2]⁶.

**It equals the normal-form result exactly at all three q** (framing q⁻⁹). Since 4C(J) + 1 = (2J+1)², the exponents are differences
of the same squares n² that give the hydrogen ladder 1/n² on main.

With q = e^x, and B the ratio to the separate words:

| Words | B |
|---|---|
| muon, proton | 1 + (45/2)x² + 54x³ + … |
| electron, proton | 1 + (45/2)x² + 0·x³ + … |
| tau, proton | 1 + (45/2)x² + 72x³ + … |
| no words | 1 + (27/2)x² + 0·x³ + … |

- **No linear term.** An attraction linear in the charge product can only come from L.
- I had written down 27/2 for every word. That was wrong: the coefficient is (8/3)⟨C(j)⟩⟨C(j')⟩, and a word that swaps two strands has a larger mean Casimir.
- At this order B is the same for electron, muon and tau. They differ from x³ on.
- B is a trace ratio, not an energy. Turning it into one needs the logarithm of N18.

**For one doublet each**, the turn acts on (μ⁻p, νn) with off-diagonal entry h (**Lean** `cross_turn`). So on V the braid relation mixes muon + proton
with neutrino + neutron. If V is read as the weak doublet, that is muon capture, not atomic binding.

## 4. The levels

- **Kinetic part, new.** Each strand has p²τ with 2mτ = ħ² (on main, for a Dirac strand). For two strands with commuting momenta the sum splits into the motion of the
  whole and a relative part with coefficient τ₁ + τ₂, and the relative momentum is conjugate to the separation (**Lean** `kinetic_split`, `canonical`).
  Hence 2μ(τ₁ + τ₂) = ħ² with μ the reduced mass (**Lean** `reduced_mass`). Main had this only under the premise "inertia is an edge weight", and left it open in the Bohr remark.
- **Result:** E_n = −α²μc²/(2n²) (**Lean** `pair_level`).

| Input | Status |
|---|---|
| n² | derived, full twist (main) |
| 1/r | derived for a massless linearly coupled field on the star lattice (main); that premise is assumed |
| kinetic term | derived from the Dirac operator at leading order; the proton is treated as one point strand of mass m_p |
| κ = αħc | **assumed**. λ of the charge line is free, and no relation of it to α is derived |
| the two masses | inputs of the level formula |

## 5. The masses

- At this order the levels see the masses only through μ. So muonic and ordinary hydrogen have levels in one ratio, the same for every n (**Lean** `level_ratio`).
- **No relation between m_μ and m_p follows, at any q.** The formula holds for every pair of masses whose sum is invertible.
- Beyond this order other combinations of the masses appear (recoil, proton size, electron loops). None is derived here.

## Open

- A reason that ties the charge line's λ to α. Without it the strength stays an input.
- Which connector the paper should use between a lepton and a proton. One crossing and a full turn give different factors.

## Literature

- Quantum Schur–Weyl duality, which turns the crossing into block numbers: Jimbo 1986 (`jimbo1986`). The full turn as a difference of
  Casimirs is the balancing of a ribbon category (`reshetikhin-turaev1990`). On main: `SpectralDualityTransfer`, `JimboEveryN`.
- Reduced mass and relative motion: Landau and Lifshitz, *Mechanics*, §13 (`landau1976mechanics`).
- These are classical and cited from memory; they were not re-read for this note. New here are the list of steps that bind the pair and the ring-level Lean.

# n–p split: options 1 and 4 together (2026-12-14)

The owner's steer, 2026-12-14 20:08Z: "try option 4 and 1 as possibilites", with options 2 and 3 as
fallbacks.

- Preregistration: `computations/probes/np_c3_proof/PREREGISTRATION-split-options-1-4.md`
  (commit af5919ddb).
- Probe: `probe_split_options_1_4.py`. Result: `result_split_options_1_4.json`.
- Lean: `QOU/Nuclear/NPSplitGaloisPairing.lean`. It compiles with no `sorry`; its axioms are
  propext and Quot.sound.

## Literature

The Galois decomposition of a quadratic extension into trace and norm parts, and the different
f′(x) of a monogenic order, are standard algebraic number theory (Neukirch, *Algebraic Number
Theory*, III §2). The weight-sector decomposition of V^{⊗3} for U_q(sl₂) is Jimbo's (1986).
Nothing here is new as algebra. What is new is the reading.

## Result: all preregistered predictions held (R1–R5)

The K-weighted traces of V³ on the four weight sectors are exact:

| sector k | 0 (uuu) | 1 (uud) | 2 (udd) | 3 (ddd) |
|---|---|---|---|---|
| Tr_k | q⁻³ | q⁻¹·t | q·t | q³ |

So the two nucleon sectors are t times the two roots q⁻¹ and q of x² − [2]x + 1 (R6). This
identity was checked exactly, but it was not preregistered: it was noticed while reading R3.

- **R1.** Tr_{3−k} = bar(Tr_k). The sectors pair up under the Galois involution q ↔ q⁻¹.
- **R2 (option 1).** The production trace tr_M = Σ Tr_k/[2]³ is exactly the even part. Its
  numerator is (q³ + q⁻³) + [2]·t.
- **R3.** The odd parts are o_Δ = h·[3] and o_N = h·t.
- **R4 (option 4).** Dividing the nucleon odd part by the different h gives t, which is
  bar-even. The per-state split is therefore t/3, and the C3 cell is [2]q²(t/3)T, the wired cell.
  At the proton pin this is 1.276089 MeV, −1.333 % against CODATA (comparison only).
- **R5 (exploratory).** Averaging the odd part over all four sectors gives X₄ = ([3] + t)/[2]³.
  Its classical value is 3/4, and its cell comes out −26.6 %. This is not a candidate: it breaks
  the classical normalisation.

## What this settles

Options 1 and 4 are consistent and complementary. m_p uses the even (trace) half of the Galois
pairing, and the split uses the odd half divided by the different. The split therefore cannot
move m_p, which was the conflict option 2 had: its pair mean changed the even half by 4.67 MeV.

The residual −1.333 % is unchanged. This reading explains why premise N has the form T·ε, but it
does not close the gap. Premises N (the factor T) and E (the electron comparison mass) remain
premises.

The fallbacks are unchanged:
- option 2 (pair mean, re-solved q₀, n–p −1.281 %, muon −0.43 %);
- option 3 (ribbon, split exactly zero).

# The tenth move: the sum over all particles and the dark sector

Draft, 2027-01-02. The owner approved the move on a card before the draft; it lands after an independent reading.

## What moves

| Page | Where it goes | Why |
|---|---|---|
| `thm:generic-qou-supertrace-diophantine-and-veltman` with proof (Volume II, *Mass Analysis*) | speculations | no result uses it; it counts a dark sector that is put in by hand |
| `rem:generic-qou-supertrace-diophantine-and-veltman-comparison` (Annexes) | speculations | interprets this theorem only |
| `prose:smc-supertrace-and-veltman` (Empirics) | stays, rewritten | it repeated the theorem; only the part on the Standard Model alone stays |

The speculations get a chapter "Open Questions on a Dark Sector" with one section, "The sum over all particles". No existing chapter fitted. The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-vacuum-supertrace`.

The theorem and its proof keep their wording, with one correction: item 1 listed the four sums of the Standard Model in an order that did not match its own list of cases, and now names each case. Glossary links change. The comparison page gets a fourth item on the choice of the dark sector. Its entry in "uses" for the twisted-Koszul theorem is dropped, because the text never mentions that theorem.

## The contradiction, named and not decided

The dark sector $\mathrm{SU}(7)_{\mathrm{dark}}$ has no definition in the folio (I searched the labels). The pages differ on its matter:

- one flavour: the chapter threads of *eightfold-way* and *information-theory*, and this theorem;
- no flavour, the same sum: `thm:koszul-uv-cutoff-and-all-six-unwanted-terms` with its proof. It makes this count at seven dark colours without dark matter and gets $+34$ and $+28$;
- no flavour, in words ("pure Yang–Mills" or "pure SU(7)"): `three-calibration-inputs-context`, `three-calibration-discipline`, `equivariant-hodge-moduli-calibration-reading`, `color-algebra-intro`, `q-deformed-flavor-charges-intro`, `confinement-topological-interpretation`, `cmb-torsion-data`, `entropic-gravity`, `photon-ir-zero-mode-bring-mechanism`, `generic-gravity-planck-and-koszul-supertrace-comparison`, `local-aether-q-comparison`, `beyond-sm-evidence`, `smc-condensate-and-crossover`, `smc-strong-cp-and-exotic-hadrons`.

The list comes from a word search and may not be complete.

With right-handed neutrinos and no graviton the sum is $2(r_D(r_D - 2 n_f) - 35)$. At $r_D = 7$ it is $0$ for one flavour and $28$ for none. The new pages state both readings. Which is meant is an open question for the owner.

## What was checked

- The four sums for the Standard Model, the two integer solutions, the table of other conventions and the values at $n_f = 0$, by hand.
- The second sum from the quoted measured masses: $3 \cdot 125.20^2 + 6 \cdot 80.3692^2 + 3 \cdot 91.1876^2 - 12 \cdot 172.57^2 = -246{,}639$ GeV$^2$.
- The values with the model's masses and the two scales of the sign change are quoted from the old page; I did not recompute them.

## Conjectures, Lean, literature

No conjecture is concerned. The block file moves with the theorem; the library file `GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge.lean` stays where it is. No Lean build was run. The second sum is Veltman's condition and is cited; the move makes no new claim.

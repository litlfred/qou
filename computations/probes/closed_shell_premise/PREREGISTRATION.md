# Why do bindings and beta energies get worse with the shell energy from the levels?

Written and committed 2027-01-02, before any number below was computed. Thread "Derive the selected choices". Lean: `QOU/Nuclear/ClosedShellPremiseFree.lean`. It follows `../shell_profile_from_levels/`, arm P.

**This is a diagnosis.** It looks at errors, so nothing found here may choose a term, a premise or a number. No arm below is a proposal.

## Known before the run

- Arm P against the parabola: half-lives 6.86 to 2.52 powers of ten, bindings 0.678 to 0.842 %, beta energies 19.85 to 25.29 %, alpha energies 28.73 to 28.35 %.
- Proved: with "zero at a closure", the plain oscillator's shell energy has the mean `-n (n+1)/12` ħω over a shell, for each kind of nucleon. The parabola `1 - 6 f (1 - f)` has the mean zero. So arm P lowers every binding on average, by an amount that grows like `n² ħω`, that is like `A^(1/3)`.

## The split

Arm P minus the parabola is a function of `Z` and `N` times `ħω(A)`, before damping. It is split into two parts:

- **Mean part `m`.** The mean of arm P's profile minus that of the parabola's over each band, placed at the middle of the band, joined by straight lines and continued as constants outside. For this the parabola is written in ħω at its own nucleus, `line · (-6 f (1-f))`; the line between closures is common to both.
- **Shape part.** The rest.

Runs: now, now + mean part, now + shape part, P. Reported: signed and absolute medians of the binding, alpha and beta errors.

Second table, for beta energies: signed and absolute median errors for now and P, by whether the step crosses or touches a closure of `Z` or `N`, and by the region 28–50, 50–82, 82–126, 126–184 of `N`.

Third, the number of nuclei that take the deformed shape, and the same scores with every nucleus held spherical. That shows how much of the change comes from the shape rule reacting to a deeper shell energy.

## Hypotheses, each with what would refute it

- **H1.** The binding error grows because of the mean part. Refuted if "now + mean part" accounts for less than half of the rise of the binding median.
- **H2.** The beta error grows because of the shape part: a beta energy is a difference between neighbours, in which a smooth term nearly cancels, and the slopes inside a band are steeper than the parabola's. Refuted if "now + shape part" accounts for less than half of the rise of the beta median.
- **H3.** The half-life change comes from the shape part. Refuted in the same way.

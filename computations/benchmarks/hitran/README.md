# HITRAN line lists for the zero-fit benchmarks (bean `qou-zf3a`)

The owner chose, on 2026-12-22, to use published line tables now and to connect
HITRAN later ("Use the publish line tables for now and then we can follow up
later with more integrated connections"). This file records both halves: the
published values that are in the repository today, and the HITRAN fetch, which
is ready to run and waits only on the owner's free HITRANonline account.

## Published values in the repository now

| Molecule | Values | File | Source |
|---|---|---|---|
| H2O, D2O | fundamentals ν1, ν2, ν3 (gas IR) | [`nist-webbook-water`](../../data/nist-webbook-water/constants.json) | NIST WebBook SRD 69, Shimanouchi 1972 |
| H2 | ωe, ωexe, Be, αe, De, re (X state) | [`nist-webbook-h2`](../../data/nist-webbook-h2/constants.json) | NIST WebBook SRD 69, Huber and Herzberg |
| D2 | the same constants | [`nist-webbook-deuterium`](../../data/nist-webbook-deuterium/constants.json) | NIST WebBook SRD 69, Huber and Herzberg |
| CO | the same constants | [`nist-webbook-carbon-monoxide`](../../data/nist-webbook-carbon-monoxide/constants.json) | NIST WebBook SRD 69, Huber and Herzberg |
| O2 | the same constants | [`nist-webbook-oxygen`](../../data/nist-webbook-oxygen/constants.json) | NIST WebBook SRD 69, Huber and Herzberg |
| CO2 | ν1 (Fermi dyad), ν2, ν3 | [`nist-webbook-carbon-dioxide`](../../data/nist-webbook-carbon-dioxide/constants.json) | NIST WebBook SRD 69, Shimanouchi 1972 |
| CH4 | ν1, ν2, ν3, ν4 | [`nist-webbook-methane`](../../data/nist-webbook-methane/constants.json) | NIST WebBook SRD 69, Shimanouchi 1972 |

H2 and D2 level energies for v = 0..6 are also cited in
[`docs/audits/2026-12-11-vibrational-ladder/preregistration.md`](../../../docs/audits/2026-12-11-vibrational-ladder/preregistration.md)
(Komasa et al. 2011). The CO2 and CH4 files were read from the WebBook pages as
text, not from a printed page; recheck a digit against the page before a
benchmark relies on it.

## The HITRAN fetch

**What it fetches.** One request per molecule, through the HITRANonline web
API v2 (`https://hitran.org/api/v2/<key>/transitions`):

| Molecule | HITRAN isotopologue (global id) | Range (cm⁻¹) |
|---|---|---|
| H2O | H2(16O) (1) | 0 to 26000 |
| CO2 | (12C)(16O)2 (7) | 0 to 10000 |
| CO | (12C)(16O) (26) | 0 to 8500 |
| CH4 | (12C)H4 (32) | 0 to 9000 |
| O2 | (16O)2 (36) | 0 to 16000 |
| H2, HD | H2 (103), HD (115) | 0 to 40000 |

D2 is not in HITRAN (molecule 45 lists only H2 and HD), so D2 stays on the
published constants above. The ids come from the isotopologue table of HAPI
1.3.0.0. Each line carries the standard `.par` fields and the state labels
(`molec_id, local_iso_id, nu, sw, a, elower, gamma_air, delta_air, gamma_self,
n_air, n_self, gp, gpp, statep, statepp`).

**Where the data goes.** To a private store outside the repository, by default
`~/space_cats/hitran-data` (override with `--store` or `HITRAN_STORE`). The
script refuses a store inside the repository. It writes one CSV per molecule
and a `MANIFEST.json` with the fetch time, the server's version information,
the line counts and a SHA-256 of each file. The manifest holds no key and no
lines, so it is the one file to send back. Only cited comparison tables
derived from the lines are ever committed.

**The key.** The script reads it from the environment variable
`HITRAN_API_KEY` or, if that is unset, from a hidden prompt. It never writes
the key to disk and never prints it; URLs in error messages show `<key>`.
Never paste the key into a chat, an issue or a commit.

**Owner steps** (once, when there is time online):

1. Register for a free account at <https://hitran.org> (the register link on
   the site).
2. Add an API key to the account, as <https://hitran.org/hapi/> describes
   (free; there is a daily request limit, and this plan uses seven requests).
3. Run, and paste the key at the hidden prompt:

   ```
   reset; cd ~/space_cats/qou && git fetch && git switch main && git pull && ./scripts/hitran-fetch.sh
   ```

   `./scripts/hitran-fetch.sh --dry-run` shows the plan without a key or a
   network call; `--only CO` fetches one molecule.

## Citation

Any table built from these lines cites:

- the database: I. E. Gordon et al., "The HITRAN2024 molecular spectroscopic
  database", J. Quant. Spectrosc. Radiat. Transf. 353, 109807 (2026),
  doi:10.1016/j.jqsrt.2026.109807 (or the edition the manifest names);
- the original measurement or calculation for each line, by its HITRAN source
  id (the `iref` references HITRANonline lists for every parameter);
- the access tool: R. V. Kochanov et al., "HITRAN Application Programming
  Interface (HAPI)", J. Quant. Spectrosc. Radiat. Transf. 177, 15–30 (2016).

The published NIST values above cite the WebBook entry and the compilation it
reproduces (Shimanouchi 1972; Huber and Herzberg 1979), as each file records.

## Terms

HITRANonline is free with registration, and its API keys are free
(<https://hitran.org/hapi/>). The account and
the acceptance of its terms are personal to the owner, which is why an agent
cannot run the fetch. The raw line lists stay in the private store; the
repository keeps only the derived, cited comparison tables.

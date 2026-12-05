# WIP — route 1 on the SIGNED nucleon terms (issue #10885, part 2). NOT FOR MERGE AS-IS.

Saved 2026-12-05. The run stopped at a usage limit; this preserves its state for the next agent.

**Done (exact, in `topology.json`; pre-registered in `preregistration.md` before any energy was computed):**
- **Builder check:** the four signed terms, each weighted ¼, sum to `pyhecke.atom.build_nucleon_nf_mp(quarks)` within 1.3e-51 for the proton and 2.7e-51 for the neutron.
- **8 terms, 5 distinct braids:**
  - P+− = N++ (verbatim);
  - P−−, N+− and N−+ are equal once freely reduced;
  - distinct: P++, P+−, P−+, P−−, N−−.
- **Topology of the five:** every one is a 2-component link whose two components are each unknotted.
  - Linking numbers: P++ 2, P+− 2, P−+ 1, P−− 1, N−− 0.
  - All five are pairwise different links: their Jones polynomials differ, even up to mirror image, and so do their Alexander polynomials.

**Not done:**
- **Energies.** `runs/` holds 56 stage-1 flow runs, which have not been analysed. Run `queue.sh`, then write and run the analysis step, modelled on `../multistart/ms_analyse.py`.
- **Calibration controls in the same batch.**
- **`results.md`.**

**Rules carried forward:**
- Report per term, with no combining: owner default B4 defines no energy for a sum.
- No Q_β, CODATA or mass number anywhere.
- Every value is a float64 upper bound from flow.
- Whether minimisers exist for links is open.

**Before any merge:**
- The float64 lines need `# float64-ok:` annotations (`scripts/probe-float64-guard.py`).
- Any absolute scratchpad paths in the scripts must become relative. They were written under `/tmp/claude-0/...`; grep for `/tmp/` before running.

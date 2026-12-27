---
$schema: folio-memory/v1
id: binding-energy-depends-on-whether-cvxpy-is-installed-and-no-stamp-reco
label: trap
summary: "`binding_energy` depends on whether cvxpy is INSTALLED, and no stamp records it"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Measured 2026-10-13, same commit, same proton pin: `binding_energy(1, 1)` =
**−15.814194895935406** without cvxpy and **+0.5381481252873015** with it (cvxpy
1.9.3 in a private `--target` dir). `sdp_cross_channel` falls back to a scalar LP
when `import cvxpy` fails; its status is then not `optimal`, so the SDP leg is
silently **0.0**. With cvxpy the leg is ≈ +16.35 MeV. The witness `environment`
block lists python/numpy/scipy/sympy/mpmath/clarabel and **not cvxpy**, so a
committed binding number cannot be traced to its branch. This is the first
CONFIRMED environment case (the 48 % `binding_canonical` case was import-cone).
Install extras with `pip install --target <scratch>` and delete any numpy it
drags in, or you change the environment of every sibling on the container.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._

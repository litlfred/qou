"""Git, file-hash, environment and upstream-witness provenance helpers.

Private: import these names from :mod:`qou_substrate.witness`, which
re-exports them. Split out of ``witness.py`` with no code change (#11252).
"""

from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from pathlib import Path
from typing import Optional, Union
# ── Git helpers ──────────────────────────────────────────────────

def _walk_to_git_root(
    start: Path, *, require_qou_layout: bool = False
) -> Optional[Path]:
    """Walk up from ``start`` to the nearest git root (dir or worktree ``.git`` file)."""
    d = start if start.is_dir() else start.parent
    while d != d.parent:
        if (d / ".git").exists():
            if not require_qou_layout or (d / "tools" / "qou-substrate").exists():
                return d
        d = d.parent
    return None


def _repo_root(for_path: Optional[Union[str, Path]] = None) -> Path:
    """Find the active repository or git-worktree root.

    When ``qou_substrate`` is imported via an editable ``.pth`` pointing at the
    main repository checkout while a producer runs inside a linked ``git
    worktree``, walking up solely from ``Path(__file__)`` resolves the *main*
    checkout rather than the active worktree — causing ``_git_file_sha`` to
    fail with exit 128 (``"scriptCommitSha": "unknown"``) on worktree paths and
    ``_git_head_sha`` to record the main checkout's ``HEAD``.

    Resolution order:
      1. ``for_path`` (when provided, e.g. the producer script path).
      2. ``sys.argv[0]`` (when inside a QOU checkout/worktree).
      3. ``Path.cwd()`` (when inside a QOU checkout/worktree).
      4. ``Path(__file__)`` (fallback to the checkout hosting ``qou_substrate``).
    """
    if for_path is not None:
        try:
            hit = _walk_to_git_root(Path(for_path).resolve())
            if hit is not None:
                return hit
        except OSError:
            pass
    argv0 = sys.argv[0] if sys.argv else ""
    if argv0 and not argv0.startswith("-"):
        try:
            p0 = Path(argv0)
            if p0.exists():
                hit = _walk_to_git_root(p0.resolve(), require_qou_layout=True)
                if hit is not None:
                    return hit
        except OSError:
            pass
    try:
        hit = _walk_to_git_root(Path.cwd().resolve(), require_qou_layout=True)
        if hit is not None:
            return hit
    except OSError:
        pass
    hit = _walk_to_git_root(Path(__file__).resolve())
    if hit is not None:
        return hit
    return Path(__file__).resolve().parent.parent.parent


def _git_head_sha(for_path: Optional[Union[str, Path]] = None) -> str:
    """Return the current HEAD commit SHA."""
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"],
            cwd=str(_repo_root(for_path)),
            stderr=subprocess.DEVNULL,
        ).decode().strip()
    except Exception as exc:  # noqa: BLE001
        if not getattr(_git_head_sha, "_warned", False):
            print(
                f"[qou_substrate.witness] git rev-parse failed ({exc!r}); "
                "commitSha will serialise as 'unknown'. Common cause in "
                "fresh sandboxes: dubious-ownership refusal — run "
                "`git config --global --add safe.directory <repo-root>`.",
                file=sys.stderr,
            )
            _git_head_sha._warned = True  # type: ignore[attr-defined]
        return "unknown"


def _git_file_sha(path: str) -> str:
    """Return the last commit SHA that touched a given file. `git log` exits
    cleanly with empty stdout for paths that have never been committed
    (e.g. a script generating its first witness pre-commit), so empty
    output is also normalised to "unknown" — matching `_git_head_sha`.

    Per Copilot review on PR #484: never return an ambiguous empty
    string; "unknown" is the canonical sentinel and serialises into
    witness JSON as a clear marker rather than `""`.

    An *exception* (as opposed to empty output) means the git
    invocation itself failed — e.g. the sandbox's dubious-ownership
    refusal when the checkout is owned by another uid. That case is
    warned to stderr instead of being silently conflated with the
    legitimate "file not yet committed" case (2026-06-13)."""
    try:
        sha = subprocess.check_output(
            ["git", "log", "-1", "--format=%H", "--", path],
            cwd=str(_repo_root(path)),
            stderr=subprocess.DEVNULL,
        ).decode().strip()
        return sha if sha else "unknown"
    except Exception as exc:  # noqa: BLE001
        if not getattr(_git_file_sha, "_warned", False):
            print(
                f"[qou_substrate.witness] git log failed for {path!r} "
                f"({exc!r}); scriptCommitSha will serialise as 'unknown'. "
                "Common cause in fresh sandboxes: dubious-ownership "
                "refusal — run `git config --global --add safe.directory "
                "<repo-root>`. (Warned once; further failures are "
                "silent.)",
                file=sys.stderr,
            )
            _git_file_sha._warned = True  # type: ignore[attr-defined]
        return "unknown"


def file_content_hash(path: str, length: int = 12) -> str:
    """SHA-256 content hash (hex prefix) of a file, matching lean-witness.ts."""
    with open(path, "r", encoding="utf-8") as f:
        content = f.read()
    return hashlib.sha256(content.encode("utf-8")).hexdigest()[:length]


# ── Environment capture (software/library versions) ──────────────

# Value recorded under ``environment["cvxpy"]`` when cvxpy is not installed.
# See `capture_environment`.
CVXPY_ABSENT = "absent"


def capture_environment() -> dict:
    """Capture the interpreter + numeric-library versions that produced a
    witness.

    Recorded in every witness under ``environment`` so version-driven drift
    is *attributable* — e.g. a different mpmath/sympy build shifting q₀ at
    ~1e-8 and cascading into every derived mass is now visible in the
    witness rather than an unexplained diff. Versions are read from package
    metadata (no module imports forced); missing packages are simply
    omitted. The list is deliberately small (the libraries whose version
    actually affects numeric output).
    """
    import importlib.metadata as _md

    env: dict[str, str] = {"python": sys.version.split()[0]}
    for pkg in ("numpy", "scipy", "sympy", "mpmath", "pyhecke-native", "clarabel"):
        try:
            env[pkg.replace("-", "_")] = _md.version(pkg)
        except Exception:
            # Not installed / no metadata — omit rather than guess.
            pass

    # `cvxpy` is recorded EVEN WHEN ABSENT, unlike the libraries above,
    # because its absence changes numbers rather than merely speed.
    # `hecke_core_legacy.binding_energy` runs an SDP leg that falls back to 0
    # when cvxpy cannot be imported, and measured (PR #7796) the deuteron
    # binding is -15.8142 MeV without cvxpy and +0.5381 MeV with it — a sign
    # flip from the import alone. Omitting the key would make "absent" and
    # "not recorded" (every witness written before this line) the same
    # record, which is exactly the ambiguity that left binding witnesses
    # untraceable to the branch that produced them.
    #
    # The sentinel orders BELOW every real version under `_version_tuple`
    # (`_version_tuple("absent") == ()`), so the environment guard reads
    # installed -> absent as a downgrade (a cvxpy-less run cannot silently
    # replace a cvxpy run's block) and absent -> installed as a repair.
    try:
        env["cvxpy"] = _md.version("cvxpy")
    except Exception:
        env["cvxpy"] = CVXPY_ABSENT

    # `pyhecke_native` is built from this repo's own `tools/hecke-engine`
    # and is NOT published, so its version string is a hand-maintained crate
    # number, not a release identifier. Measured: across 21 commits to
    # `hecke-engine` and 2 to `pyhecke-native` between 2026-08-11 and
    # 2026-08-21 — including flipping `trace_weights` to `h*z^2 + z` and
    # enabling native dispatch on convention D, both of which move numbers —
    # the recorded versions never left `0.9.0` / `0.8.0`.
    #
    # So for the one dependency whose code lives in this repo, the block
    # above is blind in exactly the case it exists to catch. That is not
    # hypothetical: `atomic_tr_m_mpfr_50dps` fails to reproduce its
    # committed tr_M by ~40.7 ppb with an `environment` block matching the
    # committing run *exactly*, and seven other candidate causes are refuted
    # by measurement (bean `qou-ibbr`). A matching environment was read as
    # evidence the compute was the same; it is only evidence the provenance
    # cannot tell.
    #
    # The compiled object is content-addressed instead, which needs no
    # cooperation from the Rust side and cannot drift from what actually ran.
    h = _pyhecke_native_build_hash()
    if h:
        env["pyhecke_native_build"] = h
    return env


_PYHECKE_NATIVE_BUILD_HASH: Optional[str] = None


def _pyhecke_native_build_hash() -> Optional[str]:
    """sha256 prefix of the compiled `pyhecke_native` extension, or None.

    Located via `find_spec` so the module is never imported just to record
    provenance (the same restraint `capture_environment` shows for the
    version reads). Cached: the file cannot change within a process, and
    hashing ~3 MB per witness would otherwise be pure waste.
    """
    global _PYHECKE_NATIVE_BUILD_HASH
    if _PYHECKE_NATIVE_BUILD_HASH is not None:
        return _PYHECKE_NATIVE_BUILD_HASH or None
    _PYHECKE_NATIVE_BUILD_HASH = ""  # negative-cache; "" is falsy
    try:
        import hashlib as _hl  # noqa: PLC0415
        import importlib.util as _iu  # noqa: PLC0415

        spec = _iu.find_spec("pyhecke_native")
        if spec is None:
            return None
        roots = list(spec.submodule_search_locations or [])
        if not roots and spec.origin:
            roots = [str(Path(spec.origin).parent)]
        for root in roots:
            for so in sorted(Path(root).rglob("*.so")):
                _PYHECKE_NATIVE_BUILD_HASH = _hl.sha256(
                    so.read_bytes()).hexdigest()[:16]
                return _PYHECKE_NATIVE_BUILD_HASH
    except Exception:  # noqa: BLE001 — provenance never breaks a producer
        pass
    return None


# ── Upstream-witness hash recording (anti-staleness) ────────────

def load_and_hash_upstream(path: Union[str, Path]) -> tuple[dict, dict]:
    """Load an upstream witness file and return (body, hash_record).

    The hash_record is the data a downstream consumer needs to verify
    it has the same upstream as when its own witness was last
    regenerated: file sha256, commitSha, scriptCommitSha, computedAt.

    See ``witness_dependency_drift.py`` for the validator that walks
    ``upstream_witness_hashes`` arrays and reports staleness.
    See ``docs/audits/2026-05-16-stale-witness-infra-gap.md`` for
    the adoption pattern.
    """
    p = Path(path)
    if not p.exists():
        raise FileNotFoundError(
            f"Required upstream witness not found: {p}\n"
            f"Run its producer first."
        )
    raw = p.read_bytes()
    body = json.loads(raw.decode("utf-8"))
    return body, {
        "path":            p.name,
        "sha256":          hashlib.sha256(raw).hexdigest(),
        "size_bytes":      len(raw),
        "commitSha":       body.get("commitSha"),
        "scriptCommitSha": body.get("scriptCommitSha"),
        "computedAt":      body.get("computedAt"),
    }


def record_upstream(path: Union[str, Path], into: list) -> dict:
    """Load an upstream witness and append its hash record to ``into``.

    ``WitnessBuilder.add_upstream`` is a *method*, so it can only be used once
    a builder exists. A survey of this corpus found that 290 of 330 producers
    that consume a witness read it **before** constructing their builder — the
    prevailing shape is "read the inputs at the top, build the witness at the
    bottom". That ordering, not oversight, is why ``add_upstream`` adoption sat
    at 5.7%: the API asked for a structure most producers do not have.

    This function closes that gap without a restructure::

        _UP: list = []
        q0 = mpf(record_upstream(Q_PIN, _UP)["derived_50_digit"]["q"])
        ...
        w = WitnessBuilder("my-witness").add_upstream_records(_UP)

    **The list is the caller's, deliberately.** The obvious alternative — a
    module-level accumulator that ``WitnessBuilder`` drains on construction —
    is unsafe in two entirely ordinary situations: producer P imports Q, and
    Q recorded upstreams at *its* import time, so P's builder drains and
    claims Q's records; or a test imports a producer for its symbols and any
    later builder inherits them. Both silently attach the wrong provenance,
    which is the precise failure this metadata exists to detect. Passing an
    explicit list makes that class of bug unrepresentable: a record can only
    reach the witness whose author named the list.

    Returns the parsed body, so it is a drop-in for
    ``json.loads(path.read_text())`` at the call site.
    """
    body, hash_record = load_and_hash_upstream(path)
    into.append(hash_record)
    return body

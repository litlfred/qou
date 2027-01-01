#!/usr/bin/env bash
# lean-overlay-env.sh — `lean`-direct verification with a PRIVATE WRITE OVERLAY.
#
# `lean-direct-env.sh` gives you a read-only LEAN_PATH over the restored olean
# tree.  That is enough to CHECK a file, but not to check anything that IMPORTS
# a module you just edited: the importer would load the stale shared olean and
# appear to compile.  Rebuilding into the shared tree is not an option either —
# it corrupts the restore for every other agent and every later run.
#
# This script adds the missing piece: an overlay directory you own, placed FIRST
# on LEAN_PATH, holding your rebuilt oleans.
#
# ─────────────────────────────────────────────────────────────────────────────
# THE TRAP THIS SCRIPT EXISTS TO AVOID (measured 2026-08-24, twice, by two
# independent agents):
#
#   An overlay is NOT a shadowing layer.  Lean resolves a module by taking the
#   FIRST LEAN_PATH root that contains the matching directory, and then looking
#   ONLY there.  It does not fall through to later roots.
#
#   So an overlay holding ONE rebuilt file breaks EVERY sibling import:
#
#     $ mkdir -p $OVL/QOU/SchurWeyl                     # one file rebuilt here
#     $ LEAN_PATH=$OVL:<shared> lean t.lean
#     error: object file '$OVL/QOU/SchurWeyl/WenzlMarkovCorner.olean' of module
#            QOU.SchurWeyl.WenzlMarkovCorner does not exist
#
#   ...even though that olean is present in the shared root.  An EMPTY overlay
#   is harmless; a PARTIAL one is worse than none.
#
# The fix is to make the overlay COMPLETE: a symlink farm mirroring every module
# in the shared roots, with real files only where you rebuilt.  `init` does that.
#
# And when you rebuild, the symlink MUST be removed first — otherwise `lean -o`
# follows it and writes THROUGH the link into the shared cache, which is the
# corruption the overlay was there to prevent.  `build` does that.
# ─────────────────────────────────────────────────────────────────────────────
#
# Usage:
#   scripts/lean-overlay-env.sh init [--overlay DIR]
#       (Re)build the symlink farm (including Lean v4.35+ `.olean.server`,
#       `.olean.private`, `.ir`, and `.ir.sig` module artifacts). Idempotent; safe to re-run.
#
#   scripts/lean-overlay-env.sh check <file.lean> [--overlay DIR]
#       Type-check one file against the overlay.  Exit 0 = checks.
#
#   scripts/lean-overlay-env.sh build <Module/Path.lean> [--overlay DIR]
#       Rebuild a module INTO the overlay (breaking `.olean`, `.olean.server`,
#       `.olean.private`, `.ir`, and `.ilean` symlinks first), so that
#       later `check`s of its importers see your version.  Module path is
#       relative to the Lean package root, e.g. QOU/SchurWeyl/Foo.lean.
#
#   scripts/lean-overlay-env.sh env [--overlay DIR]
#       Print the LEAN_PATH, for use in your own command lines.
#
#   source scripts/lean-overlay-env.sh [--overlay DIR]
#       Initialize the overlay farm (if not yet populated) and export LEAN_PATH
#       in the current shell.
#
# Overlay defaults to $LEAN_OVERLAY, else a per-user temp dir.
# Never runs `lake`.  See AGENTS.md §"VERIFY a single file with lean-direct".
is_sourced=0
(return 0 2>/dev/null) && is_sourced=1
if [ "$is_sourced" -eq 0 ]; then
  set -uo pipefail
fi

_ovl_die() {
  local code="${1:-1}"; shift || true
  [ "$#" -gt 0 ] && echo "$@" >&2
  if [ "$is_sourced" -eq 1 ]; then
    return "$code"
  else
    exit "$code"
  fi
}

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"
PKG="$ROOT/folio/quantum-observable-universe/lean"

cmd=""
if [ "$#" -gt 0 ]; then
  case "$1" in
    --overlay) ;;
    *) cmd="$1"; shift ;;
  esac
fi
OVL="${LEAN_OVERLAY:-${TMPDIR:-/tmp}/lean-overlay-$(id -u)}"
args=()
while [ "$#" -gt 0 ]; do
  case "$1" in
    --overlay) OVL="$2"; shift 2 ;;
    *) args+=("$1"); shift ;;
  esac
done

# shellcheck source=/dev/null
source "$ROOT/scripts/lean-direct-env.sh" || { _ovl_die 1; return 1 2>/dev/null || exit 1; }
BASE_LEAN_PATH="$LEAN_PATH"

# Extra read-only olean roots (e.g. a session-local overlay from an earlier
# build) may be supplied via LEAN_EXTRA_ROOTS, colon-separated.
BASE_LEAN_PATH="${LEAN_EXTRA_ROOTS:+$LEAN_EXTRA_ROOTS:}$BASE_LEAN_PATH"

# LOAD-BEARING newline: `printf '%s'` emits no trailing newline, so `read`
# hits EOF on the final field and bash DISCARDS it.  That silently dropped the
# LAST LEAN_PATH root — which is the QOU package's own build directory — so the
# farm was built from Mathlib alone and every `check` of a file importing
# another QOU module died with "object file ... does not exist".  The failure
# reads like a real Lean error, and the natural workaround (point
# LEAN_EXTRA_ROOTS at some other agent's QOU overlay) reintroduces exactly the
# partial-overlay trap this script exists to prevent.
roots() { printf '%s\n' "$BASE_LEAN_PATH" | tr ':' '\n' | while read -r r; do [ -n "$r" ] && [ -d "$r" ] && printf '%s\n' "$r"; done; }

farm_init() {
  mkdir -p "$OVL"
  # Lean v4.29+ / v4.35.0 module system stores multi-part artifacts alongside
  # each `Foo.olean`: `Foo.olean.server`, `Foo.olean.private`, and `Foo.ir`.
  # Linking `.olean` alone causes Lean v4.35.0 to fail with:
  #   `failed to open file '$OVL/Mathlib/.../Foo.olean.server': No such file or directory`
  # Using in-process Python avoids ~50,000 mkdir/ln subprocess forks (~1.5s vs ~14m).
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$OVL" "$BASE_LEAN_PATH" <<'PY'
import os, sys

ovl = sys.argv[1]
roots_list = [r for r in sys.argv[2].split(":") if r and os.path.isdir(r)]
exts = (".olean", ".olean.server", ".olean.private", ".ir", ".ir.sig")

tot_ol_linked = 0
tot_ol_present = 0
tot_comp_linked = 0

for r in roots_list:
    rn_ol = 0
    rs_ol = 0
    rn_comp = 0
    for dirpath, _, filenames in os.walk(r):
        rel_dir = os.path.relpath(dirpath, r)
        dst_dir = ovl if rel_dir == "." else os.path.join(ovl, rel_dir)
        made_dir = False
        for fn in filenames:
            if not fn.endswith(exts):
                continue
            is_primary = fn.endswith(".olean")
            dst = os.path.join(dst_dir, fn)
            if os.path.lexists(dst):
                if is_primary:
                    rs_ol += 1
                continue
            if not made_dir:
                os.makedirs(dst_dir, exist_ok=True)
                made_dir = True
            os.symlink(os.path.join(dirpath, fn), dst)
            if is_primary:
                rn_ol += 1
            else:
                rn_comp += 1
    print(f"lean-overlay:   {rn_ol:6d} linked {rs_ol:6d} present (+{rn_comp:6d} v4.35 companions)  {r}")
    tot_ol_linked += rn_ol
    tot_ol_present += rs_ol
    tot_comp_linked += rn_comp

print(
    f"lean-overlay: farm at {ovl} — {tot_ol_linked} .olean linked, "
    f"{tot_ol_present} already present (+{tot_comp_linked} .olean.server/.private/.ir/.ir.sig companions)"
)
PY
    return $?
  fi

  local n=0 skipped=0
  # First root wins, matching Lean's own resolution order.
  while read -r r; do
    local rn=0 rs=0
    while IFS= read -r -d '' f; do
      local dst="$OVL/${f#"$r"/}"
      if [ -e "$dst" ] || [ -L "$dst" ]; then rs=$((rs+1)); continue; fi
      mkdir -p "$(dirname "$dst")"
      ln -s "$f" "$dst" && rn=$((rn+1))
    done < <(find "$r" \( -name '*.olean' -o -name '*.olean.server' -o -name '*.olean.private' -o -name '*.ir' -o -name '*.ir.sig' \) -print0 2>/dev/null)
    printf 'lean-overlay:   %6d linked %6d present  %s\n' "$rn" "$rs" "$r"
    n=$((n+rn)); skipped=$((skipped+rs))
  done < <(roots)
  echo "lean-overlay: farm at $OVL — $n linked, $skipped already present"
}

farm_check() {
  [ -d "$OVL" ] || { echo "lean-overlay: no overlay at $OVL — run 'init' first" >&2; return 1; }
  local any
  any=$(find "$OVL" -name '*.olean' -print -quit 2>/dev/null)
  [ -n "$any" ] || { echo "lean-overlay: overlay $OVL is empty — run 'init' first" >&2; return 1; }
}

if [ "$is_sourced" -eq 1 ] && [ -z "$cmd" ]; then
  if ! farm_check >/dev/null 2>&1; then
    farm_init || return 1
  fi
  export LEAN_OVERLAY="$OVL"
  export LEAN_PATH="$OVL:$BASE_LEAN_PATH"
  return 0
fi

case "$cmd" in
  init)
    farm_init
    if [ "$is_sourced" -eq 1 ]; then
      export LEAN_OVERLAY="$OVL"
      export LEAN_PATH="$OVL:$BASE_LEAN_PATH"
    fi
    ;;
  env)
    printf '%s\n' "$OVL:$BASE_LEAN_PATH"
    if [ "$is_sourced" -eq 1 ]; then
      export LEAN_OVERLAY="$OVL"
      export LEAN_PATH="$OVL:$BASE_LEAN_PATH"
    fi
    ;;
  check)
    [ "${#args[@]}" -ge 1 ] || { _ovl_die 2 "usage: $0 check <file.lean>"; return 2 2>/dev/null || exit 2; }
    farm_check || { _ovl_die 1; return 1 2>/dev/null || exit 1; }
    export LEAN_PATH="$OVL:$BASE_LEAN_PATH"
    ( cd "$PKG" && lean -DautoImplicit=false -s 65536 "${args[@]}" )
    ;;
  build)
    [ "${#args[@]}" -eq 1 ] || { _ovl_die 2 "usage: $0 build <Module/Path.lean>"; return 2 2>/dev/null || exit 2; }
    farm_check || { _ovl_die 1; return 1 2>/dev/null || exit 1; }
    src="${args[0]}"
    case "$src" in
      /*) _ovl_die 2 "lean-overlay: build takes a package-relative path (e.g. QOU/SchurWeyl/Foo.lean)"; return 2 2>/dev/null || exit 2 ;;
    esac
    [ -f "$PKG/$src" ] || { _ovl_die 2 "lean-overlay: no such file $PKG/$src"; return 2 2>/dev/null || exit 2; }
    out="$OVL/${src%.lean}.olean"
    base="${out%.olean}"
    mkdir -p "$(dirname "$out")"
    # LOAD-BEARING: drop `.olean` AND all Lean v4.35+ multi-part companion
    # symlinks (`.olean.server`, `.olean.private`, `.ir`, `.ir.sig`, `.ilean`)
    # before invoking `lean -o`. Without dropping companion symlinks, `lean -o`
    # either writes through a symlink into the shared cache or leaves a fresh
    # single-part `.olean` paired with stale `.olean.server`/`.olean.private`
    # symlinks from the base cache.
    for artifact in "$out" "$out.server" "$out.private" "$base.ir" "$base.ir.sig" "$base.ilean"; do
      if [ -L "$artifact" ] || [ -e "$artifact" ]; then
        rm -f "$artifact"
      fi
    done
    export LEAN_PATH="$OVL:$BASE_LEAN_PATH"
    ( cd "$PKG" && lean -DautoImplicit=false -s 65536 -o "$out" "$src" ) || { rc=$?; _ovl_die "$rc"; return "$rc" 2>/dev/null || exit "$rc"; }
    for artifact in "$out" "$out.server" "$out.private" "$base.ir" "$base.ir.sig"; do
      if [ -L "$artifact" ]; then
        _ovl_die 1 "lean-overlay: BUG — $artifact is still a symlink after build"
        return 1 2>/dev/null || exit 1
      fi
    done
    echo "lean-overlay: built $src -> $out"
    ;;
  selftest)
    # Locks in the invariants this script exists for (shadowing + root coverage
    # + Lean v4.35.0 `.olean.server`/`.olean.private` companion coverage).
    farm_check || { _ovl_die 1; return 1 2>/dev/null || exit 1; }
    probe="${TMPDIR:-/tmp}/lean-overlay-selftest.$$"
    mkdir -p "$probe/partial" "$probe/olean_only"
    # Pick a module that actually has a prebuilt `.olean` in BASE_LEAN_PATH
    # (QOU if populated, else MathlibContrib, else Mathlib) so selftest works
    # both before and after local QOU `.olean`s are built.
    probe_hit=""
    while read -r r; do
      cand=$(find "$r" -mindepth 2 -name '*.olean' 2>/dev/null | sort | head -1)
      if [ -n "$cand" ]; then
        probe_hit="$r|$cand"
        case "$r" in */folio/*/lean/.lake/*|*/mathlib-contrib*) break ;; esac
      fi
    done < <(roots)
    [ -n "$probe_hit" ] || { rm -rf "$probe"; _ovl_die 1 "selftest: no prebuilt .olean found in BASE_LEAN_PATH"; return 1 2>/dev/null || exit 1; }
    probe_root="${probe_hit%%|*}"
    probe_olean="${probe_hit#*|}"
    mod_rel="${probe_olean#"$probe_root"/}"
    mod_noext="${mod_rel%.olean}"
    modname=$(printf '%s' "$mod_noext" | tr '/' '.')
    printf 'import %s\n' "$modname" > "$probe/t.lean"
    mkdir -p "$probe/partial/$(dirname "$mod_noext")"
    rc=0
    # (1) a PARTIAL overlay must FAIL — this is the trap.
    if ( cd "$PKG" && LEAN_PATH="$probe/partial:$BASE_LEAN_PATH" lean "$probe/t.lean" ) >/dev/null 2>&1; then
      echo "selftest: FAIL — partial overlay resolved $modname; the trap no longer reproduces" >&2
      rc=1
    else
      echo "selftest: ok — partial overlay breaks resolution of $modname (trap reproduces)"
    fi
    # (1b) on Lean v4.35+, an `.olean`-only link missing `.olean.server` / `.ir.sig`
    #      must FAIL on multi-part Lake-built modules (e.g. Mathlib).
    mp_hit=""
    while read -r r; do
      mp_cand=$(find "$r" -mindepth 2 -name '*.olean.server' 2>/dev/null | sort | head -1)
      if [ -n "$mp_cand" ]; then
        mp_hit="$r|${mp_cand%.server}"
        break
      fi
    done < <(roots)
    if [ -n "$mp_hit" ]; then
      mp_root="${mp_hit%%|*}"
      mp_olean="${mp_hit#*|}"
      mp_rel="${mp_olean#"$mp_root"/}"
      mp_noext="${mp_rel%.olean}"
      mp_mod=$(printf '%s' "$mp_noext" | tr '/' '.')
      printf 'import %s\n' "$mp_mod" > "$probe/t_mp.lean"
      mkdir -p "$probe/olean_only/$(dirname "$mp_noext")"
      ln -s "$mp_olean" "$probe/olean_only/$mp_rel"
      if ( cd "$PKG" && LEAN_PATH="$probe/olean_only:$BASE_LEAN_PATH" lean "$probe/t_mp.lean" ) >/dev/null 2>&1; then
        echo "selftest: FAIL — .olean-only overlay resolved multi-part $mp_mod without .olean.server" >&2
        rc=1
      else
        echo "selftest: ok — .olean-only overlay fails on multi-part $mp_mod without .olean.server (v4.35+ trap reproduces)"
      fi
    fi
    # (2) the farm overlay must SUCCEED.
    if ( cd "$PKG" && LEAN_PATH="$OVL:$BASE_LEAN_PATH" lean "$probe/t.lean" ) >/dev/null 2>&1; then
      echo "selftest: ok — farm overlay resolves $modname"
    else
      echo "selftest: FAIL — farm overlay does not resolve $modname" >&2
      rc=1
    fi
    # ─────────────────────────────────────────────────────────────────────
    # (3) and (4) assert ROOT COMPLETENESS and PER-ROOT COVERAGE (including
    #     `.olean.server` and `.olean.private` companions when present).
    # ─────────────────────────────────────────────────────────────────────
    st_expected=0
    st_roots=()
    IFS=':' read -r -a st_fields <<< "$BASE_LEAN_PATH"
    for st_f in "${st_fields[@]:-}"; do
      if [ -n "$st_f" ] && [ -d "$st_f" ]; then
        st_expected=$((st_expected+1)); st_roots+=("$st_f")
      fi
    done
    st_actual=$(roots | wc -l | tr -d ' ')
    if [ "$st_expected" -eq "$st_actual" ]; then
      echo "selftest: ok — roots() emits all $st_expected existing LEAN_PATH roots"
    else
      echo "selftest: FAIL — roots() emits $st_actual of $st_expected existing LEAN_PATH roots" >&2
      rc=1
    fi
    for st_r in "${st_roots[@]:-}"; do
      [ -n "$st_r" ] || continue
      st_olean=$(find "$st_r" -name '*.olean' 2>/dev/null | sort | head -1)
      [ -n "$st_olean" ] || continue          # root carries no oleans at all
      st_rel="${st_olean#"$st_r"/}"
      if [ ! -e "$OVL/$st_rel" ]; then
        echo "selftest: FAIL — farm has no link for $st_rel (root $st_r)" >&2
        rc=1
      elif [ -e "$st_olean.server" ] && [ ! -e "$OVL/$st_rel.server" ]; then
        echo "selftest: FAIL — farm missing v4.35 companion $st_rel.server (root $st_r)" >&2
        rc=1
      elif [ -e "$st_olean.private" ] && [ ! -e "$OVL/$st_rel.private" ]; then
        echo "selftest: FAIL — farm missing v4.35 companion $st_rel.private (root $st_r)" >&2
        rc=1
      elif [ -e "${st_olean%.olean}.ir" ] && [ ! -e "$OVL/${st_rel%.olean}.ir" ]; then
        echo "selftest: FAIL — farm missing v4.35 companion ${st_rel%.olean}.ir (root $st_r)" >&2
        rc=1
      elif [ -e "${st_olean%.olean}.ir.sig" ] && [ ! -e "$OVL/${st_rel%.olean}.ir.sig" ]; then
        echo "selftest: FAIL — farm missing v4.35 companion ${st_rel%.olean}.ir.sig (root $st_r)" >&2
        rc=1
      else
        echo "selftest: ok — farm covers $st_r (.olean + v4.35 companions)"
      fi
    done
    rm -rf "$probe"
    if [ "$is_sourced" -eq 1 ]; then return "$rc"; else exit "$rc"; fi
    ;;
  *)
    sed -n '1,55p' "$0" >&2
    _ovl_die 2
    ;;
esac

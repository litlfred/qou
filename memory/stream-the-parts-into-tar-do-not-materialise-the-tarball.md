---
$schema: folio-memory/v1
id: stream-the-parts-into-tar-do-not-materialise-the-tarball
label: stable
summary: "stream the parts INTO `tar`; do not materialise the tarball"
createdAt: 2026-09-11
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The leak trap below exists only because the documented recipe writes one
~1.7 GiB temp file. It does not have to. Fetch into a **throwaway** repo under
`/tmp` (a fetch into the real `.git` is unreclaimable without gc — and `.git`
here is already 12 G), then pipe:

```sh
T=/tmp/cachefetch; rm -rf $T; git init -q $T
git -C $T remote add origin https://github.com/litlfred/qou   # proxy supplies auth
git -C $T fetch --depth=1 -q origin lake-cache/qou-v4-24-0    # 95 s, 1.7 G
C=$(git -C $T rev-parse FETCH_HEAD)
P=$(git -C $T ls-tree --name-only $C | grep '^lake-oleans\.tgz\.part' | sort)
( for p in $P; do git -C $T show "$C:$p"; done ) | tar xzf - -C /home/user/qou
echo "PIPESTATUS=${PIPESTATUS[*]}"   # must be '0 0'; a truncated stream is silent
rm -rf $T
```

Measured 2026-09-11 on a fresh container: fetch 1m35s, extract **50 s**, peak
disk 32 G used / 6.0 G free, back to 7.7 G free after `rm -rf $T`. **Nothing to
leak, so no `trap` needed** — but keep the `trap` if you do use `$TGZ`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._

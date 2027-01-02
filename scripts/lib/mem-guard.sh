# mem-guard.sh — how much memory this machine has, and whether the site build
# may run work beside the render.
#
# Sourced by build-site.sh and publish-main-local.sh. Sets nothing; defines:
#   qou_mem_gb             the memory limit in whole GB: the smaller of
#                          /proc/meminfo MemTotal and the cgroup limit
#                          (memory.max, or v1 memory.limit_in_bytes)
#   qou_overlap_allowed    exit 0 when qou_mem_gb >= QOU_OVERLAP_MIN_GB
#                          (default 24), else 1, and say why on stderr
#
# Why (2026-12-29): with the QA writers beside the site build (#21616), the
# render's site:document step was OOM-killed (exit 137) in a 15 GB container
# on main 4383868580, with the PDF prebuild already off. The render alone had
# fitted. Everything that runs beside the render therefore defaults OFF below
# the threshold; setting QOU_QA_OVERLAP / QOU_PDF_CONCURRENT explicitly still
# wins either way.
qou_mem_gb() {
  local kb lim
  kb=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null)
  [ -n "$kb" ] || { echo 0; return; }
  for f in /sys/fs/cgroup/memory.max /sys/fs/cgroup/memory/memory.limit_in_bytes; do
    lim=$(cat "$f" 2>/dev/null) || continue
    case "$lim" in ''|max|*[!0-9]*) continue ;; esac
    [ $((lim / 1024)) -lt "$kb" ] && kb=$((lim / 1024))
  done
  echo $((kb / 1024 / 1024))
}
qou_overlap_allowed() {
  local gb min=${QOU_OVERLAP_MIN_GB:-24}
  gb=$(qou_mem_gb)
  [ "$gb" -ge "$min" ] && return 0
  echo "== mem-guard: ${gb} GB here, under ${min} GB (QOU_OVERLAP_MIN_GB): nothing runs beside the render" >&2
  return 1
}

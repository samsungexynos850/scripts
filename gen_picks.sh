git log --no-merges --reverse --pretty=format:"%H" \
  android13-5.10..android13-5.10 -- \
  kernel/bpf \
  include/linux/bpf.h \
  net/bpf \
  net/core/filter.c \
  include/uapi/linux/bpf.h \
  > ~/bpf_commits.txt

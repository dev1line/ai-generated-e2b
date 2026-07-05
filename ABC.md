# ABC - Project Snapshot

Generated: $(date -u +"%Y-%m-%d %H:%M:%SZ")
Repository: $(git config --get remote.origin.url || echo "(no origin)")
Current branch (HEAD): $(git rev-parse --abbrev-ref HEAD)

## Latest commit on origin/main (if available)
$(git fetch origin main --depth=1 2>/dev/null || true; git log -1 --pretty=format:"%H%nAuthor: %an <%ae>%nDate: %ad%n%n%s" origin/main 2>/dev/null || echo "(no origin/main)" )

## Top-level files and directories
$(ls -la | sed -n 1,200p)

## README (first 200 lines if present)
$(if [ -f README.md ]; then echo "--- README.md (snippet) ---"; sed -n 1,200p README.md; else echo "(no README.md)"; fi)

## package.json (if present)
$(if [ -f package.json ]; then echo "--- package.json (parsed) ---"; jq -S . package.json 2>/dev/null || sed -n 1,200p package.json; else echo "(no package.json)"; fi)


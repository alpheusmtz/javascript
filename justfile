set shell := ["bash", "-cu"]
set windows-shell := ["pwsh", "-Command"]

tsrs := "pnpm exec tsrs"
oxfmt := "pnpm exec oxfmt"
oxlint := "pnpm exec oxlint"
tsdown := "pnpm exec tsdown"
vitest := "pnpm exec vitest"
typedoc := "pnpm exec typedoc"
publish := "pnpm publish"

pkg := "package"

tst := "test"

# Default action
_:
    just --list -u

# Install
i:
    pnpm install

# Format code
fmt:
    {{oxfmt}}

# Lint code with ls-lint
ls-lint:
    ls-lint -config .ls-lint.yaml

# Lint code with ls-lint
lslint: ls-lint

# Lint code with typos-cli
typos:
    typos

# Type check code
typecheck:
    cd ./{{pkg}} && {{tsrs}} --noEmit
    cd ./{{tst}} && {{tsrs}} --noEmit

# Lint code with Oxlint
lint:
    {{oxlint}}

# Fix lint issues with Oxlint
lint-fix:
    {{oxlint}} --fix --fix-suggestions --fix-dangerously

# Build package
build:
    cd ./{{pkg}} && {{tsdown}} -c tsdown.config.ts

# Run tests
test:
    cd ./{{tst}} && {{vitest}} run

# Check code
check: build fmt ls-lint typos typecheck lint test

# Generate APIs documentation
api:
    cd ./{{pkg}} && {{typedoc}}

# Publish package with dev tag as dry-run
publish-dev-try:
    cd ./{{pkg}} && {{publish}} --no-git-checks --tag dev --dry-run

# Publish package with dev tag
publish-dev:
    cd ./{{pkg}} && {{publish}} --no-git-checks --tag dev

# Publish package as dry-run
publish-try:
    cd ./{{pkg}} && {{publish}} --dry-run

# Publish package
publish:
    cd ./{{pkg}} && {{publish}}

# Clean builds (Linux)
clean-linux:
    rm -rf ./{{pkg}}/dist

# Clean builds (macOS)
clean-macos:
    just clean-linux

# Clean builds (Windows)
clean-windows:
    Remove-Item -Recurse -Force ./{{pkg}}/dist

# Clean builds
clean:
    just clean-{{os()}}

# Clean everything (Linux)
clean-all-linux:
    just clean

    rm -rf ./{{tst}}/node_modules

    rm -rf ./{{pkg}}/node_modules

    rm -rf ./node_modules

# Clean everything (macOS)
clean-all-macos:
    just clean-all-linux

# Clean everything (Windows)
clean-all-windows:
    just clean

    Remove-Item -Recurse -Force ./{{tst}}/node_modules

    Remove-Item -Recurse -Force ./{{pkg}}/node_modules

    Remove-Item -Recurse -Force ./node_modules

# Clean everything
clean-all:
    just clean-all-{{os()}}

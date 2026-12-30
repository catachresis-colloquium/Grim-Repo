# GrimRepo Scripts - Task Automation
# NOTE: src/ holds AffineScript module stubs only (TODO bodies);
# there is no buildable code yet, and no ReScript sources or config.
# Install just: https://github.com/casey/just

# List all available recipes
import? "contractile.just"

default:
    @just --list

# There is nothing to build yet: src/ is AffineScript stubs.
# Fail honestly rather than claiming a build happened.
build:
    @echo "Nothing to build yet: src/ contains AffineScript module stubs only:"
    @ls src/*.affine
    @echo "Porting the modules is the outstanding work; see README.adoc."
    @exit 1

# Clean build artifacts
clean:
    @echo "🧹 Cleaning build artifacts..."
    rm -rf lib/*.bs.js src/*.bs.js

# Count lines of code
loc:
    @echo "📏 Counting lines of AffineScript code..."
    @find src -name '*.affine' -exec wc -l {} + | tail -n 1

# Show project statistics
stats:
    @echo "📊 Project Statistics:"
    @echo ""
    @echo "AffineScript Files:"
    @find src -name '*.affine' | wc -l
    @echo ""
    @echo "JavaScript Files:"
    @find lib -name '*.js' | wc -l
    @echo ""
    @echo "Lines of AffineScript:"
    @just loc

# Verify RSR Bronze compliance
verify-rsr:
    @echo "🏅 Verifying RSR Bronze Compliance..."
    @echo ""
    @echo "✅ Checking documentation files..."
    @test -f README.adoc && echo "  ✓ README.adoc" || echo "  ✗ README.adoc"
    @test -f LICENSE && echo "  ✓ LICENSE" || echo "  ✗ LICENSE"
    @test -f SECURITY.adoc && echo "  ✓ SECURITY.adoc" || echo "  ✗ SECURITY.adoc"
    @test -f CODE_OF_CONDUCT.adoc && echo "  ✓ CODE_OF_CONDUCT.adoc" || echo "  ✗ CODE_OF_CONDUCT.adoc"
    @test -f MAINTAINERS.adoc && echo "  ✓ MAINTAINERS.adoc" || echo "  ✗ MAINTAINERS.adoc"
    @test -f CHANGELOG.adoc && echo "  ✓ CHANGELOG.adoc" || echo "  ✗ CHANGELOG.adoc"
    @echo ""
    @echo "✅ Checking build system..."
    @test -f Justfile && echo "  ✓ Justfile" || echo "  ✗ Justfile"
    @echo ""
    @echo "✅ Checking AffineScript source stubs..."
    @test -d src && echo "  ✓ src/" || echo "  ✗ src/"
    @test -f src/GrimRepo.affine && echo "  ✓ src/GrimRepo.affine" || echo "  ✗ src/GrimRepo.affine"
    @echo ""
    @echo "🎯 RSR Compliance Check Complete!"

# Development mode (fails until there is code to build; see `build`)
dev: build

# Reinstall dependencies
reinstall: clean
    @echo "No dependencies to install: src/ is AffineScript stubs only."

# Run panic-attacker pre-commit scan
assail:
    @command -v panic-attack >/dev/null 2>&1 && panic-attack assail . || echo "panic-attack not found — install from https://github.com/hyperpolymath/panic-attacker"

# Self-diagnostic — checks dependencies, permissions, paths
doctor:
    @echo "Running diagnostics for grim-repo..."
    @echo "Checking required tools..."
    @command -v just >/dev/null 2>&1 && echo "  [OK] just" || echo "  [FAIL] just not found"
    @command -v git >/dev/null 2>&1 && echo "  [OK] git" || echo "  [FAIL] git not found"
    @echo "Checking for hardcoded paths..."
    @grep -rn '$HOME\|$ECLIPSE_DIR' --include='*.rs' --include='*.ex' --include='*.res' --include='*.gleam' --include='*.sh' . 2>/dev/null | head -5 || echo "  [OK] No hardcoded paths"
    @echo "Diagnostics complete."

# Auto-repair common issues
heal:
    @echo "Attempting auto-repair for grim-repo..."
    @echo "Fixing permissions..."
    @find . -name "*.sh" -exec chmod +x {} \; 2>/dev/null || true
    @echo "Cleaning stale caches..."
    @rm -rf .cache/stale 2>/dev/null || true
    @echo "Repair complete."

# Guided tour of key features
tour:
    @echo "=== grim-repo Tour ==="
    @echo ""
    @echo "1. Project structure:"
    @ls -la
    @echo ""
    @echo "2. Available commands: just --list"
    @echo ""
    @echo "3. Read README.adoc for full overview"
    @echo "4. Read EXPLAINME.adoc for architecture decisions"
    @echo "5. Run 'just doctor' to check your setup"
    @echo ""
    @echo "Tour complete! Try 'just --list' to see all available commands."

# Open feedback channel with diagnostic context
help-me:
    @echo "=== grim-repo Help ==="
    @echo "Platform: $(uname -s) $(uname -m)"
    @echo "Shell: $SHELL"
    @echo ""
    @echo "To report an issue:"
    @echo "  https://github.com/hyperpolymath/grim-repo/issues/new"
    @echo ""
    @echo "Include the output of 'just doctor' in your report."


# Print the current CRG grade (reads from READINESS.md '**Current Grade:** X' line)
crg-grade:
    @grade=$$(grep -oP '(?<=\*\*Current Grade:\*\* )[A-FX]' READINESS.md 2>/dev/null | head -1); \
    [ -z "$$grade" ] && grade="X"; \
    echo "$$grade"

# Generate a shields.io badge markdown for the current CRG grade
# Looks for '**Current Grade:** X' in READINESS.md; falls back to X
crg-badge:
    @grade=$$(grep -oP '(?<=\*\*Current Grade:\*\* )[A-FX]' READINESS.md 2>/dev/null | head -1); \
    [ -z "$$grade" ] && grade="X"; \
    case "$$grade" in \
      A) color="brightgreen" ;; B) color="green" ;; C) color="yellow" ;; \
      D) color="orange" ;; E) color="red" ;; F) color="critical" ;; \
      *) color="lightgrey" ;; esac; \
    echo "[![CRG $$grade](https://img.shields.io/badge/CRG-$$grade-$$color?style=flat-square)](https://github.com/hyperpolymath/standards/tree/main/component-readiness-grades)"

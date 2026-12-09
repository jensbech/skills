# Symlink the skills in this repo into the local Claude setup.
# Portable: works with GNU make and BSD make, on Linux and macOS, with any POSIX sh.
#
# Target directory, in order of precedence:
#   SKILLS_DIR                    e.g. make install SKILLS_DIR=/some/path
#   $CLAUDE_CONFIG_DIR/skills
#   $HOME/.claude/skills
#
# Docker Sandboxes (sbx) mount their own skills store instead. After installing,
# copy the skills there with `sbx skills import` (re-run it after editing a skill).

# Shared shell prelude: resolves paths and defines helpers for each recipe.
SETUP = set -e; \
	src="$$(pwd)/skills"; \
	dst="$${SKILLS_DIR:-$${CLAUDE_CONFIG_DIR:-$$HOME/.claude}/skills}"; \
	ours() { [ -L "$$dst/$$1" ] && [ "$$(readlink "$$dst/$$1")" = "$$src/$$1" ]; }

.PHONY: help install uninstall list

help:
	@echo "make install    Symlink every skill in skills/ into the Claude skills dir"
	@echo "make uninstall  Remove those symlinks (only ones pointing into this repo)"
	@echo "make list       Show each skill and whether it is installed"
	@echo ""
	@echo "Target: SKILLS_DIR, else \$$CLAUDE_CONFIG_DIR/skills, else ~/.claude/skills"

install:
	@$(SETUP); mkdir -p "$$dst"; \
	for d in "$$src"/*/; do \
		[ -f "$$d/SKILL.md" ] || continue; \
		s="$$(basename "$$d")"; \
		if [ -L "$$dst/$$s" ]; then rm "$$dst/$$s"; fi; \
		if [ -e "$$dst/$$s" ]; then \
			echo "skipped  $$s ($$dst/$$s exists and is not a symlink)"; \
		else \
			ln -s "$$src/$$s" "$$dst/$$s"; echo "linked   $$dst/$$s -> $$src/$$s"; \
		fi; \
	done

uninstall:
	@$(SETUP); \
	for d in "$$src"/*/; do \
		[ -f "$$d/SKILL.md" ] || continue; \
		s="$$(basename "$$d")"; \
		if ours "$$s"; then rm "$$dst/$$s"; echo "removed  $$s"; fi; \
	done

list:
	@$(SETUP); \
	for d in "$$src"/*/; do \
		[ -f "$$d/SKILL.md" ] || continue; \
		s="$$(basename "$$d")"; \
		if ours "$$s"; then echo "installed      $$s"; \
		elif [ -e "$$dst/$$s" ] || [ -L "$$dst/$$s" ]; then echo "conflict       $$s ($$dst/$$s is something else)"; \
		else echo "not installed  $$s"; fi; \
	done
